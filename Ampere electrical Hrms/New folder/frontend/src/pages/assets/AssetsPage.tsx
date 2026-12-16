import { useState } from 'react';
import { Box, Tab, Tabs, Typography } from '@mui/material';
import { useAppSelector } from '@/store/hooks';
import AssetsTab from './AssetsTab';
import InventoryTab from './InventoryTab';
import MyAssetsTab from './MyAssetsTab';

export default function AssetsPage() {
  const permissions = useAppSelector((s) => s.auth.user?.permissions) ?? [];
  const canRead = permissions.includes('ASSET_READ');
  const canWrite = permissions.includes('ASSET_WRITE');

  // People without asset permissions only see what is assigned to them.
  const [tab, setTab] = useState<'assets' | 'inventory' | 'mine'>(canRead ? 'assets' : 'mine');

  return (
    <Box>
      <Typography variant="h5" gutterBottom>Assets & Inventory</Typography>
      <Tabs value={tab} onChange={(_, v) => setTab(v)} sx={{ mb: 2 }}>
        {canRead && <Tab value="assets" label="Assets & Tools" />}
        {canRead && <Tab value="inventory" label="Inventory (Stock)" />}
        <Tab value="mine" label="My Assets" />
      </Tabs>
      {tab === 'assets' && canRead && <AssetsTab canWrite={canWrite} />}
      {tab === 'inventory' && canRead && <InventoryTab canWrite={canWrite} />}
      {tab === 'mine' && <MyAssetsTab />}
    </Box>
  );
}
