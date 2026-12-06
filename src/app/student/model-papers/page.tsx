import React from "react";
import { redirect } from "next/navigation";
import { getSession, type SessionContext } from "@/lib/auth/session";
import { ModelPapersHubClient } from "@/components/student/ModelPapersHubClient";

export const dynamic = "force-dynamic";

export default async function StudentModelPapersPage() {
  const session = await getSession();
  if (!session || session.role !== "student" || !session.student) {
    redirect("/login/student");
  }

  const isGuest = Boolean(
    (session as SessionContext & { isGuest?: boolean }).isGuest
  );

  if (!session.student.subjectsConfigured && !isGuest) {
    redirect("/student/onboarding");
  }

  return (
    <ModelPapersHubClient
      studentName={session.student.studentName}
      studentClassNum={session.student.classNum}
      initialIsGuest={isGuest}
    />
  );
}
