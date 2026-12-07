import {
  ArrowRight,
  CalendarDays,
  ChartNoAxesCombined,
  Check,
  ChevronDown,
  Clock3,
  FileBarChart2,
  FileSpreadsheet,
  Fingerprint,
  HandCoins,
  Landmark,
  Layers,
  ReceiptText,
  ScrollText,
  ShieldCheck,
  UploadCloud,
  Users,
  Wallet,
} from "lucide-react";
import type { LucideIcon } from "lucide-react";
import Link from "next/link";

const productFeatures: { icon: LucideIcon; title: string; body: string; points: string[] }[] = [
  {
    icon: Wallet,
    title: "Run payroll with confidence",
    body: "Calculate monthly, bi-weekly or one-off payrolls for every organization, with review and approval built into the run.",
    points: ["Multiple pay periods", "Review and approval stages", "Recalculation and reversals"],
  },
  {
    icon: Clock3,
    title: "Track the time that matters",
    body: "Capture timesheets, overtime and allowances so every approved hour reaches the right payslip.",
    points: ["Timesheet approval", "Overtime handling", "Period payroll inputs"],
  },
  {
    icon: CalendarDays,
    title: "Keep leave and advances together",
    body: "Leave balances, applications and loan schedules live in the same system that calculates and pays them.",
    points: ["Leave balances", "Loan schedules", "Repayment tracking"],
  },
  {
    icon: ShieldCheck,
    title: "Stay statutory-ready",
    body: "Maintain PAYE bands and SSNIT tiers with effective dates, then generate returns from posted payroll.",
    points: ["Effective-dated rules", "PAYE and SSNIT", "Return exports"],
  },
  {
    icon: Landmark,
    title: "Keep the books balanced",
    body: "Every posted payroll run writes balanced double-entry lines to the ledger, with budgets and dimensions for analysis.",
    points: ["Chart of accounts", "Budgets", "Analytic dimensions"],
  },
  {
    icon: FileBarChart2,
    title: "Close with clear reports",
    body: "Move from a single payslip to the full period in a few clicks, with exports your accountant can use.",
    points: ["Six report views", "Organization and period filters", "CSV export"],
  },
];

const modules: { icon: LucideIcon; title: string; body: string; meta: string; href: string }[] = [
  {
    icon: Users,
    title: "Employees",
    body: "Employee records, contracts, bank details and compensation history in one profile.",
    meta: "Records · Contracts · Bank details",
    href: "/doc#employees",
  },
  {
    icon: Clock3,
    title: "Timesheets",
    body: "Capture regular hours, overtime and allowances with approvals before payroll.",
    meta: "Timesheets · Overtime · Approval",
    href: "/doc#timesheets",
  },
  {
    icon: CalendarDays,
    title: "Leave",
    body: "Leave types, balances, applications and approvals that flow into the pay period.",
    meta: "Types · Balances · Approvals",
    href: "/doc#leave",
  },
  {
    icon: HandCoins,
    title: "Loans & advances",
    body: "Issue staff advances and loans with schedules repaid automatically through payroll.",
    meta: "Advances · Schedules · Repayments",
    href: "/doc#loans",
  },
  {
    icon: Wallet,
    title: "Payroll runs",
    body: "Create a run, include employees, review variances, calculate, approve and post.",
    meta: "Draft · Calculate · Approve",
    href: "/doc#payroll-runs",
  },
  {
    icon: ReceiptText,
    title: "Payslips",
    body: "Generate payslips from posted runs and give every earner their own record.",
    meta: "Generate · Print · Employee view",
    href: "/doc#payslips",
  },
  {
    icon: UploadCloud,
    title: "Payroll inputs",
    body: "Bonuses, allowances, deductions and adjustments entered or imported per period.",
    meta: "Allowances · Deductions · Import",
    href: "/doc#payroll-inputs",
  },
  {
    icon: ShieldCheck,
    title: "Statutory rules",
    body: "Maintain tax bands and contribution tiers with the dates they apply from.",
    meta: "PAYE · SSNIT · Effective dates",
    href: "/doc#statutory",
  },
  {
    icon: Landmark,
    title: "Accounting",
    body: "Chart of accounts, journals, budgets and analytic dimensions for every cost.",
    meta: "Ledger · Journals · Dimensions",
    href: "/doc#accounting",
  },
  {
    icon: ChartNoAxesCombined,
    title: "Budgets & analysis",
    body: "Set budgets and compare payroll spend by organization, department or project.",
    meta: "Budgets · Variance · Dimensions",
    href: "/doc#budgets",
  },
  {
    icon: FileSpreadsheet,
    title: "Reports",
    body: "Payroll, statutory, cost, trial balance, variance and audit views with CSV export.",
    meta: "Filters · Export · Audit",
    href: "/doc#reports",
  },
  {
    icon: ScrollText,
    title: "Audit & access",
    body: "Granular permissions and an audit trail over every change and calculation.",
    meta: "Roles · Permissions · History",
    href: "/doc#audit",
  },
];

