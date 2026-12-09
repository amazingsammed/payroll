"use client";

import { ErrorBanner, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { DataTable, type DataTableColumn } from "@/components/ui/data-table";
import { api, apiData } from "@/lib/api";
import { dateTime } from "@/lib/format";
import { buttonDanger, buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Plus, Shield, UserRound } from "lucide-react";
import { useEffect, useState } from "react";

type UserRow = { id: number; name: string; email: string; phone?: string; is_active: boolean; last_login_at?: string; employee_id?: number; roles: { id: number; name: string; slug: string }[] };
type Role = { id: number; name: string; slug: string; description?: string; permissions: { id: number; name: string; slug: string; module: string }[] };

export default function UsersPage() {
  const [tab, setTab] = useState("users");
  const [users, setUsers] = useState<UserRow[]>([]);
  const [roles, setRoles] = useState<Role[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [open, setOpen] = useState(false);
  const [saving, setSaving] = useState(false);

  function load() {
    apiData<UserRow[]>("/users").then(setUsers).catch((exception) => setError(exception.message));
    apiData<Role[]>("/roles").then(setRoles).catch((exception) => setError(exception.message));
  }

  useEffect(load, []);

  async function createUser(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    const data = new FormData(event.currentTarget);
    const roleIds = data.getAll("role_ids").map(String);
    try {
      await api("/users", {
        method: "POST",
        body: JSON.stringify({
          name: data.get("name"),
          email: data.get("email"),
          phone: data.get("phone"),
          password: data.get("password"),
          role_ids: roleIds,
        }),
      });
      setOpen(false);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function revoke(user: UserRow) {
    if (!window.confirm(`Revoke all API sessions for ${user.name}?`)) return;
    try {
      await api(`/users/${user.id}/revoke-sessions`, { method: "POST" });
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  const userColumns: DataTableColumn<UserRow>[] = [
    {
      key: "user",
      header: "User",
      sortValue: (user) => user.name,
      cell: (user) => (
        <div>
          <div className="flex items-center gap-2 font-medium text-slate-900"><UserRound size={14} className="text-slate-400" />{user.name}</div>
          <div className="text-xs text-slate-500">{user.email}</div>
        </div>
      ),
    },
    { key: "roles", header: "Roles", cell: (user) => <div className="flex flex-wrap gap-1">{user.roles.map((role) => <span key={role.id} className="rounded-full bg-slate-100 px-2 py-0.5 text-[10px] font-semibold text-slate-600">{role.name}</span>)}</div> },
    { key: "status", header: "Status", cell: (user) => <StatusBadge status={user.is_active ? "active" : "suspended"} /> },
    { key: "last_login", header: "Last login", sortValue: (user) => user.last_login_at ?? "", cell: (user) => user.last_login_at ? dateTime(user.last_login_at) : "Never" },
    { key: "employee", header: "Employee link", cell: (user) => user.employee_id ? `#${user.employee_id}` : "—" },
  ];

  return (
    <div>
      <PageHeader
        eyebrow="System administration"
        title="Users, roles and permissions"
        description="Access is permission-based and scoped to the selected business. Salary and bank visibility are separately controlled."
        actions={<button className={buttonPrimary} onClick={() => setOpen(true)}><Plus size={15} /> New user</button>}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="mb-4 flex gap-1 border-b border-slate-200">
        {[["users", "Users"], ["roles", "Roles & permissions"]].map(([key, labelText]) => (
          <button key={key} onClick={() => setTab(key)} className={`border-b-2 px-4 py-2.5 text-sm font-medium ${tab === key ? "border-emerald-600 text-emerald-700" : "border-transparent text-slate-500 hover:text-slate-800"}`}>{labelText}</button>
        ))}
      </div>

      {tab === "users" ? (
        <Panel title="Business users" subtitle="Membership is required for business isolation">
          <DataTable
            columns={userColumns}
            data={users}
            getRowId={(user) => user.id}
            searchText={(user) => `${user.name} ${user.email} ${user.roles.map((role) => role.name).join(" ")}`}
            searchPlaceholder="Search user or role…"
            emptyMessage="No users found."
            pageSize={10}
            actionsHeader=""
            actions={(user) => <button className={buttonDanger} onClick={() => revoke(user)}>Revoke sessions</button>}
          />
        </Panel>
      ) : (
        <div className="grid gap-4 md:grid-cols-2 xl:grid-cols-3">
          {roles.map((role) => (
            <div key={role.id} className="rounded-xl border border-slate-200 bg-white p-5">
              <div className="flex items-start justify-between gap-2">
                <div><h3 className="flex items-center gap-2 font-semibold text-slate-900"><Shield size={15} className="text-emerald-600" />{role.name}</h3><p className="mt-0.5 text-xs text-slate-500">{role.description ?? role.slug}</p></div>
                <span className="rounded-full bg-slate-100 px-2 py-0.5 text-[10px] font-semibold text-slate-600">{role.permissions.length}</span>
              </div>
              <div className="mt-3 flex flex-wrap gap-1">{role.permissions.slice(0, 12).map((permission) => <span key={permission.id} className="rounded bg-slate-50 px-1.5 py-0.5 font-mono text-[9px] text-slate-500 ring-1 ring-slate-200">{permission.slug}</span>)}{role.permissions.length > 12 ? <span className="text-[10px] text-slate-400">+{role.permissions.length - 12}</span> : null}</div>
            </div>
          ))}
        </div>
      )}

      <Modal open={open} onClose={() => setOpen(false)} title="Create user" description="Assign one or more business roles. The user can then switch business if granted membership." footer={
        <>
          <button className={buttonSecondary} onClick={() => setOpen(false)}>Cancel</button>
          <button className={buttonPrimary} form="user-form" disabled={saving}>{saving ? "Creating…" : "Create user"}</button>
        </>
      }>
        <form id="user-form" onSubmit={createUser} className="space-y-4">
          <div className="grid gap-4 sm:grid-cols-2">
            <div><label className={label}>Full name</label><input name="name" className={input} required /></div>
            <div><label className={label}>Email</label><input name="email" className={input} type="email" required /></div>
            <div><label className={label}>Phone</label><input name="phone" className={input} /></div>
            <div><label className={label}>Temporary password</label><input name="password" className={input} type="password" minLength={8} required /></div>
          </div>
          <div>
            <label className={label}>Roles</label>
            <div className="grid gap-2 sm:grid-cols-2">{roles.map((role) => <label key={role.id} className="flex items-center gap-2 rounded-lg border border-slate-200 px-3 py-2 text-sm"><input type="checkbox" name="role_ids" value={role.id} defaultChecked={role.slug === "employee"} />{role.name}</label>)}</div>
          </div>
        </form>
      </Modal>
    </div>
  );
}
