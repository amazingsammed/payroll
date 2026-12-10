"use client";

import { useAuth } from "@/components/auth-context";
import { StatutoryRuleForm } from "@/components/statutory-rule-form";
import { ErrorBanner, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { api, apiData } from "@/lib/api";
import { date, money, number } from "@/lib/format";
import { ruleFormFromRuleSet, type RuleFormValues, type StatutoryRuleSet } from "@/lib/statutory";
import { buttonPrimary, buttonSecondary, cn, input, label } from "@/lib/ui";
import { Calculator, Copy, Pencil, Plus, ShieldCheck } from "lucide-react";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type TestResult = { rule_set: { code: string; name: string }; gross: string; employee_pension: string; employer_pension: string; chargeable_income: string; paye: string; effective_rate: number; net_after_tax_and_pension: string; bands: { rate: string; taxable_amount: string; tax_amount: string }[] };

export default function StatutoryPage() {
  const { can } = useAuth();
  const [ruleSets, setRuleSets] = useState<StatutoryRuleSet[]>([]);
  const [selectedId, setSelectedId] = useState<number | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [testOpen, setTestOpen] = useState(false);
  const [result, setResult] = useState<TestResult | null>(null);
  const [busy, setBusy] = useState(false);
  const [ruleModal, setRuleModal] = useState<{ mode: "create" | "edit"; initial: RuleFormValues; key: number } | null>(null);
  const [savingRule, setSavingRule] = useState(false);

  function load() {
    apiData<StatutoryRuleSet[]>("/statutory/rule-sets")
      .then((data) => {
        setRuleSets(data);
        if (!selectedId && data.length) setSelectedId(data[0].id);
      })
      .catch((exception) => setError(exception.message));
  }

  useEffect(load, []); // eslint-disable-line react-hooks/exhaustive-deps

  const selected = ruleSets.find((item) => item.id === selectedId) ?? null;

  async function activate() {
    if (!selected) return;
    setBusy(true);
    try {
      await api(`/statutory/rule-sets/${selected.id}/activate`, { method: "POST", body: JSON.stringify({ reason: "Activated from statutory console", override_overlap: true }) });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setBusy(false);
    }
  }

  function openCreate() {
    const source = selected ?? ruleSets.find((item) => item.is_default) ?? ruleSets[0] ?? null;
    const initial = ruleFormFromRuleSet(source);

    if (source) {
      initial.code = `${source.code}-NEW`;
      initial.name = `${source.name} (new)`;
      initial.effective_from = new Date().toISOString().slice(0, 10);
      initial.effective_to = "";
    }

    setRuleModal({ mode: "create", initial, key: Date.now() });
  }

  function openEdit() {
    if (!selected) return;
    if (selected.status === "active") {
      setError("Active statutory versions are immutable. Clone this version to create a draft you can amend.");
      return;
    }

    setRuleModal({ mode: "edit", initial: ruleFormFromRuleSet(selected), key: Date.now() });
  }

  async function saveRule(payload: Record<string, unknown>) {
    if (!ruleModal) return;
    setSavingRule(true);
    setError(null);

    try {
      const editing = ruleModal.mode === "edit";
      await api(editing ? `/statutory/rule-sets/${selected?.id}` : "/statutory/rule-sets", {
        method: editing ? "PUT" : "POST",
        body: JSON.stringify(payload),
      });
      setRuleModal(null);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSavingRule(false);
    }
  }

  async function runTest(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setBusy(true);
    const data = new FormData(event.currentTarget);
    try {
      const response = await apiData<TestResult>("/statutory/test", {
        method: "POST",
        body: JSON.stringify({
          gross_income: data.get("gross_income"),
          date: data.get("date"),
          statutory_rule_set_id: selected?.id,
        }),
      });
      setResult(response);
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setBusy(false);
    }
  }

  const canConfigure = can("statutory.configure");

  return (
    <div>
      <PageHeader
        eyebrow="Compliance"
        title="Ghana statutory rules"
        description="Effective-dated PAYE bands, three-tier SSNIT and bonus rules. Active versions are immutable so historical payroll remains reproducible."
        actions={
          <div className="flex flex-wrap items-center gap-2">
            {canConfigure ? <button className={buttonSecondary} onClick={openCreate}><Plus size={15} /> New version</button> : null}
            <button className={buttonPrimary} onClick={() => setTestOpen(true)}><Calculator size={15} /> Test calculator</button>
          </div>
        }
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="grid gap-5 xl:grid-cols-[1fr_1.6fr]">
        <Panel title="Statutory versions" subtitle="Each version is resolved by the payroll period date">
          <div className="divide-y divide-slate-100">
            {ruleSets.map((ruleSet) => (
              <button key={ruleSet.id} onClick={() => setSelectedId(ruleSet.id)} className={cn("flex w-full flex-col gap-1 px-5 py-3.5 text-left transition hover:bg-slate-50", selectedId === ruleSet.id ? "bg-emerald-50/50" : "")}>
                <div className="flex w-full items-center justify-between gap-2">
                  <span className="text-sm font-semibold text-slate-900">{ruleSet.code}</span>
                  <StatusBadge status={ruleSet.status} />
                </div>
                <span className="text-xs text-slate-500">{ruleSet.name}</span>
                <span className="text-[11px] text-slate-400">{date(ruleSet.effective_from)} → {ruleSet.effective_to ? date(ruleSet.effective_to) : "open"}{ruleSet.is_default ? " · default" : ""}</span>
              </button>
            ))}
          </div>
        </Panel>

        {selected ? (
          <div className="space-y-5">
            <Panel
              title={`${selected.code} · PAYE bands`}
              subtitle={`${selected.name} · effective ${date(selected.effective_from)}`}
              actions={canConfigure ? (
                <div className="flex flex-wrap items-center gap-2">
                  {selected.status === "active" ? (
                    <button className={buttonSecondary} onClick={openCreate}><Copy size={14} /> Clone to draft</button>
                  ) : (
                    <button className={buttonSecondary} onClick={openEdit}><Pencil size={14} /> Amend</button>
                  )}
                  {selected.status !== "active" ? (
                    <button className={buttonPrimary} onClick={activate} disabled={busy}><ShieldCheck size={14} /> Activate</button>
                  ) : (
                    <StatusBadge status={selected.status} />
                  )}
                </div>
              ) : <StatusBadge status={selected.status} />}
            >
              <div className="overflow-x-auto">
                <Table>
                  <TableHeader><TableRow><TableHead>#</TableHead><TableHead className="text-right">From</TableHead><TableHead className="text-right">To</TableHead><TableHead className="text-right">Rate</TableHead><TableHead>Category</TableHead></TableRow></TableHeader>
                  <TableBody>
                    {selected.tax_brackets.map((bracket) => (
                      <TableRow key={bracket.id}>
                        <TableCell>{bracket.sequence}</TableCell>
                        <TableCell className="text-right tabular-nums">{money(bracket.lower_bound)}</TableCell>
                        <TableCell className="text-right tabular-nums">{bracket.upper_bound ? money(bracket.upper_bound) : "Above"}</TableCell>
                        <TableCell className="text-right font-medium tabular-nums">{number(bracket.rate, 2)}%</TableCell>
                        <TableCell><span className="text-xs text-slate-500">{bracket.employee_category}</span></TableCell>
                      </TableRow>
                    ))}
                  </TableBody>
                </Table>
              </div>
            </Panel>

            <div className="grid gap-5 sm:grid-cols-2">
              <Panel title="Pension rules" subtitle="Three-tier SSNIT allocation">
                <div className="space-y-3 p-5 text-sm">
                  {selected.pension_rules.map((pension) => (
                    <div key={pension.id} className="space-y-1.5">
                      <Row label="Employee total" value={`${number(pension.employee_rate, 2)}%`} />
                      <Row label="Employer total" value={`${number(pension.employer_rate, 2)}%`} />
                      <Row label="Tier 1 total" value={`${number(pension.tier1_rate, 2)}%`} />
                      <Row label="Tier 2 total" value={`${number(pension.tier2_rate, 2)}%`} />
                      <Row label="Insurable minimum" value={money(pension.insurable_earnings_min)} />
                      <Row label="Insurable maximum" value={pension.insurable_earnings_max ? money(pension.insurable_earnings_max) : "No cap"} />
                    </div>
                  ))}
                </div>
              </Panel>
              <Panel title="Bonus & overtime" subtitle="Special tax treatments">
                <div className="space-y-2 p-5 text-sm">
                  {selected.bonus_rule ? <Row label="Qualifying bonus limit" value={`${number(selected.bonus_rule.qualifying_percent_of_annual_basic, 0)}% of annual basic`} /> : null}
                  {selected.bonus_rule ? <Row label="Bonus tax rate" value={`${number(selected.bonus_rule.bonus_tax_rate, 2)}%`} /> : null}
                  {selected.overtime_rules?.map((rule) => <Row key={rule.id} label={`Overtime · ${rule.category}`} value={`${rule.tax_treatment}${rule.special_tax_rate ? ` · ${number(rule.special_tax_rate, 2)}%` : ""}`} />)}
                  {selected.casual_worker_rule ? <Row label="Casual withholding" value={`${number(selected.casual_worker_rule.withholding_rate, 2)}%`} /> : null}
                </div>
              </Panel>
            </div>
          </div>
        ) : (
          <Panel><p className="p-6 text-sm text-slate-500">No statutory versions configured.</p></Panel>
        )}
      </div>

      <Modal open={ruleModal !== null} onClose={() => setRuleModal(null)} title={ruleModal?.mode === "edit" ? `Amend ${selected?.code}` : "Create statutory version"} description="Create a draft, review the PAYE bands and statutory rates, then activate it when it is ready." wide footer={
        <>
          <button className={buttonSecondary} onClick={() => setRuleModal(null)}>Cancel</button>
          <button className={buttonPrimary} form="statutory-rule-form" disabled={savingRule}>{savingRule ? "Saving…" : ruleModal?.mode === "edit" ? "Save changes" : "Create draft"}</button>
        </>
      }>
        {ruleModal ? <StatutoryRuleForm key={ruleModal.key} initial={ruleModal.initial} onSubmit={saveRule} lockCode={ruleModal.mode === "edit"} /> : null}
      </Modal>

      <Modal open={testOpen} onClose={() => { setTestOpen(false); setResult(null); }} title="Statutory test calculator" description={`Uses ${selected?.code ?? "the active schedule"} without persisting any payroll.`} footer={
        <>
          <button className={buttonSecondary} onClick={() => { setTestOpen(false); setResult(null); }}>Close</button>
          <button className={buttonPrimary} form="test-form" disabled={busy}>{busy ? "Calculating…" : "Calculate"}</button>
        </>
      }>
        <form id="test-form" onSubmit={runTest} className="space-y-4">
          <div><label className={label}>Gross monthly income (GHS)</label><input name="gross_income" className={input} type="number" step="0.01" required defaultValue="10000" /></div>
          <div><label className={label}>Effective date</label><input name="date" className={input} type="date" required defaultValue="2026-12-31" /></div>
          {result ? (
            <div className="space-y-3 rounded-lg border border-slate-200 bg-slate-50 p-4 text-sm">
              <Row label="PAYE" value={money(result.paye)} strong />
              <Row label="Employee pension" value={money(result.employee_pension)} />
              <Row label="Employer pension" value={money(result.employer_pension)} />
              <Row label="Chargeable income" value={money(result.chargeable_income)} />
              <Row label="Effective rate" value={`${number(result.effective_rate, 2)}%`} />
              <Row label="Net after tax & pension" value={money(result.net_after_tax_and_pension)} strong />
              <div className="border-t border-slate-200 pt-2 text-xs text-slate-500">{result.bands.map((band, index) => <div key={index} className="flex justify-between"><span>{number(band.rate, 2)}% on {money(band.taxable_amount)}</span><span>{money(band.tax_amount)}</span></div>)}</div>
            </div>
          ) : null}
        </form>
      </Modal>
    </div>
  );
}

function Row({ label: fieldLabel, value, strong }: { label: string; value: string; strong?: boolean }) {
  return <div className="flex items-center justify-between gap-4"><span className="text-slate-500">{fieldLabel}</span><span className={cn("tabular-nums", strong ? "font-semibold text-slate-900" : "text-slate-800")}>{value}</span></div>;
}
