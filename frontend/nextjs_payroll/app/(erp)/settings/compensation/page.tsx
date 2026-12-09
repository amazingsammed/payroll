"use client";

import { ErrorBanner, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { api, apiData } from "@/lib/api";
import { money } from "@/lib/format";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Pencil, Plus, Trash2 } from "lucide-react";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type Step = { number: number; monthly_basic: number };
type Grade = { id: number; code: string; name: string; steps: Step[]; step_count: number; minimum_basic: number; maximum_basic: number; is_active: boolean };
type FormStep = { number: string; monthly_basic: string };
type GradeForm = { code: string; name: string; is_active: boolean; steps: FormStep[] };

const blankStep = (number: number): FormStep => ({ number: String(number), monthly_basic: "" });
const emptyForm = (): GradeForm => ({ code: "", name: "", is_active: true, steps: [blankStep(1), blankStep(2)] });

export default function CompensationPage() {
  const [grades, setGrades] = useState<Grade[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [modal, setModal] = useState<{ editing?: Grade } | null>(null);
  const [form, setForm] = useState<GradeForm>(emptyForm());
  const [saving, setSaving] = useState(false);

  function load() {
    apiData<Grade[]>("/salary-grades").then(setGrades).catch((exception) => setError(exception.message));
  }

  useEffect(load, []);

  function open(grade?: Grade) {
    setForm(
      grade
        ? {
            code: grade.code,
            name: grade.name,
            is_active: grade.is_active,
            steps: grade.steps.map((step) => ({ number: String(step.number), monthly_basic: String(step.monthly_basic) })),
          }
        : emptyForm(),
    );
    setModal({ editing: grade });
  }

  function updateStep(index: number, patch: Partial<FormStep>) {
    setForm((current) => ({
      ...current,
      steps: current.steps.map((step, stepIndex) => (stepIndex === index ? { ...step, ...patch } : step)),
    }));
  }

  function addStep() {
    setForm((current) => ({
      ...current,
      steps: [...current.steps, blankStep(current.steps.length + 1)],
    }));
  }

  function removeStep(index: number) {
    setForm((current) => ({ ...current, steps: current.steps.filter((_, stepIndex) => stepIndex !== index) }));
  }

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    try {
      const editing = modal?.editing;
      await api(editing ? `/salary-grades/${editing.id}` : "/salary-grades", {
        method: editing ? "PUT" : "POST",
        body: JSON.stringify({
          code: form.code,
          name: form.name,
          is_active: form.is_active,
          steps: form.steps.map((step) => ({ number: Number(step.number), monthly_basic: Number(step.monthly_basic) })),
        }),
      });
      setModal(null);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function remove(grade: Grade) {
    if (!window.confirm(`Archive salary grade “${grade.name}”?`)) return;
    try {
      await api(`/salary-grades/${grade.id}`, { method: "DELETE" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  return (
    <div>
      <PageHeader
        eyebrow="Payroll configuration"
        title="Salary grades and steps"
        description="Grades use the payroll engine salary model: a code, a name and numbered monthly steps. The employee register reads these options directly."
        actions={<button className={buttonPrimary} onClick={() => open()}><Plus size={15} /> New salary grade</button>}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="space-y-5">
        {grades.map((grade) => (
          <Panel
            key={grade.id}
            title={`${grade.code} · ${grade.name}`}
            subtitle={`${grade.step_count} steps · ${money(grade.minimum_basic)} – ${money(grade.maximum_basic)}`}
            actions={
              <div className="flex items-center gap-2">
                <StatusBadge status={grade.is_active ? "active" : "draft"} />
                <button className="rounded-lg p-2 text-slate-500 hover:bg-slate-100" onClick={() => open(grade)} title="Edit grade"><Pencil size={15} /></button>
                <button className="rounded-lg p-2 text-rose-500 hover:bg-rose-50" onClick={() => remove(grade)} title="Archive grade"><Trash2 size={15} /></button>
              </div>
            }
          >
            <div className="overflow-x-auto">
              <Table>
                <TableHeader><TableRow><TableHead>Step</TableHead><TableHead className="text-right">Monthly basic</TableHead></TableRow></TableHeader>
                <TableBody>
                  {grade.steps.length === 0 ? <TableRow><TableCell colSpan={2}>No steps configured.</TableCell></TableRow> : grade.steps.map((step) => (
                    <TableRow key={step.number}>
                      <TableCell>Step {step.number}</TableCell>
                      <TableCell className="text-right tabular-nums">{money(step.monthly_basic)}</TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </div>
          </Panel>
        ))}
      </div>

      <Modal open={modal !== null} onClose={() => setModal(null)} title={modal?.editing ? "Edit salary grade" : "Create salary grade"} wide footer={
        <>
          <button className={buttonSecondary} onClick={() => setModal(null)}>Cancel</button>
          <button className={buttonPrimary} form="salary-grade-form" disabled={saving}>{saving ? "Saving…" : "Save grade"}</button>
        </>
      }>
        <form id="salary-grade-form" onSubmit={submit} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Code</label><input className={input} required value={form.code} onChange={(event) => setForm({ ...form, code: event.target.value })} placeholder="B3" /></div>
            <div><label className={label}>Name</label><input className={input} required value={form.name} onChange={(event) => setForm({ ...form, name: event.target.value })} placeholder="Senior Officer" /></div>
          </div>

          <div>
            <div className="mb-2 flex items-center justify-between">
              <label className={label}>Steps</label>
              <button type="button" className={buttonSecondary} onClick={addStep}><Plus size={14} /> Add step</button>
            </div>
            <div className="space-y-2">
              {form.steps.map((step, index) => (
                <div key={index} className="grid grid-cols-[100px_1fr_40px] items-center gap-2">
                  <input className={input} type="number" min={1} required value={step.number} onChange={(event) => updateStep(index, { number: event.target.value })} />
                  <input className={input} type="number" min={0} step="0.01" required placeholder="Monthly basic" value={step.monthly_basic} onChange={(event) => updateStep(index, { monthly_basic: event.target.value })} />
                  <button type="button" className="rounded-lg p-2 text-rose-500 hover:bg-rose-50" onClick={() => removeStep(index)} disabled={form.steps.length === 1} title="Remove step"><Trash2 size={15} /></button>
                </div>
              ))}
            </div>
          </div>

          <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={form.is_active} onChange={(event) => setForm({ ...form, is_active: event.target.checked })} /> Active</label>
        </form>
      </Modal>
    </div>
  );
}