const workflow = [
  {
    step: "01",
    title: "Set up the organization",
    body: "Add your organization, employees, compensation and statutory rules. Import existing records when you start.",
  },
  {
    step: "02",
    title: "Collect time and inputs",
    body: "Approve timesheets, leave and loans, then land bonuses, allowances and deductions in the next payroll run.",
  },
  {
    step: "03",
    title: "Calculate, review and approve",
    body: "Calculate the run, compare it with the previous period, review variances and move it through approval.",
  },
  {
    step: "04",
    title: "Post, pay and report",
    body: "Post balanced entries to the ledger, generate payslips and statutory returns, then export the period.",
  },
];

const reports = [
  {
    title: "Payroll register",
    body: "Every payslip in the period, by organization and department.",
  },
  {
    title: "Statutory returns",
    body: "PAYE and SSNIT contributions ready to file.",
  },
  {
    title: "Employee cost",
    body: "Gross pay, employer contributions and headcount by period.",
  },
  {
    title: "Trial balance",
    body: "Debits and credits per account after posting.",
  },
  {
    title: "Budget vs actual",
    body: "Payroll spend against the budget you set.",
  },
  {
    title: "Audit trail",
    body: "Who changed what, when and from where.",
  },
];

const roles = [
  {
    initials: "PO",
    name: "Payroll officer",
    body: "Runs the pay cycle from inputs to approved payslips.",
    tags: ["Payroll", "Payslips", "Inputs"],
    tone: "bg-emerald-100 text-emerald-800",
  },
  {
    initials: "HM",
    name: "HR manager",
    body: "Keeps people, time and leave records current.",
    tags: ["Employees", "Leave", "Reports"],
    tone: "bg-sky-100 text-sky-800",
  },
  {
    initials: "FL",
    name: "Finance lead",
    body: "Owns the ledger, budgets and period reporting.",
    tags: ["Accounting", "Budgets", "Reports"],
    tone: "bg-amber-100 text-amber-800",
  },
  {
    initials: "AD",
    name: "Administrator",
    body: "Controls access, statutory setup and organization settings.",
    tags: ["Users", "Roles", "Statutory"],
    tone: "bg-violet-100 text-violet-800",
  },
];

const faqs = [
  {
    question: "Who can use Sammedtech Payroll?",
    answer:
      "It is built for teams that run payroll in Ghana — from a single company to a group that manages several organizations. Your administrator creates accounts, assigns roles and decides which organizations each person can see.",
  },
  {
    question: "Do we need to install anything?",
    answer:
      "No. Sammedtech Payroll runs in the browser. Sign in from any modern device, pick the organization you are working in and continue exactly where you left off.",
  },
  {
    question: "Can we manage more than one organization?",
    answer:
      "Yes. The workspace is multi-organization by design. Users switch between the organizations they are linked to, and every document, report and permission follows the active organization.",
  },
  {
    question: "Does it handle Ghanaian statutory returns?",
    answer:
      "Yes. PAYE bands and SSNIT tiers are maintained as effective-dated rules. Approved payroll calculates the contributions and produces the returns you file, straight from the same records that paid the employee.",
  },
  {
    question: "Does payroll post to accounting?",
    answer:
      "Every posted payroll run writes balanced double-entry lines to the ledger. That means the payroll report, the trial balance and the budgets all agree without a separate reconciliation exercise.",
  },
  {
    question: "Can we import our existing data?",
    answer:
      "Employee records and payroll inputs can be imported from CSV using the templates in the workspace. Imports are validated and recorded in the audit trail so you can see exactly what changed.",
  },
  {
    question: "How is access controlled?",
    answer:
      "Permissions follow the module.action.scope convention. Viewing, creating, updating and deleting are separate permissions, and users only see the organizations they are linked to. Each person gets a focused workspace.",
  },
  {
    question: "How do we get an account?",
    answer:
      "Accounts are created by your business administrator. If your organization already uses Sammedtech Payroll, sign in with the account you were given and open the app.",
  },
];

function Eyebrow({ children }: { children: React.ReactNode }) {
  return <p className="text-[11px] font-semibold uppercase tracking-[0.24em] text-emerald-700">{children}</p>;
}

function SectionHeading({
  eyebrow,
  title,
  body,
  className,
}: {
  eyebrow: string;
  title: React.ReactNode;
  body?: string;
  className?: string;
}) {
  return (
    <div className={className ?? "max-w-2xl"}>
      <Eyebrow>{eyebrow}</Eyebrow>
      <h2 className="mt-3 text-3xl font-semibold leading-tight tracking-[-0.03em] text-slate-950 sm:text-4xl">{title}</h2>
      {body ? <p className="mt-4 text-[15px] leading-relaxed text-slate-600">{body}</p> : null}
    </div>
  );
}

