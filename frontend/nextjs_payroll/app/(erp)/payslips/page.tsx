"use client";

import { PageHeader, Pagination, Panel, StatusBadge } from "@/components/ui";
import { api, downloadUrl } from "@/lib/api";
import { date, money } from "@/lib/format";
import type { Paginated } from "@/lib/types";
import { buttonSecondary } from "@/lib/ui";
import { Download, FileText } from "lucide-react";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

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
          <Table>
            <TableHeader><TableRow><TableHead>Payslip</TableHead><TableHead>Employee</TableHead><TableHead>Period</TableHead><TableHead className="text-right">Gross</TableHead><TableHead className="text-right">Deductions</TableHead><TableHead className="text-right">Net</TableHead><TableHead>Published</TableHead><TableHead /></TableRow></TableHeader>
            <TableBody>
              {loading ? <TableRow><TableCell colSpan={8}>Loading payslips…</TableCell></TableRow> : rows.length === 0 ? <TableRow><TableCell colSpan={8}>No published payslips yet. Approve or publish a payroll run first.</TableCell></TableRow> : rows.map((payslip) => (
                <TableRow key={payslip.id} className="hover:bg-slate-50">
                  <TableCell><div className="flex items-center gap-2 font-medium text-slate-800"><FileText size={14} className="text-slate-400" />{payslip.payslip_number}</div></TableCell>
                  <TableCell>{payslip.employee?.full_name}<div className="text-xs text-slate-500">{payslip.employee?.employee_number}</div></TableCell>
                  <TableCell>{payslip.period_code}</TableCell>
                  <TableCell className="text-right tabular-nums">{money(payslip.gross_pay)}</TableCell>
                  <TableCell className="text-right tabular-nums">{money(payslip.total_deductions)}</TableCell>
                  <TableCell className="text-right font-semibold tabular-nums">{money(payslip.net_pay)}</TableCell>
                  <TableCell>{payslip.published_at ? date(payslip.published_at) : <StatusBadge status="pending" />}</TableCell>
                  <TableCell className="text-right">
                    <a href={downloadUrl(`/payslips/${payslip.id}/pdf`)} target="_blank" rel="noreferrer" className={buttonSecondary}><Download size={14} /> PDF</a>
                  </TableCell>
                </TableRow>
              ))}
            </TableBody>
          </Table>
        </div>
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>
    </div>
  );
}
