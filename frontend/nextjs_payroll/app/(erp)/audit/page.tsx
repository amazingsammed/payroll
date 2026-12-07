"use client";

import { ErrorBanner, Loading, Modal, PageHeader, Pagination, Panel, StatusBadge } from "@/components/ui";
import { apiData, apiPage, queryString } from "@/lib/api";
import { dateTime, titleCase } from "@/lib/format";
import { input, label, table, td, th } from "@/lib/ui";
import { Search } from "lucide-react";
import { useEffect, useState } from "react";

type AuditLog = {
  id: number;
  module: string;
  action: string;
  auditable_type?: string;
  auditable_id?: number;
  old_values?: Record<string, unknown>;
  new_values?: Record<string, unknown>;
  ip_address?: string;
  source?: string;
  created_at: string;
  user?: { name: string; email: string };
  employee?: { employee_number: string; first_name: string; last_name: string };
};

export default function AuditPage() {
  const [rows, setRows] = useState<AuditLog[]>([]);
  const [modules, setModules] = useState<string[]>([]);
  const [module, setModule] = useState("");
  const [search, setSearch] = useState("");
  const [page, setPage] = useState(1);
  const [pagination, setPagination] = useState({ lastPage: 1, total: 0 });
  const [selected, setSelected] = useState<AuditLog | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    apiData<string[]>("/audit-modules").then(setModules).catch(() => undefined);
  }, []);

  useEffect(() => {
    apiPage<AuditLog>(`/audit-logs${queryString({ module, search, page })}`)
      .then((data) => {
        setRows(data.data);
        setPagination({ lastPage: data.lastPage, total: data.total });
      })
      .catch((exception) => setError(exception.message))
      .finally(() => setLoading(false));
  }, [module, search, page]);

  return (
    <div>
      <PageHeader eyebrow="Governance" title="Audit trail" description="Salary changes, payroll posting, statutory configuration, imports, exports and security events — with before/after values." />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <Panel
        title="Audit events"
        subtitle={`${pagination.total} recorded events`}
        actions={
          <div className="flex flex-wrap gap-2">
            <select className="rounded-lg border border-slate-300 px-3 py-2 text-sm" value={module} onChange={(event) => { setModule(event.target.value); setPage(1); }}>
              <option value="">All modules</option>
              {modules.map((item) => <option key={item} value={item}>{titleCase(item)}</option>)}
            </select>
            <div className="relative">
              <Search size={15} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" />
              <input className={`${input} pl-9`} placeholder="Search action or module" value={search} onChange={(event) => { setSearch(event.target.value); setPage(1); }} />
            </div>
          </div>
        }
      >
        {loading ? <div className="p-5"><Loading label="Loading audit events" /></div> : (
          <div className="overflow-x-auto">
            <table className={table}>
              <thead><tr><th className={th}>When</th><th className={th}>Module</th><th className={th}>Action</th><th className={th}>Actor</th><th className={th}>Record</th><th className={th}>Source</th></tr></thead>
              <tbody>
                {rows.length === 0 ? <tr><td className={td} colSpan={6}>No audit events for this filter.</td></tr> : rows.map((row) => (
                  <tr key={row.id} className="cursor-pointer hover:bg-slate-50" onClick={() => setSelected(row)}>
                    <td className={td}>{dateTime(row.created_at)}</td>
                    <td className={td}>{titleCase(row.module)}</td>
                    <td className={td}><StatusBadge status={row.action} /></td>
                    <td className={td}>{row.user?.name ?? "System"}<div className="text-xs text-slate-500">{row.user?.email}</div></td>
                    <td className={td}><span className="text-xs text-slate-500">{row.auditable_type?.split("\\").pop() ?? "—"}{row.auditable_id ? ` #${row.auditable_id}` : ""}</span></td>
                    <td className={td}>{row.source ?? "—"}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>

      <Modal open={selected !== null} onClose={() => setSelected(null)} title="Audit event detail" description={selected ? `${titleCase(selected.module)} · ${selected.action} · ${dateTime(selected.created_at)}` : undefined} wide>
        {selected ? (
          <div className="space-y-4">
            <div className="grid gap-3 text-sm sm:grid-cols-3">
              <Info label="Actor" value={`${selected.user?.name ?? "System"} ${selected.user?.email ? `(${selected.user.email})` : ""}`} />
              <Info label="IP address" value={selected.ip_address ?? "—"} />
              <Info label="Source" value={selected.source ?? "—"} />
            </div>
            <div className="grid gap-4 md:grid-cols-2">
              <div><p className={label}>Previous values</p><pre className="max-h-72 overflow-auto rounded-lg bg-slate-950 p-4 text-[11px] leading-5 text-slate-200">{JSON.stringify(selected.old_values ?? {}, null, 2)}</pre></div>
              <div><p className={label}>New values</p><pre className="max-h-72 overflow-auto rounded-lg bg-slate-950 p-4 text-[11px] leading-5 text-slate-200">{JSON.stringify(selected.new_values ?? {}, null, 2)}</pre></div>
            </div>
          </div>
        ) : null}
      </Modal>
    </div>
  );
}

function Info({ label: fieldLabel, value }: { label: string; value: string }) {
  return <div className="rounded-lg border border-slate-100 bg-slate-50 p-3"><p className="text-[10px] font-semibold uppercase tracking-wide text-slate-400">{fieldLabel}</p><p className="mt-1 text-slate-800">{value}</p></div>;
}
