"use client";

import { Check } from "lucide-react";
import Link from "next/link";
import { createContext, useContext, useEffect, useRef, useState, type ReactNode } from "react";
import { createPortal } from "react-dom";
import { cn } from "@/lib/ui";

const DropdownContext = createContext<{ close: () => void }>({ close: () => undefined });
const MENU_WIDTH = 200;

export function DropdownMenu({
  trigger,
  children,
  align = "end",
  triggerClassName,
  label,
}: {
  trigger: ReactNode;
  children: ReactNode;
  align?: "start" | "end";
  triggerClassName?: string;
  label?: string;
}) {
  const [open, setOpen] = useState(false);
  const [position, setPosition] = useState<{ top: number; left: number } | null>(null);
  const triggerRef = useRef<HTMLButtonElement | null>(null);
  const menuRef = useRef<HTMLDivElement | null>(null);

  function openMenu() {
    const rect = triggerRef.current?.getBoundingClientRect();
    if (!rect) return;

    const left = align === "end" ? rect.right - MENU_WIDTH : rect.left;
    setPosition({
      top: rect.bottom + 4,
      left: Math.max(8, Math.min(left, window.innerWidth - MENU_WIDTH - 8)),
    });
    setOpen(true);
  }

  useEffect(() => {
    if (!open) return;

    function onPointerDown(event: MouseEvent) {
      const target = event.target as Node;
      if (menuRef.current?.contains(target) || triggerRef.current?.contains(target)) return;
      setOpen(false);
    }

    function onKeyDown(event: KeyboardEvent) {
      if (event.key === "Escape") setOpen(false);
    }

    function onViewportResize() {
      setOpen(false);
    }

    function onViewportScroll(event: Event) {
      const target = event.target as Node | null;
      if (target && menuRef.current?.contains(target)) return;
      setOpen(false);
    }

    document.addEventListener("mousedown", onPointerDown);
    document.addEventListener("keydown", onKeyDown);
    window.addEventListener("resize", onViewportResize);
    window.addEventListener("scroll", onViewportScroll, true);

    return () => {
      document.removeEventListener("mousedown", onPointerDown);
      document.removeEventListener("keydown", onKeyDown);
      window.removeEventListener("resize", onViewportResize);
      window.removeEventListener("scroll", onViewportScroll, true);
    };
  }, [open]);

  return (
    <div className="relative inline-flex">
      <button
        ref={triggerRef}
        type="button"
        className={triggerClassName}
        aria-haspopup="menu"
        aria-expanded={open}
        aria-label={label}
        onClick={() => (open ? setOpen(false) : openMenu())}
      >
        {trigger}
      </button>
      {open && position
        ? createPortal(
            <div
              ref={menuRef}
              role="menu"
              style={{ position: "fixed", top: position.top, left: position.left, width: MENU_WIDTH }}
              className="z-[100] max-h-[320px] overflow-y-auto rounded-lg border border-slate-200 bg-white py-1 text-sm shadow-xl"
            >
              <DropdownContext.Provider value={{ close: () => setOpen(false) }}>{children}</DropdownContext.Provider>
            </div>,
            document.body,
          )
        : null}
    </div>
  );
}

export function DropdownMenuLabel({ children }: { children: ReactNode }) {
  return <div className="px-3 py-1.5 text-[11px] font-semibold uppercase tracking-wide text-slate-400">{children}</div>;
}

export function DropdownMenuSeparator() {
  return <div className="my-1 h-px bg-slate-100" />;
}

export function DropdownMenuItem({
  children,
  href,
  onClick,
  icon,
  danger,
}: {
  children: ReactNode;
  href?: string;
  onClick?: () => void;
  icon?: ReactNode;
  danger?: boolean;
}) {
  const { close } = useContext(DropdownContext);
  const className = cn(
    "flex w-full items-center gap-2 px-3 py-2 text-left text-sm transition",
    danger ? "text-rose-600 hover:bg-rose-50" : "text-slate-700 hover:bg-slate-50",
  );

  if (href) {
    return (
      <Link href={href} role="menuitem" className={className} onClick={close}>
        {icon}
        {children}
      </Link>
    );
  }

  return (
    <button
      type="button"
      role="menuitem"
      className={className}
      onClick={() => {
        close();
        onClick?.();
      }}
    >
      {icon}
      {children}
    </button>
  );
}

export function DropdownMenuCheckboxItem({
  checked,
  onCheckedChange,
  children,
}: {
  checked: boolean;
  onCheckedChange: (checked: boolean) => void;
  children: ReactNode;
}) {
  return (
    <button
      type="button"
      role="menuitemcheckbox"
      aria-checked={checked}
      className="flex w-full items-center gap-2 px-3 py-2 text-left text-sm capitalize text-slate-700 hover:bg-slate-50"
      onClick={() => onCheckedChange(!checked)}
    >
      <span
        className={cn(
          "flex h-4 w-4 shrink-0 items-center justify-center rounded border",
          checked ? "border-emerald-600 bg-emerald-600 text-white" : "border-slate-300 bg-white",
        )}
      >
        {checked ? <Check size={11} strokeWidth={3} /> : null}
      </span>
      <span>{children}</span>
    </button>
  );
}
