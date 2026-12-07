import type { Metadata } from "next";
import { ArrowRight, BookOpen, Check, ChevronRight, LifeBuoy } from "lucide-react";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Documentation",
  description:
    "How Sammedtech Payroll works: getting started, the workspace tour, the payroll cycle, statutory rules, accounting, reports, roles and troubleshooting.",
};

const toc = [
  { id: "getting-started", label: "Getting started" },
  { id: "workspace-tour", label: "Workspace tour" },
  { id: "payroll-cycle", label: "The payroll cycle" },
  { id: "employees", label: "Employees" },
  { id: "timesheets", label: "Timesheets" },
  { id: "leave", label: "Leave" },
  { id: "loans", label: "Loans & advances" },
  { id: "payroll-runs", label: "Payroll runs" },
  { id: "payroll-inputs", label: "Payroll inputs" },
  { id: "payslips", label: "Payslips" },
  { id: "statutory", label: "Statutory rules" },
  { id: "accounting", label: "Accounting" },
  { id: "budgets", label: "Budgets & analysis" },
  { id: "reports", label: "Reports" },
  { id: "audit", label: "Audit trail" },
  { id: "roles-permissions", label: "Roles & permissions" },
  { id: "data", label: "Import & export" },
  { id: "faq", label: "FAQ" },
  { id: "troubleshooting", label: "Troubleshooting" },
];

const payrollStages = [
  { stage: "Prepare", detail: "Approve time, leave and loans, then add one-off inputs for the period.", where: "Timesheets · Leave · Inputs" },
  { stage: "Calculate", detail: "Create the run, include employees and calculate gross, statutory and net pay.", where: "Payroll runs" },
  { stage: "Review", detail: "Compare against the previous period and inspect the variance before approval.", where: "Payroll runs" },
  { stage: "Approve", detail: "Move the run through the approval step. Approved figures are locked.", where: "Payroll runs" },
  { stage: "Post", detail: "Write balanced double-entry lines to the ledger, ready for the trial balance.", where: "Accounting" },
  { stage: "Report", detail: "Generate payslips, statutory returns and period reports for the file.", where: "Payslips · Reports" },
];

function Section({ id, title, intro, children }: { id: string; title: string; intro?: string; children: React.ReactNode }) {
  return (
    <section id={id} className="scroll-mt-24 border-t border-slate-200/80 py-10 first:border-t-0 first:pt-0 first:pb-10">
      <h2 className="text-2xl font-semibold tracking-[-0.02em] text-slate-950">{title}</h2>
      {intro ? <p className="mt-3 text-[14px] leading-relaxed text-slate-600">{intro}</p> : null}
      <div className="mt-5 space-y-4 text-[13.5px] leading-relaxed text-slate-600">{children}</div>
    </section>
  );
}

function Callout({ title, children }: { title: string; children: React.ReactNode }) {
  return (
    <div className="rounded-xl border border-emerald-200/80 bg-emerald-50/70 px-5 py-4">
      <p className="text-[11px] font-semibold uppercase tracking-[0.14em] text-emerald-800">{title}</p>
      <div className="mt-1.5 text-[13px] leading-relaxed text-emerald-950/80">{children}</div>
    </div>
  );
}

function Steps({ items }: { items: string[] }) {
  return (
    <ol className="space-y-3">
      {items.map((item, index) => (
        <li key={item} className="flex gap-3">
          <span className="grid h-6 w-6 shrink-0 place-items-center rounded-full bg-emerald-100 text-[11px] font-bold text-emerald-800">
            {index + 1}
          </span>
          <span className="pt-0.5">{item}</span>
        </li>
      ))}
    </ol>
  );
}

