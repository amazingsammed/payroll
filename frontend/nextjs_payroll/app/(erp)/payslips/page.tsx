"use client";

import { PageHeader, Pagination, Panel, StatusBadge } from "@/components/ui";
import { DataTable, type DataTableColumn } from "@/components/ui/data-table";
import { api, downloadUrl } from "@/lib/api";
import { date, money } from "@/lib/format";
import type { Paginated } from "@/lib/types";
import { buttonSecondary } from "@/lib/ui";
import { Download, FileText } from "lucide-react";
import { useEffect, useState } from "react";

type Payslip = {
  id: number;
  payslip_number: string;
  period_code: string;
  employee?: { employee_number: string; full_name: string };
  gross_pay: string;
  total_deductions: string;
  net_pay: string;
  published_at?: string;
};

export default function PayslipsPage() {
  const [rows, setRows] = useState<Payslip[]>([]);
  const [page, setPage] = useState(1);
  const [pagination, setPagination] = useState({ lastPage: 1, total: 0 });
  const [period, setPeriod] = useState("");
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const query = new URLSearchParams({ page: String(page) });
    if (period) query.set("period_code", period);
    api<Paginated<Payslip>>(`/payslips?${query.toString()}`)
      .then((response) => {
        setRows(response.data);
        setPagination({ lastPage: response.last_page, total: response.total });
      })
      .finally(() => setLoading(false));
  }, [page, period]);

  const columns: DataTableColumn<Payslip>[] = [
    { key: "payslip", header: "Payslip", sortValue: (payslip) => payslip.payslip_number, cell: (payslip) => <div className="flex items-center gap-2 font-medium text-slate-800"><FileText size={14} className="text-slate-400" />{payslip.payslip_number}</div> },
    { key: "employee", header: "Employee", cell: (payslip) => <>{payslip.employee?.full_name}<div className="text-xs text-slate-500">{payslip.employee?.employee_number}</div></>, sortValue: (payslip) => payslip.employee?.full_name ?? "" },
    { key: "period", header: "Period", cell: (payslip) => payslip.period_code },
    { key: "gross", header: "Gross", headerClassName: "text-right", className: "text-right tabular-nums", cell: (payslip) => money(payslip.gross_pay), sortValue: (payslip) => Number(payslip.gross_pay) },
    { key: "deductions", header: "Deductions", headerClassName: "text-right", className: "text-right tabular-nums", cell: (payslip) => money(payslip.total_deductions) },
    { key: "net", header: "Net", headerClassName: "text-right", className: "text-right font-semibold tabular-nums", cell: (payslip) => money(payslip.net_pay), sortValue: (payslip) => Number(payslip.net_pay) },
    { key: "published", header: "Published", cell: (payslip) => payslip.published_at ? date(payslip.published_at) : <StatusBadge status="pending" /> },
  ];

  return (
    <div>
      <PageHeader eyebrow="Employee self service" title="Payslips" description="Published payslips only. Download a secure PDF with employer, statutory and year-to-date detail." />

      <Panel
        title="Payslip register"
        subtitle={`${pagination.total} published payslips`}
        actions={
          <select className="rounded-lg border border-slate-300 px-3 py-2 text-sm" value={period} onChange={(event) => { setPeriod(event.target.value); setPage(1); }}>
            <option value="">All periods</option>
            {["2026-12", "2026-11", "2026-10"].map((code) => <option key={code} value={code}>{code}</option>)}
          </select>
        }
      >
        <DataTable
          columns={columns}
          data={rows}
          getRowId={(payslip) => payslip.id}
          searchText={(payslip) => `${payslip.payslip_number} ${payslip.employee?.full_name ?? ""} ${payslip.employee?.employee_number ?? ""} ${payslip.period_code}`}
          searchPlaceholder="Search payslip or employee…"
          emptyMessage={loading ? "Loading payslips…" : "No published payslips yet. Approve or publish a payroll run first."}
          showPagination={false}
          actionsHeader=""
          actions={(payslip) => <a href={downloadUrl(`/payslips/${payslip.id}/pdf`)} target="_blank" rel="noreferrer" className={buttonSecondary}><Download size={14} /> PDF</a>}
        />
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>
    </div>
  );
}
