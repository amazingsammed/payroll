"use client";

import { ErrorBanner, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { api, apiData } from "@/lib/api";
import { titleCase } from "@/lib/format";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Plus, SlidersHorizontal } from "lucide-react";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type Value = { id: number; code: string; name: string; is_active: boolean };
type Dimension = { id: number; slot_number: number; code: string; name: string; dimension_type: string; is_active: boolean; is_required: boolean; values: Value[] };
type Mapping = { id: number; component_type: string; component_id?: number; employee_category?: string; priority: number; is_active: boolean; debit_account?: { code: string; name: string }; credit_account?: { code: string; name: string } };
type Account = { id: number; code: string; name: string; type: string; is_group: boolean };

export default function AnalysisPage() {
  const [dimensions, setDimensions] = useState<Dimension[]>([]);
  const [mappings, setMappings] = useState<Mapping[]>([]);
  const [accounts, setAccounts] = useState<Account[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [valueOpen, setValueOpen] = useState<Dimension | null>(null);
  const [mappingOpen, setMappingOpen] = useState(false);
  const [saving, setSaving] = useState(false);

  function load() {
    apiData<Dimension[]>("/analysis-dimensions").then(setDimensions).catch((exception) => setError(exception.message));
    apiData<Mapping[]>("/account-mappings").then(setMappings).catch(() => undefined);
    apiData<Account[]>("/accounts?postable=1").then(setAccounts).catch(() => undefined);
  }

  useEffect(load, []);

  async function addValue(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    if (!valueOpen) return;
    setSaving(true);
    const data = new FormData(event.currentTarget);
    try {
      await api(`/analysis-dimensions/${valueOpen.id}/values`, {
        method: "POST",
        body: JSON.stringify({ code: data.get("code"), name: data.get("name") }),
      });
      setValueOpen(null);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function addMapping(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setSaving(true);
    const data = new FormData(event.currentTarget);
    try {
      await api("/account-mappings", {
        method: "POST",
        body: JSON.stringify({
          component_type: data.get("component_type"),
          debit_account_id: data.get("debit_account_id") || null,
          credit_account_id: data.get("credit_account_id") || null,
          priority: Number(data.get("priority") ?? 100),
        }),
      });
      setMappingOpen(false);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  return (
    <div>
      <PageHeader
        eyebrow="Analytic accounting"
        title="Ten analytical dimensions"
        description="Every journal line can carry up to ten independent assignments. Dimensions are configurable per organization and drive multidimensional reporting."
        actions={
          <button className={buttonPrimary} onClick={() => setMappingOpen(true)}><SlidersHorizontal size={15} /> Account mapping</button>
        }
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="grid gap-4 md:grid-cols-2 xl:grid-cols-3">
        {dimensions.map((dimension) => (
          <div key={dimension.id} className="rounded-xl border border-slate-200 bg-white">
            <div className="flex items-start justify-between gap-3 border-b border-slate-100 px-4 py-3">
              <div>
                <p className="text-[10px] font-semibold uppercase tracking-[0.14em] text-slate-400">Analysis {String(dimension.slot_number).padStart(2, "0")}</p>
                <h3 className="text-sm font-semibold text-slate-900">{dimension.name}</h3>
                <p className="text-xs text-slate-500">{titleCase(dimension.dimension_type)} · code {dimension.code}</p>
              </div>
              <div className="flex flex-col items-end gap-1">
                <StatusBadge status={dimension.is_active ? "active" : "draft"} />
                {dimension.is_required ? <span className="text-[10px] font-semibold text-amber-600">Required</span> : null}
              </div>
            </div>
            <div className="max-h-40 space-y-1 overflow-y-auto px-4 py-3">
              {dimension.values.length === 0 ? <p className="text-xs text-slate-400">Values are created automatically from employee master data.</p> : dimension.values.slice(0, 12).map((value) => (
                <div key={value.id} className="flex items-center justify-between text-xs"><span className="truncate text-slate-600">{value.name}</span><span className="ml-2 font-mono text-[10px] text-slate-400">{value.code}</span></div>
              ))}
              {dimension.values.length > 12 ? <p className="text-[10px] text-slate-400">+{dimension.values.length - 12} more values</p> : null}
            </div>
            <div className="border-t border-slate-100 px-4 py-2">
              <button className="inline-flex items-center gap-1 text-xs font-semibold text-emerald-700 hover:text-emerald-800" onClick={() => setValueOpen(dimension)}><Plus size={13} /> Add value</button>
            </div>
          </div>
        ))}
      </div>

      <Panel className="mt-5" title="Payroll account mappings" subtitle="Component-specific overrides resolve before default chart-of-accounts fallbacks">
        <div className="overflow-x-auto">
          <Table>
            <TableHeader><TableRow><TableHead>Component</TableHead><TableHead>Employee category</TableHead><TableHead>Debit account</TableHead><TableHead>Credit account</TableHead><TableHead>Priority</TableHead><TableHead>Active</TableHead></TableRow></TableHeader>
            <TableBody>
              {mappings.length === 0 ? <TableRow><TableCell colSpan={6}>No explicit mappings. Payroll uses configured component accounts and default control accounts.</TableCell></TableRow> : mappings.map((mapping) => (
                <TableRow key={mapping.id}>
                  <TableCell>{titleCase(mapping.component_type)}</TableCell>
                  <TableCell>{mapping.employee_category ?? "All"}</TableCell>
                  <TableCell>{mapping.debit_account ? `${mapping.debit_account.code} · ${mapping.debit_account.name}` : "—"}</TableCell>
                  <TableCell>{mapping.credit_account ? `${mapping.credit_account.code} · ${mapping.credit_account.name}` : "—"}</TableCell>
                  <TableCell>{mapping.priority}</TableCell>
                  <TableCell>{mapping.is_active ? "Yes" : "No"}</TableCell>
                </TableRow>
              ))}
            </TableBody>
          </Table>
        </div>
      </Panel>

      <Modal open={valueOpen !== null} onClose={() => setValueOpen(null)} title={`Add value — ${valueOpen?.name ?? ""}`} footer={
        <>
          <button className={buttonSecondary} onClick={() => setValueOpen(null)}>Cancel</button>
          <button className={buttonPrimary} form="value-form" disabled={saving}>{saving ? "Saving…" : "Add value"}</button>
        </>
      }>
        <form id="value-form" onSubmit={addValue} className="space-y-4">
          <div><label className={label}>Code</label><input name="code" className={input} required placeholder="e.g. PRJ-003" /></div>
          <div><label className={label}>Name</label><input name="name" className={input} required placeholder="e.g. Tema Harbour Project" /></div>
        </form>
      </Modal>

      <Modal open={mappingOpen} onClose={() => setMappingOpen(false)} title="Create account mapping" description="Maps a payroll component to expense and liability accounts." footer={
        <>
          <button className={buttonSecondary} onClick={() => setMappingOpen(false)}>Cancel</button>
          <button className={buttonPrimary} form="mapping-form" disabled={saving}>{saving ? "Saving…" : "Create mapping"}</button>
        </>
      }>
        <form id="mapping-form" onSubmit={addMapping} className="space-y-4">
          <div><label className={label}>Component type</label><select name="component_type" className={input}>{["earning", "deduction", "employer_pension", "paye", "net_pay", "loan"].map((type) => <option key={type} value={type}>{titleCase(type)}</option>)}</select></div>
          <div><label className={label}>Debit account</label><select name="debit_account_id" className={input}><option value="">Default</option>{accounts.map((account) => <option key={account.id} value={account.id}>{account.code} · {account.name}</option>)}</select></div>
          <div><label className={label}>Credit account</label><select name="credit_account_id" className={input}><option value="">Default</option>{accounts.map((account) => <option key={account.id} value={account.id}>{account.code} · {account.name}</option>)}</select></div>
          <div><label className={label}>Priority</label><input name="priority" className={input} type="number" defaultValue={100} min={1} /></div>
        </form>
      </Modal>
    </div>
  );
}
