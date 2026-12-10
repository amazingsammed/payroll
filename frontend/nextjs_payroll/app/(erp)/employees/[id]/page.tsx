"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Loading, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { api, apiData, apiPage } from "@/lib/api";
import { date, money, titleCase } from "@/lib/format";
import type { Employee } from "@/lib/types";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { ArrowLeft, Pencil, Plus } from "lucide-react";
import Link from "next/link";
import { useParams } from "next/navigation";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type SalaryRow = { id: number; basic_salary: string; currency: string; effective_from: string; effective_to?: string; reason?: string; adjustment_percentage?: string; salary_grade?: { code: string; name: string } | null; salary_step?: number | null; job_grade?: { name: string } | null; legacy_salary_step?: { step_number: number } | null };
type Assignment = { id: number; amount?: string; percentage?: string; effective_from?: string; effective_to?: string; start_date?: string; end_date?: string; is_active: boolean; earning_type?: { name: string; code: string }; deduction_type?: { name: string; code: string }; contribution_type?: { name: string; code: string } };
type Balance = { id: number; year: number; entitled_days: string; used_days: string; balance_days: string; leave_type?: { name: string } };
type LoanRow = { id: number; loan_number: string; type: string; principal: string; balance: string; installment_amount: string; status: string };
type HistoryRow = { id: number; event_type: string; effective_date: string; reason?: string };

