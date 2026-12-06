-- =============================================================================
-- Students of Bihar (9-12) — Migration 019:
-- Guest Review Preview Accounts & Board Model Paper Attempts Schema
-- =============================================================================
-- 100% Idempotent: safe to run repeatedly on fresh or existing databases.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Guest Preview Account Flags (Strictly Excluded from Real School Analytics)
-- -----------------------------------------------------------------------------
ALTER TABLE public.students
  ADD COLUMN IF NOT EXISTS is_guest BOOLEAN NOT NULL DEFAULT false;

ALTER TABLE public.teachers
  ADD COLUMN IF NOT EXISTS is_guest BOOLEAN NOT NULL DEFAULT false;

CREATE INDEX IF NOT EXISTS idx_students_is_guest
  ON public.students (is_guest)
  WHERE is_guest = true;

CREATE INDEX IF NOT EXISTS idx_teachers_is_guest
  ON public.teachers (is_guest)
  WHERE is_guest = true;

-- -----------------------------------------------------------------------------
-- 2. Board Model Paper Attempts Table (Default-Deny RLS)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.model_paper_attempts (
  id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id          UUID NOT NULL REFERENCES public.students(id) ON DELETE CASCADE,
  school_udise        TEXT NOT NULL,
  paper_key           TEXT NOT NULL,
  subject_id          TEXT,
  mode                TEXT NOT NULL CHECK (mode IN ('FULL_BOARD', 'MINI_MOCK')),
  total_marks         INT NOT NULL,
  omr_score           NUMERIC(6, 2) NOT NULL,
  omr_max             INT NOT NULL,
  subjective_score    NUMERIC(6, 2) NOT NULL,
  subjective_max      INT NOT NULL,
  total_score         NUMERIC(6, 2) NOT NULL,
  percentage          NUMERIC(5, 2) NOT NULL,
  predicted_bseb_band TEXT NOT NULL,
  weak_chapters_json  JSONB NOT NULL DEFAULT '[]'::jsonb,
  duration_seconds    INT NOT NULL DEFAULT 0,
  completed_at        TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_model_paper_attempts_student_completed
  ON public.model_paper_attempts (student_id, completed_at DESC);

CREATE INDEX IF NOT EXISTS idx_model_paper_attempts_school_completed
  ON public.model_paper_attempts (school_udise, completed_at DESC);

ALTER TABLE public.model_paper_attempts ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'anon') THEN
    REVOKE ALL ON TABLE public.model_paper_attempts FROM anon;
  END IF;
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'authenticated') THEN
    REVOKE ALL ON TABLE public.model_paper_attempts FROM authenticated;
  END IF;
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'service_role') THEN
    GRANT ALL ON TABLE public.model_paper_attempts TO service_role;
  END IF;
END
$$;

-- -----------------------------------------------------------------------------
-- 3. Seed One Common Guest Teacher & One Common Guest Student (Class 10)
--    Strictly read-only preview accounts for content verification & feedback.
-- -----------------------------------------------------------------------------
DO $$
DECLARE
  v_school_udise       TEXT;
  v_all_subject_ids    TEXT[];
  v_guest_teacher_id   UUID := '20000019-0000-4000-8000-000000000001'::UUID;
  v_guest_student_id   UUID := '20000019-0000-4000-8000-000000000002'::UUID;
  v_teacher_pw_hash    TEXT := '$2a$12$wH0MTCV6U6r0gvvBGIytbejGamq5xgf0IWTlAZIeT75gLP9mfqdoq';
  v_student_pin_hash   TEXT := '$2a$12$05Wfgn6l7yWtDb/ykXgLCejLr98kltEB7ie6L6mkMrBh7UX9D5Mzi';
