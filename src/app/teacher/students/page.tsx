import React from "react";
import { requireConfiguredTeacher } from "@/app/teacher/_guard";
import { TeacherStudentsDashboardClient } from "@/components/teacher/TeacherStudentsDashboardClient";

export const dynamic = "force-dynamic";

export default async function TeacherStudentsPage() {
  const session = await requireConfiguredTeacher();
  return (
    <TeacherStudentsDashboardClient
      initialIsGuest={Boolean(session.isGuest)}
      schoolName={session.schoolName}
    />
  );
}
