"use client";

import { ErrorBanner, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import { api, apiData } from "@/lib/api";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Pencil, Plus, Trash2 } from "lucide-react";
import { useEffect, useState } from "react";

type CodeOption = {
  id: number;
  code: string;
  name: string;
  sort_order: number;
  is_active: boolean;
  metadata?: Record<string, unknown> | null;
};

type DimensionGroup = {
  id: number;
  code: string;
  name: string;
  description?: string | null;
  is_active: boolean;
  dimensions: CodeOption[];
};

type DimensionForm = { code: string; name: string; description: string; is_active: boolean };
type CodeForm = { code: string; name: string; sort_order: string; is_active: boolean };

const emptyDimension: DimensionForm = { code: "", name: "", description: "", is_active: true };
const emptyCode: CodeForm = { code: "", name: "", sort_order: "0", is_active: true };

export default function AnalysisCodesPage() {
  const [dimensions, setDimensions] = useState<DimensionGroup[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [dimensionModal, setDimensionModal] = useState<{ editing?: DimensionGroup } | null>(null);
  const [codeModal, setCodeModal] = useState<{ dimension: DimensionGroup; editing?: CodeOption } | null>(null);
  const [dimensionForm, setDimensionForm] = useState<DimensionForm>(emptyDimension);
  const [codeForm, setCodeForm] = useState<CodeForm>(emptyCode);
  const [saving, setSaving] = useState(false);

  function load() {
    apiData<DimensionGroup[]>("/analysis-codes").then(setDimensions).catch((exception) => setError(exception.message));
  }

  useEffect(load, []);

  function openDimension(dimension?: DimensionGroup) {
    setDimensionForm(
      dimension
        ? { code: dimension.code, name: dimension.name, description: dimension.description ?? "", is_active: dimension.is_active }
        : emptyDimension,
    );
    setDimensionModal({ editing: dimension });
  }

  function openCode(dimension: DimensionGroup, code?: CodeOption) {
    setCodeForm(
      code
        ? { code: code.code, name: code.name, sort_order: String(code.sort_order), is_active: code.is_active }
        : emptyCode,
    );
    setCodeModal({ dimension, editing: code });
  }

  async function saveDimension(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    try {
      const editing = dimensionModal?.editing;
      await api(editing ? `/analysis-codes/${editing.id}` : "/analysis-codes", {
        method: editing ? "PUT" : "POST",
        body: JSON.stringify(dimensionForm),
      });
      setDimensionModal(null);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function saveCode(event: React.FormEvent) {
    event.preventDefault();
    if (!codeModal) return;
    setSaving(true);
    setError(null);
    try {
      const editing = codeModal.editing;
      const payload = { ...codeForm, sort_order: Number(codeForm.sort_order || 0) };
      await api(editing ? `/analysis-code-dimensions/${editing.id}` : `/analysis-codes/${codeModal.dimension.id}/dimensions`, {
        method: editing ? "PUT" : "POST",
        body: JSON.stringify(payload),
      });
      setCodeModal(null);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function removeDimension(dimension: DimensionGroup) {
    if (!window.confirm(`Delete analysis dimension “${dimension.name}” and all of its codes?`)) return;
    try {
      await api(`/analysis-codes/${dimension.id}`, { method: "DELETE" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  async function removeCode(code: CodeOption) {
    if (!window.confirm(`Delete analysis code “${code.name}”?`)) return;
    try {
      await api(`/analysis-code-dimensions/${code.id}`, { method: "DELETE" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  return (
    <div>
      <PageHeader
        eyebrow="Configuration"
        title="Analysis dimensions and codes"
        description="Each analysis dimension is the header; its analysis codes are the selectable lines used by employee and payroll dropdowns."
        actions={<button className={buttonPrimary} onClick={() => openDimension()}><Plus size={15} /> New analysis dimension</button>}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="space-y-5">
        {dimensions.map((dimension) => (
          <Panel
            key={dimension.id}
            title={dimension.name}
            subtitle={dimension.description ?? `Analysis dimension · ${dimension.code}`}
            actions={
              <div className="flex items-center gap-2">
                <StatusBadge status={dimension.is_active ? "active" : "draft"} />
                <button className={buttonSecondary} onClick={() => openCode(dimension)}><Plus size={14} /> Analysis code</button>
                <button className="rounded-lg p-2 text-slate-500 hover:bg-slate-100" onClick={() => openDimension(dimension)} title="Edit dimension"><Pencil size={15} /></button>
                <button className="rounded-lg p-2 text-rose-500 hover:bg-rose-50" onClick={() => removeDimension(dimension)} title="Delete dimension"><Trash2 size={15} /></button>
              </div>
            }
          >
            <Table>
              <TableHeader>
                <TableRow>
                  <TableHead>Code</TableHead>
                  <TableHead>Name</TableHead>
                  <TableHead>Order</TableHead>
                  <TableHead>Active</TableHead>
                  <TableHead className="text-right">Actions</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {dimension.dimensions.length === 0 ? (
                  <TableRow><TableCell colSpan={5}>No analysis codes yet. Add the first code.</TableCell></TableRow>
                ) : dimension.dimensions.map((code) => (
                  <TableRow key={code.id}>
                    <TableCell className="font-mono text-xs">{code.code}</TableCell>
                    <TableCell>{code.name}</TableCell>
                    <TableCell>{code.sort_order}</TableCell>
                    <TableCell>{code.is_active ? "Yes" : "No"}</TableCell>
                    <TableCell className="text-right">
                      <div className="flex justify-end gap-1">
                        <button className="rounded-md p-1.5 text-slate-500 hover:bg-slate-100" onClick={() => openCode(dimension, code)} title="Edit code"><Pencil size={14} /></button>
                        <button className="rounded-md p-1.5 text-rose-500 hover:bg-rose-50" onClick={() => removeCode(code)} title="Delete code"><Trash2 size={14} /></button>
                      </div>
                    </TableCell>
                  </TableRow>
                ))}
              </TableBody>
            </Table>
          </Panel>
        ))}
      </div>

      <Modal open={dimensionModal !== null} onClose={() => setDimensionModal(null)} title={dimensionModal?.editing ? "Edit analysis dimension" : "New analysis dimension"} footer={
        <>
          <button className={buttonSecondary} onClick={() => setDimensionModal(null)}>Cancel</button>
          <button className={buttonPrimary} form="analysis-dimension-form" disabled={saving}>{saving ? "Saving…" : "Save"}</button>
        </>
      }>
        <form id="analysis-dimension-form" onSubmit={saveDimension} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Code</label><input className={input} required value={dimensionForm.code} onChange={(event) => setDimensionForm({ ...dimensionForm, code: event.target.value })} placeholder="employee_type" /></div>
            <div><label className={label}>Name</label><input className={input} required value={dimensionForm.name} onChange={(event) => setDimensionForm({ ...dimensionForm, name: event.target.value })} placeholder="Employee Type" /></div>
          </div>
          <div><label className={label}>Description</label><input className={input} value={dimensionForm.description} onChange={(event) => setDimensionForm({ ...dimensionForm, description: event.target.value })} /></div>
          <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={dimensionForm.is_active} onChange={(event) => setDimensionForm({ ...dimensionForm, is_active: event.target.checked })} /> Active</label>
        </form>
      </Modal>

      <Modal open={codeModal !== null} onClose={() => setCodeModal(null)} title={codeModal?.editing ? `Edit analysis code — ${codeModal.dimension.name}` : `New analysis code — ${codeModal?.dimension.name ?? ""}`} footer={
        <>
          <button className={buttonSecondary} onClick={() => setCodeModal(null)}>Cancel</button>
          <button className={buttonPrimary} form="analysis-code-form" disabled={saving}>{saving ? "Saving…" : "Save"}</button>
        </>
      }>
        <form id="analysis-code-form" onSubmit={saveCode} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Code</label><input className={input} required value={codeForm.code} onChange={(event) => setCodeForm({ ...codeForm, code: event.target.value })} placeholder="permanent" /></div>
            <div><label className={label}>Name</label><input className={input} required value={codeForm.name} onChange={(event) => setCodeForm({ ...codeForm, name: event.target.value })} placeholder="Permanent" /></div>
          </div>
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Sort order</label><input className={input} type="number" min={0} value={codeForm.sort_order} onChange={(event) => setCodeForm({ ...codeForm, sort_order: event.target.value })} /></div>
            <label className="flex items-end gap-2 pb-3 text-sm text-slate-700"><input type="checkbox" checked={codeForm.is_active} onChange={(event) => setCodeForm({ ...codeForm, is_active: event.target.checked })} /> Active</label>
          </div>
        </form>
      </Modal>
    </div>
  );
}
