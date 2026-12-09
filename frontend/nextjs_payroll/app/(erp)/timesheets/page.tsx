"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Modal, PageHeader, Pagination, Panel, StatusBadge } from "@/components/ui";
import { DataTable, type DataTableColumn } from "@/components/ui/data-table";
import { api, apiData, downloadUrl } from "@/lib/api";
import { date, number, titleCase } from "@/lib/format";
import type { Paginated } from "@/lib/types";
import { buttonDanger, buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Clock3, Download, Plus, Trash2, Upload } from "lucide-react";
import { useEffect, useRef, useState } from "react";

type TimesheetLine = {
  id: number;
  work_date: string;
  day_type: string;
  entry_time?: string | null;
  exit_time?: string | null;
  break_minutes?: number;
  normal_hours: string;
  overtime_hours: string;
  activity?: string;
};

type Timesheet = {
  id: number;
  employee?: { full_name: string; employee_number: string };
  week_start: string;
  week_end: string;
  status: string;
  total_normal_hours: string;
  total_overtime_hours: string;
  lines?: TimesheetLine[];
};

type EmployeeOption = { id: number; full_name: string; employee_number: string };
type ManualLine = { date: string; type: string; entry_time: string; exit_time: string; break_minutes: string; normal_hours: string; overtime_hours: string; activity: string };
type ImportResult = { imported: number; rows: number; failed: number; errors: string[] };

const blankLine = (): ManualLine => ({
  date: new Date().toISOString().slice(0, 10),
  type: "worked",
  entry_time: "08:00",
  exit_time: "17:00",
  break_minutes: "60",
  normal_hours: "",
  overtime_hours: "",
  activity: "",
});

