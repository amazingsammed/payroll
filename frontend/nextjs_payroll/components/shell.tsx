"use client";

import {
  BookOpen,
  Building2,
  CalendarDays,
  ChevronDown,
  Clock3,
  FileBarChart2,
  HandCoins,
  Landmark,
  LayoutDashboard,
  ListTree,
  LogOut,
  Menu,
  ReceiptText,
  ScrollText,
  Settings,
  ShieldCheck,
  UploadCloud,
  Users,
  Wallet,
  X,
} from "lucide-react";
import Image from "next/image";
import Link from "next/link";
import { usePathname, useRouter } from "next/navigation";
import { useEffect, useState, type ReactNode } from "react";
import { AuthProvider } from "@/components/auth-context";
import { api, apiData } from "@/lib/api";
import { initials } from "@/lib/format";
import type { User } from "@/lib/types";
import { cn } from "@/lib/ui";

type Business = { id: number; name: string; code: string; is_default: boolean };

type NavItem = { label: string; href?: string; icon?: typeof LayoutDashboard; permission?: string; anyOf?: string[]; children?: NavItem[] };
type NavGroup = { label: string; defaultOpen?: boolean; items: NavItem[] };

const navGroups: NavGroup[] = [
  {
    label: "Overview",
    defaultOpen: true,
    items: [{ label: "Dashboard", href: "/dashboard", icon: LayoutDashboard }],
  },
  {
    label: "Workforce",
    defaultOpen: true,
    items: [
      { label: "Employees", href: "/employees", icon: Users, permission: "employee.view" },
      { label: "Timesheets", href: "/timesheets", icon: Clock3 },
      { label: "Leave", href: "/leave", icon: CalendarDays },
      { label: "Loans & Advances", href: "/loans", icon: HandCoins },
    ],
  },
  {
    label: "Payroll",
    defaultOpen: true,
    items: [
      { label: "Payroll Runs", href: "/payroll", icon: Wallet, permission: "payroll.view" },
      { label: "Periods", href: "/periods", icon: CalendarDays, permission: "payroll.configure" },
      { label: "Payslips", href: "/payslips", icon: ReceiptText },
      { label: "Payroll Inputs", href: "/payroll-inputs", icon: UploadCloud, anyOf: ["payroll.view", "payroll.calculate"] },
      {
        label: "Configuration",
        icon: Settings,
        children: [
          { label: "Earnings", href: "/earning-types", permission: "payroll.configure" },
          { label: "Deductions", href: "/deduction-types", permission: "payroll.configure" },
          { label: "Contributions", href: "/contribution-types", permission: "payroll.configure" },
          { label: "Salary Grades", href: "/settings/compensation", permission: "payroll.configure" },
          { label: "Employee Categories", href: "/settings/employee-categories", permission: "payroll.configure" },
        ],
      },
    ],
  },
  {
    label: "Finance",
    defaultOpen: true,
    items: [
      { label: "Accounting", href: "/accounting", icon: Landmark, permission: "accounting.report.view" },
      {
        label: "General Ledger",
        icon: BookOpen,
        children: [
          { label: "Chart of Accounts", href: "/accounts", permission: "accounting.report.view" },
          { label: "Analytic Dimensions", href: "/analysis", permission: "analysis.configure" },
        ],
      },
      { label: "Budgets", href: "/budgets", icon: FileBarChart2, permission: "budget.manage" },
    ],
  },
  {
    label: "Compliance",
    defaultOpen: true,
    items: [
      { label: "Statutory Rules", href: "/statutory", icon: ShieldCheck, permission: "payroll.view" },
      { label: "Reports", href: "/reports", icon: FileBarChart2, permission: "report.view" },
      { label: "Audit Trail", href: "/audit", icon: ScrollText, permission: "audit.view" },
    ],
  },
  {
    label: "Administration",
    defaultOpen: true,
    items: [
      { label: "Data Import & Export", href: "/data", icon: UploadCloud, anyOf: ["import.manage", "export.manage"] },
      { label: "Analysis Codes", href: "/analysis-codes", icon: ListTree, permission: "analysis.configure" },
      { label: "Business", href: "/settings/business", icon: Building2, permission: "business.manage" },
      { label: "Users & Roles", href: "/settings/users", icon: Settings, permission: "user.manage" },
    ],
  },
];

function itemContainsPath(item: NavItem, pathname: string): boolean {
  if (item.href && (pathname === item.href || pathname.startsWith(`${item.href}/`))) return true;
  return item.children?.some((child) => itemContainsPath(child, pathname)) ?? false;
}