BEGIN
  SELECT udise_code
  INTO v_school_udise
  FROM public.schools
  ORDER BY (CASE WHEN status = 'ACTIVE' THEN 0 ELSE 1 END), created_at ASC
  LIMIT 1;

  IF v_school_udise IS NULL THEN
    RETURN;
  END IF;

  SELECT COALESCE(array_agg(id ORDER BY class_num, sort_order, id), '{}'::TEXT[])
  INTO v_all_subject_ids
  FROM public.subjects;

  -- Guest Teacher (zero admin permissions, full read access to Lesson Plans & Question Bank)
  INSERT INTO public.teachers (
    id,
    teacher_code,
    full_name,
    teacher_title,
    password_hash,
    must_change_password,
    is_guest
  )
  VALUES (
    v_guest_teacher_id,
    'GUEST-TEACHER',
    'Guest Reviewer (Teacher)',
    'Content Review Guest',
    v_teacher_pw_hash,
    false,
    true
  )
  ON CONFLICT (id) DO UPDATE SET
    teacher_code         = EXCLUDED.teacher_code,
    full_name            = EXCLUDED.full_name,
    teacher_title        = EXCLUDED.teacher_title,
    password_hash        = EXCLUDED.password_hash,
    must_change_password = false,
    is_guest             = true;

  IF NOT EXISTS (
    SELECT 1
    FROM public.school_teachers
    WHERE teacher_id = v_guest_teacher_id
      AND school_udise = v_school_udise
  ) THEN
    UPDATE public.school_teachers
    SET is_active = false,
        deactivated_at = NOW()
    WHERE teacher_id = v_guest_teacher_id
      AND is_active = true;
  END IF;

  INSERT INTO public.school_teachers (
    school_udise,
    teacher_id,
    is_school_admin,
    is_active,
    subjects_configured,
    assigned_classes,
    assigned_subject_ids
  )
  VALUES (
    v_school_udise,
    v_guest_teacher_id,
    false,
    true,
    true,
    ARRAY[9, 10, 11, 12]::SMALLINT[],
    v_all_subject_ids
  )
  ON CONFLICT (school_udise, teacher_id) DO UPDATE SET
    is_school_admin      = false,
    is_active            = true,
    subjects_configured  = true,
    assigned_classes     = EXCLUDED.assigned_classes,
    assigned_subject_ids = EXCLUDED.assigned_subject_ids,
    deactivated_at       = NULL;

  -- Guest Student (Class 10, enrolled in ALL Class 10 + Universal Skill subjects)
  INSERT INTO public.students (
    id,
    student_code,
    school_udise,
    student_name,
    dob,
    class_num,
    stream,
    section,
    roll_no,
    academic_year,
    preferred_lang,
    is_active,
    subjects_configured,
    pin_hash,
    is_guest
  )
  VALUES (
    v_guest_student_id,
    'GUEST-STUDENT-10',
    v_school_udise,
    'Guest Reviewer (Class 10)',
    '2010-01-01'::DATE,
    10,
    'NA',
    'GUEST',
    9999,
    '2026-27',
    'HI',
    true,
    true,
    v_student_pin_hash,
    true
  )
  ON CONFLICT (id) DO UPDATE SET
    student_code        = EXCLUDED.student_code,
    school_udise        = EXCLUDED.school_udise,
    student_name        = EXCLUDED.student_name,
    dob                 = EXCLUDED.dob,
    class_num           = 10,
    stream              = 'NA',
    section             = 'GUEST',
    roll_no             = 9999,
    academic_year       = '2026-27',
    is_active           = true,
    subjects_configured = true,
    pin_hash            = EXCLUDED.pin_hash,
    is_guest            = true;

  INSERT INTO public.student_subjects (
    student_id,
    academic_year,
    subject_id,
    slot_type
  )
  SELECT
    v_guest_student_id,
    '2026-27',
    s.id,
    s.category
  FROM public.subjects s
  WHERE s.class_num IN (0, 10)
  ON CONFLICT (student_id, academic_year, subject_id) DO NOTHING;
END
$$;
