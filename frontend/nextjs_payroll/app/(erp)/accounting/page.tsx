"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Loading, Modal, PageHeader, Pagination, Panel, StatCard, StatusBadge } from "@/components/ui";
import { api, apiData } from "@/lib/api";
import { date, money } from "@/lib/format";
import type { Journal, Paginated } from "@/lib/types";
import { buttonDanger, buttonPrimary, buttonSecondary, cn } from "@/lib/ui";
import { BookOpen, CheckCircle2, Landmark, Scale } from "lucide-react";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type TrialRow = { account_id: number; code: string; name: string; type: string; debit: string; credit: string; balance: string; balance_side: string };
type Account = { id: number; code: string; name: string; type: string; is_group: boolean; is_active: boolean };

export default function AccountingPage() {
  const { can } = useAuth();
  const [tab, setTab] = useState("journals");
  const [journals, setJournals] = useState<Journal[]>([]);
  const [page, setPage] = useState(1);
  const [pagination, setPagination] = useState({ lastPage: 1, total: 0 });
  const [trial, setTrial] = useState<{ rows: TrialRow[]; total_debit: string; total_credit: string } | null>(null);
  const [accounts, setAccounts] = useState<Account[]>([]);
  const [selected, setSelected] = useState<Journal | null>(null);
  const [error, setError] = useState<string | null>(null);

  function loadJournals() {
    api<Paginated<Journal>>(`/journals?page=${page}`)
      .then((response) => {
        setJournals(response.data);
        setPagination({ lastPage: response.last_page, total: response.total });
      })
      .catch((exception) => setError(exception.message));
  }

  useEffect(loadJournals, [page]);

  useEffect(() => {
    if (tab === "trial") apiData<{ rows: TrialRow[]; total_debit: string; total_credit: string }>("/accounting/trial-balance").then(setTrial).catch((exception) => setError(exception.message));
    if (tab === "accounts") apiData<Account[]>("/accounts").then(setAccounts).catch((exception) => setError(exception.message));
  }, [tab]);

  async function openJournal(id: number) {
    try {
      setSelected(await apiData<Journal>(`/journals/${id}`));
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  async function postJournal(id: number) {
    try {
      await api(`/journals/${id}/post`, { method: "POST" });
      setSelected(null);
      loadJournals();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  async function reverseJournal(id: number) {
    const reason = window.prompt("Reason for reversing this journal:");
    if (!reason) return;
    try {
      await api(`/journals/${id}/reverse`, { method: "POST", body: JSON.stringify({ reason }) });
      setSelected(null);
      loadJournals();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  const posted = journals.filter((journal) => journal.status === "posted");
  const totalDebit = posted.reduce((sum, journal) => sum + Number(journal.total_debit ?? 0), 0);

  return (
    <div>
      <PageHeader eyebrow="Financial accounting" title="Payroll ledger" description="Every finalized payroll produces a balanced double-entry journal with ten analytical dimensions on every line." />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="mb-5 grid gap-4 sm:grid-cols-3">
        <StatCard label="Posted journals" value={posted.length} hint="Current page" tone="positive" icon={<CheckCircle2 size={16} />} />
        <StatCard label="Debit value" value={money(totalDebit)} hint="Posted journals on this page" icon={<Landmark size={16} />} />
        <StatCard label="Control" value="Balanced" hint="Debits must equal credits before posting" icon={<Scale size={16} />} />
      </div>

      <div className="mb-4 flex flex-wrap gap-1 border-b border-slate-200">
        {[["journals", "Journals"], ["trial", "Trial balance"], ["accounts", "Chart of accounts"]].map(([key, label]) => (
          <button key={key} onClick={() => setTab(key)} className={cn("border-b-2 px-4 py-2.5 text-sm font-medium", tab === key ? "border-emerald-600 text-emerald-700" : "border-transparent text-slate-500 hover:text-slate-800")}>{label}</button>
        ))}
      </div>

      {tab === "journals" ? (
        <Panel title="Journal register" subtitle="Payroll, manual and reversal journals">
          <div className="overflow-x-auto">
            <Table>
              <TableHeader><TableRow><TableHead>Journal</TableHead><TableHead>Date</TableHead><TableHead>Type</TableHead><TableHead>Description</TableHead><TableHead className="text-right">Debit</TableHead><TableHead className="text-right">Credit</TableHead><TableHead>Status</TableHead></TableRow></TableHeader>
              <TableBody>
                {journals.length === 0 ? <TableRow><TableCell colSpan={7}>No journals yet.</TableCell></TableRow> : journals.map((journal) => (
                  <TableRow key={journal.id} className="cursor-pointer hover:bg-slate-50" onClick={() => openJournal(journal.id)}>
                    <TableCell><div className="flex items-center gap-2 font-medium text-slate-800"><BookOpen size={14} className="text-slate-400" />{journal.journal_number}</div></TableCell>
                    <TableCell>{date(journal.journal_date)}</TableCell>
                    <TableCell>{journal.type}</TableCell>
                    <TableCell><span className="block max-w-md truncate">{journal.description}</span></TableCell>
                    <TableCell className="text-right tabular-nums">{money(journal.total_debit)}</TableCell>
                    <TableCell className="text-right tabular-nums">{money(journal.total_credit)}</TableCell>
                    <TableCell><StatusBadge status={journal.status} /></TableCell>
                  </TableRow>
                ))}
              </TableBody>
            </Table>
          </div>
          <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
        </Panel>
      ) : null}

      {tab === "trial" ? (
        <Panel title="Trial balance" subtitle="Posted payroll journals only">
          {!trial ? <div className="p-5"><Loading label="Calculating trial balance" /></div> : (
            <>
              <div className="overflow-x-auto">
                <Table>
                  <TableHeader><TableRow><TableHead>Code</TableHead><TableHead>Account</TableHead><TableHead>Type</TableHead><TableHead className="text-right">Debit</TableHead><TableHead className="text-right">Credit</TableHead><TableHead className="text-right">Balance</TableHead></TableRow></TableHeader>
                  <TableBody>
                    {trial.rows.length === 0 ? <TableRow><TableCell colSpan={6}>No posted journals.</TableCell></TableRow> : trial.rows.map((row) => (
                      <TableRow key={row.account_id} className="hover:bg-slate-50">
                        <TableCell>{row.code}</TableCell><TableCell>{row.name}</TableCell><TableCell>{row.type}</TableCell>
                        <TableCell className="text-right tabular-nums">{money(row.debit)}</TableCell>
                        <TableCell className="text-right tabular-nums">{money(row.credit)}</TableCell>
                        <TableCell className="text-right font-medium tabular-nums">{money(row.balance)} <span className="text-[10px] text-slate-400">{row.balance_side}</span></TableCell>
                      </TableRow>
                    ))}
                  </TableBody>
                </Table>
              </div>
              <div className="flex justify-end gap-6 border-t border-slate-200 px-5 py-3 text-sm font-semibold">
                <span>Debit {money(trial.total_debit)}</span><span>Credit {money(trial.total_credit)}</span>
              </div>
            </>
          )}
        </Panel>
      ) : null}

      {tab === "accounts" ? (
        <Panel title="Chart of accounts" subtitle="Posting accounts used by payroll mapping rules">
          <div className="overflow-x-auto">
            <Table>
              <TableHeader><TableRow><TableHead>Code</TableHead><TableHead>Name</TableHead><TableHead>Type</TableHead><TableHead>Posting</TableHead><TableHead>Active</TableHead></TableRow></TableHeader>
              <TableBody>
                {accounts.map((account) => (
                  <TableRow key={account.id} className={account.is_group ? "bg-slate-50/70" : "hover:bg-slate-50"}>
                    <TableCell className="font-mono text-xs">{account.code}</TableCell>
                    <TableCell>{account.name}</TableCell>
                    <TableCell><span className="text-xs uppercase tracking-wide text-slate-500">{account.type}</span></TableCell>
                    <TableCell>{account.is_group ? "Group" : "Postable"}</TableCell>
                    <TableCell>{account.is_active ? "Yes" : "No"}</TableCell>
                  </TableRow>
                ))}
              </TableBody>
            </Table>
          </div>
        </Panel>
      ) : null}

      <Modal open={selected !== null} onClose={() => setSelected(null)} title={selected?.journal_number ?? "Journal"} description={selected ? `${selected.description} · ${date(selected.journal_date)}` : undefined} wide footer={
        selected ? (
          <>
            {can("accounting.journal.post") && ["draft", "approved"].includes(selected.status) ? <button className={buttonPrimary} onClick={() => postJournal(selected.id)}>Post journal</button> : null}
            {can("accounting.journal.reverse") && selected.status === "posted" ? <button className={buttonDanger} onClick={() => reverseJournal(selected.id)}>Reverse</button> : null}
            <button className={buttonSecondary} onClick={() => setSelected(null)}>Close</button>
          </>
        ) : null
      }>
        {selected ? (
          <div>
            <div className="mb-3 flex flex-wrap items-center gap-3 text-xs text-slate-500">
              <StatusBadge status={selected.status} />
              <span>Debit {money(selected.total_debit)}</span><span>Credit {money(selected.total_credit)}</span>
              {selected.balanced ? <span className="font-semibold text-emerald-700">Balanced</span> : <span className="font-semibold text-rose-700">Unbalanced</span>}
            </div>
            <div className="overflow-x-auto">
              <Table>
                <TableHeader><TableRow><TableHead>#</TableHead><TableHead>Account</TableHead><TableHead>Description</TableHead><TableHead>Analysis</TableHead><TableHead className="text-right">Debit</TableHead><TableHead className="text-right">Credit</TableHead></TableRow></TableHeader>
                <TableBody>
                  {selected.lines?.map((line) => (
                    <TableRow key={line.id}>
                      <TableCell>{line.line_number}</TableCell>
                      <TableCell><div className="font-medium">{line.account.code} · {line.account.name}</div></TableCell>
                      <TableCell><div className="max-w-xs text-xs">{line.description}</div>{line.allocation_percentage < 100 ? <span className="text-[10px] font-semibold text-indigo-600">{line.allocation_percentage}% split</span> : null}</TableCell>
                      <TableCell><div className="flex max-w-xs flex-wrap gap-1">{line.analysis?.slice(0, 4).map((assignment, index) => <span key={index} title={assignment.dimension} className="rounded bg-slate-100 px-1.5 py-0.5 text-[10px] text-slate-600">{assignment.slot}:{assignment.code}</span>)}</div></TableCell>
                      <TableCell className="text-right tabular-nums">{Number(line.debit) ? money(line.debit) : "—"}</TableCell>
                      <TableCell className="text-right tabular-nums">{Number(line.credit) ? money(line.credit) : "—"}</TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </div>
          </div>
        ) : null}
      </Modal>
    </div>
  );
}
