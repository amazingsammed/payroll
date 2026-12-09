"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Modal, PageHeader, Panel } from "@/components/ui";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import { api, apiData } from "@/lib/api";
import { date, money, titleCase } from "@/lib/format";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Pencil, Plus, Trash2 } from "lucide-react";
import { useEffect, useState } from "react";

type ComponentType = "earning-types" | "deduction-types" | "contribution-types";

type PayComponent = {
  id: number;
  code: string;
  name: string;
  description?: string | null;
  calculation_method: string;
  amount: string;
  percentage?: string | null;
  frequency: string;
  effective_from: string;
  effective_to?: string | null;
  is_active: boolean;
  is_taxable?: boolean;
  is_pensionable?: boolean;
  is_statutory?: boolean;
  is_infinite?: boolean;
  priority?: number;
  account_id?: number | null;
  account_code?: string | null;
};

type Account = { id: number; code: string; name: string; type: string };

type Form = {
  code: string;
  name: string;
  description: string;
  calculation_method: string;
  amount: string;
  percentage: string;
  frequency: string;
  effective_from: string;
  effective_to: string;
  is_active: boolean;
  is_taxable: boolean;
  is_pensionable: boolean;
  is_statutory: boolean;
  is_infinite: boolean;
  priority: string;
  account_id: string;
};

const methods = ["fixed", "percentage_basic", "percentage_gross", "manual"];
const frequencies = ["monthly", "weekly", "biweekly", "daily", "hourly", "one_time"];

function blankForm(type: ComponentType): Form {
  return {
    code: "",
    name: "",
    description: "",
    calculation_method: "fixed",
    amount: "",
    percentage: "",
    frequency: "monthly",
    effective_from: new Date().toISOString().slice(0, 10),
    effective_to: "",
    is_active: true,
    is_taxable: type !== "deduction-types",
    is_pensionable: false,
    is_statutory: false,
    is_infinite: false,
    priority: "50",
    account_id: "",
  };
}

