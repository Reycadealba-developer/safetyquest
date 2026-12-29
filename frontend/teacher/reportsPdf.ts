import { jsPDF } from "jspdf";
import autoTable from "jspdf-autotable";

/** Downloads one report table as a landscape A4 PDF. A `total` row prints in bold at the end. */
export function downloadReportPdf(options: { title: string; subtitle: string; columns: string[]; rows: string[][]; total?: string[]; filename: string }) {
  const { title, subtitle, columns, rows, total, filename } = options;
  const doc = new jsPDF({ unit: "pt", format: "a4", orientation: "landscape" });
  const width = doc.internal.pageSize.getWidth();
  const height = doc.internal.pageSize.getHeight();
  const margin = 40;

  doc.setFont("helvetica", "bold").setFontSize(18).setTextColor(58, 28, 31);
  doc.text(`SafetyQuest ${title.toLowerCase()}`, margin, margin + 8);
  doc.setFont("helvetica", "normal").setFontSize(10).setTextColor(122, 101, 98);
  doc.text(subtitle, margin, margin + 26, { maxWidth: width - margin * 2 });

  autoTable(doc, {
    startY: margin + 48,
    margin: { left: margin, right: margin, bottom: 40 },
    head: [columns],
    body: rows,
    foot: total ? [total] : undefined,
    showFoot: "lastPage",
    theme: "grid",
    styles: { font: "helvetica", fontSize: 9, textColor: [58, 28, 31], lineColor: [232, 221, 214], lineWidth: 0.5, cellPadding: 5 },
    headStyles: { fillColor: [228, 93, 60], textColor: [255, 255, 255], fontStyle: "bold", fontSize: 8.5 },
    footStyles: { fillColor: [250, 247, 242], textColor: [58, 28, 31], fontStyle: "bold" },
    alternateRowStyles: { fillColor: [250, 247, 242] },
  });

  const pages = doc.getNumberOfPages();
  for (let page = 1; page <= pages; page++) {
    doc.setPage(page).setFont("helvetica", "normal").setFontSize(8).setTextColor(122, 101, 98);
    doc.text(`SafetyQuest · page ${page} of ${pages}`, width / 2, height - 20, { align: "center" });
  }
  doc.save(`${filename}.pdf`);
}