export default function EmployeeProfilePage() {
  const params = useParams<{ id: string }>();
  const id = params.id;
  const { can } = useAuth();
  const [employee, setEmployee] = useState<Employee | null>(null);
  const [salaries, setSalaries] = useState<SalaryRow[]>([]);
  const [earnings, setEarnings] = useState<Assignment[]>([]);
  const [deductions, setDeductions] = useState<Assignment[]>([]);
  const [balances, setBalances] = useState<Balance[]>([]);
  const [loans, setLoans] = useState<LoanRow[]>([]);
  const [history, setHistory] = useState<HistoryRow[]>([]);
  const [tab, setTab] = useState("overview");
  const [error, setError] = useState<string | null>(null);
  const [salaryOpen, setSalaryOpen] = useState(false);
  const [earningOpen, setEarningOpen] = useState(false);
  const [deductionOpen, setDeductionOpen] = useState(false);
  const [contributionOpen, setContributionOpen] = useState(false);
  const [earningTypes, setEarningTypes] = useState<{ id: number; name: string; code: string }[]>([]);
  const [deductionTypes, setDeductionTypes] = useState<{ id: number; name: string; code: string }[]>([]);
  const [contributionTypes, setContributionTypes] = useState<{ id: number; name: string; code: string }[]>([]);
  const [contributions, setContributions] = useState<Assignment[]>([]);
  const [saving, setSaving] = useState(false);

  async function load() {
    try {
      const profile = await apiData<Employee>(`/employees/${id}`);
      setEmployee(profile);
      const results = await Promise.allSettled([
        apiData<SalaryRow[]>(`/employees/${id}/salary-history`),
        apiData<Assignment[]>(`/employees/${id}/earnings`),
        apiData<Assignment[]>(`/employees/${id}/deductions`),
        apiData<Balance[]>(`/leave/balances?employee_id=${id}`),
        apiPage<LoanRow>(`/loans?employee_id=${id}`),
        apiData<HistoryRow[]>(`/employees/${id}/employment-history`),
        apiData<Assignment[]>(`/employees/${id}/contributions`),
      ]);
      if (results[0].status === "fulfilled") setSalaries(results[0].value);
      if (results[1].status === "fulfilled") setEarnings(results[1].value);
      if (results[2].status === "fulfilled") setDeductions(results[2].value);
      if (results[3].status === "fulfilled") setBalances(results[3].value);
      if (results[4].status === "fulfilled") setLoans(results[4].value.data);
      if (results[5].status === "fulfilled") setHistory(results[5].value);
      if (results[6].status === "fulfilled") setContributions(results[6].value);
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  useEffect(() => { Promise.resolve().then(load); }, [id]);

  useEffect(() => {
    apiData<{ id: number; name: string; code: string }[]>("/earning-types?active_only=1").then(setEarningTypes).catch(() => undefined);
    apiData<{ id: number; name: string; code: string }[]>("/deduction-types?active_only=1").then(setDeductionTypes).catch(() => undefined);
    apiData<{ id: number; name: string; code: string }[]>("/contribution-types?active_only=1").then(setContributionTypes).catch(() => undefined);
  }, []);

  async function adjustSalary(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setSaving(true);
    const data = new FormData(event.currentTarget);
    try {
      await api(`/employees/${id}/salary`, {
        method: "POST",
        body: JSON.stringify({
          basic_salary: data.get("basic_salary"),
          effective_from: data.get("effective_from"),
          reason: data.get("reason"),
        }),
      });
      setSalaryOpen(false);
      await load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function assignEarning(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setSaving(true);
    const data = new FormData(event.currentTarget);
    try {
      await api(`/employees/${id}/earnings`, {
        method: "POST",
        body: JSON.stringify({
          earning_type_id: data.get("earning_type_id"),
          amount: data.get("amount") || null,
          percentage: data.get("percentage") || null,
          effective_from: data.get("effective_from"),
          effective_to: data.get("effective_to") || null,
        }),
      });
      setEarningOpen(false);
      await load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function assignItem(event: React.FormEvent<HTMLFormElement>, kind: "deductions" | "contributions") {
    event.preventDefault();
    setSaving(true);
    const data = new FormData(event.currentTarget);
    try {
      await api(`/employees/${id}/${kind}`, {
        method: "POST",
        body: JSON.stringify({
          [`${kind === "deductions" ? "deduction" : "contribution"}_type_id`]: data.get("type_id"),
          amount: data.get("amount") || null,
          percentage: data.get("percentage") || null,
          effective_from: data.get("effective_from"),
          effective_to: data.get("effective_to") || null,
        }),
      });
      if (kind === "deductions") setDeductionOpen(false);
      if (kind === "contributions") setContributionOpen(false);
      await load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  if (error && !employee) return <ErrorBanner message={error} />;
  if (!employee) return <Loading label="Loading employee record" />;

  const initials = employee.full_name.split(" ").map((part) => part[0]).slice(0, 2).join("");
  const basicMonthly = employee.current_salary ? Number(employee.current_salary.basic_salary) : null;
  const recurringEarnings = earnings.reduce((total, earning) => {
    const amount = Number(earning.amount ?? 0);
    const percentage = Number(earning.percentage ?? 0);
    if (amount > 0) return total + amount;
    if (percentage > 0 && basicMonthly) return total + (basicMonthly * percentage) / 100;
    return total;
  }, 0);
  const estimatedGross = (basicMonthly ?? 0) + recurringEarnings;

  return (
    <div>
      <Link href="/employees" className="mb-4 inline-flex items-center gap-1.5 text-xs font-semibold text-slate-500 hover:text-slate-800"><ArrowLeft size={14} /> Employee register</Link>

      <PageHeader
        eyebrow={`${employee.employee_number} · ${employee.employment.department?.name ?? "Unassigned"}`}
        title={employee.full_name}
        description={`${employee.employment.job_title ?? employee.employment.position?.title ?? "Employee"} · ${employee.employment.grade?.name ?? "No grade"} · ${employee.employment.branch?.name ?? ""}`}
        actions={
          <div className="flex flex-wrap gap-2">
            <span className="inline-flex items-center rounded-lg border border-slate-200 bg-white px-3 py-2 text-xs font-semibold text-slate-600"><StatusBadge status={employee.employment.status} /></span>
            {can("employee.update") ? <Link href={`/employees/${employee.id}/edit`} className={buttonSecondary}><Pencil size={14} /> Edit</Link> : null}
            {can("employee.salary.update") ? <button className={buttonSecondary} onClick={() => setSalaryOpen(true)}>Salary change</button> : null}
            {can("employee.salary.update") ? <button className={buttonPrimary} onClick={() => setEarningOpen(true)}><Plus size={15} /> Assign earning</button> : null}
            {can("employee.salary.update") ? <button className={buttonSecondary} onClick={() => setDeductionOpen(true)}><Plus size={14} /> Assign deduction</button> : null}
            {can("employee.salary.update") ? <button className={buttonSecondary} onClick={() => setContributionOpen(true)}><Plus size={14} /> Assign contribution</button> : null}
          </div>
        }
      />

      <div className="mb-5 flex items-center gap-4 rounded-xl border border-slate-200 bg-white p-5">
        <span className="grid h-16 w-16 place-items-center rounded-full bg-emerald-50 text-xl font-semibold text-emerald-700 ring-1 ring-emerald-100">{initials}</span>
        <div className="grid flex-1 gap-4 text-sm sm:grid-cols-2 lg:grid-cols-4">
          <Detail label="Employment date" value={date(employee.employment.date)} />
          <Detail label="Employment type" value={titleCase(employee.employment.type)} />
          <Detail label="Category" value={titleCase(employee.employment.employee_category)} />
          <Detail label="Basic salary" value={employee.current_salary ? money(employee.current_salary.basic_salary, employee.current_salary.currency) : "Restricted"} />
          <Detail label="Email" value={employee.email ?? "—"} />
          <Detail label="Phone" value={employee.phone ?? "—"} />
          <Detail label="TIN" value={employee.statutory?.tin ?? "—"} />
          <Detail label="SSNIT" value={employee.statutory?.ssnit_number ?? "—"} />
        </div>
      </div>

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="mb-4 flex flex-wrap gap-1 border-b border-slate-200">
        {[["overview", "Overview"], ["compensation", "Compensation"], ["leave", "Leave & loans"], ["history", "History"]].map(([key, label]) => (
          <button key={key} onClick={() => setTab(key)} className={`border-b-2 px-4 py-2.5 text-sm font-medium transition ${tab === key ? "border-emerald-600 text-emerald-700" : "border-transparent text-slate-500 hover:text-slate-800"}`}>{label}</button>
        ))}
      </div>

      {tab === "overview" ? (
        <div className="space-y-5">
          <Panel title="Current basic salary" subtitle="Effective basic pay used by the payroll engine for this employee.">
            <div className="grid gap-5 p-5 sm:grid-cols-2 lg:grid-cols-4">
              <div className="sm:col-span-2">
                <p className="text-[11px] font-semibold uppercase tracking-wide text-slate-400">Current basic</p>
                <p className="mt-1 text-3xl font-semibold tracking-tight text-slate-900 tabular-nums">
                  {employee.current_salary ? money(employee.current_salary.basic_salary, employee.current_salary.currency) : "Restricted"}
                </p>
                <p className="mt-1 text-xs text-slate-500">
                  {employee.current_salary ? `Effective from ${date(employee.current_salary.effective_from)}` : "Salary visibility is restricted for your role."}
                </p>
              </div>
              <Detail label="Annual basic" value={basicMonthly !== null ? money(basicMonthly * 12, employee.current_salary?.currency) : "—"} />
              <Detail
                label="Grade / step"
                value={`${employee.employment.grade?.name ?? "No grade"}${employee.employment.step ? ` · Step ${employee.employment.step.step_number}` : ""}`}
              />
              <Detail label="Recurring earnings" value={money(recurringEarnings, employee.current_salary?.currency)} />
              <Detail label="Estimated gross" value={money(estimatedGross, employee.current_salary?.currency)} />
              <Detail label="Payroll group" value={employee.employment.payroll_group?.name ?? "—"} />
              <Detail label="Status" value={titleCase(employee.employment.status)} />
            </div>
          </Panel>

          <div className="grid gap-5 lg:grid-cols-2">
            <Panel title="Employment information">
              <dl className="divide-y divide-slate-100">
              {[
                ["Date of birth", employee.date_of_birth ? date(employee.date_of_birth) : null],
                ["Section", employee.section],
                ["Rank / class", employee.rank_class],
                ["Trade union", employee.trade_union],
                ["Salary basis", employee.employment.is_timesheet_based ? "Approved timesheet hours" : "Fixed monthly salary"],
                ["Position", employee.employment.position?.title],
                ["Grade", employee.employment.grade?.name],
                ["Step", employee.employment.step?.step_number ? String(employee.employment.step.step_number) : null],
                ["Department", employee.employment.department?.name],
                ["Branch", employee.employment.branch?.name],
                ["Payroll group", employee.employment.payroll_group?.name],
                ["Bank", employee.banking?.bank_name],
                ["Account", employee.banking?.bank_account_number],
                ["Payment method", employee.banking?.payment_method],
                ["Tax residency", employee.statutory?.tax_residency],
                ["Pension provider", employee.statutory?.pension_provider],
              ].map(([label, value]) => (
                <div key={label} className="flex items-center justify-between gap-4 px-5 py-3 text-sm">
                  <dt className="text-slate-500">{label}</dt>
                  <dd className="text-right font-medium text-slate-800">{value || "—"}</dd>
                </div>
              ))}
            </dl>
          </Panel>
          <Panel title="Current compensation" subtitle="Recurring earnings configured for payroll">
            <div className="overflow-x-auto">
              <Table>
                <TableHeader><TableRow><TableHead >Component</TableHead><TableHead >Value</TableHead><TableHead >Effective</TableHead></TableRow></TableHeader>
                <TableBody>
                  {earnings.length === 0 ? <TableRow><TableCell  colSpan={3}>No recurring earnings assigned.</TableCell></TableRow> : earnings.map((earning) => (
                    <TableRow key={earning.id}>
                      <TableCell >{earning.earning_type?.name}<div className="text-xs text-slate-400">{earning.earning_type?.code}</div></TableCell>
                      <TableCell >{earning.amount ? money(earning.amount) : earning.percentage ? `${earning.percentage}%` : "—"}</TableCell>
                      <TableCell >{date(earning.effective_from)}{earning.effective_to ? <div className="text-xs text-slate-400">to {date(earning.effective_to)}</div> : null}</TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </div>
          </Panel>
          </div>
        </div>
      ) : null}

      {tab === "compensation" ? (
        <div className="grid gap-5 xl:grid-cols-2">
          <Panel title="Salary history" subtitle="Effective-dated; never overwritten">
            <div className="overflow-x-auto">
              <Table>
                <TableHeader><TableRow><TableHead >Effective</TableHead><TableHead >Grade / step</TableHead><TableHead className="text-right">Basic</TableHead><TableHead >Change</TableHead><TableHead >Reason</TableHead></TableRow></TableHeader>
                <TableBody>
                  {salaries.length === 0 ? <TableRow><TableCell  colSpan={5}>No salary history.</TableCell></TableRow> : salaries.map((row) => (
                    <TableRow key={row.id}>
                      <TableCell >{date(row.effective_from)}{row.effective_to ? <div className="text-xs text-slate-400">to {date(row.effective_to)}</div> : null}</TableCell>
                      <TableCell >{row.salary_grade?.name ?? row.job_grade?.name ?? "—"}{row.salary_step ?? row.legacy_salary_step?.step_number ? ` · Step ${row.salary_step ?? row.legacy_salary_step?.step_number}` : ""}</TableCell>
                      <TableCell className="text-right tabular-nums">{money(row.basic_salary, row.currency)}</TableCell>
                      <TableCell >{row.adjustment_percentage ? `${Number(row.adjustment_percentage).toFixed(2)}%` : "—"}</TableCell>
                      <TableCell >{row.reason ?? "—"}</TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </div>
          </Panel>
          <Panel title="Deductions" subtitle="Recurring and statutory deductions">
            <div className="overflow-x-auto">
              <Table>
                <TableHeader><TableRow><TableHead >Component</TableHead><TableHead >Value</TableHead><TableHead >Effective</TableHead><TableHead >Active</TableHead></TableRow></TableHeader>
                <TableBody>
                  {deductions.length === 0 ? <TableRow><TableCell  colSpan={4}>No deductions assigned.</TableCell></TableRow> : deductions.map((row) => (
                    <TableRow key={row.id}>
                      <TableCell >{row.deduction_type?.name}<div className="text-xs text-slate-400">{row.deduction_type?.code}</div></TableCell>
                      <TableCell >{row.amount ? money(row.amount) : row.percentage ? `${row.percentage}%` : "—"}</TableCell>
                      <TableCell >{date(row.effective_from ?? row.start_date)}{row.effective_to ?? row.end_date ? <div className="text-xs text-slate-400">to {date(row.effective_to ?? row.end_date)}</div> : null}</TableCell>
                      <TableCell >{row.is_active ? "Yes" : "No"}</TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </div>
          </Panel>
          <Panel title="Contributions" subtitle="Provident, welfare and other contribution items">
            <div className="overflow-x-auto">
              <Table>
                <TableHeader><TableRow><TableHead>Component</TableHead><TableHead>Value</TableHead><TableHead>Effective</TableHead><TableHead>Active</TableHead></TableRow></TableHeader>
                <TableBody>
                  {contributions.length === 0 ? <TableRow><TableCell colSpan={4}>No contributions assigned.</TableCell></TableRow> : contributions.map((row) => (
                    <TableRow key={row.id}>
                      <TableCell>{row.contribution_type?.name}<div className="text-xs text-slate-400">{row.contribution_type?.code}</div></TableCell>
                      <TableCell>{row.amount ? money(row.amount) : row.percentage ? `${row.percentage}%` : "—"}</TableCell>
                      <TableCell>{date(row.effective_from)}{row.effective_to ? <div className="text-xs text-slate-400">to {date(row.effective_to)}</div> : null}</TableCell>
                      <TableCell>{row.is_active ? "Yes" : "No"}</TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </div>
          </Panel>
        </div>
      ) : null}

      {tab === "leave" ? (
        <div className="grid gap-5 xl:grid-cols-2">
          <Panel title="Leave balances">
            <div className="divide-y divide-slate-100">
              {balances.length === 0 ? <p className="p-5 text-sm text-slate-500">No leave balances.</p> : balances.map((balance) => (
                <div key={balance.id} className="flex items-center justify-between px-5 py-3 text-sm">
                  <div><p className="font-medium text-slate-800">{balance.leave_type?.name}</p><p className="text-xs text-slate-400">{balance.year}</p></div>
                  <div className="text-right"><p className="text-lg font-semibold tabular-nums text-slate-900">{Number(balance.balance_days).toFixed(1)}</p><p className="text-[11px] text-slate-400">of {Number(balance.entitled_days).toFixed(1)} days</p></div>
                </div>
              ))}
            </div>
          </Panel>
          <Panel title="Loans and advances">
            <div className="divide-y divide-slate-100">
              {loans.length === 0 ? <p className="p-5 text-sm text-slate-500">No active loans.</p> : loans.map((loan) => (
                <div key={loan.id} className="px-5 py-3 text-sm">
                  <div className="flex items-center justify-between"><p className="font-medium text-slate-800">{loan.loan_number}</p><StatusBadge status={loan.status} /></div>
                  <div className="mt-1 flex justify-between text-xs text-slate-500"><span>{titleCase(loan.type)}</span><span>Balance {money(loan.balance)}</span></div>
                </div>
              ))}
            </div>
          </Panel>
        </div>
      ) : null}

      {tab === "history" ? (
        <Panel title="Employment history" subtitle="Every change is effective-dated and audited">
          <div className="overflow-x-auto">
            <Table>
              <TableHeader><TableRow><TableHead >Effective date</TableHead><TableHead >Event</TableHead><TableHead >Reason</TableHead></TableRow></TableHeader>
              <TableBody>
                {history.length === 0 ? <TableRow><TableCell  colSpan={3}>No recorded events.</TableCell></TableRow> : history.map((row) => (
                  <TableRow key={row.id}><TableCell >{date(row.effective_date)}</TableCell><TableCell >{titleCase(row.event_type)}</TableCell><TableCell >{row.reason ?? "—"}</TableCell></TableRow>
                ))}
              </TableBody>
            </Table>
          </div>
        </Panel>
      ) : null}

      <Modal open={salaryOpen} onClose={() => setSalaryOpen(false)} title="Record salary change" description="The current salary record is closed the day before this effective date." footer={
        <>
          <button className={buttonSecondary} onClick={() => setSalaryOpen(false)}>Cancel</button>
          <button className={buttonPrimary} form="salary-form" disabled={saving}>{saving ? "Saving…" : "Record change"}</button>
        </>
      }>
        <form id="salary-form" onSubmit={adjustSalary} className="space-y-4">
          <div><label className={label}>New basic salary (GHS)</label><input name="basic_salary" className={input} type="number" step="0.01" required defaultValue={employee.current_salary?.basic_salary} /></div>
          <div><label className={label}>Effective from</label><input name="effective_from" className={input} type="date" required defaultValue={new Date().toISOString().slice(0, 10)} /></div>
          <div><label className={label}>Reason</label><select name="reason" className={input}><option value="annual_review">Annual review</option><option value="promotion">Promotion</option><option value="market_adjustment">Market adjustment</option><option value="special_review">Special review</option></select></div>
        </form>
      </Modal>

      <Modal open={earningOpen} onClose={() => setEarningOpen(false)} title="Assign earning" description="Recurring earnings are evaluated by the payroll engine each period." footer={
        <>
          <button className={buttonSecondary} onClick={() => setEarningOpen(false)}>Cancel</button>
          <button className={buttonPrimary} form="earning-form" disabled={saving}>{saving ? "Saving…" : "Assign earning"}</button>
        </>
      }>
        <form id="earning-form" onSubmit={assignEarning} className="space-y-4">
          <div><label className={label}>Earning type</label><select name="earning_type_id" className={input} required>{earningTypes.map((type) => <option key={type.id} value={type.id}>{type.name} ({type.code})</option>)}</select></div>
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Fixed amount</label><input name="amount" className={input} type="number" step="0.01" min="0" /></div>
            <div><label className={label}>Percentage of basic</label><input name="percentage" className={input} type="number" step="0.01" min="0" max="100" /></div>
          </div>
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Effective from</label><input name="effective_from" className={input} type="date" required defaultValue={new Date().toISOString().slice(0, 10)} /></div>
            <div><label className={label}>Effective to</label><input name="effective_to" className={input} type="date" /></div>
          </div>
          <p className="text-xs text-slate-500">The effective dates must fall inside a configured payroll period.</p>
        </form>
      </Modal>

      <Modal open={deductionOpen} onClose={() => setDeductionOpen(false)} title="Assign deduction" description="Recurring deductions are evaluated by the payroll engine each period." footer={
        <>
          <button className={buttonSecondary} onClick={() => setDeductionOpen(false)}>Cancel</button>
          <button className={buttonPrimary} form="deduction-form" disabled={saving}>{saving ? "Saving…" : "Assign deduction"}</button>
        </>
      }>
        <form id="deduction-form" onSubmit={(event) => assignItem(event, "deductions")} className="space-y-4">
          <div><label className={label}>Deduction type</label><select name="type_id" className={input} required>{deductionTypes.map((type) => <option key={type.id} value={type.id}>{type.name} ({type.code})</option>)}</select></div>
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Fixed amount</label><input name="amount" className={input} type="number" step="0.01" min="0" /></div>
            <div><label className={label}>Percentage</label><input name="percentage" className={input} type="number" step="0.01" min="0" max="100" /></div>
          </div>
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Effective from</label><input name="effective_from" className={input} type="date" required defaultValue={new Date().toISOString().slice(0, 10)} /></div>
            <div><label className={label}>Effective to</label><input name="effective_to" className={input} type="date" /></div>
          </div>
          <p className="text-xs text-slate-500">The effective dates must fall inside a configured payroll period.</p>
        </form>
      </Modal>

      <Modal open={contributionOpen} onClose={() => setContributionOpen(false)} title="Assign contribution" description="Contribution items are deducted during payroll and reported separately." footer={
        <>
          <button className={buttonSecondary} onClick={() => setContributionOpen(false)}>Cancel</button>
          <button className={buttonPrimary} form="contribution-form" disabled={saving}>{saving ? "Saving…" : "Assign contribution"}</button>
        </>
      }>
        <form id="contribution-form" onSubmit={(event) => assignItem(event, "contributions")} className="space-y-4">
          <div><label className={label}>Contribution type</label><select name="type_id" className={input} required>{contributionTypes.map((type) => <option key={type.id} value={type.id}>{type.name} ({type.code})</option>)}</select></div>
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Fixed amount</label><input name="amount" className={input} type="number" step="0.01" min="0" /></div>
            <div><label className={label}>Percentage</label><input name="percentage" className={input} type="number" step="0.01" min="0" max="100" /></div>
          </div>
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Effective from</label><input name="effective_from" className={input} type="date" required defaultValue={new Date().toISOString().slice(0, 10)} /></div>
            <div><label className={label}>Effective to</label><input name="effective_to" className={input} type="date" /></div>
          </div>
          <p className="text-xs text-slate-500">The effective dates must fall inside a configured payroll period.</p>
        </form>
      </Modal>
    </div>
  );
}

function Detail({ label: fieldLabel, value }: { label: string; value: string }) {
  return (
    <div>
      <p className="text-[11px] font-semibold uppercase tracking-wide text-slate-400">{fieldLabel}</p>
      <p className="mt-0.5 font-medium text-slate-800">{value}</p>
    </div>
  );
}
