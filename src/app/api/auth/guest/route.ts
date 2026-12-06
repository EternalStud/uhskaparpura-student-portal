import { z } from "zod";
import { getSupabaseAdmin } from "@/lib/supabase/server";
import { isMissingColumnError } from "@/lib/supabase/schema-compat";
import {
  applySessionCookie,
  consumePrincipalRateLimit,
  createSession,
  extractClientIp,
  jsonNoStore,
  revokeSession,
  validateCsrf,
} from "@/lib/auth";

const guestLoginSchema = z.object({
  role: z.enum(["teacher", "student"]),
});

/**
 * POST /api/auth/guest
 * 1-click Guest Review & Feedback Preview sign-in (and Teacher <-> Student view switch).
 * Strictly read-only preview accounts with zero admin permissions and zero evaluation impact.
 */
export async function POST(request: Request) {
  const csrf = validateCsrf(request);
  if (!csrf.ok) return csrf.response;

  const clientIp = extractClientIp(request);
  const rl = await consumePrincipalRateLimit("guest-preview", clientIp, 60, 10 * 60 * 1000);
  if (!rl.allowed) {
    return jsonNoStore(
      {
        error: "Too many guest preview switches. Please wait a few minutes.",
        errorHi: "बहुत अधिक प्रयास हुए हैं। कृपया कुछ मिनट बाद पुनः प्रयास करें।",
      },
      { status: 429 }
    );
  }

  let body: unknown;
  try {
    body = await request.json();
  } catch {
    return jsonNoStore(
      {
        error: "Invalid request payload.",
        errorHi: "अनुरोध सही नहीं है।",
      },
      { status: 400 }
    );
  }

  const parsed = guestLoginSchema.safeParse(body);
  if (!parsed.success) {
    return jsonNoStore(
      {
        error: "Please choose either Teacher or Student preview mode.",
        errorHi: "कृपया शिक्षक या विद्यार्थी समीक्षा मोड चुनें।",
      },
      { status: 400 }
    );
  }

  const { role } = parsed.data;
  const supabase = getSupabaseAdmin();

  if (role === "teacher") {
    let guestTeacher: {
      id: string;
      teacher_code: string;
      full_name: string;
      token_version: number;
    } | null = null;

    const firstRes = await supabase
      .from("teachers")
      .select("id, teacher_code, full_name, token_version")
      .eq("is_guest", true)
      .order("created_at", { ascending: true })
      .limit(1)
      .maybeSingle();

    if (firstRes.error && isMissingColumnError(firstRes.error)) {
      const fallbackRes = await supabase
        .from("teachers")
        .select("id, teacher_code, full_name, token_version")
        .eq("teacher_code", "GUEST-TEACHER")
        .maybeSingle();
      guestTeacher = fallbackRes.data;
    } else {
      guestTeacher = firstRes.data;
    }

    if (!guestTeacher) {
      return jsonNoStore(
        {
          error: "Guest Teacher preview account is not configured yet.",
          errorHi: "अतिथि शिक्षक समीक्षा खाता अभी उपलब्ध नहीं है।",
        },
        { status: 503 }
      );
    }

    const { data: posting } = await supabase
      .from("school_teachers")
      .select("school_udise, is_active")
      .eq("teacher_id", guestTeacher.id)
      .eq("is_active", true)
      .limit(1)
      .maybeSingle();

    if (!posting) {
      return jsonNoStore(
        {
          error: "Guest Teacher school preview link is unavailable.",
          errorHi: "अतिथि शिक्षक समीक्षा मोड अभी उपलब्ध नहीं है।",
        },
        { status: 503 }
      );
    }

    const { data: school } = await supabase
      .from("schools")
      .select("udise_code, school_name, status")
      .eq("udise_code", posting.school_udise)
      .maybeSingle();

    if (!school || school.status === "SUSPENDED") {
      return jsonNoStore(
        {
          error: "Preview school workspace is currently unavailable.",
          errorHi: "समीक्षा विद्यालय पोर्टल अभी उपलब्ध नहीं है।",
        },
        { status: 503 }
      );
    }

    await revokeSession(request).catch(() => {});

    const session = await createSession({
      role: "teacher",
      principalId: guestTeacher.id,
      schoolUdise: school.udise_code,
      activeWorkspace: "TEACHER",
      tokenVersion: guestTeacher.token_version,
      userAgent: request.headers.get("user-agent"),
    });

    const response = jsonNoStore({
      ok: true,
      role: "teacher",
      isGuest: true,
      redirectTo: "/teacher",
    });
    return applySessionCookie(response, session.rawToken, session.expiresAt);
  }

  // Student Guest Preview
  let guestStudent: {
    id: string;
    school_udise: string;
    student_code: string | null;
    student_name: string;
    token_version: number;
    is_active: boolean;
  } | null = null;

  const firstStudentRes = await supabase
    .from("students")
    .select("id, school_udise, student_code, student_name, token_version, is_active")
    .eq("is_guest", true)
    .eq("is_active", true)
    .order("created_at", { ascending: true })
    .limit(1)
    .maybeSingle();

  if (firstStudentRes.error && isMissingColumnError(firstStudentRes.error)) {
    const fallbackRes = await supabase
      .from("students")
      .select("id, school_udise, student_code, student_name, token_version, is_active")
      .eq("student_code", "GUEST-STUDENT-10")
      .eq("is_active", true)
      .maybeSingle();
    guestStudent = fallbackRes.data;
  } else {
    guestStudent = firstStudentRes.data;
  }

  if (!guestStudent) {
    return jsonNoStore(
      {
        error: "Guest Student preview account is not configured yet.",
        errorHi: "अतिथि विद्यार्थी समीक्षा खाता अभी उपलब्ध नहीं है।",
      },
      { status: 503 }
    );
  }

  const { data: school } = await supabase
    .from("schools")
    .select("udise_code, school_name, status")
    .eq("udise_code", guestStudent.school_udise)
    .maybeSingle();

  if (!school || school.status === "SUSPENDED") {
    return jsonNoStore(
      {
        error: "Preview school workspace is currently unavailable.",
        errorHi: "समीक्षा विद्यालय पोर्टल अभी उपलब्ध नहीं है।",
      },
      { status: 503 }
    );
  }

  await revokeSession(request).catch(() => {});

  const session = await createSession({
    role: "student",
    principalId: guestStudent.id,
    schoolUdise: school.udise_code,
    activeWorkspace: "STUDENT",
    tokenVersion: guestStudent.token_version,
    userAgent: request.headers.get("user-agent"),
  });

  const response = jsonNoStore({
    ok: true,
    role: "student",
    isGuest: true,
    redirectTo: "/student",
  });
  return applySessionCookie(response, session.rawToken, session.expiresAt);
}
