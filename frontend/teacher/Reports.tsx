import { useState } from "react";
import Icon from "../shared/Icon";
import { csvDownload } from "../shared/demo";
import { useData } from "../shared/store";
import { Empty, Panel } from "../shared/ui";
import { averageScore, gradeSummary, officialResults, signed, testGains, totalStars } from "../../shared/scoring";
import { PageHead } from "./TeacherUI";
import { useScope } from "./TeacherApp";
import { TOTAL_LESSONS, passMarkOf } from "./classData";
import { downloadReportPdf } from "./reportsPdf";

type Cell = string | number | null;
type Report = { id: string; title: string; note: string; icon: string; empty: string; columns: string[]; rows: { id: string; cells: Cell[] }[]; total?: Cell[] };

const percent = (value: number | null | undefined) => value === null || value === undefined ? null : `${value}%`;

export default function Reports() {
  const { users, assessments, settings, progress = [], log, say } = useData();
  const scope = useScope();
  const [classId, setClassId] = useState("");
  const chosen = scope.mySections.find(section => section.id === classId);

  const classes = (chosen ? [chosen] : scope.mySections).map(section => {
    const students = users.filter(user => user.role === "Student" && user.section === section.id);
    const passMark = passMarkOf(section, settings.practicalPass);
    return { section, students, passMark, grades: gradeSummary(assessments, students.map(student => student.id), passMark) };
  });
  const everyone = classes.flatMap(item => item.students);
  const sum = (pick: (item: typeof classes[number]) => number) => classes.reduce((total, item) => total + pick(item), 0);

  const reports: Report[] = [
    {
      id: "grade-summary", title: "Grade summary", icon: "assessment", empty: "No classes to report yet.",
      note: "How each of your classes is doing. A student passes when their average practical score reaches the class pass mark.",
      columns: ["Class", "Grade level", "Students", "Pass mark", "Average score", "Passed", "Failed", "No grade yet"],
      rows: classes.map(({ section, students, passMark, grades }) => ({
        id: section.id,
        cells: [section.name, `Grade ${section.grade}`, students.length, percent(passMark), percent(grades.average), grades.passed, grades.failed, grades.ungraded],
      })),
      total: classes.length > 1 ? ["All classes", "", everyone.length, "",
        percent(averageScore(everyone.flatMap(student => officialResults(assessments, student.id)))),
        sum(item => item.grades.passed), sum(item => item.grades.failed), sum(item => item.grades.ungraded)] : undefined,
    },
    {
      id: "student-accomplishments", title: "Student accomplishment summary", icon: "graduation", empty: "No students are enrolled yet.",
      note: "What each student has finished. Pre-test, post-test and gain are averages of the lessons where the student took both tests.",
      columns: ["Student", "Student ID", "Class", "Lessons finished", "Stars", "Average score", "Standing", "Pre-test", "Post-test", "Gain"],
      rows: classes.flatMap(({ section, students, passMark }) => students
        .map(student => ({ student, name: student.studentName?.trim() || student.name }))
        .sort((a, b) => a.name.localeCompare(b.name))
        .map(({ student, name }) => {
          const results = officialResults(assessments, student.id);
          const average = averageScore(results);
          const gains = testGains(progress.filter(row => row.studentId === student.id));
          return { id: student.id, cells: [name, student.name, section.name, `${Math.min(student.completed, TOTAL_LESSONS)} of ${TOTAL_LESSONS}`, totalStars(results),
            percent(average), average === null ? "No grade yet" : average >= passMark ? "Passed" : "Failed",
            percent(gains?.pre), percent(gains?.post), gains?.gain ?? null] };
        })),
    },
  ];

  const show = (report: Report, cell: Cell, index: number, blank = "—") =>
    cell === null ? blank : report.columns[index] === "Gain" ? signed(Number(cell)) : String(cell);

  function download(report: Report, kind: "PDF" | "CSV") {
    const label = chosen?.name ?? "All classes";
    const now = new Date();
    const day = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}-${String(now.getDate()).padStart(2, "0")}`;
    const slug = label.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "") || "class";
    const filename = `safetyquest-${report.id}-${slug}-${day}`;
    const made = now.toLocaleString("en-PH", { month: "short", day: "numeric", year: "numeric", hour: "numeric", minute: "2-digit" });
    try {
      if (kind === "CSV") {
        csvDownload(`${filename}.csv`, [report.columns, ...report.rows.map(row => row.cells), ...(report.total ? [report.total] : [])].map(row => row.map(cell => cell ?? "")));
      } else {
        const print = (cells: Cell[]) => cells.map((cell, index) => show(report, cell, index, "-"));
        downloadReportPdf({ title: report.title, subtitle: `Teacher: ${scope.teacherName} · ${label} · ${made}`, columns: report.columns,
          rows: report.rows.map(row => print(row.cells)), total: report.total && print(report.total), filename });
      }
      log("Report downloaded", `${report.title} · ${label} · ${kind}`);
      say(`${report.title} downloaded.`);
    } catch (problem) {
      say((problem as Error).message);
    }
  }

  return <div className="tc-page">
    <PageHead icon="reports" title="Reports" actions={<label className="sa-select">
      <span>Class</span>
      <select value={chosen?.id ?? ""} onChange={event => setClassId(event.target.value)}>
        <option value="">All my classes</option>
        {scope.mySections.map(section => <option key={section.id} value={section.id}>{section.name} (Grade {section.grade})</option>)}
      </select>
      <Icon name="down" />
    </label>}>Grades and accomplishments of the students in your classes.</PageHead>

    {reports.map(report => <Panel key={report.id} title={report.title} icon={report.icon} note={report.note} wide
      action={report.rows.length > 0 && <div className="tc-head-actions">
        <button type="button" className="sa-ghost" onClick={() => download(report, "CSV")} aria-label={`Download ${report.title} as CSV`}><Icon name="download" />CSV</button>
        <button type="button" className="sa-primary" onClick={() => download(report, "PDF")} aria-label={`Download ${report.title} as PDF`}><Icon name="download" />PDF</button>
      </div>}>
      {report.rows.length === 0 ? <Empty text={report.empty} /> : <div className="tc-table-scroll"><table className="sa-table tc-table-report">
        <thead><tr>{report.columns.map(column => <th key={column}>{column}</th>)}</tr></thead>
        <tbody>{report.rows.map(row => <tr key={row.id}>{row.cells.map((cell, index) =>
          <td key={report.columns[index]} className={cell === null || cell === "No grade yet" ? "sa-dim" : cell === "Failed" ? "sa-below" : ""}>
            {index === 0 ? <strong>{show(report, cell, index)}</strong> : show(report, cell, index)}</td>)}</tr>)}</tbody>
        {report.total && <tfoot><tr>{report.total.map((cell, index) => <td key={report.columns[index]}><strong>{show(report, cell, index)}</strong></td>)}</tr></tfoot>}
      </table></div>}
    </Panel>)}
  </div>;
}
