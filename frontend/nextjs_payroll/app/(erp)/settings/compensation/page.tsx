"use client";

import { ErrorBanner, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { api, apiData } from "@/lib/api";
import { money } from "@/lib/format";
import { buttonPrimary, buttonSecondary, input, label, table, td, th } from "@/lib/ui";
import { Plus } from "lucide-react";
import { useEffect, useState } from "react";

type Step = { id: number; step_number: number; name?: string; basic_salary: string; effective_from: string; is_active: boolean };
type Grade = { id: number; code: string; name: string; min_salary: string; max_salary: string; midpoint_salary: string; currency: string; salary_frequency: string; status: string; effective_from: string; steps: Step[] };

export default function CompensationPage() {
  const [grades, setGrades] = useState<Grade[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [gradeOpen, setGradeOpen] = useState(false);
  const [stepGrade, setStepGrade] = useState<Grade | null>(null);
  const [saving, setSaving] = useState(false);

  function load() {
    apiData<Grade[]>("/job-grades").then(setGrades).catch((exception) => setError(exception.message));
  }

  useEffect(load, []);

  async function createGrade(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setSaving(true);
    const data = new FormData(event.currentTarget);
    try {
      await api("/job-grades", {
        method: "POST",
        body: JSON.stringify({
          code: data.get("code"),
          name: data.get("name"),
          min_salary: data.get("min_salary"),
          max_salary: data.get("max_salary"),
          midpoint_salary: data.get("midpoint_salary") || null,
          salary_frequency: data.get("salary_frequency"),
          effective_from: data.get("effective_from"),
        }),
      });
      setGradeOpen(false);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function createStep(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    if (!stepGrade) return;
    setSaving(true);
    const data = new FormData(event.currentTarget);
    try {
      await api(`/job-grades/${stepGrade.id}/steps`, {
        method: "POST",
        body: JSON.stringify({
          step_number: data.get("step_number"),
          name: data.get("name"),
          basic_salary: data.get("basic_salary"),
          effective_from: data.get("effective_from"),
        }),
      });
      setStepGrade(null);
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
        eyebrow="Payroll configuration"
        title="Salary grades and steps"
        description="Grade ranges and steps define salary policy. Employee pay remains effective-dated in salary history, never overwritten."
        actions={<button className={buttonPrimary} onClick={() => setGradeOpen(true)}><Plus size={15} /> New grade</button>}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="space-y-5">
        {grades.map((grade) => (
          <Panel
            key={grade.id}
            title={`${grade.code} · ${grade.name}`}
            subtitle={`${money(grade.min_salary)} – ${money(grade.max_salary)} · midpoint ${money(grade.midpoint_salary)} · ${grade.salary_frequency}`}
            actions={<div className="flex items-center gap-2"><StatusBadge status={grade.status} /><button className={buttonSecondary} onClick={() => setStepGrade(grade)}><Plus size={14} /> Step</button></div>}
          >
            <div className="overflow-x-auto">
              <table className={table}>
                <thead><tr><th className={th}>Step</th><th className={th}>Name</th><th className={`${th} text-right`}>Basic salary</th><th className={th}>Effective</th><th className={th}>Active</th></tr></thead>
                <tbody>
                  {grade.steps.length === 0 ? <tr><td className={td} colSpan={5}>No steps configured.</td></tr> : grade.steps.map((step) => (
                    <tr key={step.id}>
                      <td className={td}>Step {step.step_number}</td>
                      <td className={td}>{step.name ?? "—"}</td>
                      <td className={`${td} text-right tabular-nums`}>{money(step.basic_salary, grade.currency)}</td>
                      <td className={td}>{step.effective_from.slice(0, 10)}</td>
                      <td className={td}>{step.is_active ? "Yes" : "No"}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </Panel>
        ))}
      </div>

      <Modal open={gradeOpen} onClose={() => setGradeOpen(false)} title="Create job grade" footer={
        <>
          <button className={buttonSecondary} onClick={() => setGradeOpen(false)}>Cancel</button>
          <button className={buttonPrimary} form="grade-form" disabled={saving}>{saving ? "Saving…" : "Create grade"}</button>
        </>
      }>
        <form id="grade-form" onSubmit={createGrade} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Code</label><input name="code" className={input} required placeholder="B3" /></div>
            <div><label className={label}>Name</label><input name="name" className={input} required placeholder="Senior Officer" /></div>
            <div><label className={label}>Minimum salary</label><input name="min_salary" className={input} type="number" step="0.01" required /></div>
            <div><label className={label}>Maximum salary</label><input name="max_salary" className={input} type="number" step="0.01" required /></div>
            <div><label className={label}>Midpoint (optional)</label><input name="midpoint_salary" className={input} type="number" step="0.01" /></div>
            <div><label className={label}>Frequency</label><select name="salary_frequency" className={input}><option value="monthly">Monthly</option><option value="annual">Annual</option><option value="daily">Daily</option><option value="hourly">Hourly</option></select></div>
          </div>
          <div><label className={label}>Effective from</label><input name="effective_from" className={input} type="date" required defaultValue={new Date().toISOString().slice(0, 10)} /></div>
        </form>
      </Modal>

      <Modal open={stepGrade !== null} onClose={() => setStepGrade(null)} title={`Add step — ${stepGrade?.name ?? ""}`} footer={
        <>
          <button className={buttonSecondary} onClick={() => setStepGrade(null)}>Cancel</button>
          <button className={buttonPrimary} form="step-form" disabled={saving}>{saving ? "Saving…" : "Add step"}</button>
        </>
      }>
        <form id="step-form" onSubmit={createStep} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Step number</label><input name="step_number" className={input} type="number" min={1} required defaultValue={(stepGrade?.steps.length ?? 0) + 1} /></div>
            <div><label className={label}>Name</label><input name="name" className={input} placeholder="Step 1" /></div>
          </div>
          <div><label className={label}>Basic salary</label><input name="basic_salary" className={input} type="number" step="0.01" required /></div>
          <div><label className={label}>Effective from</label><input name="effective_from" className={input} type="date" required defaultValue={new Date().toISOString().slice(0, 10)} /></div>
        </form>
      </Modal>
    </div>
  );
}
