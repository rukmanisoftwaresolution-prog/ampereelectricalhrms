import { useMemo, useState } from 'react';
import { ThemeProvider } from '@mui/material/styles';
import { Routes, Route, Navigate } from 'react-router-dom';
import { buildTheme } from '@/theme';
import ProtectedRoute from '@/router/ProtectedRoute';
import DashboardLayout from '@/layouts/DashboardLayout';
import LoginPage from '@/pages/LoginPage';
import DashboardPage from '@/pages/DashboardPage';
import EmployeesPage from '@/pages/EmployeesPage';
import OrganizationPage from '@/pages/OrganizationPage';
import RecruitmentPage from '@/pages/RecruitmentPage';
import AttendancePage from '@/pages/AttendancePage';
import LeavePage from '@/pages/LeavePage';
import PayrollPage from '@/pages/PayrollPage';
import ClaimsPage from '@/pages/ClaimsPage';
import AssetsPage from '@/pages/assets/AssetsPage';
import PerformancePage from '@/pages/PerformancePage';
import HelpdeskPage from '@/pages/HelpdeskPage';
import ReportsPage from '@/pages/ReportsPage';
import ChangePasswordPage from '@/pages/ChangePasswordPage';

export default function App() {
  const [mode, setMode] = useState<'light' | 'dark'>(
    (localStorage.getItem('hrms_theme') as 'light' | 'dark') || 'light'
  );
  const theme = useMemo(() => buildTheme(mode), [mode]);

  const toggleMode = () => {
    setMode((prev) => {
      const next = prev === 'light' ? 'dark' : 'light';
      localStorage.setItem('hrms_theme', next);
      return next;
    });
  };

  const withLayout = (node: React.ReactNode) => (
    <ProtectedRoute>
      <DashboardLayout mode={mode} onToggleMode={toggleMode}>
        {node}
      </DashboardLayout>
    </ProtectedRoute>
  );

  return (
    <ThemeProvider theme={theme}>
      <Routes>
        <Route path="/login" element={<LoginPage />} />
        <Route path="/" element={withLayout(<DashboardPage />)} />
        <Route path="/employees" element={withLayout(<EmployeesPage />)} />
        <Route path="/organization" element={withLayout(<OrganizationPage />)} />
        <Route path="/recruitment" element={withLayout(<RecruitmentPage />)} />
        <Route path="/attendance" element={withLayout(<AttendancePage />)} />
        <Route path="/leave" element={withLayout(<LeavePage />)} />
        <Route path="/payroll" element={withLayout(<PayrollPage />)} />
        <Route path="/claims" element={withLayout(<ClaimsPage />)} />
        <Route path="/assets" element={withLayout(<AssetsPage />)} />
        <Route path="/performance" element={withLayout(<PerformancePage />)} />
        <Route path="/helpdesk" element={withLayout(<HelpdeskPage />)} />
        <Route path="/reports" element={withLayout(<ReportsPage />)} />
        <Route path="/change-password" element={withLayout(<ChangePasswordPage />)} />
        <Route path="*" element={<Navigate to="/" replace />} />
      </Routes>
    </ThemeProvider>
  );
}
