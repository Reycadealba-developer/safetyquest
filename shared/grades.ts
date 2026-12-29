/** The study covers Grades 4 to 6 only. */
export const GRADE_LEVELS = ["4", "5", "6"] as const;
export const isStudyGrade = (level: string) => (GRADE_LEVELS as readonly string[]).includes(level);