export default function TimesheetsPage() {
  const { can } = useAuth();
  const canManage = can("attendance.manage") || can("timesheet.approve");
  const fileInput = useRef<HTMLInputElement>(null);
  const [rows, setRows] = useState<Timesheet[]>([]);
  const [status, setStatus] = useState("");
  const [page, setPage] = useState(1);
  const [pagination, setPagination] = useState({ lastPage: 1, total: 0 });
  const [error, setError] = useState<string | null>(null);
  const [selected, setSelected] = useState<Timesheet | null>(null);
  const [employees, setEmployees] = useState<EmployeeOption[]>([]);
  const [manualOpen, setManualOpen] = useState(false);
  const [manualEmployee, setManualEmployee] = useState("");
  const [manualRemarks, setManualRemarks] = useState("");
  const [manualLines, setManualLines] = useState<ManualLine[]>([blankLine()]);
  const [saving, setSaving] = useState(false);
  const [importing, setImporting] = useState(false);
  const [importResult, setImportResult] = useState<ImportResult | null>(null);

  function load() {
    api<Paginated<Timesheet>>(`/timesheets?page=${page}${status ? `&status=${status}` : ""}`)
      .then((response) => {
        setRows(response.data);
        setPagination({ lastPage: response.last_page, total: response.total });
      })
      .catch((exception) => setError(exception.message));
  }

  useEffect(load, [page, status]);

  useEffect(() => {
    if (canManage) {
      api<Paginated<EmployeeOption>>("/employees?per_page=200")
        .then((response) => setEmployees(response.data))
        .catch(() => undefined);
    }
  }, [canManage]);

  function updateLine(index: number, patch: Partial<ManualLine>) {
    setManualLines((current) => current.map((line, lineIndex) => (lineIndex === index ? { ...line, ...patch } : line)));
  }

  async function createManual(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    try {
      const payload: Record<string, unknown> = {
        remarks: manualRemarks || null,
        lines: manualLines.map((line) => ({
          date: line.date,
          type: line.type,
          entry_time: line.type === "worked" ? line.entry_time || null : null,
          exit_time: line.type === "worked" ? line.exit_time || null : null,
          break_minutes: line.type === "worked" ? Number(line.break_minutes || 0) : 0,
          normal_hours: line.type === "worked" && line.normal_hours !== "" ? Number(line.normal_hours) : null,
          overtime_hours: line.type === "worked" && line.overtime_hours !== "" ? Number(line.overtime_hours) : null,
          activity: line.activity || null,
        })),
      };
      if (manualEmployee) payload.employee_id = Number(manualEmployee);

      await api("/timesheets", { method: "POST", body: JSON.stringify(payload) });
      setManualOpen(false);
      setManualLines([blankLine()]);
      setManualRemarks("");
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function handleImport(file: File) {
    setImporting(true);
    setError(null);
    setImportResult(null);
    try {
      const formData = new FormData();
      formData.append("file", file);
      const result = await apiData<ImportResult>("/timesheets/import", { method: "POST", body: formData });
      setImportResult(result);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setImporting(false);
      if (fileInput.current) fileInput.current.value = "";
    }
  }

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

  async function submit(id: number) {
    try {
      await api(`/timesheets/${id}/submit`, { method: "POST" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  const timesheetColumns: DataTableColumn<Timesheet>[] = [
    {
      key: "employee",
      header: "Employee",
      sortValue: (sheet) => sheet.employee?.full_name ?? "",
      cell: (sheet) => (
        <div>
          <div className="flex items-center gap-2 font-medium text-slate-800"><Clock3 size={14} className="text-slate-400" />{sheet.employee?.full_name}</div>
          <div className="text-xs text-slate-500">{sheet.employee?.employee_number}</div>
        </div>
      ),
    },
    { key: "week", header: "Week", sortValue: (sheet) => sheet.week_start, cell: (sheet) => `${date(sheet.week_start)} – ${date(sheet.week_end)}` },
    { key: "normal", header: "Normal hours", headerClassName: "text-right", className: "text-right tabular-nums", sortValue: (sheet) => Number(sheet.total_normal_hours), cell: (sheet) => number(sheet.total_normal_hours, 1) },
    { key: "overtime", header: "Overtime", headerClassName: "text-right", className: "text-right tabular-nums", sortValue: (sheet) => Number(sheet.total_overtime_hours), cell: (sheet) => number(sheet.total_overtime_hours, 1) },
    { key: "status", header: "Status", cell: (sheet) => <StatusBadge status={sheet.status} /> },
  ];

  return (
    <div>
      <PageHeader
        eyebrow="Workforce data"
        title="Timesheets"
        description="Capture daily attendance manually or import the Excel template. Rows follow the Dart timesheet model: date, entry time, exit time, break, and worked/paid/unpaid type."
        actions={
          <div className="flex flex-wrap items-center gap-2">
            <select className="rounded-lg border border-slate-300 px-3 py-2 text-sm" value={status} onChange={(event) => { setStatus(event.target.value); setPage(1); }}>
              <option value="">All statuses</option>
              {["draft", "submitted", "approved", "rejected"].map((item) => <option key={item} value={item}>{item}</option>)}
            </select>
            <a className={buttonSecondary} href={downloadUrl("/timesheets/template")}>
              <Download size={15} /> Template
            </a>
            <input ref={fileInput} type="file" accept=".xlsx,.xls,.csv" className="hidden" onChange={(event) => { const file = event.target.files?.[0]; if (file) handleImport(file); }} />
            <button className={buttonSecondary} disabled={importing} onClick={() => fileInput.current?.click()}>
              <Upload size={15} /> {importing ? "Importing…" : "Import Excel"}
            </button>
            <button className={buttonPrimary} onClick={() => setManualOpen(true)}>
              <Plus size={15} /> Manual entry
            </button>
          </div>
        }
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      {importResult ? (
        <div className="mb-4 rounded-xl border border-slate-200 bg-white p-4 text-sm">
          <p className="font-semibold text-slate-800">
            Import finished: {importResult.imported} timesheet(s), {importResult.rows} valid row(s), {importResult.failed} failed.
          </p>
          {importResult.errors.length > 0 ? (
            <ul className="mt-2 list-disc space-y-1 pl-5 text-xs text-rose-600">
              {importResult.errors.slice(0, 20).map((message) => <li key={message}>{message}</li>)}
            </ul>
          ) : null}
        </div>
      ) : null}

      <Panel title="Timesheet submissions" subtitle={`${pagination.total} records`}>
        <DataTable
          columns={timesheetColumns}
          data={rows}
          getRowId={(sheet) => sheet.id}
          searchText={(sheet) => `${sheet.employee?.full_name ?? ""} ${sheet.employee?.employee_number ?? ""} ${sheet.status}`}
          searchPlaceholder="Search employee or status…"
          emptyMessage="No timesheets found."
          showPagination={false}
          onRowClick={(sheet) => setSelected(sheet)}
          actionsHeader=""
          actions={(sheet) => (
            <div className="flex justify-end gap-2">
              {["draft", "rejected"].includes(sheet.status) ? (
                <button className={buttonSecondary} onClick={() => submit(sheet.id)}>Submit</button>
              ) : null}
              {can("timesheet.approve") && ["submitted", "review"].includes(sheet.status) ? (
                <>
                  <button className={buttonSecondary} onClick={() => approve(sheet.id)}>Approve</button>
                  <button className={buttonDanger} onClick={() => reject(sheet.id)}>Reject</button>
                </>
              ) : <span className="text-xs text-slate-400">{sheet.lines?.length ?? 0} lines</span>}
            </div>
          )}
        />
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>

      <Modal open={selected !== null} onClose={() => setSelected(null)} title={selected ? `Timesheet — ${selected.employee?.full_name ?? ""}` : "Timesheet"} description={selected ? `${date(selected.week_start)} – ${date(selected.week_end)}` : undefined} wide>
        {selected?.lines?.length ? (
          <div className="grid gap-2 text-xs sm:grid-cols-2 lg:grid-cols-3">
            {selected.lines.map((line) => (
              <div key={line.id} className="rounded-lg border border-slate-200 bg-white p-3">
                <p className="font-medium text-slate-700">{date(line.work_date)} · {titleCase((line.day_type ?? "worked").replaceAll("_", " "))}</p>
                <p className="text-slate-500">{line.normal_hours}h normal · {line.overtime_hours}h overtime</p>
                {line.entry_time ? <p className="text-slate-400">{line.entry_time} – {line.exit_time} · break {line.break_minutes ?? 0}m</p> : null}
                <p className="text-slate-400">{line.activity ?? "General"}</p>
              </div>
            ))}
          </div>
        ) : <p className="text-sm text-slate-500">No lines recorded.</p>}
      </Modal>

      <Modal open={manualOpen} onClose={() => setManualOpen(false)} title="Manual timesheet entry" description="Use entry and exit times, or enter normal and overtime hours directly." wide footer={
        <>
          <button className={buttonSecondary} onClick={() => setManualOpen(false)}>Cancel</button>
          <button className={buttonPrimary} form="manual-timesheet-form" disabled={saving}>{saving ? "Saving…" : "Create timesheet"}</button>
        </>
      }>
        <form id="manual-timesheet-form" onSubmit={createManual} className="space-y-4">
          {canManage ? (
            <div>
              <label className={label}>Employee</label>
              <select className={input} required value={manualEmployee} onChange={(event) => setManualEmployee(event.target.value)}>
                <option value="">Select employee…</option>
                {employees.map((employee) => <option key={employee.id} value={employee.id}>{employee.employee_number} · {employee.full_name}</option>)}
              </select>
            </div>
          ) : <p className="text-xs text-slate-500">This timesheet will be created for your linked employee record.</p>}

          <div>
            <div className="mb-2 flex items-center justify-between">
              <label className={label}>Days</label>
              <button type="button" className={buttonSecondary} onClick={() => setManualLines((current) => [...current, blankLine()])}><Plus size={14} /> Add day</button>
            </div>
            <div className="space-y-2">
              {manualLines.map((line, index) => {
                const isWorked = line.type === "worked";
                return (
                  <div key={index} className="grid gap-2 rounded-lg border border-slate-200 p-3 md:grid-cols-8">
                    <div><label className={label}>Date</label><input className={input} type="date" required value={line.date} onChange={(event) => updateLine(index, { date: event.target.value })} /></div>
                    <div>
                      <label className={label}>Type</label>
                      <select className={input} value={line.type} onChange={(event) => updateLine(index, { type: event.target.value })}>
                        <option value="worked">Worked</option>
                        <option value="paid_leave">Paid leave</option>
                        <option value="unpaid_leave">Unpaid leave</option>
                      </select>
                    </div>
                    <div><label className={label}>Entry</label><input className={input} type="time" disabled={!isWorked} value={line.entry_time} onChange={(event) => updateLine(index, { entry_time: event.target.value })} /></div>
                    <div><label className={label}>Exit</label><input className={input} type="time" disabled={!isWorked} value={line.exit_time} onChange={(event) => updateLine(index, { exit_time: event.target.value })} /></div>
                    <div><label className={label}>Break</label><input className={input} type="number" min={0} disabled={!isWorked} value={line.break_minutes} onChange={(event) => updateLine(index, { break_minutes: event.target.value })} /></div>
                    <div><label className={label}>Normal h</label><input className={input} type="number" step="0.01" min={0} max={24} disabled={!isWorked} value={line.normal_hours} onChange={(event) => updateLine(index, { normal_hours: event.target.value })} /></div>
                    <div><label className={label}>Overtime h</label><input className={input} type="number" step="0.01" min={0} max={24} disabled={!isWorked} value={line.overtime_hours} onChange={(event) => updateLine(index, { overtime_hours: event.target.value })} /></div>
                    <div className="flex items-end gap-2">
                      <div className="flex-1"><label className={label}>Activity</label><input className={input} value={line.activity} onChange={(event) => updateLine(index, { activity: event.target.value })} /></div>
                      <button type="button" className="mb-0.5 rounded-lg p-2 text-rose-500 hover:bg-rose-50" disabled={manualLines.length === 1} onClick={() => setManualLines((current) => current.filter((_, lineIndex) => lineIndex !== index))}><Trash2 size={15} /></button>
                    </div>
                  </div>
                );
              })}
            </div>
          </div>

          <div><label className={label}>Remarks</label><input className={input} value={manualRemarks} onChange={(event) => setManualRemarks(event.target.value)} /></div>
          <p className="text-xs text-slate-500">Leave the hour fields blank to calculate them from entry/exit time. Hours above 8 per day become overtime.</p>
        </form>
      </Modal>
    </div>
  );
}
