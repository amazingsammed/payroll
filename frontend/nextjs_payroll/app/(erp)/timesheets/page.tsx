"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, PageHeader, Pagination, Panel, StatusBadge } from "@/components/ui";
import { api } from "@/lib/api";
import { date, number } from "@/lib/format";
import type { Paginated } from "@/lib/types";
import { buttonDanger, buttonSecondary } from "@/lib/ui";
import { Clock3 } from "lucide-react";
import { useEffect, useState, Fragment } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type Timesheet = {
  id: number;
  employee?: { full_name: string; employee_number: string };
  week_start: string;
  week_end: string;
  status: string;
  total_normal_hours: string;
  total_overtime_hours: string;
  lines?: { id: number; work_date: string; normal_hours: string; overtime_hours: string; activity?: string }[];
};

export default function TimesheetsPage() {
  const { can } = useAuth();
  const [rows, setRows] = useState<Timesheet[]>([]);
  const [status, setStatus] = useState("");
  const [page, setPage] = useState(1);
  const [pagination, setPagination] = useState({ lastPage: 1, total: 0 });
  const [error, setError] = useState<string | null>(null);
  const [expanded, setExpanded] = useState<number | null>(null);

  function load() {
    api<Paginated<Timesheet>>(`/timesheets?page=${page}${status ? `&status=${status}` : ""}`)
      .then((response) => {
        setRows(response.data);
        setPagination({ lastPage: response.last_page, total: response.total });
      })
      .catch((exception) => setError(exception.message));
  }

  useEffect(load, [page, status]);

  async function approve(id: number) {
    try {
      await api(`/timesheets/${id}/approve`, { method: "POST" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  async function reject(id: number) {
    const comments = window.prompt("Reason for rejecting this timesheet:");
    if (!comments) return;
    try {
      await api(`/timesheets/${id}/reject`, { method: "POST", body: JSON.stringify({ comments }) });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  return (
    <div>
      <PageHeader
        eyebrow="Workforce data"
        title="Timesheets"
        description="Only approved timesheets feed overtime and hourly payroll calculations. Duplicate weeks are rejected at submission."
        actions={
          <select className="rounded-lg border border-slate-300 px-3 py-2 text-sm" value={status} onChange={(event) => { setStatus(event.target.value); setPage(1); }}>
            <option value="">All statuses</option>
            {["draft", "submitted", "approved", "rejected"].map((item) => <option key={item} value={item}>{item}</option>)}
          </select>
        }
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <Panel title="Timesheet submissions" subtitle={`${pagination.total} records`}>
        <div className="overflow-x-auto">
          <Table>
            <TableHeader><TableRow><TableHead>Employee</TableHead><TableHead>Week</TableHead><TableHead className="text-right">Normal hours</TableHead><TableHead className="text-right">Overtime</TableHead><TableHead>Status</TableHead><TableHead /></TableRow></TableHeader>
            <TableBody>
              {rows.length === 0 ? <TableRow><TableCell colSpan={6}>No timesheets found.</TableCell></TableRow> : rows.map((sheet) => (
                <Fragment key={sheet.id}>
                  <TableRow className="cursor-pointer hover:bg-slate-50" onClick={() => setExpanded(expanded === sheet.id ? null : sheet.id)}>
                    <TableCell><div className="flex items-center gap-2 font-medium text-slate-800"><Clock3 size={14} className="text-slate-400" />{sheet.employee?.full_name}</div><div className="text-xs text-slate-500">{sheet.employee?.employee_number}</div></TableCell>
                    <TableCell>{date(sheet.week_start)} – {date(sheet.week_end)}</TableCell>
                    <TableCell className="text-right tabular-nums">{number(sheet.total_normal_hours, 1)}</TableCell>
                    <TableCell className="text-right tabular-nums">{number(sheet.total_overtime_hours, 1)}</TableCell>
                    <TableCell><StatusBadge status={sheet.status} /></TableCell>
                    <TableCell className="text-right">
                      {can("timesheet.approve") && ["submitted", "review"].includes(sheet.status) ? (
                        <div className="flex justify-end gap-2">
                          <button className={buttonSecondary} onClick={(event) => { event.stopPropagation(); approve(sheet.id); }}>Approve</button>
                          <button className={buttonDanger} onClick={(event) => { event.stopPropagation(); reject(sheet.id); }}>Reject</button>
                        </div>
                      ) : <span className="text-xs text-slate-400">{sheet.lines?.length ?? 0} lines</span>}
                    </TableCell>
                  </TableRow>
                  {expanded === sheet.id && sheet.lines ? (
                    <TableRow><TableCell colSpan={6} className="bg-slate-50 px-6 py-3">
                      <div className="grid gap-2 text-xs sm:grid-cols-4">{sheet.lines.map((line) => <div key={line.id} className="rounded-lg border border-slate-200 bg-white p-2"><p className="font-medium text-slate-700">{date(line.work_date)}</p><p className="text-slate-500">{line.normal_hours}h normal · {line.overtime_hours}h overtime</p><p className="text-slate-400">{line.activity ?? "General"}</p></div>)}</div>
                    </TableCell></TableRow>
                  ) : null}
                </Fragment>
              ))}
            </TableBody>
          </Table>
        </div>
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>
    </div>
  );
}
