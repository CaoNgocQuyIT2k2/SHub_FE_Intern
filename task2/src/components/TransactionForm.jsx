"use client";
import { useState } from "react";
import { useForm, Controller } from "react-hook-form";
import { yupResolver } from "@hookform/resolvers/yup";
import * as yup from "yup";
import {
    Box,
    Button,
    TextField,
    MenuItem,
    Typography,
    Stack,
    Snackbar,
    Alert,
} from "@mui/material";
import { AdapterDayjs } from "@mui/x-date-pickers/AdapterDayjs";
import { LocalizationProvider } from "@mui/x-date-pickers/LocalizationProvider";
import { DateTimePicker } from "@mui/x-date-pickers/DateTimePicker";
import dayjs from "dayjs";
import "dayjs/locale/vi"; // Tiếng Việt

// Schema validate với Yup
const schema = yup.object({
    time: yup.date().required("Vui lòng chọn thời gian"),
    amount: yup
        .number()
        .typeError("Số lượng phải là số hợp lệ")
        .positive("Số lượng phải lớn hơn 0")
        .required("Vui lòng nhập số lượng")
        .transform((v, o) => (o === "" ? undefined : v)),
    pillar: yup.string().required("Vui lòng chọn trụ"),
    revenue: yup
        .number()
        .typeError("Doanh thu phải là số hợp lệ")
        .min(0, "Doanh thu không được âm")
        .required("Vui lòng nhập doanh thu")
        .transform((v, o) => (o === "" ? undefined : v)),
    price: yup
        .number()
        .typeError("Đơn giá phải là số hợp lệ")
        .min(0, "Đơn giá không được âm")
        .required("Vui lòng nhập đơn giá")
        .transform((v, o) => (o === "" ? undefined : v)),
});

export default function TransactionForm() {
    const {
        control,
        register,
        handleSubmit,
        formState: { errors },
        reset,
    } = useForm({
        resolver: yupResolver(schema),
        defaultValues: {
            time: dayjs(),
            amount: "",
            pillar: "",
            revenue: "",
            price: "",
        },
    });

    const [openSnackbar, setOpenSnackbar] = useState(false);

    const onSubmit = (data) => {
        console.log("Giao dịch:", data);
        setOpenSnackbar(true); // mở snackbar
        reset({ ...data, time: dayjs() }); // reset form nếu cần
    };

    return (
        <Box
            sx={{
                maxWidth: 480,
                mx: "auto",
                p: 4,
                bgcolor: "white",
                borderRadius: 3,
                boxShadow: 3,
            }}
        >
            {/* Header */}
            <Stack direction="row" justifyContent="space-between" mb={2}>
                <Button color="black" variant="text" sx={{ fontWeight: 500 }}>
                    ← Đóng
                </Button>
                <Button type="submit" form="txn-form" variant="contained">
                    Cập nhật
                </Button>
            </Stack>

            <Typography variant="h5" fontWeight={600} mb={3}>
                Nhập giao dịch
            </Typography>

            {/* Form */}
            <form id="txn-form" onSubmit={handleSubmit(onSubmit)}>
                <Stack spacing={3}>
                    {/* Thời gian */}
                    <Controller
                        name="time"
                        control={control}
                        render={({ field }) => (
                            <LocalizationProvider
                                dateAdapter={AdapterDayjs}
                                adapterLocale="vi"
                            >
                                <DateTimePicker
                                    {...field}
                                    label="Thời gian"
                                    ampm={false} // 24h format
                                    format="DD/MM/YYYY HH:mm:ss"
                                    timeSteps={{ hours: 1, minutes: 1, seconds: 1 }}
                                    slotProps={{
                                        textField: {
                                            fullWidth: true,
                                            error: !!errors.time,
                                            helperText: errors.time?.message,
                                        },
                                    }}
                                />
                            </LocalizationProvider>
                        )}
                    />

                    {/* Số lượng */}
                    <TextField
                        label="Số lượng"
                        type="number"
                        fullWidth
                        error={!!errors.amount}
                        helperText={errors.amount?.message}
                        {...register("amount")}
                    />

                    {/* Trụ */}
                    <TextField
                        select
                        label="Trụ"
                        fullWidth
                        error={!!errors.pillar}
                        helperText={errors.pillar?.message}
                        {...register("pillar")}
                    >
                        <MenuItem value="">Chọn trụ</MenuItem>
                        <MenuItem value="1">Trụ 1</MenuItem>
                        <MenuItem value="2">Trụ 2</MenuItem>
                    </TextField>

                    {/* Doanh thu */}
                    <TextField
                        label="Doanh thu"
                        type="number"
                        fullWidth
                        error={!!errors.revenue}
                        helperText={errors.revenue?.message}
                        {...register("revenue")}
                    />

                    {/* Đơn giá */}
                    <TextField
                        label="Đơn giá"
                        type="number"
                        fullWidth
                        error={!!errors.price}
                        helperText={errors.price?.message}
                        {...register("price")}
                    />
                </Stack>
            </form>

            {/* Snackbar hiển thị thông báo */}
            <Snackbar
                open={openSnackbar}
                autoHideDuration={3000}
                onClose={() => setOpenSnackbar(false)}
                anchorOrigin={{ vertical: "top", horizontal: "center" }}
            >
                <Alert
                    onClose={() => setOpenSnackbar(false)}
                    severity="success"
                    sx={{ width: "100%" }}
                >
                    Cập nhật thành công!
                </Alert>
            </Snackbar>
        </Box>
    );
}
