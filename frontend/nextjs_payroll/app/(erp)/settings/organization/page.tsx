"use client";

import { ErrorBanner, Loading, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { api, apiData } from "@/lib/api";
import { titleCase } from "@/lib/format";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Plus } from "lucide-react";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type Meta = {
  organization: { id: number; name: string; code: string; base_currency: string; country_code: string; timezone: string; status: string };
  legal_entities: { id: number; name: string; code: string; tin?: string; currency: string; status: string }[];
  branches: { id: number; name: string; code: string; city?: string; region?: string; is_head_office: boolean }[];
  departments: { id: number; name: string; code: string; branch_id?: number }[];
  cost_centres: { id: number; name: string; code: string }[];
  payroll_groups: { id: number; name: string; code: string; frequency: string; currency: string; status: string }[];
};

export default function OrganizationPage() {
  const [meta, setMeta] = useState<Meta | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [modal, setModal] = useState<"branch" | "department" | null>(null);
  const [saving, setSaving] = useState(false);

  function load() {
    apiData<Meta>("/organization/meta").then(setMeta).catch((exception) => setError(exception.message));
  }

  useEffect(load, []);

  async function createBranch(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setSaving(true);
    const data = new FormData(event.currentTarget);
    try {
      await api("/organization/branches", { method: "POST", body: JSON.stringify({ name: data.get("name"), code: data.get("code"), city: data.get("city"), region: data.get("region") }) });
      setModal(null);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function createDepartment(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setSaving(true);
    const data = new FormData(event.currentTarget);
    try {
      await api("/organization/departments", {
        method: "POST",
        body: JSON.stringify({ name: data.get("name"), code: data.get("code"), branch_id: data.get("branch_id") || null }),
      });
      setModal(null);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  if (!meta) return error ? <ErrorBanner message={error} /> : <Loading label="Loading organization" />;

  return (
    <div>
      <PageHeader
        eyebrow="System administration"
        title="Organization management"
        description="Legal entities, branches, departments, cost centres and payroll groups define the statutory and analytic structure of the tenant."
        actions={
          <div className="flex gap-2">
            <button className={buttonSecondary} onClick={() => setModal("department")}><Plus size={15} /> Department</button>
            <button className={buttonPrimary} onClick={() => setModal("branch")}><Plus size={15} /> Branch</button>
          </div>
        }
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <Panel title={meta.organization.name} subtitle={`${meta.organization.code} · ${meta.organization.country_code} · ${meta.organization.base_currency} · ${meta.organization.timezone}`}>
        <div className="grid gap-4 p-5 sm:grid-cols-2 lg:grid-cols-4">
          {[
            ["Legal entities", meta.legal_entities.length],
            ["Branches", meta.branches.length],
            ["Departments", meta.departments.length],
            ["Payroll groups", meta.payroll_groups.length],
          ].map(([label, value]) => (
            <div key={label} className="rounded-lg border border-slate-100 bg-slate-50/60 p-4">
              <p className="text-[11px] font-semibold uppercase tracking-wide text-slate-500">{label}</p>
              <p className="mt-1 text-2xl font-semibold text-slate-900">{value}</p>
            </div>
          ))}
        </div>
      </Panel>

      <div className="mt-5 grid gap-5 lg:grid-cols-2">
        <Panel title="Legal entities">
          <div className="divide-y divide-slate-100">
            {meta.legal_entities.map((entity) => (
              <div key={entity.id} className="flex items-center justify-between gap-3 px-5 py-3.5">
                <div><p className="text-sm font-semibold text-slate-800">{entity.name}</p><p className="text-xs text-slate-500">{entity.code} · TIN {entity.tin ?? "—"}</p></div>
                <div className="text-right"><StatusBadge status={entity.status} /><p className="mt-1 text-[10px] text-slate-400">{entity.currency}</p></div>
              </div>
            ))}
          </div>
        </Panel>

        <Panel title="Branches">
          <div className="overflow-x-auto">
            <Table>
              <TableHeader><TableRow><TableHead>Branch</TableHead><TableHead>Code</TableHead><TableHead>Location</TableHead><TableHead>Head office</TableHead></TableRow></TableHeader>
              <TableBody>{meta.branches.map((branch) => <TableRow key={branch.id}><TableCell>{branch.name}</TableCell><TableCell>{branch.code}</TableCell><TableCell>{[branch.city, branch.region].filter(Boolean).join(", ") || "—"}</TableCell><TableCell>{branch.is_head_office ? "Yes" : "No"}</TableCell></TableRow>)}</TableBody>
            </Table>
          </div>
        </Panel>

        <Panel title="Departments">
          <div className="overflow-x-auto">
            <Table>
              <TableHeader><TableRow><TableHead>Department</TableHead><TableHead>Code</TableHead><TableHead>Branch</TableHead></TableRow></TableHeader>
              <TableBody>{meta.departments.map((department) => <TableRow key={department.id}><TableCell>{department.name}</TableCell><TableCell>{department.code}</TableCell><TableCell>{meta.branches.find((branch) => branch.id === department.branch_id)?.name ?? "—"}</TableCell></TableRow>)}</TableBody>
            </Table>
          </div>
        </Panel>

        <Panel title="Payroll groups">
          <div className="overflow-x-auto">
            <Table>
              <TableHeader><TableRow><TableHead>Group</TableHead><TableHead>Code</TableHead><TableHead>Frequency</TableHead><TableHead>Status</TableHead></TableRow></TableHeader>
              <TableBody>{meta.payroll_groups.map((group) => <TableRow key={group.id}><TableCell>{group.name}</TableCell><TableCell>{group.code}</TableCell><TableCell>{titleCase(group.frequency)}</TableCell><TableCell><StatusBadge status={group.status} /></TableCell></TableRow>)}</TableBody>
            </Table>
          </div>
        </Panel>
      </div>

      <Modal open={modal !== null} onClose={() => setModal(null)} title={modal === "branch" ? "Create branch" : "Create department"} footer={
        <>
          <button className={buttonSecondary} onClick={() => setModal(null)}>Cancel</button>
          <button className={buttonPrimary} form={modal === "branch" ? "branch-form" : "department-form"} disabled={saving}>{saving ? "Saving…" : "Create"}</button>
        </>
      }>
        {modal === "branch" ? (
          <form id="branch-form" onSubmit={createBranch} className="space-y-4">
            <div><label className={label}>Name</label><input name="name" className={input} required /></div>
            <div><label className={label}>Code</label><input name="code" className={input} required /></div>
            <div className="grid grid-cols-2 gap-4"><div><label className={label}>City</label><input name="city" className={input} /></div><div><label className={label}>Region</label><input name="region" className={input} /></div></div>
          </form>
        ) : (
          <form id="department-form" onSubmit={createDepartment} className="space-y-4">
            <div><label className={label}>Name</label><input name="name" className={input} required /></div>
            <div><label className={label}>Code</label><input name="code" className={input} required /></div>
            <div><label className={label}>Branch</label><select name="branch_id" className={input}><option value="">Unassigned</option>{meta.branches.map((branch) => <option key={branch.id} value={branch.id}>{branch.name}</option>)}</select></div>
          </form>
        )}
      </Modal>
    </div>
  );
}
