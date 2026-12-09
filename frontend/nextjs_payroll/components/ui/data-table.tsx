"use client";

import { ChevronDown, ChevronUp, ChevronsUpDown, Search } from "lucide-react";
import { useMemo, useState, type ReactNode } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import { cn, input } from "@/lib/ui";

export type DataTableColumn<T> = {
  key: string;
  header: ReactNode;
  cell: (row: T) => ReactNode;
  sortValue?: (row: T) => string | number;
  className?: string;
  headerClassName?: string;
};

type SortState = { key: string; direction: "asc" | "desc" } | null;

export function DataTable<T>({
  columns,
  data,
  getRowId,
  searchText,
  searchPlaceholder = "Search…",
  toolbar,
  actions,
  actionsHeader = "",
  onRowClick,
  pageSize = 10,
  showPagination = true,
  emptyMessage = "No records found.",
  rowClassName,
  initialSort,
}: {
  columns: DataTableColumn<T>[];
  data: T[];
  getRowId: (row: T) => string | number;
  searchText?: (row: T) => string;
  searchPlaceholder?: string;
  toolbar?: ReactNode;
  actions?: (row: T) => ReactNode;
  actionsHeader?: string;
  onRowClick?: (row: T) => void;
  pageSize?: number;
  showPagination?: boolean;
  emptyMessage?: string;
  rowClassName?: (row: T) => string | undefined;
  initialSort?: SortState;
}) {
  const [query, setQuery] = useState("");
  const [sort, setSort] = useState<SortState>(initialSort ?? null);
  const [page, setPage] = useState(1);

  const filtered = useMemo(() => {
    let rows = data;

    if (query && searchText) {
      const needle = query.toLowerCase();
      rows = rows.filter((row) => searchText(row).toLowerCase().includes(needle));
    }

    if (sort) {
      const column = columns.find((item) => item.key === sort.key);
      if (column?.sortValue) {
        rows = [...rows].sort((left, right) => {
          const a = column.sortValue!(left);
          const b = column.sortValue!(right);
          if (a === b) return 0;
          return (a > b ? 1 : -1) * (sort.direction === "asc" ? 1 : -1);
        });
      }
    }

    return rows;
  }, [data, query, sort, columns, searchText]);

  const pageCount = Math.max(1, Math.ceil(filtered.length / pageSize));
  const currentPage = Math.min(page, pageCount);
  const visible = showPagination ? filtered.slice((currentPage - 1) * pageSize, currentPage * pageSize) : filtered;
  const columnCount = columns.length + (actions ? 1 : 0);

  function toggleSort(column: DataTableColumn<T>) {
    if (!column.sortValue) return;
    setSort((current) => {
      if (current?.key !== column.key) return { key: column.key, direction: "asc" };
      if (current.direction === "asc") return { key: column.key, direction: "desc" };
      return null;
    });
  }

  function SortIcon({ column }: { column: DataTableColumn<T> }) {
    if (!column.sortValue) return null;
    if (sort?.key !== column.key) return <ChevronsUpDown size={12} className="opacity-40" />;
    return sort.direction === "asc" ? <ChevronUp size={12} /> : <ChevronDown size={12} />;
  }

  return (
    <div>
      {searchText || toolbar ? (
        <div className="flex flex-wrap items-center gap-3 border-b border-slate-100 px-4 py-3">
          {searchText ? (
            <div className="relative min-w-[220px] flex-1">
              <Search size={15} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" />
              <input
                className={`${input} pl-9`}
                placeholder={searchPlaceholder}
                value={query}
                onChange={(event) => {
                  setQuery(event.target.value);
                  setPage(1);
                }}
              />
            </div>
          ) : null}
          {toolbar ? <div className="flex flex-wrap items-center gap-2">{toolbar}</div> : null}
          <span className="ml-auto text-xs text-slate-400">{filtered.length} row(s)</span>
        </div>
      ) : null}

      <div className="overflow-x-auto">
        <Table>
          <TableHeader>
            <TableRow>
              {columns.map((column) => (
                <TableHead key={column.key} className={column.headerClassName}>
                  {column.sortValue ? (
                    <button type="button" className="inline-flex items-center gap-1.5 uppercase hover:text-slate-700" onClick={() => toggleSort(column)}>
                      {column.header}
                      <SortIcon column={column} />
                    </button>
                  ) : column.header}
                </TableHead>
              ))}
              {actions ? <TableHead className="text-right">{actionsHeader}</TableHead> : null}
            </TableRow>
          </TableHeader>
          <TableBody>
            {visible.length === 0 ? (
              <TableRow>
                <TableCell colSpan={columnCount} className="py-10 text-center text-sm text-slate-500">{emptyMessage}</TableCell>
              </TableRow>
            ) : visible.map((row) => (
              <TableRow
                key={getRowId(row)}
                className={cn(onRowClick ? "cursor-pointer" : undefined, rowClassName?.(row))}
                onClick={onRowClick ? () => onRowClick(row) : undefined}
              >
                {columns.map((column) => (
                  <TableCell key={column.key} className={column.className}>{column.cell(row)}</TableCell>
                ))}
                {actions ? <TableCell className="text-right" onClick={(event) => event.stopPropagation()}>{actions(row)}</TableCell> : null}
              </TableRow>
            ))}
          </TableBody>
        </Table>
      </div>

      {showPagination && filtered.length > 0 ? (
        <div className="flex flex-wrap items-center justify-between gap-3 border-t border-slate-100 px-4 py-3 text-xs text-slate-500">
          <span>
            Showing {(currentPage - 1) * pageSize + 1}–{Math.min(currentPage * pageSize, filtered.length)} of {filtered.length}
          </span>
          <div className="flex items-center gap-2">
            <button
              type="button"
              className="rounded-lg border border-slate-200 px-2.5 py-1.5 font-medium text-slate-600 disabled:opacity-40"
              onClick={() => setPage((value) => Math.max(1, value - 1))}
              disabled={currentPage === 1}
            >
              Previous
            </button>
            <span>Page {currentPage} of {pageCount}</span>
            <button
              type="button"
              className="rounded-lg border border-slate-200 px-2.5 py-1.5 font-medium text-slate-600 disabled:opacity-40"
              onClick={() => setPage((value) => Math.min(pageCount, value + 1))}
              disabled={currentPage === pageCount}
            >
              Next
            </button>
          </div>
        </div>
      ) : null}
    </div>
  );
}
