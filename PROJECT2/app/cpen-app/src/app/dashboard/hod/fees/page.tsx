"use client";

import { useEffect, useState } from "react";
import styles from "./fees.module.css";

interface Fee_status {
  student_id: string;
  student_name: string;
  level: number;
  total_fee_required: number;
  total_paid: number;
  outstanding_balance: number;
}

export default function FeesPage() {
  const [fees, setFees] = useState<Fee_status[]>([]);

  useEffect(() => {
    fetch("/api/fees")
      .then((res) => res.json())
      .then((data) => setFees(data))
      .catch((err) => console.error("Could not fetch json", err));
  }, []);

  return (
    <div className={styles.container}>
      <h1 className={styles.title}>Student Fees Dashboard</h1>

      <div className={styles.tableWrapper}>
        <table className={styles.table}>
          <thead>
            <tr className={styles.headerRow}>
              <th className={styles.cell}>Student ID</th>
              <th className={styles.cell}>Name</th>
              <th className={styles.cell}>Level</th>
              <th className={styles.cell}>Required (GHS)</th>
              <th className={styles.cell}>Paid (GHS)</th>
              <th className={styles.cell}>Outstanding (GHS)</th>
            </tr>
          </thead>
          <tbody>
            {fees.map((fee) => (
              <tr key={fee.student_id}>
                <td className={styles.cell}>{fee.student_id}</td>
                <td className={styles.cell}>{fee.student_name}</td>
                <td className={styles.cell}>{fee.level}</td>
                <td className={styles.cell}>{fee.total_fee_required}</td>
                <td className={styles.cell}>{fee.total_paid}</td>
                <td className={styles.outstandingCell}>
                  {fee.outstanding_balance}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}
