"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, PageHeader, Pagination, Panel, StatCard, StatusBadge } from "@/components/ui";
import { api } from "@/lib/api";
import { date, money, titleCase } from "@/lib/format";
import type { Paginated } from "@/lib/types";
import { buttonPrimary, buttonSecondary } from "@/lib/ui";
import { HandCoins, Landmark, Wallet } from "lucide-react";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type Loan = {
  id: number;
  loan_number: string;
  type: string;
  employee?: { full_name: string; employee_number: string };
  principal: string;
  balance: string;
  installment_amount: string;
  interest_rate: string;
  term_months: number;
  status: string;
  start_date: string;
};

export default function LoansPage() {
  const { can } = useAuth();
  const [rows, setRows] = useState<Loan[]>([]);
  const [page, setPage] = useState(1);
  const [pagination, setPagination] = useState({ lastPage: 1, total: 0 });
  const [error, setError] = useState<string | null>(null);

  function load() {
    api<Paginated<Loan>>(`/loans?page=${page}`)
      .then((response) => {
        setRows(response.data);
        setPagination({ lastPage: response.last_page, total: response.total });
      })
      .catch((exception) => setError(exception.message));
  }

  useEffect(load, [page]);

  async function approve(id: number) {
    try {
      await api(`/loans/${id}/approve`, { method: "POST" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  async function disburse(id: number) {
    try {
      await api(`/loans/${id}/disburse`, { method: "POST" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  const outstanding = rows.reduce((sum, loan) => sum + Number(loan.balance ?? 0), 0);
  const monthly = rows.reduce((sum, loan) => sum + Number(loan.installment_amount ?? 0), 0);

  return (
    <div>
      <PageHeader eyebrow="Employee benefits" title="Loans and advances" description="Approved instalments are deducted through payroll with net-pay protection and a complete repayment schedule." />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="mb-5 grid gap-4 sm:grid-cols-3">
        <StatCard label="Outstanding balance" value={money(outstanding)} hint="Visible active loans" tone="warning" icon={<HandCoins size={16} />} />
        <StatCard label="Monthly instalments" value={money(monthly)} hint="Scheduled payroll deductions" icon={<Wallet size={16} />} />
        <StatCard label="Loan accounts" value={pagination.total} hint="All statuses" icon={<Landmark size={16} />} />
      </div>

      <Panel title="Loan register" subtitle="Interest and repayment schedule are calculated server-side">
        <div className="overflow-x-auto">
          <Table>
            <TableHeader><TableRow><TableHead>Loan</TableHead><TableHead>Employee</TableHead><TableHead>Type</TableHead><TableHead className="text-right">Principal</TableHead><TableHead className="text-right">Balance</TableHead><TableHead className="text-right">Instalment</TableHead><TableHead>Status</TableHead><TableHead /></TableRow></TableHeader>
            <TableBody>
              {rows.length === 0 ? <TableRow><TableCell colSpan={8}>No loans recorded.</TableCell></TableRow> : rows.map((loan) => (
                <TableRow key={loan.id} className="hover:bg-slate-50">
                  <TableCell><div className="font-medium text-slate-800">{loan.loan_number}</div><div className="text-xs text-slate-500">{date(loan.start_date)} · {Number(loan.interest_rate)}% · {loan.term_months} months</div></TableCell>
                  <TableCell>{loan.employee?.full_name}<div className="text-xs text-slate-500">{loan.employee?.employee_number}</div></TableCell>
                  <TableCell>{titleCase(loan.type)}</TableCell>
                  <TableCell className="text-right tabular-nums">{money(loan.principal)}</TableCell>
                  <TableCell className="text-right font-semibold tabular-nums">{money(loan.balance)}</TableCell>
                  <TableCell className="text-right tabular-nums">{money(loan.installment_amount)}</TableCell>
                  <TableCell><StatusBadge status={loan.status} /></TableCell>
                  <TableCell className="text-right">
                    {can("loan.manage") ? (
                      <div className="flex justify-end gap-2">
                        {loan.status === "pending" ? <button className={buttonSecondary} onClick={() => approve(loan.id)}>Approve</button> : null}
                        {["approved", "pending"].includes(loan.status) ? <button className={buttonPrimary} onClick={() => disburse(loan.id)}>Disburse</button> : null}
                      </div>
                    ) : null}
                  </TableCell>
                </TableRow>
              ))}
            </TableBody>
          </Table>
        </div>
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>
    </div>
  );
}
