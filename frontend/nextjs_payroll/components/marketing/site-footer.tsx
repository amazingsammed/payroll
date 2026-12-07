import Image from "next/image";
import Link from "next/link";

const columns = [
  {
    title: "Product",
    links: [
      { label: "Features", href: "/#product" },
      { label: "Modules", href: "/#modules" },
      { label: "Workflow", href: "/#workflow" },
      { label: "Reports", href: "/#reports" },
    ],
  },
  {
    title: "Modules",
    links: [
      { label: "Payroll runs", href: "/doc#payroll-runs" },
      { label: "Statutory", href: "/doc#statutory" },
      { label: "Accounting", href: "/doc#accounting" },
      { label: "Audit trail", href: "/doc#audit" },
    ],
  },
  {
    title: "Resources",
    links: [
      { label: "Documentation", href: "/doc" },
      { label: "Getting started", href: "/doc#getting-started" },
      { label: "FAQ", href: "/doc#faq" },
      { label: "Troubleshooting", href: "/doc#troubleshooting" },
    ],
  },
  {
    title: "Workspace",
    links: [
      { label: "Sign in", href: "/login" },
      { label: "Open app", href: "/dashboard" },
      { label: "Dashboard", href: "/dashboard" },
      { label: "Roles & access", href: "/doc#roles-permissions" },
    ],
  },
];

export function SiteFooter() {
  return (
    <footer className="bg-[#081b15] text-slate-400">
      <div className="mx-auto max-w-6xl px-5 py-14 sm:px-8">
        <div className="grid grid-cols-1 gap-10 lg:grid-cols-[1.4fr_1fr_1fr_1fr_1fr]">
          <div className="max-w-xs">
            <Link href="/" className="flex items-center gap-2.5">
              <Image
                src="/logo.png"
                alt=""
                width={36}
                height={36}
                className="h-9 w-9 rounded-xl object-cover"
              />
              <span className="leading-none">
                <span className="block text-[15px] font-semibold tracking-tight text-white">Sammedtech Payroll</span>
                <span className="mt-1 block text-[10px] font-medium uppercase tracking-[0.18em] text-slate-500">Workforce Accounting</span>
              </span>
            </Link>
            <p className="mt-4 text-sm leading-relaxed">
              A multi-organization payroll, workforce and accounting workspace for businesses in Ghana. Collect time, run payroll and
              close the books in one place.
            </p>
            <ul className="mt-5 space-y-2 text-xs text-slate-500">
              <li className="flex items-center gap-2">
                <span className="h-1 w-1 rounded-full bg-emerald-400" /> Built for businesses in Ghana
              </li>
              <li className="flex items-center gap-2">
                <span className="h-1 w-1 rounded-full bg-emerald-400" /> Role-based access and organization scoping
              </li>
              <li className="flex items-center gap-2">
                <span className="h-1 w-1 rounded-full bg-emerald-400" /> Payroll, statutory and ledger in one system
              </li>
            </ul>
          </div>

          {columns.map((column) => (
            <div key={column.title}>
              <p className="text-[11px] font-semibold uppercase tracking-[0.16em] text-slate-500">{column.title}</p>
              <ul className="mt-4 space-y-2.5">
                {column.links.map((link) => (
                  <li key={link.label}>
                    <Link href={link.href} className="text-sm text-slate-400 transition hover:text-white">
                      {link.label}
                    </Link>
                  </li>
                ))}
              </ul>
            </div>
          ))}
        </div>

        <div className="mt-12 flex flex-col gap-2 border-t border-white/10 pt-6 text-xs text-slate-500 sm:flex-row sm:items-center sm:justify-between">
          <p>© {new Date().getFullYear()} Sammedtech Payroll. Built for businesses in Ghana.</p>
          <p>Laravel API · Next.js workspace · Ghana statutory engine</p>
        </div>
      </div>
    </footer>
  );
}
