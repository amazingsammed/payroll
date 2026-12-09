"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Loading, Modal, PageHeader, Panel, StatCard } from "@/components/ui";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import { api, apiData } from "@/lib/api";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { BookOpen, Pencil, Plus, Trash2 } from "lucide-react";
import { useEffect, useState } from "react";

type Account = {
  id: number;
  code: string;
  name: string;
  type: "asset" | "liability" | "equity" | "income" | "expense";
  parent_id?: number | null;
  parent?: { id: number; code: string; name: string } | null;
  normal_balance: "debit" | "credit";
  currency: string;
  is_group: boolean;
  is_active: boolean;
  description?: string | null;
};

type AccountForm = {
  code: string;
  name: string;
  type: Account["type"];
  parent_id: string;
  normal_balance: Account["normal_balance"];
  currency: string;
  is_group: boolean;
  is_active: boolean;
  description: string;
};

const emptyForm: AccountForm = {
  code: "",
  name: "",
  type: "asset",
  parent_id: "",
  normal_balance: "debit",
  currency: "GHS",
  is_group: false,
  is_active: true,
  description: "",
};

const accountTypes: Account["type"][] = ["asset", "liability", "equity", "income", "expense"];

export default function ChartOfAccountsPage() {
  const { can } = useAuth();
  const [accounts, setAccounts] = useState<Account[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [modal, setModal] = useState<{ editing?: Account } | null>(null);
  const [form, setForm] = useState<AccountForm>(emptyForm);
  const [saving, setSaving] = useState(false);

  const canManage = can("accounting.journal.post");

  function load() {
    apiData<Account[]>("/accounts")
      .then(setAccounts)
      .catch((exception) => setError(exception.message))
      .finally(() => setLoading(false));
  }

  useEffect(() => {
    load();
  }, []);

  function open(account?: Account) {
    setForm(
      account
        ? {
            code: account.code,
            name: account.name,
            type: account.type,
            parent_id: account.parent_id ? String(account.parent_id) : "",
            normal_balance: account.normal_balance,
            currency: account.currency,
            is_group: account.is_group,
            is_active: account.is_active,
            description: account.description ?? "",
          }
        : emptyForm,
    );
    setModal({ editing: account });
  }

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    try {
      const editing = modal?.editing;
      const payload: Record<string, unknown> = {
        name: form.name,
        type: form.type,
        parent_id: form.parent_id ? Number(form.parent_id) : null,
        normal_balance: form.normal_balance,
        is_group: form.is_group,
        is_active: form.is_active,
        description: form.description || null,
      };
      if (!editing) {
        payload.code = form.code;
        payload.currency = form.currency;
      }
      await api(editing ? `/accounts/${editing.id}` : "/accounts", {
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

  async function remove(account: Account) {
    if (!window.confirm(`Delete account “${account.code} · ${account.name}”?`)) return;
    try {
      await api(`/accounts/${account.id}`, { method: "DELETE" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  return (
    <div>
      <PageHeader
        eyebrow="Financial accounting"
        title="Chart of accounts"
        description="The posting accounts used by payroll component mappings, journals and financial statements."
        actions={canManage ? <button className={buttonPrimary} onClick={() => open()}><Plus size={15} /> New account</button> : null}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="mb-5 grid gap-4 sm:grid-cols-3">
        <StatCard label="Accounts" value={accounts.length} hint="All chart records" icon={<BookOpen size={16} />} />
        <StatCard label="Postable" value={accounts.filter((account) => !account.is_group).length} hint="Journal lines can post here" tone="positive" />
        <StatCard label="Groups" value={accounts.filter((account) => account.is_group).length} hint="Grouping headers only" />
      </div>

      <Panel title="Account register" subtitle="Group accounts roll up to postable accounts">
        {loading ? (
          <div className="p-5"><Loading label="Loading chart of accounts" /></div>
        ) : (
          <Table>
            <TableHeader>
              <TableRow>
                <TableHead>Code</TableHead>
                <TableHead>Account</TableHead>
                <TableHead>Type</TableHead>
                <TableHead>Normal balance</TableHead>
                <TableHead>Posting</TableHead>
                <TableHead>Parent</TableHead>
                <TableHead>Active</TableHead>
                <TableHead className="text-right">Actions</TableHead>
              </TableRow>
            </TableHeader>
            <TableBody>
              {accounts.length === 0 ? (
                <TableRow><TableCell colSpan={8}>No accounts configured.</TableCell></TableRow>
              ) : accounts.map((account) => (
                <TableRow key={account.id} className={account.is_group ? "bg-slate-50/70" : undefined}>
                  <TableCell className="font-mono text-xs">{account.code}</TableCell>
                  <TableCell>
                    <div className="font-medium text-slate-800">{account.name}</div>
                    {account.description ? <div className="text-xs text-slate-500">{account.description}</div> : null}
                  </TableCell>
                  <TableCell className="capitalize">{account.type}</TableCell>
                  <TableCell className="capitalize">{account.normal_balance}</TableCell>
                  <TableCell>{account.is_group ? "Group" : "Postable"}</TableCell>
                  <TableCell>{account.parent ? `${account.parent.code} · ${account.parent.name}` : "—"}</TableCell>
                  <TableCell>{account.is_active ? "Yes" : "No"}</TableCell>
                  <TableCell className="text-right">
                    {canManage ? (
                      <div className="flex justify-end gap-1">
                        <button className="rounded-md p-1.5 text-slate-500 hover:bg-slate-100" onClick={() => open(account)} title="Edit account"><Pencil size={14} /></button>
                        <button className="rounded-md p-1.5 text-rose-500 hover:bg-rose-50" onClick={() => remove(account)} title="Delete account"><Trash2 size={14} /></button>
                      </div>
                    ) : null}
                  </TableCell>
                </TableRow>
              ))}
            </TableBody>
          </Table>
        )}
      </Panel>

      <Modal open={modal !== null} onClose={() => setModal(null)} title={modal?.editing ? `Edit account — ${modal.editing.code}` : "New account"} footer={
        <>
          <button className={buttonSecondary} onClick={() => setModal(null)}>Cancel</button>
          <button className={buttonPrimary} form="account-form" disabled={saving}>{saving ? "Saving…" : "Save account"}</button>
        </>
      }>
        <form id="account-form" onSubmit={submit} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Code</label><input className={input} required disabled={Boolean(modal?.editing)} value={form.code} onChange={(event) => setForm({ ...form, code: event.target.value })} placeholder="1110" /></div>
            <div><label className={label}>Name</label><input className={input} required value={form.name} onChange={(event) => setForm({ ...form, name: event.target.value })} placeholder="Bank" /></div>
            <div>
              <label className={label}>Type</label>
              <select className={input} value={form.type} onChange={(event) => setForm({ ...form, type: event.target.value as Account["type"] })}>
                {accountTypes.map((type) => <option key={type} value={type}>{type}</option>)}
              </select>
            </div>
            <div>
              <label className={label}>Normal balance</label>
              <select className={input} value={form.normal_balance} onChange={(event) => setForm({ ...form, normal_balance: event.target.value as Account["normal_balance"] })}>
                <option value="debit">Debit</option>
                <option value="credit">Credit</option>
              </select>
            </div>
            <div>
              <label className={label}>Parent account</label>
              <select className={input} value={form.parent_id} onChange={(event) => setForm({ ...form, parent_id: event.target.value })}>
                <option value="">None</option>
                {accounts.filter((account) => account.id !== modal?.editing?.id).map((account) => (
                  <option key={account.id} value={account.id}>{account.code} · {account.name}</option>
                ))}
              </select>
            </div>
            <div><label className={label}>Currency</label><input className={input} disabled={Boolean(modal?.editing)} value={form.currency} onChange={(event) => setForm({ ...form, currency: event.target.value.toUpperCase() })} /></div>
          </div>
          <div><label className={label}>Description</label><input className={input} value={form.description} onChange={(event) => setForm({ ...form, description: event.target.value })} /></div>
          <div className="flex flex-wrap gap-6">
            <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={form.is_group} onChange={(event) => setForm({ ...form, is_group: event.target.checked })} /> Group account</label>
            <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={form.is_active} onChange={(event) => setForm({ ...form, is_active: event.target.checked })} /> Active</label>
          </div>
        </form>
      </Modal>
    </div>
  );
}
