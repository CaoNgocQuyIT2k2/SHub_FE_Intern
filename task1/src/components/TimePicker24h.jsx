"use client";
import { useState } from "react";

export default function TimePicker24h({ label, onChange }) {
  const [hour, setHour] = useState("");
  const [minute, setMinute] = useState("");

  const handleChange = (h, m) => {
    if (h === "" || m === "") return;
    const hh = h.toString().padStart(2, "0");
    const mm = m.toString().padStart(2, "0");
    const value = `${hh}:${mm}:00`;
    if (onChange) onChange(value);
  };

  return (
    <div className="flex flex-col gap-2">
      <label className="text-sm font-semibold text-gray-700">{label}</label>
      <div className="flex gap-2">
        <select
          className="flex-1 border border-gray-300 rounded-xl p-2 shadow-sm focus:ring-2 focus:ring-blue-400 focus:outline-none"
          value={hour}
          onChange={(e) => {
            setHour(e.target.value);
            handleChange(e.target.value, minute);
          }}
        >
          <option value="">Giờ</option>
          {Array.from({ length: 24 }, (_, i) => (
            <option key={i} value={i}>
              {i.toString().padStart(2, "0")}
            </option>
          ))}
        </select>

        <select
          className="flex-1 border border-gray-300 rounded-xl p-2 shadow-sm focus:ring-2 focus:ring-blue-400 focus:outline-none"
          value={minute}
          onChange={(e) => {
            setMinute(e.target.value);
            handleChange(hour, e.target.value);
          }}
        >
          <option value="">Phút</option>
          {Array.from({ length: 60 }, (_, i) => (
            <option key={i} value={i}>
              {i.toString().padStart(2, "0")}
            </option>
          ))}
        </select>
      </div>
    </div>
  );
}