export default function DocumentationPage() {
  return (
    <>
      <div className="border-b border-slate-900/[0.06] bg-white/50">
        <div className="mx-auto max-w-6xl px-5 py-14 sm:px-8 sm:py-16">
          <nav className="flex items-center gap-1.5 text-[11px] font-medium text-slate-500" aria-label="Breadcrumb">
            <Link href="/" className="hover:text-slate-900">
              Home
            </Link>
            <ChevronRight size={12} />
            <span className="text-slate-800">Documentation</span>
          </nav>
          <p className="mt-6 inline-flex items-center gap-2 rounded-full border border-slate-200 bg-white px-3 py-1 text-[11px] font-semibold uppercase tracking-[0.16em] text-slate-600">
            <BookOpen size={12} /> The full guide
          </p>
          <h1 className="mt-4 max-w-3xl text-4xl font-semibold leading-[1.05] tracking-[-0.035em] text-slate-950 sm:text-5xl">
            Everything you need to run the workspace.
          </h1>
          <p className="mt-4 max-w-2xl text-[15px] leading-relaxed text-slate-600">
            Start with the tour, follow the payroll cycle, and use the module sections when you need the detail. Each area follows the
            active organization and your role permissions.
          </p>
          <div className="mt-6 flex flex-wrap gap-2">
            {["Getting started", "Payroll cycle", "Statutory", "Reports", "FAQ"].map((label) => {
              const match = toc.find((item) => item.label === label);
              return (
                <Link
                  key={label}
                  href={`/doc#${match?.id ?? "getting-started"}`}
                  className="rounded-full border border-slate-300 bg-white px-3 py-1.5 text-[12px] font-medium text-slate-700 transition hover:border-emerald-300 hover:text-emerald-800"
                >
                  {label}
                </Link>
              );
            })}
          </div>
        </div>
      </div>

      <div className="mx-auto max-w-6xl px-5 py-12 sm:px-8 sm:py-16">
        <div className="grid grid-cols-1 gap-10 lg:grid-cols-[220px_1fr] lg:gap-14">
          <aside className="hidden lg:block">
            <nav className="sticky top-24 space-y-0.5" aria-label="On this page">
              <p className="mb-2 px-3 text-[10px] font-semibold uppercase tracking-[0.16em] text-slate-400">On this page</p>
              {toc.map((item) => (
                <a
                  key={item.id}
                  href={`#${item.id}`}
                  className="block rounded-lg px-3 py-1.5 text-[12.5px] text-slate-600 transition hover:bg-white hover:text-emerald-800"
                >
                  {item.label}
                </a>
              ))}
            </nav>
          </aside>

          <div className="min-w-0">
            <div className="mb-8 rounded-xl border border-slate-200 bg-white px-5 py-4 lg:hidden">
              <p className="mb-2 text-[10px] font-semibold uppercase tracking-[0.16em] text-slate-400">On this page</p>
              <div className="flex flex-wrap gap-1.5">
                {toc.map((item) => (
                  <a
                    key={item.id}
                    href={`#${item.id}`}
                    className="rounded-full border border-slate-200 px-2.5 py-1 text-[11px] text-slate-600"
                  >
                    {item.label}
                  </a>
                ))}
              </div>
            </div>

            <Section
              id="getting-started"
              title="Getting started"
              intro="Your administrator creates the account and assigns the organizations and roles you can use. From there, a first payroll takes four steps."
            >
              <Steps
                items={[
                  "Sign in with the account you were given, then choose the organization you are working in. Every screen is scoped to that organization.",
                  "Add employees, compensation and payment details, or import them from a CSV template. Check contracts and statutory categories as you go.",
                  "Review the statutory rules for the period. PAYE bands and SSNIT tiers are effective-dated, so confirm the version that applies.",
                  "Create the first payroll run, calculate it, review the figures and move it through approval. Posting writes the ledger entry.",
                ]}
              />
              <Callout title="A note on organizations">
                The organization selector sits in the workspace header. Switching organizations changes the records, reports and
                permissions you see; it never changes the data itself.
              </Callout>
            </Section>

            <Section
              id="workspace-tour"
              title="Workspace tour"
              intro="The navigation mirrors the way payroll work moves through a business. Only the areas your role permits are shown."
            >
              <div className="overflow-hidden rounded-xl border border-slate-200">
                <table className="w-full border-collapse text-left text-[12.5px]">
                  <thead>
                    <tr className="bg-slate-50 text-[10px] uppercase tracking-wide text-slate-500">
                      <th className="border-b border-slate-200 px-4 py-2.5 font-semibold">Group</th>
                      <th className="border-b border-slate-200 px-4 py-2.5 font-semibold">What lives there</th>
                    </tr>
                  </thead>
                  <tbody>
                    {[
                      ["Overview", "Dashboard, period status and the numbers that need attention."],
                      ["Workforce", "Employees, timesheets, leave, loans and advances."],
                      ["Payroll", "Payroll runs, payslips and period inputs."],
                      ["Finance", "Accounting, analytic dimensions and budgets."],
                      ["Compliance", "Statutory rules, reports and the audit trail."],
                      ["Administration", "Data import and export, users and roles."],
                    ].map(([group, detail]) => (
                      <tr key={group} className="border-b border-slate-100 last:border-0">
                        <td className="whitespace-nowrap px-4 py-3 font-semibold text-slate-900">{group}</td>
                        <td className="px-4 py-3 text-slate-600">{detail}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </Section>

            <Section
              id="payroll-cycle"
              title="The payroll cycle"
              intro="A payroll run is the single source of truth for its calculation, its ledger entry and its reports. The cycle is the same every period."
            >
              <div className="overflow-hidden rounded-xl border border-slate-200">
                <table className="w-full border-collapse text-left text-[12.5px]">
                  <thead>
                    <tr className="bg-slate-50 text-[10px] uppercase tracking-wide text-slate-500">
                      <th className="border-b border-slate-200 px-4 py-2.5 font-semibold">Stage</th>
                      <th className="border-b border-slate-200 px-4 py-2.5 font-semibold">What happens</th>
                      <th className="border-b border-slate-200 px-4 py-2.5 font-semibold">Where</th>
                    </tr>
                  </thead>
                  <tbody>
                    {payrollStages.map((row) => (
                      <tr key={row.stage} className="border-b border-slate-100 last:border-0">
                        <td className="whitespace-nowrap px-4 py-3 font-semibold text-slate-900">{row.stage}</td>
                        <td className="px-4 py-3 text-slate-600">{row.detail}</td>
                        <td className="whitespace-nowrap px-4 py-3 text-[11px] text-slate-500">{row.where}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
              <Callout title="Reversals, not deletions">
                A posted run is part of the audit trail. If something is wrong, reverse it and run again; the original calculation stays
                visible with its reason.
              </Callout>
            </Section>

            <Section
              id="employees"
              title="Employees"
              intro="An employee profile connects the person, their contract and the accounts used to pay them."
            >
              <ul className="space-y-2">
                {[
                  "Personal and contact details, staff number, department and job title.",
                  "Contract dates, pay basis, basic pay and recurring compensation.",
                  "Bank or mobile money details used for payment, with controlled visibility.",
                  "Statutory category, SSNIT number and tax identification where required.",
                  "Compensation history, so a change in pay is a dated record rather than an overwrite.",
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check size={14} className="mt-0.5 shrink-0 text-emerald-600" />
                    {item}
                  </li>
                ))}
              </ul>
              <p>
                Employees can be imported from a CSV template on the data page. Validation runs before anything is saved, and the import
                is recorded in the audit trail.
              </p>
            </Section>

            <Section
              id="timesheets"
              title="Timesheets"
              intro="Time capture feeds payroll instead of being retyped into it. Approved hours become the basis for the period."
            >
              <p>
                Enter time per employee and period, or import it. Overtime and allowances are flagged as they are captured, then approved
                before they can enter a run. A rejected timesheet never reaches payroll.
              </p>
              <ul className="space-y-2">
                {[
                  "Regular hours, overtime and shift allowances in one entry.",
                  "Approval by the responsible manager before the payroll cut-off.",
                  "Period locking, so approved time cannot change after calculation.",
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check size={14} className="mt-0.5 shrink-0 text-emerald-600" />
                    {item}
                  </li>
                ))}
              </ul>
            </Section>

            <Section
              id="leave"
              title="Leave"
              intro="Leave balances and applications stay connected to the pay period, including unpaid leave that affects net pay."
            >
              <p>
                Define leave types and accrual rules, then let employees or HR record applications. Approved leave updates balances and
                is visible when the payroll run is prepared. Unpaid days are handled through the run rather than a manual deduction.
              </p>
            </Section>

            <Section
              id="loans"
              title="Loans & advances"
              intro="Staff loans and salary advances are issued once and recovered through scheduled payroll deductions."
            >
              <Steps
                items={[
                  "Record the loan or advance, its amount, start period and number of instalments.",
                  "The schedule shows what should be recovered each period and the outstanding balance.",
                  "Each payroll run recovers the scheduled amount and updates the balance.",
                  "Settle or write off the balance with a reason, which is kept in the audit trail.",
                ]}
              />
            </Section>

            <Section
              id="payroll-runs"
              title="Payroll runs"
              intro="The run is where the period comes together: employees, inputs, statutory calculation and approval."
            >
              <ul className="space-y-2">
                {[
                  "Create a run for a period and organization, then include the employees it covers.",
                  "Calculation produces gross pay, statutory contributions, deductions and net pay per employee.",
                  "The review screen compares the run with the previous period and highlights variances.",
                  "Approval locks the figures. Posting writes balanced entries to the ledger.",
                  "Reversal is available with a reason and keeps the original run intact.",
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check size={14} className="mt-0.5 shrink-0 text-emerald-600" />
                    {item}
                  </li>
                ))}
              </ul>
            </Section>

            <Section
              id="payroll-inputs"
              title="Payroll inputs"
              intro="Inputs carry the things that change from period to period, without touching the employee's base record."
            >
              <p>
                Bonuses, allowances, overtime, deductions and adjustments are entered per employee and period, or imported in bulk. Each
                input has a type and a reason, so the payslip and the audit trail explain where the number came from.
              </p>
              <Callout title="Recurring vs one-off">
                Use employee compensation for amounts that repeat every period. Use payroll inputs for anything that belongs to a single
                run.
              </Callout>
            </Section>

            <Section
              id="payslips"
              title="Payslips"
              intro="Payslips are generated from an approved run, so what an employee sees always matches what was posted."
            >
              <p>
                The payslip shows earnings, statutory deductions, other deductions and net pay for the period, alongside year-to-date
                figures where relevant. Payslips can be printed or shared as a document, and each one belongs to its run.
              </p>
            </Section>

            <Section
              id="statutory"
              title="Statutory rules"
              intro="PAYE and SSNIT live in a rules engine with effective dates, rather than in the payroll code."
            >
              <div className="overflow-hidden rounded-xl border border-slate-200">
                <table className="w-full border-collapse text-left text-[12.5px]">
                  <thead>
                    <tr className="bg-slate-50 text-[10px] uppercase tracking-wide text-slate-500">
                      <th className="border-b border-slate-200 px-4 py-2.5 font-semibold">Rule</th>
                      <th className="border-b border-slate-200 px-4 py-2.5 font-semibold">What you maintain</th>
                      <th className="border-b border-slate-200 px-4 py-2.5 font-semibold">Applies from</th>
                    </tr>
                  </thead>
                  <tbody>
                    {[
                      ["PAYE", "Income tax bands and the reliefs that apply to them.", "A chosen effective date"],
                      ["SSNIT Tier 1", "Employer and employee contribution rates on the basic salary.", "A chosen effective date"],
                      ["SSNIT Tier 2", "Employer contribution to the occupational scheme.", "A chosen effective date"],
                      ["Tier 3", "Voluntary contributions recorded against the employee.", "A chosen effective date"],
                    ].map(([rule, detail, from]) => (
                      <tr key={rule} className="border-b border-slate-100 last:border-0">
                        <td className="whitespace-nowrap px-4 py-3 font-semibold text-slate-900">{rule}</td>
                        <td className="px-4 py-3 text-slate-600">{detail}</td>
                        <td className="whitespace-nowrap px-4 py-3 text-[11px] text-slate-500">{from}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
              <p>
                A calculation uses the rule version in force on the period it covers, so re-running an old period does not silently
                change history. Statutory returns are produced from approved runs.
              </p>
            </Section>

            <Section
              id="accounting"
              title="Accounting"
              intro="Payroll and the general ledger are the same system, so the cost reaches the books without a manual journal."
            >
              <p>
                The chart of accounts and account groups define where payroll costs and liabilities land. Posting a run creates balanced
                double-entry lines for wages, statutory liabilities and net pay. Journals and cash and bank records are available for
                adjustments, and analytic dimensions carry cost by department or project.
              </p>
              <ul className="space-y-2">
                {[
                  "Chart of accounts and account groups.",
                  "Payroll posting with balanced debits and credits.",
                  "Journals for adjustments, with a reason.",
                  "Cash and bank records for payments.",
                  "Analytic dimensions for management reporting.",
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check size={14} className="mt-0.5 shrink-0 text-emerald-600" />
                    {item}
                  </li>
                ))}
              </ul>
            </Section>

            <Section
              id="budgets"
              title="Budgets & analysis"
              intro="Plan the people cost, then compare it with what the runs actually posted."
            >
              <p>
                Set budgets by period and dimension, then read variance against actual payroll cost. Because the figures come from
                posted runs, the comparison does not depend on a separate spreadsheet.
              </p>
            </Section>

            <Section
              id="reports"
              title="Reports"
              intro="Six views cover the period from the individual payslip to the trial balance. Every report follows the active organization, the period and your permissions."
            >
              <div className="grid grid-cols-1 gap-2.5 sm:grid-cols-2">
                {[
                  ["Payroll register", "Every payslip in the period, by organization and department."],
                  ["Statutory returns", "PAYE and SSNIT contributions ready to file."],
                  ["Employee cost", "Gross pay, employer contributions and headcount by period."],
                  ["Trial balance", "Debits and credits per account after posting."],
                  ["Budget vs actual", "Payroll spend against the budget you set."],
                  ["Audit trail", "Who changed what, when and from where."],
                ].map(([title, body]) => (
                  <div key={title} className="rounded-xl border border-slate-200 bg-white p-4">
                    <p className="text-[13px] font-semibold text-slate-900">{title}</p>
                    <p className="mt-1 text-[12px] leading-relaxed text-slate-500">{body}</p>
                  </div>
                ))}
              </div>
              <p>Reports can be exported to CSV for the accountant or the file. Emailing and delivery of statutory returns is handled outside the workspace.</p>
            </Section>

            <Section
              id="audit"
              title="Audit trail"
              intro="The audit trail records the changes that matter: who did it, what changed, when, and from where."
            >
              <p>
                Imports, payroll inputs, approvals, postings and reversals all leave a record. Combined with role-based permissions, this
                means a figure can be traced back to the person and document that produced it.
              </p>
            </Section>

            <Section
              id="roles-permissions"
              title="Roles & permissions"
              intro="Permissions follow the module.action.scope convention, so access is specific rather than all-or-nothing."
            >
              <ul className="space-y-2">
                {[
                  "Viewing, creating, updating and deleting are separate permissions.",
                  "Scopes limit a permission to the organization or records a role should reach.",
                  "Navigation only shows modules a user may use.",
                  "Users are linked to the organizations they can open.",
                  "Administrators assign roles and can revoke access without touching payroll data.",
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check size={14} className="mt-0.5 shrink-0 text-emerald-600" />
                    {item}
                  </li>
                ))}
              </ul>
              <p>If an action is missing, ask your administrator to confirm the role. A permission can be added without changing the rest of the workspace.</p>
            </Section>

            <Section
              id="data"
              title="Import & export"
              intro="Get existing records in, and take reports out, without losing the trail."
            >
              <p>
                Imports use column templates and are validated before saving. Rows that fail validation are reported with the reason, and
                nothing is applied until the file is clean. Exports produce CSV files from reports, scoped to what your role can see.
              </p>
            </Section>

            <Section
              id="faq"
              title="Frequently asked questions"
              intro="Quick answers about accounts, organizations and the way the system fits together."
            >
              <div className="space-y-2.5">
                {[
                  ["Do we need to install anything?", "No. The workspace runs in a modern browser. Sign in and choose an organization."],
                  ["Can one account see several organizations?", "Yes, if your administrator links them. The organization selector switches the whole workspace."],
                  ["Is payroll posted to accounting?", "Yes. Posting a run writes balanced double-entry lines, which then appear in the trial balance."],
                  ["Can we change a posted run?", "Reverse it with a reason and create a corrected run. The original stays in the audit trail."],
                  ["Does it handle Ghanaian statutory rules?", "Yes. PAYE and SSNIT are effective-dated rules, and returns are generated from approved runs."],
                  ["Who creates accounts?", "Your business administrator. They assign roles and organizations to each user."],
                ].map(([question, answer]) => (
                  <details key={question} className="group rounded-xl border border-slate-200 bg-white px-4 py-1">
                    <summary className="flex cursor-pointer list-none items-center justify-between gap-4 py-3 text-[13px] font-semibold text-slate-900 [&::-webkit-details-marker]:hidden">
                      {question}
                      <ChevronRight size={14} className="shrink-0 text-slate-400 transition group-open:rotate-90" />
                    </summary>
                    <p className="pb-3 text-[12.5px] leading-relaxed text-slate-600">{answer}</p>
                  </details>
                ))}
              </div>
            </Section>

            <Section
              id="troubleshooting"
              title="Troubleshooting"
              intro="A few checks before you contact your administrator."
            >
              <div className="space-y-4">
                {[
                  [
                    "An employee is missing from a run",
                    "Confirm the employee is active, belongs to the organization you are working in and has an effective compensation record for the period.",
                  ],
                  [
                    "A statutory figure looks wrong",
                    "Check which rule version applies to the period and whether the employee's statutory category is set correctly. Recalculate the run after correcting the input.",
                  ],
                  [
                    "A permission is missing",
                    "Your role may allow viewing but not creating. Ask the administrator to review the module.action.scope grant for your role.",
                  ],
                  [
                    "A report is empty",
                    "Reports follow the active organization and period. Switch to the right organization and widen the date range.",
                  ],
                  [
                    "An import is rejected",
                    "Read the row errors, correct the file and upload it again. Imports are all-or-nothing, so a clean file applies in one step.",
                  ],
                ].map(([title, body]) => (
                  <div key={title} className="rounded-xl border border-slate-200 bg-white p-4">
                    <p className="text-[13px] font-semibold text-slate-900">{title}</p>
                    <p className="mt-1 text-[12.5px] leading-relaxed text-slate-600">{body}</p>
                  </div>
                ))}
              </div>

              <div className="mt-8 flex flex-col gap-3 rounded-2xl border border-slate-200 bg-white p-5 sm:flex-row sm:items-center sm:justify-between">
                <div className="flex items-center gap-3">
                  <span className="grid h-9 w-9 place-items-center rounded-full bg-emerald-50 text-emerald-700">
                    <LifeBuoy size={16} />
                  </span>
                  <div>
                    <p className="text-[13px] font-semibold text-slate-900">Still stuck?</p>
                    <p className="text-[12px] text-slate-500">Your administrator can check roles, organization access and the audit trail.</p>
                  </div>
                </div>
                <Link
                  href="/dashboard"
                  className="inline-flex items-center justify-center gap-2 rounded-full bg-[#0c3a2b] px-4 py-2 text-[13px] font-semibold text-white transition hover:bg-emerald-800"
                >
                  Open the app
                  <ArrowRight size={14} />
                </Link>
              </div>
            </Section>
          </div>
        </div>
      </div>
    </>
  );
}