export function Shell({ children }: { children: ReactNode }) {
  const router = useRouter();
  const pathname = usePathname();
  const [user, setUser] = useState<User | null>(null);
  const [businesses, setBusinesses] = useState<Business[]>([]);
  const [mobileOpen, setMobileOpen] = useState(false);
  const [orgOpen, setOrgOpen] = useState(false);
  const [openGroups, setOpenGroups] = useState<Record<string, boolean>>(() => Object.fromEntries(navGroups.map((group) => [group.label, group.defaultOpen ?? true])));
  const [openSections, setOpenSections] = useState<Record<string, boolean>>({});
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    Promise.all([apiData<User>("/auth/me"), apiData<Business[]>("/auth/businesses")])
      .then(([profile, orgs]) => {
        setUser(profile);
        setBusinesses(orgs);
      })
      .catch((exception) => {
        if (exception?.status === 401) {
          router.replace("/login");
        } else {
          setError(exception?.message ?? "Unable to load your profile.");
        }
      });
  }, [router]);

  async function switchBusiness(id: number) {
    await fetch("/api/switch-business", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ bus_id: id }) });
    window.location.reload();
  }

  async function logout() {
    await api("/auth/logout", { method: "POST" }).catch(() => undefined);
    await fetch("/api/auth/logout", { method: "POST" });
    router.replace("/login");
  }

  if (!user) {
    return (
      <div className="flex min-h-screen items-center justify-center bg-slate-50">
        <div className="flex items-center gap-3 text-sm text-slate-500">
          <span className="h-4 w-4 animate-spin rounded-full border-2 border-slate-200 border-t-emerald-600" />
          {error ?? "Loading workspace…"}
        </div>
      </div>
    );
  }

  const canSee = (item: NavItem) => {
    if (item.permission) return user.permissions.includes(item.permission);
    if (item.anyOf) return item.anyOf.some((permission) => user.permissions.includes(permission));
    return true;
  };

  const filterVisible = (items: NavItem[]): NavItem[] =>
    items.flatMap((item) => {
      if (item.children) {
        const children = filterVisible(item.children);
        return children.length ? [{ ...item, children }] : [];
      }
      return canSee(item) ? [item] : [];
    });

  const renderNavItem = (item: NavItem): ReactNode => {
    const active = itemContainsPath(item, pathname);
    const Icon = item.icon;

    if (item.children?.length) {
      const open = openSections[item.label] ?? active;
      return (
        <div key={item.label}>
          <button
            type="button"
            onClick={() => setOpenSections((current) => ({ ...current, [item.label]: !open }))}
            className={cn(
              "flex w-full items-center gap-2.5 rounded-lg px-3 py-2 text-sm transition",
              active ? "bg-emerald-500/10 font-semibold text-emerald-300" : "text-slate-400 hover:bg-slate-900 hover:text-slate-100",
            )}
          >
            {Icon ? <Icon size={16} className={active ? "text-emerald-400" : "text-slate-500"} /> : <span className="h-4 w-4" />}
            <span className="flex-1 text-left">{item.label}</span>
            <ChevronDown size={13} className={cn("transition-transform", open ? "rotate-0" : "-rotate-90")} />
          </button>
          {open ? (
            <div className="ml-4 space-y-0.5 border-l border-slate-800 pl-2">
              {item.children.map((child) => renderNavItem(child))}
            </div>
          ) : null}
        </div>
      );
    }

    return (
      <Link
        key={item.href ?? item.label}
        href={item.href ?? "#"}
        onClick={() => setMobileOpen(false)}
        className={cn(
          "flex items-center gap-2.5 rounded-lg px-3 py-2 text-sm transition",
          active ? "bg-emerald-500/15 font-semibold text-emerald-300" : "text-slate-400 hover:bg-slate-900 hover:text-slate-100",
        )}
      >
        {Icon ? <Icon size={16} className={active ? "text-emerald-400" : "text-slate-500"} /> : <span className="h-4 w-4" />}
        {item.label}
      </Link>
    );
  };

  const currentBusiness = businesses.find((business) => business.id === user.bus_id) ?? businesses[0];
  const roleLabel = user.roles.map((role) => role.name).join(", ") || "Member";

  return (
    <AuthProvider user={user}>
      <div className="min-h-screen bg-slate-50">
        {mobileOpen ? <div className="fixed inset-0 z-30 bg-slate-950/40 lg:hidden" onClick={() => setMobileOpen(false)} /> : null}

        <aside
          className={cn(
            "fixed inset-y-0 left-0 z-40 flex w-64 transform flex-col bg-slate-950 text-slate-300 transition-transform duration-200 lg:translate-x-0",
            mobileOpen ? "translate-x-0" : "-translate-x-full",
          )}
        >
          <div className="flex h-16 items-center justify-between gap-2 border-b border-slate-800 px-5">
            <Link href="/dashboard" className="flex items-center gap-2.5">
              <Image
                src="/logo.png"
                alt=""
                width={32}
                height={32}
                className="h-8 w-8 rounded-lg object-cover"
              />
              <span>
                <span className="block text-sm font-semibold tracking-tight text-white">Sammedtech Payroll</span>
                <span className="block text-[10px] uppercase tracking-[0.18em] text-slate-500">Workforce Accounting</span>
              </span>
            </Link>
            <button className="lg:hidden" onClick={() => setMobileOpen(false)} aria-label="Close navigation">
              <X size={18} />
            </button>
          </div>

          <nav className="flex-1 overflow-y-auto px-3 py-4">
            {navGroups.map((group) => {
              const items = filterVisible(group.items);
              if (items.length === 0) return null;
              const open = openGroups[group.label] ?? true;
              return (
                <div key={group.label} className="mb-3">
                  <button
                    type="button"
                    onClick={() => setOpenGroups((current) => ({ ...current, [group.label]: !open }))}
                    className="flex w-full items-center justify-between px-3 py-1.5 text-[10px] font-semibold uppercase tracking-[0.16em] text-slate-500 hover:text-slate-300"
                  >
                    <span>{group.label}</span>
                    <ChevronDown size={12} className={cn("transition-transform", open ? "rotate-0" : "-rotate-90")} />
                  </button>
                  {open ? <div className="space-y-0.5">{items.map((item) => renderNavItem(item))}</div> : null}
                </div>
              );
            })}
          </nav>

          <div className="border-t border-slate-800 p-3">
            <div className="flex items-center gap-2.5 rounded-lg px-2 py-2">
              <span className="grid h-8 w-8 shrink-0 place-items-center rounded-full bg-slate-800 text-xs font-semibold text-slate-200">{initials(user.name)}</span>
              <div className="min-w-0 flex-1">
                <p className="truncate text-xs font-semibold text-slate-100">{user.name}</p>
                <p className="truncate text-[10px] text-slate-500">{roleLabel}</p>
              </div>
              <button onClick={logout} title="Sign out" className="rounded-md p-1.5 text-slate-500 hover:bg-slate-800 hover:text-slate-200">
                <LogOut size={15} />
              </button>
            </div>
          </div>
        </aside>

        <div className="lg:pl-64">
          <header className="sticky top-0 z-20 flex h-16 items-center justify-between gap-3 border-b border-slate-200 bg-white/90 px-4 backdrop-blur lg:px-8">
            <div className="flex items-center gap-3">
              <button className="rounded-lg p-2 text-slate-500 hover:bg-slate-100 lg:hidden" onClick={() => setMobileOpen(true)} aria-label="Open navigation">
                <Menu size={18} />
              </button>
              <div className="relative">
                <button
                  onClick={() => setOrgOpen((open) => !open)}
                  className="flex items-center gap-2 rounded-lg border border-slate-200 bg-white px-3 py-1.5 text-sm font-medium text-slate-700 hover:bg-slate-50"
                >
                  <Building2 size={15} className="text-slate-400" />
                  <span className="max-w-[180px] truncate">{currentBusiness?.name ?? "Business"}</span>
                  <ChevronDown size={14} className="text-slate-400" />
                </button>
                {orgOpen ? (
                  <div className="absolute left-0 mt-1 w-64 rounded-xl border border-slate-200 bg-white p-1.5 shadow-xl">
                    {businesses.map((business) => (
                      <button
                        key={business.id}
                        onClick={() => switchBusiness(business.id)}
                        className={cn(
                          "flex w-full items-center justify-between rounded-lg px-3 py-2 text-left text-sm hover:bg-slate-50",
                          business.id === user.bus_id ? "font-semibold text-emerald-700" : "text-slate-700",
                        )}
                      >
                        <span>{business.name}</span>
                        <span className="text-[10px] uppercase tracking-wide text-slate-400">{business.code}</span>
                      </button>
                    ))}
                  </div>
                ) : null}
              </div>
              <span className="hidden rounded-full bg-emerald-50 px-2.5 py-1 text-[11px] font-semibold text-emerald-700 ring-1 ring-emerald-200 sm:inline">
                Ghana · GHS
              </span>
            </div>
            <div className="flex items-center gap-3">
              <span className="hidden text-xs text-slate-400 md:inline">Payroll period 2026</span>
              <span className="grid h-8 w-8 place-items-center rounded-full bg-slate-900 text-xs font-semibold text-white">{initials(user.name)}</span>
            </div>
          </header>

          <main className="mx-auto max-w-[1500px] px-4 py-6 lg:px-8 lg:py-8">{children}</main>
        </div>
      </div>
    </AuthProvider>
  );
}