export function PayComponentPage({
  type,
  eyebrow,
  title,
  description,
}: {
  type: ComponentType;
  eyebrow: string;
  title: string;
  description: string;
}) {
  const { can } = useAuth();
  const [items, setItems] = useState<PayComponent[]>([]);
  const [accounts, setAccounts] = useState<Account[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [modal, setModal] = useState<{ editing?: PayComponent } | null>(null);
  const [form, setForm] = useState<Form>(blankForm(type));
  const [saving, setSaving] = useState(false);
  const manage = can("payroll.configure");

  function load() {
    apiData<PayComponent[]>(`/${type}`).then(setItems).catch((exception) => setError(exception.message));
  }

  useEffect(() => {
    load();
    apiData<Account[]>("/accounts?postable=1").then(setAccounts).catch(() => undefined);
  }, [type]);

  function open(item?: PayComponent) {
    setForm(
      item
        ? {
            code: item.code,
            name: item.name,
            description: item.description ?? "",
            calculation_method: item.calculation_method,
            amount: String(item.amount ?? ""),
            percentage: item.percentage ? String(item.percentage) : "",
            frequency: item.frequency,
            effective_from: item.effective_from?.slice(0, 10) ?? "",
            effective_to: item.effective_to?.slice(0, 10) ?? "",
            is_active: item.is_active,
            is_taxable: item.is_taxable ?? false,
            is_pensionable: item.is_pensionable ?? false,
            is_statutory: item.is_statutory ?? false,
            is_infinite: item.is_infinite ?? false,
            priority: String(item.priority ?? 50),
            account_id: item.account_id ? String(item.account_id) : "",
          }
        : blankForm(type),
    );
    setModal({ editing: item });
  }

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    try {
      const editing = modal?.editing;
      const payload = {
        code: form.code,
        name: form.name,
        description: form.description || null,
        calculation_method: form.calculation_method,
        amount: form.amount ? Number(form.amount) : 0,
        percentage: form.percentage ? Number(form.percentage) : null,
        frequency: form.frequency,
        effective_from: form.is_infinite ? "2000-01-01" : form.effective_from,
        effective_to: form.is_infinite ? null : (form.effective_to || null),
        is_infinite: form.is_infinite,
        is_active: form.is_active,
        is_taxable: form.is_taxable,
        is_pensionable: form.is_pensionable,
        is_statutory: form.is_statutory,
        priority: form.priority ? Number(form.priority) : 50,
        account_id: form.account_id ? Number(form.account_id) : null,
      };
      await api(editing ? `/${type}/${editing.id}` : `/${type}`, {
        method: editing ? "PUT" : "POST",
        body: JSON.stringify(payload),
      });
      setModal(null);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function remove(item: PayComponent) {
    if (!window.confirm(`Delete “${item.name}”?`)) return;
    try {
      await api(`/${type}/${item.id}`, { method: "DELETE" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  function accountLabel(id?: number | null) {
    const account = accounts.find((item) => item.id === id);
    return account ? `${account.code} · ${account.name}` : "—";
  }

  return (
    <div>
      <PageHeader
        eyebrow={eyebrow}
        title={title}
        description={description}
        actions={manage ? <button className={buttonPrimary} onClick={() => open()}><Plus size={15} /> New item</button> : null}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <Panel title="Configured items" subtitle="Available when assigning items to employees">
        <Table>
          <TableHeader>
            <TableRow>
              <TableHead>Code</TableHead>
              <TableHead>Name</TableHead>
              <TableHead>Method</TableHead>
              <TableHead className="text-right">Value</TableHead>
              <TableHead>Effective</TableHead>
              <TableHead>Frequency</TableHead>
              <TableHead>Account code</TableHead>
              <TableHead>Active</TableHead>
              <TableHead className="text-right">Actions</TableHead>
            </TableRow>
          </TableHeader>
          <TableBody>
            {items.length === 0 ? (
              <TableRow><TableCell colSpan={9}>No items configured.</TableCell></TableRow>
            ) : items.map((item) => (
              <TableRow key={item.id}>
                <TableCell className="font-mono text-xs">{item.code}</TableCell>
                <TableCell>
                  <div className="font-medium text-slate-800">{item.name}</div>
                  {item.description ? <div className="text-xs text-slate-500">{item.description}</div> : null}
                </TableCell>
                <TableCell>{titleCase(item.calculation_method.replaceAll("_", " "))}</TableCell>
                <TableCell className="text-right tabular-nums">{item.percentage ? `${Number(item.percentage)}%` : money(item.amount)}</TableCell>
                <TableCell>{item.is_infinite ? "Infinite" : <>{date(item.effective_from)}{item.effective_to ? <div className="text-xs text-slate-400">to {date(item.effective_to)}</div> : null}</>}</TableCell>
                <TableCell>{titleCase(item.frequency)}</TableCell>
                <TableCell>{item.account_code ?? accountLabel(item.account_id)}</TableCell>
                <TableCell>{item.is_active ? "Yes" : "No"}</TableCell>
                <TableCell className="text-right">
                  {manage ? (
                    <div className="flex justify-end gap-1">
                      <button className="rounded-md p-1.5 text-slate-500 hover:bg-slate-100" onClick={() => open(item)} title="Edit item"><Pencil size={14} /></button>
                      <button className="rounded-md p-1.5 text-rose-500 hover:bg-rose-50" onClick={() => remove(item)} title="Delete item"><Trash2 size={14} /></button>
                    </div>
                  ) : null}
                </TableCell>
              </TableRow>
            ))}
          </TableBody>
        </Table>
      </Panel>

      <Modal open={modal !== null} onClose={() => setModal(null)} title={modal?.editing ? "Edit item" : "New item"} wide footer={
        <>
          <button className={buttonSecondary} onClick={() => setModal(null)}>Cancel</button>
          <button className={buttonPrimary} form="pay-component-form" disabled={saving}>{saving ? "Saving…" : "Save item"}</button>
        </>
      }>
        <form id="pay-component-form" onSubmit={submit} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Code</label><input className={input} required value={form.code} onChange={(event) => setForm({ ...form, code: event.target.value })} /></div>
            <div><label className={label}>Name</label><input className={input} required value={form.name} onChange={(event) => setForm({ ...form, name: event.target.value })} /></div>
            <div>
              <label className={label}>Calculation method</label>
              <select className={input} value={form.calculation_method} onChange={(event) => setForm({ ...form, calculation_method: event.target.value })}>
                {methods.map((method) => <option key={method} value={method}>{titleCase(method.replaceAll("_", " "))}</option>)}
              </select>
            </div>
            <div><label className={label}>Fixed amount</label><input className={input} type="number" step="0.01" min={0} value={form.amount} onChange={(event) => setForm({ ...form, amount: event.target.value })} /></div>
            <div><label className={label}>Percentage</label><input className={input} type="number" step="0.01" min={0} max={100} value={form.percentage} onChange={(event) => setForm({ ...form, percentage: event.target.value })} /></div>
            <div>
              <label className={label}>Frequency</label>
              <select className={input} value={form.frequency} onChange={(event) => setForm({ ...form, frequency: event.target.value })}>
                {frequencies.map((frequency) => <option key={frequency} value={frequency}>{titleCase(frequency)}</option>)}
              </select>
            </div>
            {!form.is_infinite ? (
              <>
                <div><label className={label}>Effective from</label><input className={input} type="date" required={!form.is_infinite} value={form.effective_from} onChange={(event) => setForm({ ...form, effective_from: event.target.value })} /></div>
                <div><label className={label}>Effective to</label><input className={input} type="date" value={form.effective_to} onChange={(event) => setForm({ ...form, effective_to: event.target.value })} /></div>
              </>
            ) : null}
            <div><label className={label}>Priority</label><input className={input} type="number" min={1} max={999} value={form.priority} onChange={(event) => setForm({ ...form, priority: event.target.value })} /></div>
          </div>
          <div>
            <label className={label}>Account code</label>
            <select className={input} value={form.account_id} onChange={(event) => setForm({ ...form, account_id: event.target.value })}>
              <option value="">Use default</option>
              {accounts.map((account) => <option key={account.id} value={account.id}>{account.code} · {account.name}</option>)}
            </select>
            <p className="mt-1 text-xs text-slate-500">One account is used for the component: earnings post to the debit side; deductions and contributions post to the credit side.</p>
          </div>
          <div><label className={label}>Description</label><input className={input} value={form.description} onChange={(event) => setForm({ ...form, description: event.target.value })} /></div>
          <div className="flex flex-wrap gap-6">
            <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={form.is_active} onChange={(event) => setForm({ ...form, is_active: event.target.checked })} /> Active</label>
            <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={form.is_infinite} onChange={(event) => setForm({ ...form, is_infinite: event.target.checked })} /> Infinite (no effective dates)</label>
            <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={form.is_taxable} onChange={(event) => setForm({ ...form, is_taxable: event.target.checked })} /> Taxable</label>
            <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={form.is_pensionable} onChange={(event) => setForm({ ...form, is_pensionable: event.target.checked })} /> Pensionable</label>
            <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={form.is_statutory} onChange={(event) => setForm({ ...form, is_statutory: event.target.checked })} /> Statutory</label>
          </div>
        </form>
      </Modal>
    </div>
  );
}