export default function MarketingHomePage() {
  return (
    <>
      {/* Hero */}
      <section className="relative overflow-hidden">
        <div
          aria-hidden
          className="pointer-events-none absolute inset-0 bg-[radial-gradient(circle_at_18%_8%,rgba(16,185,129,0.12),transparent_38%),radial-gradient(circle_at_88%_22%,rgba(15,61,46,0.10),transparent_34%)]"
        />
        <div
          aria-hidden
          className="pointer-events-none absolute inset-x-0 top-0 h-px bg-gradient-to-r from-transparent via-emerald-800/20 to-transparent"
        />
        <div className="relative mx-auto max-w-6xl px-5 pb-16 pt-16 sm:px-8 sm:pt-24 lg:pb-24">
          <div className="grid grid-cols-1 items-center gap-14 lg:grid-cols-[1.02fr_0.98fr] lg:gap-10">
            <div className="animate-rise min-w-0">
              <p className="inline-flex items-center gap-2 rounded-full border border-emerald-900/10 bg-white/70 px-3 py-1.5 text-[11px] font-semibold uppercase tracking-[0.18em] text-emerald-800 shadow-sm">
                <span className="h-1.5 w-1.5 rounded-full bg-emerald-500" />
                Payroll · People · Compliance
              </p>
              <h1 className="mt-6 text-[2.85rem] font-semibold leading-[0.98] tracking-[-0.045em] text-[#0b1f18] sm:text-6xl lg:text-[4.1rem]">
                Run payroll.
                <br />
                Keep the books.
              </h1>
              <p className="mt-6 max-w-xl text-[15px] leading-relaxed text-slate-600 sm:text-base">
                Sammedtech Payroll is a multi-organization payroll, workforce and accounting workspace for businesses in Ghana. Collect
                time, calculate pay, file statutory returns and post the journal — all from one system.
              </p>
              <div className="mt-8 flex flex-wrap items-center gap-3">
                <Link
                  href="/dashboard"
                  className="inline-flex items-center gap-2 rounded-full bg-[#0c3a2b] px-5 py-3 text-sm font-semibold text-white shadow-sm transition hover:bg-emerald-800"
                >
                  Open the app
                  <ArrowRight size={15} />
                </Link>
                <Link
                  href="/doc"
                  className="inline-flex items-center gap-2 rounded-full border border-slate-300 bg-white/70 px-5 py-3 text-sm font-semibold text-slate-800 transition hover:border-slate-400 hover:bg-white"
                >
                  Read the documentation
                </Link>
              </div>
              <ul className="mt-8 grid max-w-xl grid-cols-1 gap-x-6 gap-y-2.5 text-[13px] text-slate-600 sm:grid-cols-2">
                {[
                  "Built for businesses in Ghana",
                  "PAYE and SSNIT ready",
                  "Role-based access",
                  "Multi-organization by design",
                ].map((item) => (
                  <li key={item} className="flex items-center gap-2">
                    <span className="grid h-4 w-4 place-items-center rounded-full bg-emerald-100 text-emerald-700">
                      <Check size={10} strokeWidth={3} />
                    </span>
                    {item}
                  </li>
                ))}
              </ul>
            </div>

            {/* Product preview */}
            <div className="animate-rise animate-rise-delay relative mx-auto w-full min-w-0 max-w-[540px]" aria-hidden>
              <div className="absolute -inset-8 rounded-[3rem] bg-[radial-gradient(circle_at_40%_20%,rgba(16,185,129,0.22),transparent_65%)] blur-2xl" />
              <div className="relative rounded-[1.4rem] border border-slate-200 bg-white/90 p-2 shadow-[0_40px_90px_-30px_rgba(11,31,24,0.45)]">
                <div className="overflow-hidden rounded-[1rem] border border-slate-200/80 bg-[#fbfcfa]">
                  <div className="flex items-center justify-between border-b border-slate-200/80 px-4 py-3">
                    <div className="flex items-center gap-1.5">
                      <span className="h-2 w-2 rounded-full bg-rose-300" />
                      <span className="h-2 w-2 rounded-full bg-amber-300" />
                      <span className="h-2 w-2 rounded-full bg-emerald-300" />
                    </div>
                    <span className="text-[10px] font-medium text-slate-500">Payroll run · March 2026</span>
                    <span className="rounded-full bg-amber-50 px-2 py-0.5 text-[9px] font-semibold uppercase tracking-wide text-amber-700 ring-1 ring-amber-200">
                      Draft
                    </span>
                  </div>

                  <div className="grid grid-cols-1 sm:grid-cols-[104px_1fr]">
                    <div className="hidden border-r border-slate-200/70 p-3 sm:block">
                      {["Overview", "Employees", "Payroll", "Statutory", "Accounting", "Reports"].map((label, index) => (
                        <div
                          key={label}
                          className={
                            index === 2
                              ? "mb-1 rounded-md bg-emerald-700 px-2 py-1.5 text-[9px] font-semibold text-white"
                              : "mb-1 rounded-md px-2 py-1.5 text-[9px] font-medium text-slate-500"
                          }
                        >
                          {label}
                        </div>
                      ))}
                    </div>

                    <div className="p-4">
                      <div className="flex items-center justify-between">
                        <div>
                          <p className="text-[11px] font-semibold text-slate-900">Payroll summary</p>
                          <p className="text-[9px] text-slate-500">All departments · March 2026</p>
                        </div>
                        <span className="rounded-md border border-slate-200 bg-white px-1.5 py-1 text-[8px] font-medium text-slate-500">
                          GHS
                        </span>
                      </div>

                      <div className="mt-3 grid grid-cols-3 gap-1.5">
                        <div className="rounded-lg border border-slate-200/80 bg-white p-2">
                          <p className="text-[8px] uppercase tracking-wide text-slate-400">Gross</p>
                          <p className="mt-0.5 text-[11px] font-semibold text-slate-900">132,480</p>
                        </div>
                        <div className="rounded-lg border border-slate-200/80 bg-white p-2">
                          <p className="text-[8px] uppercase tracking-wide text-slate-400">Deductions</p>
                          <p className="mt-0.5 text-[11px] font-semibold text-slate-900">34,160</p>
                        </div>
                        <div className="rounded-lg border border-emerald-200 bg-emerald-50 p-2">
                          <p className="text-[8px] uppercase tracking-wide text-emerald-700">Net pay</p>
                          <p className="mt-0.5 text-[11px] font-semibold text-emerald-900">98,320</p>
                        </div>
                      </div>

                      <div className="mt-3 overflow-hidden rounded-lg border border-slate-200/80 bg-white">
                        <div className="grid grid-cols-[1fr_52px_52px] border-b border-slate-100 bg-slate-50 px-2 py-1.5 text-[8px] font-semibold uppercase tracking-wide text-slate-400">
                          <span>Employee</span>
                          <span className="text-right">Gross</span>
                          <span className="text-right">Net</span>
                        </div>
                        {[
                          { name: "Ama Mensah", gross: "12,400", net: "9,860" },
                          { name: "Kojo Addo", gross: "9,800", net: "7,650" },
                          { name: "Efua Owusu", gross: "15,200", net: "11,940" },
                          { name: "Yaw Boateng", gross: "8,300", net: "6,540" },
                        ].map((row) => (
                          <div
                            key={row.name}
                            className="grid grid-cols-[1fr_52px_52px] items-center border-b border-slate-50 px-2 py-1.5 text-[9px] last:border-0"
                          >
                            <span className="flex items-center gap-1.5 font-medium text-slate-700">
                              <span className="grid h-4 w-4 place-items-center rounded-full bg-slate-100 text-[7px] font-semibold text-slate-500">
                                {row.name
                                  .split(" ")
                                  .map((part) => part[0])
                                  .join("")}
                              </span>
                              {row.name}
                            </span>
                            <span className="text-right text-slate-500">{row.gross}</span>
                            <span className="text-right font-medium text-slate-800">{row.net}</span>
                          </div>
                        ))}
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <div className="absolute -left-3 bottom-10 hidden items-center gap-2 rounded-xl border border-emerald-200 bg-white px-3 py-2 shadow-lg sm:flex">
                <span className="grid h-6 w-6 place-items-center rounded-full bg-emerald-100 text-emerald-700">
                  <Check size={12} strokeWidth={3} />
                </span>
                <span className="leading-none">
                  <span className="block text-[9px] font-semibold text-slate-900">Trial balance</span>
                  <span className="mt-0.5 block text-[8px] text-slate-500">Balanced · 24 accounts</span>
                </span>
              </div>
              <div className="absolute -right-2 -top-14 hidden items-center gap-2 rounded-xl border border-slate-200 bg-white px-3 py-2 shadow-lg sm:flex">
                <span className="grid h-6 w-6 place-items-center rounded-full bg-sky-100 text-sky-700">
                  <ShieldCheck size={12} />
                </span>
                <span className="leading-none">
                  <span className="block text-[9px] font-semibold text-slate-900">PAYE filed</span>
                  <span className="mt-0.5 block text-[8px] text-slate-500">GRA · March 2026</span>
                </span>
              </div>
            </div>
          </div>

          <dl className="mt-16 grid grid-cols-2 gap-y-8 rounded-2xl border border-slate-900/[0.07] bg-white/60 py-8 backdrop-blur sm:grid-cols-4 sm:divide-x sm:divide-slate-900/[0.07]">
            {[
              { value: "12", label: "Product modules" },
              { value: "6", label: "Report views" },
              { value: "Multi-org", label: "By design" },
              { value: "Double-entry", label: "Accounting core" },
            ].map((stat) => (
              <div key={stat.label} className="px-3 text-center sm:px-6">
                <dt className="text-[9px] font-semibold uppercase tracking-[0.14em] text-slate-500 sm:text-[10px] sm:tracking-[0.16em]">{stat.label}</dt>
                <dd className="mt-1 break-words text-xl font-semibold tracking-tight text-[#0b1f18] sm:text-2xl">{stat.value}</dd>
              </div>
            ))}
          </dl>
        </div>
      </section>

      {/* Product */}
      <section id="product" className="scroll-mt-24 border-y border-slate-900/[0.06] bg-white/50">
        <div className="mx-auto max-w-6xl px-5 py-20 sm:px-8 sm:py-24">
          <div className="flex flex-col gap-6 lg:flex-row lg:items-end lg:justify-between">
            <SectionHeading
              eyebrow="Everything in one workspace"
              title="From the first timesheet to the final return."
              body="The payroll desk and the finance office work from the same records. There is no spreadsheet to reconcile at month end and no statutory return to prepare by hand."
            />
            <Link
              href="/doc#workspace-tour"
              className="inline-flex shrink-0 items-center gap-2 text-sm font-semibold text-emerald-800 hover:text-emerald-950"
            >
              Take the tour
              <ArrowRight size={15} />
            </Link>
          </div>

          <div className="mt-12 grid grid-cols-1 gap-4 md:grid-cols-2 lg:grid-cols-3">
            {productFeatures.map((feature) => {
              const Icon = feature.icon;
              return (
                <article
                  key={feature.title}
                  className="group rounded-2xl border border-slate-200/80 bg-white p-6 shadow-[0_1px_2px_rgba(16,24,40,0.04)] transition duration-200 hover:-translate-y-0.5 hover:border-emerald-300/70 hover:shadow-[0_18px_40px_-22px_rgba(11,31,24,0.35)]"
                >
                  <span className="grid h-10 w-10 place-items-center rounded-xl bg-emerald-50 text-emerald-800 ring-1 ring-emerald-100 transition group-hover:bg-emerald-700 group-hover:text-white group-hover:ring-emerald-700">
                    <Icon size={19} />
                  </span>
                  <h3 className="mt-4 text-base font-semibold tracking-tight text-slate-950">{feature.title}</h3>
                  <p className="mt-2 text-[13px] leading-relaxed text-slate-600">{feature.body}</p>
                  <ul className="mt-4 space-y-1.5 border-t border-slate-100 pt-4">
                    {feature.points.map((point) => (
                      <li key={point} className="flex items-center gap-2 text-[12px] font-medium text-slate-500">
                        <Check size={12} className="text-emerald-600" />
                        {point}
                      </li>
                    ))}
                  </ul>
                </article>
              );
            })}
          </div>
        </div>
      </section>

      {/* Modules */}
      <section id="modules" className="scroll-mt-24">
        <div className="mx-auto max-w-6xl px-5 py-20 sm:px-8 sm:py-24">
          <div className="flex flex-col gap-6 lg:flex-row lg:items-end lg:justify-between">
            <SectionHeading
              eyebrow="The module map"
              title="Every document, in its place."
              body="Open only the areas your role needs. Each module follows the active organization and your permissions, so the workspace stays focused."
            />
            <Link
              href="/doc#workspace-tour"
              className="inline-flex shrink-0 items-center gap-2 text-sm font-semibold text-emerald-800 hover:text-emerald-950"
            >
              Take the tour
              <ArrowRight size={15} />
            </Link>
          </div>

          <div className="mt-12 grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-3">
            {modules.map((module) => {
              const Icon = module.icon;
              return (
                <Link
                  key={module.title}
                  href={module.href}
                  className="group flex flex-col rounded-2xl border border-slate-200/80 bg-white/70 p-5 transition duration-200 hover:-translate-y-0.5 hover:border-emerald-300/70 hover:bg-white hover:shadow-[0_18px_40px_-24px_rgba(11,31,24,0.35)]"
                >
                  <div className="flex items-start justify-between">
                    <span className="grid h-9 w-9 place-items-center rounded-lg bg-slate-100 text-slate-700 transition group-hover:bg-emerald-700 group-hover:text-white">
                      <Icon size={17} />
                    </span>
                    <ArrowRight size={15} className="-translate-x-1 text-slate-300 opacity-0 transition group-hover:translate-x-0 group-hover:text-emerald-700 group-hover:opacity-100" />
                  </div>
                  <h3 className="mt-3.5 text-[15px] font-semibold tracking-tight text-slate-950">{module.title}</h3>
                  <p className="mt-1.5 flex-1 text-[12.5px] leading-relaxed text-slate-600">{module.body}</p>
                  <p className="mt-4 border-t border-slate-100 pt-3 text-[10px] font-semibold uppercase tracking-[0.12em] text-slate-400">
                    {module.meta}
                  </p>
                </Link>
              );
            })}
          </div>
        </div>
      </section>

      {/* Workflow */}
      <section id="workflow" className="scroll-mt-24 border-y border-slate-900/[0.06] bg-white/50">
        <div className="mx-auto max-w-6xl px-5 py-20 sm:px-8 sm:py-24">
          <SectionHeading
            eyebrow="A month in Sammedtech Payroll"
            title="One flow from the timesheet to the closing entry."
            body="The work you already do, without the duplicate entry. Each payroll run is the single source of truth for its calculation, its ledger entry and its report line."
          />

          <div className="mt-12 grid grid-cols-1 gap-px overflow-hidden rounded-2xl border border-slate-200/80 bg-slate-200/70 sm:grid-cols-2 lg:grid-cols-4">
            {workflow.map((item) => (
              <div key={item.step} className="bg-[#faf9f6] p-6 sm:p-7">
                <p className="font-mono text-xs font-semibold tracking-[0.16em] text-emerald-700">{item.step}</p>
                <h3 className="mt-3 text-[15px] font-semibold tracking-tight text-slate-950">{item.title}</h3>
                <p className="mt-2 text-[12.5px] leading-relaxed text-slate-600">{item.body}</p>
              </div>
            ))}
          </div>

          <div className="mt-8 flex flex-wrap items-center gap-x-6 gap-y-3 rounded-2xl border border-emerald-900/10 bg-emerald-50/60 px-6 py-4 text-[12.5px] text-emerald-950">
            <span className="inline-flex items-center gap-2 font-semibold">
              <Layers size={15} className="text-emerald-700" />
              Document flow
            </span>
            <span className="text-emerald-800">Inputs</span>
            <ArrowRight size={13} className="text-emerald-600" />
            <span className="text-emerald-800">Calculation</span>
            <ArrowRight size={13} className="text-emerald-600" />
            <span className="text-emerald-800">Ledger</span>
            <ArrowRight size={13} className="text-emerald-600" />
            <span className="text-emerald-800">Reports</span>
            <span className="sm:ml-auto text-emerald-800/80">
              Balanced entries and payslips are produced together, so the ledger and reports agree by construction.
            </span>
          </div>
        </div>
      </section>

      {/* Compliance */}
      <section className="scroll-mt-24">
        <div className="mx-auto max-w-6xl px-5 py-20 sm:px-8 sm:py-24">
          <div className="relative overflow-hidden rounded-3xl bg-[#0a2a20] px-6 py-12 text-white sm:px-10 sm:py-14">
            <div
              aria-hidden
              className="pointer-events-none absolute inset-0 bg-[radial-gradient(circle_at_15%_10%,rgba(16,185,129,0.22),transparent_42%),radial-gradient(circle_at_90%_90%,rgba(56,189,248,0.12),transparent_45%)]"
            />
            <div className="relative grid grid-cols-1 gap-10 lg:grid-cols-[1fr_1.2fr] lg:gap-16">
              <div>
                <p className="text-[11px] font-semibold uppercase tracking-[0.24em] text-emerald-400">Built for Ghana</p>
                <h2 className="mt-3 text-3xl font-semibold leading-tight tracking-[-0.03em] sm:text-4xl">
                  Statutory compliance, not an afterthought.
                </h2>
                <p className="mt-4 max-w-md text-sm leading-relaxed text-slate-300">
                  PAYE and SSNIT are part of the payroll calculation, not a separate spreadsheet. When the rules change, you update the
                  effective date and the next run does the rest.
                </p>
                <Link
                  href="/doc#statutory"
                  className="mt-6 inline-flex items-center gap-2 rounded-full border border-white/20 px-4 py-2 text-sm font-semibold text-white transition hover:bg-white/10"
                >
                  How statutory works
                  <ArrowRight size={14} />
                </Link>
              </div>

              <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
                {[
                  {
                    icon: FileSpreadsheet,
                    title: "PAYE with effective dates",
                    body: "Income tax bands are maintained as rules, so a new year is a data change, not a code change.",
                  },
                  {
                    icon: ShieldCheck,
                    title: "SSNIT tiers 1, 2 and 3",
                    body: "Employer and employee contributions are calculated from the same record used to pay.",
                  },
                  {
                    icon: Fingerprint,
                    title: "Every figure traceable",
                    body: "Inputs, calculations, approvals and postings are recorded in the audit trail.",
                  },
                  {
                    icon: Landmark,
                    title: "Ghana-first by design",
                    body: "GHS currency, Ghanaian statutory structure and organizations that operate across entities.",
                  },
                ].map((item) => {
                  const Icon = item.icon;
                  return (
                    <div key={item.title} className="rounded-2xl border border-white/10 bg-white/[0.04] p-5">
                      <Icon size={18} className="text-emerald-400" />
                      <h3 className="mt-3 text-sm font-semibold text-white">{item.title}</h3>
                      <p className="mt-1.5 text-[12.5px] leading-relaxed text-slate-400">{item.body}</p>
                    </div>
                  );
                })}
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Reports */}
      <section id="reports" className="scroll-mt-24 border-y border-slate-900/[0.06] bg-white/50">
        <div className="mx-auto max-w-6xl px-5 py-20 sm:px-8 sm:py-24">
          <div className="flex flex-col gap-6 lg:flex-row lg:items-end lg:justify-between">
            <SectionHeading
              eyebrow="Reporting"
              title="Answers, not just data."
              body="Choose an organization and a period, then read the month from the payslip to the trial balance. Export any report to CSV when you need to share it."
            />
            <Link
              href="/doc#reports"
              className="inline-flex shrink-0 items-center gap-2 text-sm font-semibold text-emerald-800 hover:text-emerald-950"
            >
              How reporting works
              <ArrowRight size={15} />
            </Link>
          </div>

          <div className="mt-12 grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-3">
            {reports.map((report) => (
              <article
                key={report.title}
                className="group relative overflow-hidden rounded-2xl border border-slate-200/80 bg-white p-6 transition duration-200 hover:border-emerald-300/70 hover:shadow-[0_18px_40px_-24px_rgba(11,31,24,0.3)]"
              >
                <div className="flex items-center justify-between">
                  <span className="grid h-9 w-9 place-items-center rounded-lg bg-slate-100 text-slate-600 transition group-hover:bg-emerald-50 group-hover:text-emerald-800">
                    <FileBarChart2 size={16} />
                  </span>
                  <span className="rounded-full border border-slate-200 bg-slate-50 px-2 py-0.5 text-[9px] font-semibold uppercase tracking-[0.1em] text-slate-500">
                    CSV export
                  </span>
                </div>
                <h3 className="mt-4 text-[15px] font-semibold tracking-tight text-slate-950">{report.title}</h3>
                <p className="mt-1.5 text-[12.5px] leading-relaxed text-slate-600">{report.body}</p>
              </article>
            ))}
          </div>

          <p className="mt-8 text-center text-xs text-slate-500">
            Every report respects the active organization, the selected period and your role permissions.
          </p>
        </div>
      </section>

      {/* Roles */}
      <section className="scroll-mt-24">
        <div className="mx-auto max-w-6xl px-5 py-20 sm:px-8 sm:py-24">
          <div className="grid grid-cols-1 gap-12 lg:grid-cols-[0.85fr_1.15fr] lg:gap-16">
            <div>
              <SectionHeading
                eyebrow="For the whole team"
                title="Give every role the access it needs."
                body="Access is controlled with granular permissions and organization assignments. The navigation only shows what each person can use, and sensitive actions are separate from viewing."
              />
              <ul className="mt-6 space-y-2.5 text-[13px] text-slate-600">
                {[
                  "Permissions follow the module.action.scope convention.",
                  "Users only see the organizations they are linked to.",
                  "Create, update and delete are separate permissions.",
                  "Each person gets a focused workspace, not a wall of links.",
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <span className="mt-0.5 grid h-4 w-4 shrink-0 place-items-center rounded-full bg-emerald-100 text-emerald-700">
                      <Check size={10} strokeWidth={3} />
                    </span>
                    {item}
                  </li>
                ))}
              </ul>
              <Link
                href="/doc#roles-permissions"
                className="mt-6 inline-flex items-center gap-2 text-sm font-semibold text-emerald-800 hover:text-emerald-950"
              >
                Explore roles and permissions
                <ArrowRight size={15} />
              </Link>
            </div>

            <div className="rounded-2xl border border-slate-200/80 bg-white p-6 shadow-[0_1px_2px_rgba(16,24,40,0.04)] sm:p-8">
              <div className="flex items-center justify-between gap-3">
                <p className="text-[10px] font-semibold uppercase tracking-[0.16em] text-slate-500">Example role access</p>
                <span className="text-[10px] text-slate-400">Typical payroll team</span>
              </div>
              <div className="mt-5 grid gap-3">
                {roles.map((role) => (
                  <div
                    key={role.name}
                    className="flex flex-col gap-3 rounded-xl border border-slate-100 bg-slate-50/60 p-4 sm:flex-row sm:items-center sm:justify-between"
                  >
                    <div className="flex items-center gap-3">
                      <span className={`grid h-9 w-9 shrink-0 place-items-center rounded-full text-[11px] font-bold ${role.tone}`}>
                        {role.initials}
                      </span>
                      <div>
                        <p className="text-[13px] font-semibold text-slate-900">{role.name}</p>
                        <p className="text-[11px] text-slate-500">{role.body}</p>
                      </div>
                    </div>
                    <div className="flex flex-wrap gap-1.5 pl-12 sm:justify-end sm:pl-0">
                      {role.tags.map((tag) => (
                        <span
                          key={tag}
                          className="rounded-full border border-slate-200 bg-white px-2 py-0.5 text-[10px] font-medium text-slate-600"
                        >
                          {tag}
                        </span>
                      ))}
                    </div>
                  </div>
                ))}
              </div>
              <p className="mt-4 text-[10px] text-slate-400">Illustrative access. Your administrator assigns the real permissions.</p>
            </div>
          </div>
        </div>
      </section>

      {/* FAQ */}
      <section id="faq" className="scroll-mt-24 border-y border-slate-900/[0.06] bg-white/50">
        <div className="mx-auto max-w-6xl px-5 py-20 sm:px-8 sm:py-24">
          <div className="grid grid-cols-1 gap-10 lg:grid-cols-[0.8fr_1.2fr] lg:gap-16">
            <div>
              <SectionHeading
                eyebrow="Questions"
                title="Before you open the workspace."
                body="A few common questions about accounts, organizations and the way the system fits together. The full guide has the rest."
              />
              <Link
                href="/doc"
                className="mt-6 inline-flex items-center gap-2 text-sm font-semibold text-emerald-800 hover:text-emerald-950"
              >
                Read all documentation
                <ArrowRight size={15} />
              </Link>
            </div>

            <div className="space-y-2.5">
              {faqs.map((faq) => (
                <details
                  key={faq.question}
                  className="group rounded-xl border border-slate-200/80 bg-white px-5 py-1 open:border-emerald-200 open:shadow-[0_10px_30px_-20px_rgba(11,31,24,0.3)]"
                >
                  <summary className="flex cursor-pointer list-none items-center justify-between gap-4 py-4 text-[13.5px] font-semibold text-slate-900 [&::-webkit-details-marker]:hidden">
                    {faq.question}
                    <ChevronDown size={16} className="shrink-0 text-slate-400 transition group-open:rotate-180" />
                  </summary>
                  <p className="pb-4 pr-6 text-[12.5px] leading-relaxed text-slate-600">{faq.answer}</p>
                </details>
              ))}
            </div>
          </div>
        </div>
      </section>

      {/* CTA */}
      <section className="scroll-mt-24">
        <div className="mx-auto max-w-6xl px-5 py-20 sm:px-8 sm:py-24">
          <div className="relative overflow-hidden rounded-3xl border border-emerald-900/10 bg-[#0c3a2b] px-6 py-14 text-center text-white sm:px-10">
            <div
              aria-hidden
              className="pointer-events-none absolute inset-0 bg-[radial-gradient(circle_at_50%_-10%,rgba(52,211,153,0.28),transparent_55%)]"
            />
            <div className="relative mx-auto max-w-2xl">
              <p className="text-[11px] font-semibold uppercase tracking-[0.24em] text-emerald-400">One account, every organization</p>
              <h2 className="mt-4 text-3xl font-semibold leading-tight tracking-[-0.03em] sm:text-4xl">
                Ready to run the next pay period?
              </h2>
              <p className="mx-auto mt-4 max-w-xl text-sm leading-relaxed text-slate-300">
                Sign in with your Sammedtech Payroll account, choose an organization and pick up where you left off. Every approved input is
                waiting for the next run.
              </p>
              <div className="mt-8 flex flex-wrap items-center justify-center gap-3">
                <Link
                  href="/dashboard"
                  className="inline-flex items-center gap-2 rounded-full bg-emerald-400 px-5 py-3 text-sm font-semibold text-[#062017] transition hover:bg-emerald-300"
                >
                  Open the app
                  <ArrowRight size={15} />
                </Link>
                <Link
                  href="/doc"
                  className="inline-flex items-center gap-2 rounded-full border border-white/20 px-5 py-3 text-sm font-semibold text-white transition hover:bg-white/10"
                >
                  Browse the guide
                </Link>
              </div>
            </div>
          </div>
        </div>
      </section>
    </>
  );
}
