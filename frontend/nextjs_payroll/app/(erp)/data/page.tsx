"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { api, apiData, apiPage, downloadUrl } from "@/lib/api";
import { dateTime, titleCase } from "@/lib/format";
import { buttonPrimary, buttonSecondary, input, label, table, td, th } from "@/lib/ui";
import { Download, FileUp } from "lucide-react";
import { useEffect, useState } from "react";

type ImportType = { type: string; columns: string[] };
type ImportBatch = { id: number; type: string; original_filename: string; status: string; rows_total: number; rows_valid: number; rows_failed: number; rows_imported: number; created_at: string };
type PreviewResponse = { batch: ImportBatch; rows_total: number; rows_valid: number; rows_failed: number; errors: { row_number: number; message: string }[]; preview: Record<string, string>[] };
type ExportJob = { id: number; type: string; format: string; status: string; row_count?: number; created_at: string };

export default function DataPage() {
  const { can } = useAuth();
  const [tab, setTab] = useState("imports");
  const [importTypes, setImportTypes] = useState<ImportType[]>([]);
  const [exportTypes, setExportTypes] = useState<string[]>([]);
  const [batches, setBatches] = useState<ImportBatch[]>([]);
  const [exports, setExports] = useState<ExportJob[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [open, setOpen] = useState(false);
  const [preview, setPreview] = useState<PreviewResponse | null>(null);
  const [saving, setSaving] = useState(false);
  const [uploadType, setUploadType] = useState("employees");

  function load() {
    apiPage<ImportBatch>("/imports").then((data) => setBatches(data.data)).catch(() => undefined);
    apiPage<ExportJob>("/exports").then((data) => setExports(data.data)).catch(() => undefined);
  }

  useEffect(() => {
    apiData<ImportType[]>("/imports/types").then((data) => { setImportTypes(data); if (data[0]) setUploadType(data[0].type); }).catch(() => undefined);
    apiData<string[]>("/exports/types").then(setExportTypes).catch(() => undefined);
    load();
  }, []);

  async function upload(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    const form = event.currentTarget;
    const data = new FormData(form);
    try {
      const response = await api<{ data: PreviewResponse }>("/imports", { method: "POST", body: data });
      setPreview(response.data);
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function commit() {
    if (!preview) return;
    setSaving(true);
    try {
      await api(`/imports/${preview.batch.id}/commit`, { method: "POST" });
      setOpen(false);
      setPreview(null);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function createExport(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setSaving(true);
    const data = new FormData(event.currentTarget);
    try {
      const response = await apiData<{ job: ExportJob }>("/exports", {
        method: "POST",
        body: JSON.stringify({ type: data.get("type"), format: data.get("format"), filters: {} }),
      });
      window.open(downloadUrl(`/exports/${response.job.id}/download`), "_blank");
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  return (
    <div>
      <PageHeader
        eyebrow="Data management"
        title="Import and export centre"
        description="Validate before you commit. Imports never post directly to finalized payroll or posted journals; every batch preserves the original file and error history."
        actions={can("import.manage") ? <button className={buttonPrimary} onClick={() => { setOpen(true); setPreview(null); }}><FileUp size={15} /> New import</button> : null}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="mb-4 flex gap-1 border-b border-slate-200">
        {[["imports", "Imports"], ["exports", "Exports"]].map(([key, label]) => (
          <button key={key} onClick={() => setTab(key)} className={`border-b-2 px-4 py-2.5 text-sm font-medium ${tab === key ? "border-emerald-600 text-emerald-700" : "border-transparent text-slate-500 hover:text-slate-800"}`}>{label}</button>
        ))}
      </div>

      {tab === "imports" ? (
        <Panel title="Import history" subtitle="Original files, validation results and commit outcomes">
          <div className="overflow-x-auto">
            <table className={table}>
              <thead><tr><th className={th}>Type</th><th className={th}>File</th><th className={th}>Status</th><th className={`${th} text-right`}>Rows</th><th className={`${th} text-right`}>Valid</th><th className={`${th} text-right`}>Failed</th><th className={`${th} text-right`}>Imported</th><th className={th}>Uploaded</th><th /></tr></thead>
              <tbody>
                {batches.length === 0 ? <tr><td className={td} colSpan={9}>No import batches.</td></tr> : batches.map((batch) => (
                  <tr key={batch.id} className="hover:bg-slate-50">
                    <td className={td}>{titleCase(batch.type)}</td>
                    <td className={td}><span className="block max-w-xs truncate">{batch.original_filename}</span></td>
                    <td className={td}><StatusBadge status={batch.status} /></td>
                    <td className={`${td} text-right tabular-nums`}>{batch.rows_total}</td>
                    <td className={`${td} text-right tabular-nums`}>{batch.rows_valid}</td>
                    <td className={`${td} text-right tabular-nums`}>{batch.rows_failed}</td>
                    <td className={`${td} text-right tabular-nums`}>{batch.rows_imported}</td>
                    <td className={td}>{dateTime(batch.created_at)}</td>
                    <td className={`${td} text-right`}><a className={buttonSecondary} href={downloadUrl(`/imports/${batch.id}/download`)} target="_blank" rel="noreferrer">Original</a></td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </Panel>
      ) : (
        <div className="grid gap-5 lg:grid-cols-[1fr_1.4fr]">
          <Panel title="Generate export" subtitle="Payroll, statutory, HR and ledger datasets">
            <form onSubmit={createExport} className="space-y-4 p-5">
              <div><label className={label}>Dataset</label><select name="type" className={input}>{exportTypes.map((type) => <option key={type} value={type}>{titleCase(type)}</option>)}</select></div>
              <div><label className={label}>Format</label><select name="format" className={input}><option value="xlsx">Excel (XLSX)</option><option value="csv">CSV</option><option value="json">JSON</option></select></div>
              <button className={buttonPrimary} disabled={saving}><Download size={15} /> {saving ? "Generating…" : "Generate and download"}</button>
            </form>
          </Panel>
          <Panel title="Export history" subtitle="Files are stored privately and downloaded through an authorised route">
            <div className="overflow-x-auto">
              <table className={table}>
                <thead><tr><th className={th}>Dataset</th><th className={th}>Format</th><th className={th}>Status</th><th className={`${th} text-right`}>Rows</th><th className={th}>Created</th><th /></tr></thead>
                <tbody>
                  {exports.length === 0 ? <tr><td className={td} colSpan={6}>No exports yet.</td></tr> : exports.map((job) => (
                    <tr key={job.id}><td className={td}>{titleCase(job.type)}</td><td className={td}>{job.format.toUpperCase()}</td><td className={td}><StatusBadge status={job.status} /></td><td className={`${td} text-right`}>{job.row_count ?? "—"}</td><td className={td}>{dateTime(job.created_at)}</td><td className={`${td} text-right`}>{job.status === "completed" ? <a className={buttonSecondary} href={downloadUrl(`/exports/${job.id}/download`)} target="_blank" rel="noreferrer">Download</a> : null}</td></tr>
                  ))}
                </tbody>
              </table>
            </div>
          </Panel>
        </div>
      )}

      <Modal open={open} onClose={() => setOpen(false)} title="Import data" description="Upload CSV, XLSX or JSON. Preview validates every row before commit." wide footer={
        <>
          <button className={buttonSecondary} onClick={() => setOpen(false)}>Cancel</button>
          {preview ? <button className={buttonPrimary} onClick={commit} disabled={saving || preview.rows_valid === 0}>{saving ? "Committing…" : `Commit ${preview.rows_valid} valid row(s)`}</button> : <button className={buttonPrimary} form="import-form" disabled={saving}>{saving ? "Validating…" : "Upload and validate"}</button>}
        </>
      }>
        <form id="import-form" onSubmit={upload} className="space-y-4">
          <div className="grid gap-4 sm:grid-cols-2">
            <div><label className={label}>Import type</label><select name="type" className={input} value={uploadType} onChange={(event) => setUploadType(event.target.value)}>{importTypes.map((type) => <option key={type.type} value={type.type}>{titleCase(type.type)}</option>)}</select></div>
            <div><label className={label}>File</label><input name="file" type="file" accept=".csv,.xlsx,.xls,.json" className={input} required /></div>
          </div>
          <div className="rounded-lg border border-slate-200 bg-slate-50 px-3 py-2 text-xs text-slate-600">
            <p className="font-semibold">Expected columns</p>
            <p className="mt-1 break-words">{importTypes.find((type) => type.type === uploadType)?.columns.join(", ")}</p>
            <a className="mt-1 inline-block font-semibold text-emerald-700" href={downloadUrl(`/imports/templates/${uploadType}`)}>Download CSV template</a>
          </div>
          <div><label className={label}>Column mapping (optional JSON)</label><textarea name="mapping" className={input} rows={3} placeholder='{"External Employee ID":"employee_number","Clock In":"start_time"}' /></div>
        </form>

        {preview ? (
          <div className="mt-5 space-y-3">
            <div className="flex flex-wrap gap-4 rounded-lg border border-slate-200 bg-white px-4 py-3 text-sm">
              <span>Total <strong>{preview.rows_total}</strong></span>
              <span className="text-emerald-700">Valid <strong>{preview.rows_valid}</strong></span>
              <span className="text-rose-700">Failed <strong>{preview.rows_failed}</strong></span>
            </div>
            {preview.errors.length > 0 ? (
              <div className="max-h-40 overflow-auto rounded-lg border border-rose-200 bg-rose-50 p-3 text-xs text-rose-700">
                {preview.errors.map((row, index) => <p key={index}>Row {row.row_number}: {row.message}</p>)}
              </div>
            ) : null}
            {preview.preview.length > 0 ? (
              <div className="max-h-52 overflow-auto">
                <table className={table}>
                  <thead><tr>{Object.keys(preview.preview[0]).filter((key) => key !== "__row").map((key) => <th key={key} className={th}>{titleCase(key)}</th>)}</tr></thead>
                  <tbody>{preview.preview.map((row, index) => <tr key={index}>{Object.entries(row).filter(([key]) => key !== "__row").map(([key, value]) => <td key={key} className={td}>{String(value ?? "")}</td>)}</tr>)}</tbody>
                </table>
              </div>
            ) : null}
          </div>
        ) : null}
      </Modal>
    </div>
  );
}
