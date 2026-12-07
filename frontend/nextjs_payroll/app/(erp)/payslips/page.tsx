"use client";

import { PageHeader, Pagination, Panel, StatusBadge } from "@/components/ui";
import { api, downloadUrl } from "@/lib/api";
import { date, money } from "@/lib/format";
import type { Paginated } from "@/lib/types";
import { buttonSecondary, table, td, th } from "@/lib/ui";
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
        <div className="overflow-x-auto">
          <table className={table}>
            <thead><tr><th className={th}>Payslip</th><th className={th}>Employee</th><th className={th}>Period</th><th className={`${th} text-right`}>Gross</th><th className={`${th} text-right`}>Deductions</th><th className={`${th} text-right`}>Net</th><th className={th}>Published</th><th className={th} /></tr></thead>
            <tbody>
              {loading ? <tr><td className={td} colSpan={8}>Loading payslips…</td></tr> : rows.length === 0 ? <tr><td className={td} colSpan={8}>No published payslips yet. Approve or publish a payroll run first.</td></tr> : rows.map((payslip) => (
                <tr key={payslip.id} className="hover:bg-slate-50">
                  <td className={td}><div className="flex items-center gap-2 font-medium text-slate-800"><FileText size={14} className="text-slate-400" />{payslip.payslip_number}</div></td>
                  <td className={td}>{payslip.employee?.full_name}<div className="text-xs text-slate-500">{payslip.employee?.employee_number}</div></td>
                  <td className={td}>{payslip.period_code}</td>
                  <td className={`${td} text-right tabular-nums`}>{money(payslip.gross_pay)}</td>
                  <td className={`${td} text-right tabular-nums`}>{money(payslip.total_deductions)}</td>
                  <td className={`${td} text-right font-semibold tabular-nums`}>{money(payslip.net_pay)}</td>
                  <td className={td}>{payslip.published_at ? date(payslip.published_at) : <StatusBadge status="pending" />}</td>
                  <td className={`${td} text-right`}>
                    <a href={downloadUrl(`/payslips/${payslip.id}/pdf`)} target="_blank" rel="noreferrer" className={buttonSecondary}><Download size={14} /> PDF</a>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>
    </div>
  );
}
