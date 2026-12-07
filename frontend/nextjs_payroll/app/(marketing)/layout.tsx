import type { Metadata } from "next";
import { SiteFooter } from "@/components/marketing/site-footer";
import { SiteHeader } from "@/components/marketing/site-header";

export const metadata: Metadata = {
  title: {
    default: "Payroll, people and accounting · Sammedtech Payroll",
    template: "%s · Sammedtech Payroll",
  },
  description:
    "Sammedtech Payroll is a multi-organization payroll, workforce and accounting workspace for businesses in Ghana. Collect time, run payroll, file statutory returns and close the books in one system.",
  openGraph: {
    title: "Sammedtech Payroll — Payroll, people and accounting",
    description: "Run payroll and keep the books in one workspace built for businesses in Ghana.",
    type: "website",
  },
};

export default function MarketingLayout({ children }: { children: React.ReactNode }) {
  return (
    <div className="min-h-screen bg-[#faf9f6] text-slate-900">
      <a
        href="#main"
        className="sr-only rounded-full bg-[#0c3a2b] px-4 py-2 text-sm font-semibold text-white focus:not-sr-only focus:absolute focus:left-4 focus:top-4 focus:z-[60]"
      >
        Skip to content
      </a>
      <SiteHeader />
      <main id="main">{children}</main>
      <SiteFooter />
    </div>
  );
}
