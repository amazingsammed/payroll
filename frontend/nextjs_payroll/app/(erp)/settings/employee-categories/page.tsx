"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { DataTable, type DataTableColumn } from "@/components/ui/data-table";
import { api, apiData } from "@/lib/api";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Pencil, Plus, Trash2 } from "lucide-react";
import { useEffect, useState } from "react";

type EmployeeCategory = {
  id: number;
  code: string;
  name: string;
  description?: string | null;
  is_timesheet_based: boolean;
  is_active: boolean;
  sort_order: number;
};

type CategoryForm = {
  code: string;
  name: string;
  description: string;
  is_timesheet_based: boolean;
  is_active: boolean;
  sort_order: string;
};

const emptyForm: CategoryForm = {
  code: "",
  name: "",
  description: "",
  is_timesheet_based: false,
  is_active: true,
  sort_order: "10",
};

export default function EmployeeCategoriesPage() {
  const { can } = useAuth();
  const [rows, setRows] = useState<EmployeeCategory[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [modal, setModal] = useState<{ editing?: EmployeeCategory } | null>(null);
  const [form, setForm] = useState<CategoryForm>(emptyForm);
  const [saving, setSaving] = useState(false);
  const manage = can("payroll.configure");

  function load() {
    apiData<EmployeeCategory[]>("/employee-categories").then(setRows).catch((exception) => setError(exception.message));
  }

  useEffect(load, []);

  function open(category?: EmployeeCategory) {
    setForm(
      category
        ? {
            code: category.code,
            name: category.name,
            description: category.description ?? "",
            is_timesheet_based: category.is_timesheet_based,
            is_active: category.is_active,
            sort_order: String(category.sort_order ?? 0),
          }
        : emptyForm,
    );
    setModal({ editing: category });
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
        is_timesheet_based: form.is_timesheet_based,
        is_active: form.is_active,
        sort_order: Number(form.sort_order || 0),
      };
      await api(editing ? `/employee-categories/${editing.id}` : "/employee-categories", {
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

  async function remove(category: EmployeeCategory) {
    if (!window.confirm(`Delete employee category “${category.name}”?`)) return;
    try {
      await api(`/employee-categories/${category.id}`, { method: "DELETE" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  const columns: DataTableColumn<EmployeeCategory>[] = [
    { key: "code", header: "Code", cell: (category) => <span className="font-mono text-xs">{category.code}</span>, sortValue: (category) => category.code },
    {
      key: "name",
      header: "Category",
      sortValue: (category) => category.name,
      cell: (category) => (
        <div>
          <div className="font-medium text-slate-800">{category.name}</div>
          {category.description ? <div className="text-xs text-slate-500">{category.description}</div> : null}
        </div>
      ),
    },
    {
      key: "basis",
      header: "Basic salary basis",
      sortValue: (category) => (category.is_timesheet_based ? 1 : 0),
      cell: (category) => (
        <span className={category.is_timesheet_based ? "font-medium text-sky-700" : "text-slate-600"}>
          {category.is_timesheet_based ? "Approved timesheet hours" : "Fixed monthly salary"}
        </span>
      ),
    },
    { key: "order", header: "Order", cell: (category) => category.sort_order, sortValue: (category) => category.sort_order },
    { key: "active", header: "Status", cell: (category) => <StatusBadge status={category.is_active ? "active" : "draft"} /> },
  ];

  return (
    <div>
      <PageHeader
        eyebrow="Payroll configuration"
        title="Employee categories"
        description="Choose whether each category earns a fixed monthly basic salary or a basic salary calculated from approved timesheet hours."
        actions={manage ? <button className={buttonPrimary} onClick={() => open()}><Plus size={15} /> New category</button> : null}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <Panel title="Categories" subtitle="The payroll engine reads the selected category to decide the basic salary basis">
        <DataTable
          columns={columns}
          data={rows}
          getRowId={(category) => category.id}
          searchText={(category) => `${category.code} ${category.name} ${category.description ?? ""}`}
          searchPlaceholder="Search category…"
          emptyMessage="No employee categories configured."
          pageSize={15}
          actionsHeader="Actions"
          actions={(category) => manage ? (
            <div className="flex justify-end gap-1">
              <button className="rounded-md p-1.5 text-slate-500 hover:bg-slate-100" onClick={() => open(category)} title="Edit category"><Pencil size={14} /></button>
              <button className="rounded-md p-1.5 text-rose-500 hover:bg-rose-50" onClick={() => remove(category)} title="Delete category"><Trash2 size={14} /></button>
            </div>
          ) : null}
        />
      </Panel>

      <Modal open={modal !== null} onClose={() => setModal(null)} title={modal?.editing ? `Edit ${modal.editing.name}` : "New employee category"} footer={
        <>
          <button className={buttonSecondary} onClick={() => setModal(null)}>Cancel</button>
          <button className={buttonPrimary} form="employee-category-form" disabled={saving}>{saving ? "Saving…" : "Save category"}</button>
        </>
      }>
        <form id="employee-category-form" onSubmit={submit} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Code</label><input className={input} required disabled={Boolean(modal?.editing)} value={form.code} onChange={(event) => setForm({ ...form, code: event.target.value })} placeholder="casual" /></div>
            <div><label className={label}>Name</label><input className={input} required value={form.name} onChange={(event) => setForm({ ...form, name: event.target.value })} placeholder="Casual" /></div>
          </div>
          <div><label className={label}>Description</label><input className={input} value={form.description} onChange={(event) => setForm({ ...form, description: event.target.value })} /></div>
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Sort order</label><input className={input} type="number" min={0} value={form.sort_order} onChange={(event) => setForm({ ...form, sort_order: event.target.value })} /></div>
            <div className="flex items-end pb-2">
              <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={form.is_active} onChange={(event) => setForm({ ...form, is_active: event.target.checked })} /> Active</label>
            </div>
          </div>
          <label className="flex items-start gap-2 rounded-lg border border-slate-200 bg-slate-50 p-3 text-sm text-slate-700">
            <input className="mt-0.5" type="checkbox" checked={form.is_timesheet_based} onChange={(event) => setForm({ ...form, is_timesheet_based: event.target.checked })} />
            <span>
              <span className="font-semibold text-slate-900">Basic salary is based on approved timesheet hours</span>
              <span className="mt-0.5 block text-xs text-slate-500">When enabled, monthly basic salary is converted to an hourly rate and paid only for approved normal hours in the payroll period.</span>
            </span>
          </label>
        </form>
      </Modal>
    </div>
  );
}
