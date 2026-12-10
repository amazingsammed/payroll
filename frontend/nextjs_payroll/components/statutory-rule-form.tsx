"use client";

import { rulePayload, type RuleFormValues } from "@/lib/statutory";
import { buttonSecondary, input, label } from "@/lib/ui";
import { Plus, Trash2 } from "lucide-react";
import { useState } from "react";

export function StatutoryRuleForm({
  initial,
  onSubmit,
  lockCode = false,
}: {
  initial: RuleFormValues;
  onSubmit: (payload: Record<string, unknown>) => void;
  lockCode?: boolean;
}) {
  const [form, setForm] = useState<RuleFormValues>(initial);

  function updateBracket(index: number, patch: Partial<RuleFormValues["brackets"][number]>) {
    setForm((current) => ({
      ...current,
      brackets: current.brackets.map((bracket, bracketIndex) => (bracketIndex === index ? { ...bracket, ...patch } : bracket)),
    }));
  }

  function addBracket() {
    setForm((current) => ({
      ...current,
      brackets: [
        ...current.brackets,
        {
          sequence: String(current.brackets.length + 1),
          lower_bound: "",
          upper_bound: "",
          rate: "",
          employee_category: "all",
          description: "",
        },
      ],
    }));
  }

  function removeBracket(index: number) {
    setForm((current) => ({ ...current, brackets: current.brackets.filter((_, bracketIndex) => bracketIndex !== index) }));
  }

  function updateOvertime(index: number, patch: Partial<RuleFormValues["overtime"][number]>) {
    setForm((current) => ({
      ...current,
      overtime: current.overtime.map((rule, ruleIndex) => (ruleIndex === index ? { ...rule, ...patch } : rule)),
    }));
  }

  function addOvertime() {
    setForm((current) => ({
      ...current,
      overtime: [
        ...current.overtime,
        {
          category: "all",
          name: "",
          multiplier: "1.5",
          tax_treatment: "marginal",
          special_tax_rate: "",
          income_threshold: "",
        },
      ],
    }));
  }

  function removeOvertime(index: number) {
    setForm((current) => ({ ...current, overtime: current.overtime.filter((_, ruleIndex) => ruleIndex !== index) }));
  }

  return (
    <form
      id="statutory-rule-form"
      className="space-y-6"
      onSubmit={(event) => {
        event.preventDefault();
        onSubmit(rulePayload(form));
      }}
    >
      <section className="space-y-4">
        <h3 className="text-sm font-semibold text-slate-900">Version details</h3>
        <div className="grid gap-4 sm:grid-cols-2">
          <div><label className={label}>Code</label><input className={input} required disabled={lockCode} value={form.code} onChange={(event) => setForm({ ...form, code: event.target.value })} placeholder="GH-PAYE-2027" /></div>
          <div><label className={label}>Name</label><input className={input} required value={form.name} onChange={(event) => setForm({ ...form, name: event.target.value })} placeholder="Ghana PAYE and SSNIT 2027" /></div>
          <div><label className={label}>Effective from</label><input className={input} type="date" required value={form.effective_from} onChange={(event) => setForm({ ...form, effective_from: event.target.value })} /></div>
          <div><label className={label}>Effective to</label><input className={input} type="date" value={form.effective_to} onChange={(event) => setForm({ ...form, effective_to: event.target.value })} /></div>
        </div>
        <div><label className={label}>Description</label><input className={input} value={form.description} onChange={(event) => setForm({ ...form, description: event.target.value })} /></div>
      </section>

      <section className="space-y-3">
        <div className="flex items-center justify-between gap-3">
          <h3 className="text-sm font-semibold text-slate-900">PAYE bands</h3>
          <button type="button" className={buttonSecondary} onClick={addBracket}><Plus size={14} /> Add band</button>
        </div>
        <p className="text-xs text-slate-500">Resident bands must start at zero and be contiguous. Leave “To” blank for the final band.</p>
        <div className="space-y-2">
          {form.brackets.map((bracket, index) => (
            <div key={index} className="grid gap-2 rounded-lg border border-slate-200 p-3 lg:grid-cols-[70px_1fr_1fr_80px_130px_1fr_40px] lg:items-center">
              <input className={input} type="number" min={1} required title="Sequence" value={bracket.sequence} onChange={(event) => updateBracket(index, { sequence: event.target.value })} />
              <input className={input} type="number" min={0} step="0.01" required title="Lower bound" placeholder="From" value={bracket.lower_bound} onChange={(event) => updateBracket(index, { lower_bound: event.target.value })} />
              <input className={input} type="number" min={0} step="0.01" title="Upper bound" placeholder="To (blank = above)" value={bracket.upper_bound} onChange={(event) => updateBracket(index, { upper_bound: event.target.value })} />
              <input className={input} type="number" min={0} max={100} step="0.01" required title="Rate" placeholder="Rate %" value={bracket.rate} onChange={(event) => updateBracket(index, { rate: event.target.value })} />
              <input className={input} title="Employee category" placeholder="Category (all)" value={bracket.employee_category} onChange={(event) => updateBracket(index, { employee_category: event.target.value })} />
              <input className={input} title="Description" placeholder="Description" value={bracket.description} onChange={(event) => updateBracket(index, { description: event.target.value })} />
              <button type="button" className="rounded-lg p-2 text-rose-500 hover:bg-rose-50" onClick={() => removeBracket(index)} disabled={form.brackets.length === 1} title="Remove band"><Trash2 size={15} /></button>
            </div>
          ))}
        </div>
      </section>

      <section className="space-y-4">
        <h3 className="text-sm font-semibold text-slate-900">Pension rules</h3>
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          <div><label className={label}>Employee rate %</label><input className={input} type="number" min={0} max={100} step="0.01" required value={form.pension.employee_rate} onChange={(event) => setForm({ ...form, pension: { ...form.pension, employee_rate: event.target.value } })} /></div>
          <div><label className={label}>Employer rate %</label><input className={input} type="number" min={0} max={100} step="0.01" required value={form.pension.employer_rate} onChange={(event) => setForm({ ...form, pension: { ...form.pension, employer_rate: event.target.value } })} /></div>
          <div><label className={label}>Tier 1 total %</label><input className={input} type="number" step="0.01" value={form.pension.tier1_rate} onChange={(event) => setForm({ ...form, pension: { ...form.pension, tier1_rate: event.target.value } })} /></div>
          <div><label className={label}>Tier 2 total %</label><input className={input} type="number" step="0.01" value={form.pension.tier2_rate} onChange={(event) => setForm({ ...form, pension: { ...form.pension, tier2_rate: event.target.value } })} /></div>
          <div><label className={label}>Tier 3 max %</label><input className={input} type="number" step="0.01" value={form.pension.tier3_max_rate} onChange={(event) => setForm({ ...form, pension: { ...form.pension, tier3_max_rate: event.target.value } })} /></div>
          <div><label className={label}>Insurable minimum</label><input className={input} type="number" min={0} step="0.01" required value={form.pension.insurable_earnings_min} onChange={(event) => setForm({ ...form, pension: { ...form.pension, insurable_earnings_min: event.target.value } })} /></div>
          <div><label className={label}>Insurable maximum</label><input className={input} type="number" min={0} step="0.01" value={form.pension.insurable_earnings_max} onChange={(event) => setForm({ ...form, pension: { ...form.pension, insurable_earnings_max: event.target.value } })} /></div>
          <div><label className={label}>Employee Tier 1 %</label><input className={input} type="number" step="0.01" value={form.pension.employee_tier1_rate} onChange={(event) => setForm({ ...form, pension: { ...form.pension, employee_tier1_rate: event.target.value } })} /></div>
          <div><label className={label}>Employee Tier 2 %</label><input className={input} type="number" step="0.01" value={form.pension.employee_tier2_rate} onChange={(event) => setForm({ ...form, pension: { ...form.pension, employee_tier2_rate: event.target.value } })} /></div>
        </div>
      </section>

      <section className="space-y-4">
        <h3 className="text-sm font-semibold text-slate-900">Bonus rule</h3>
        <div className="grid gap-4 sm:grid-cols-3">
          <div><label className={label}>Qualifying % of annual basic</label><input className={input} type="number" min={0} max={100} step="0.01" required value={form.bonus.qualifying_percent_of_annual_basic} onChange={(event) => setForm({ ...form, bonus: { ...form.bonus, qualifying_percent_of_annual_basic: event.target.value } })} /></div>
          <div><label className={label}>Bonus tax rate %</label><input className={input} type="number" min={0} max={100} step="0.01" required value={form.bonus.bonus_tax_rate} onChange={(event) => setForm({ ...form, bonus: { ...form.bonus, bonus_tax_rate: event.target.value } })} /></div>
          <div>
            <label className={label}>Excess treatment</label>
            <select className={input} value={form.bonus.excess_treatment} onChange={(event) => setForm({ ...form, bonus: { ...form.bonus, excess_treatment: event.target.value } })}>
              <option value="marginal">Marginal</option>
              <option value="special">Special</option>
            </select>
          </div>
        </div>
      </section>

      <section className="space-y-3">
        <div className="flex items-center justify-between gap-3">
          <h3 className="text-sm font-semibold text-slate-900">Overtime rules</h3>
          <button type="button" className={buttonSecondary} onClick={addOvertime}><Plus size={14} /> Add overtime rule</button>
        </div>
        <div className="space-y-2">
          {form.overtime.map((rule, index) => (
            <div key={index} className="grid gap-2 rounded-lg border border-slate-200 p-3 lg:grid-cols-[110px_1fr_80px_120px_100px_120px_40px] lg:items-center">
              <input className={input} required title="Category" placeholder="Category" value={rule.category} onChange={(event) => updateOvertime(index, { category: event.target.value })} />
              <input className={input} required title="Name" placeholder="Rule name" value={rule.name} onChange={(event) => updateOvertime(index, { name: event.target.value })} />
              <input className={input} type="number" min={1} step="0.01" required title="Multiplier" placeholder="Multiplier" value={rule.multiplier} onChange={(event) => updateOvertime(index, { multiplier: event.target.value })} />
              <select className={input} title="Tax treatment" value={rule.tax_treatment} onChange={(event) => updateOvertime(index, { tax_treatment: event.target.value })}>
                <option value="marginal">Marginal</option>
                <option value="special">Special</option>
                <option value="exempt">Exempt</option>
              </select>
              <input className={input} type="number" min={0} max={100} step="0.01" title="Special tax rate" placeholder="Special %" value={rule.special_tax_rate} onChange={(event) => updateOvertime(index, { special_tax_rate: event.target.value })} />
              <input className={input} type="number" min={0} step="0.01" title="Income threshold" placeholder="Threshold" value={rule.income_threshold} onChange={(event) => updateOvertime(index, { income_threshold: event.target.value })} />
              <button type="button" className="rounded-lg p-2 text-rose-500 hover:bg-rose-50" onClick={() => removeOvertime(index)} disabled={form.overtime.length === 1} title="Remove overtime rule"><Trash2 size={15} /></button>
            </div>
          ))}
        </div>
      </section>

      <section className="space-y-4">
        <h3 className="text-sm font-semibold text-slate-900">Casual worker rule</h3>
        <div className="grid gap-4 sm:grid-cols-3">
          <div><label className={label}>Rule name</label><input className={input} required value={form.casual.name} onChange={(event) => setForm({ ...form, casual: { ...form.casual, name: event.target.value } })} /></div>
          <div><label className={label}>Withholding rate %</label><input className={input} type="number" min={0} max={100} step="0.01" required value={form.casual.withholding_rate} onChange={(event) => setForm({ ...form, casual: { ...form.casual, withholding_rate: event.target.value } })} /></div>
          <div><label className={label}>Daily threshold</label><input className={input} type="number" min={0} step="0.01" value={form.casual.daily_threshold} onChange={(event) => setForm({ ...form, casual: { ...form.casual, daily_threshold: event.target.value } })} /></div>
        </div>
        <label className="flex items-center gap-2 text-sm text-slate-700"><input type="checkbox" checked={form.casual.is_final_tax} onChange={(event) => setForm({ ...form, casual: { ...form.casual, is_final_tax: event.target.checked } })} /> Withholding is a final tax</label>
      </section>
    </form>
  );
}
