"use client";
import { useState } from "react";
import * as XLSX from "xlsx";
import TimePicker24h from "./TimePicker24h";

export default function UploadReport() {
    const [fileName, setFileName] = useState("");
    const [excelData, setExcelData] = useState([]);
    const [startTime, setStartTime] = useState("");
    const [endTime, setEndTime] = useState("");
    const [total, setTotal] = useState(0);
    const [error, setError] = useState(""); // ✅ thêm error state

    const handleFileUpload = (e) => {
        const file = e.target.files[0];
        if (!file) return;
        setFileName(file.name);
        setError(""); // clear lỗi

        const reader = new FileReader();
        reader.onload = (evt) => {
            const data = new Uint8Array(evt.target.result);
            const workbook = XLSX.read(data, { type: "array" });
            const sheet = workbook.Sheets[workbook.SheetNames[0]];
            const rows = XLSX.utils.sheet_to_json(sheet, { header: 1 });

            const dataRows = rows.slice(8).map((row) => ({
                time: row[2],
                amount: row[8],
            }));

            if (dataRows.length === 0) {
                setError("❌ File Excel không có dữ liệu hợp lệ.");
                setExcelData([]);
            } else {
                setExcelData(dataRows);
            }
        };
        reader.readAsArrayBuffer(file);
    };

    const calculateTotal = () => {
        // Validate trước khi tính
        if (!fileName) {
            setError("❌ Vui lòng chọn file Excel.");
            return;
        }
        if (!startTime || !endTime) {
            setError("❌ Vui lòng chọn giờ bắt đầu và kết thúc.");
            return;
        }
        if (excelData.length === 0) {
            setError("❌ File Excel chưa có dữ liệu để tính.");
            return;
        }

        setError(""); // clear lỗi khi hợp lệ

        const parseTime = (t) => {
            const [hh, mm, ss] = t.split(":").map(Number);
            return hh * 3600 + mm * 60 + ss;
        };

        const start = parseTime(startTime);
        const end = parseTime(endTime);

        if (start > end) {
            setError("❌ Giờ bắt đầu phải nhỏ hơn giờ kết thúc.");
            return;
        }

        let sum = 0;
        excelData.forEach((row) => {
            if (!row.time || !row.amount) return;
            const [hh, mm, ss] = row.time.split(":").map(Number);
            const t = hh * 3600 + mm * 60 + ss;
            if (t >= start && t <= end) {
                sum += parseInt(row.amount.toString().replace(/,/g, ""), 10);
            }
        });

        setTotal(sum);
    };

    return (
        <div className="p-8 max-w-3xl mx-auto bg-white rounded-2xl shadow-lg mb-20 border border-gray-300">
            <h1 className="text-2xl font-bold mb-6 text-center text-blue-600">
                Task 1: Thống kê doanh thu theo thời gian
            </h1>

            {/* Upload */}
            <div className="mb-6">
                <label className="block font-medium mb-2 text-gray-700">
                    Chọn file Excel:
                </label>
                <input
                    type="file"
                    accept=".xlsx, .xls"
                    onChange={handleFileUpload}
                    className="hidden"
                    id="fileInput"
                />
                <label
                    htmlFor="fileInput"
                    className="cursor-pointer px-5 py-2 bg-blue-500 text-white font-medium rounded-xl shadow hover:bg-blue-600 transition"
                >
                    📂 Chọn tệp
                </label>
                {fileName && (
                    <p className="mt-2 text-sm text-gray-600">Đã chọn: {fileName}</p>
                )}
            </div>

            {/* Time Pickers */}
            <div className="grid grid-cols-2 gap-6 mb-6">
                <TimePicker24h label="⏰ Giờ bắt đầu (24h)" onChange={setStartTime} />
                <TimePicker24h label="⏰ Giờ kết thúc (24h)" onChange={setEndTime} />
            </div>

            {/* Error Message */}
            {error && (
                <div className="mb-4 text-red-600 font-medium text-center">
                    {error}
                </div>
            )}

            {/* Button */}
            <div className="text-center">
                <button
                    onClick={calculateTotal}
                    className="px-8 py-3 bg-green-500 text-white text-lg font-semibold rounded-xl shadow hover:bg-green-600 transition cursor-pointer active:scale-95"
                >
                    👉 Tính tổng
                </button>
            </div>

            {/* Result */}
            <div className="mt-8 p-6 border rounded-xl shadow bg-gray-50 text-center">
                <h2 className="font-bold text-xl mb-3 text-gray-700">Kết quả</h2>
                <p className="text-lg">
                    <span className="font-medium">Doanh thu: </span>
                    <span className="text-green-600 font-bold">
                        {total.toLocaleString()} VNĐ
                    </span>
                </p>
            </div>
        </div>
    );
}
