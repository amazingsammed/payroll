"use client";

import { createContext, useContext, type ReactNode } from "react";
import type { User } from "@/lib/types";

const AuthContext = createContext<{ user: User; can: (permission: string) => boolean } | null>(null);

export function AuthProvider({ user, children }: { user: User; children: ReactNode }) {
  const can = (permission: string) => user.permissions.includes(permission);
  return <AuthContext.Provider value={{ user, can }}>{children}</AuthContext.Provider>;
}

export function useAuth() {
  const context = useContext(AuthContext);
  if (!context) {
    throw new Error("useAuth must be used inside the ERP shell.");
  }
  return context;
}
