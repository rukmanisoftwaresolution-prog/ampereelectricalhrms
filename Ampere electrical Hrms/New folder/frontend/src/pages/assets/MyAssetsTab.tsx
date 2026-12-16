import { Alert, Paper, Table, TableBody, TableCell, TableContainer, TableHead, TableRow, Typography } from '@mui/material';
import { useQuery } from '@tanstack/react-query';
import { assetApi } from '@/api/assetsApi';
import { dateText } from './common';

/** The assets the logged-in user currently has. Open to every user. */
export default function MyAssetsTab() {
  const { data, isLoading, isError } = useQuery({ queryKey: ['assets', 'mine'], queryFn: assetApi.mine });
  return (
    <>
      <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>
        Tools and equipment given to you. Return them to HR / the store when you are done.
      </Typography>
      {isError && <Alert severity="error" sx={{ mb: 1 }}>Could not load your assets</Alert>}
      <Paper>
        <TableContainer>
          <Table size="small">
            <TableHead>
              <TableRow>
                <TableCell>Tag</TableCell><TableCell>Asset</TableCell><TableCell>Category</TableCell>
                <TableCell>Given on</TableCell><TableCell>Return by</TableCell>
              </TableRow>
            </TableHead>
            <TableBody>
              {(data ?? []).map((a) => (
                <TableRow key={a.id}>
                  <TableCell sx={{ fontWeight: 600 }}>{a.assetTag}</TableCell>
                  <TableCell>{a.name}{a.serialNumber ? ` · ${a.serialNumber}` : ''}</TableCell>
                  <TableCell>{a.category}</TableCell>
                  <TableCell>{dateText(a.assignedOn)}</TableCell>
                  <TableCell sx={{ color: a.overdue ? 'error.main' : undefined }}>
                    {a.expectedReturnOn ? `${dateText(a.expectedReturnOn)}${a.overdue ? ' (overdue)' : ''}` : '—'}
                  </TableCell>
                </TableRow>
              ))}
              {!isLoading && (data ?? []).length === 0 && (
                <TableRow><TableCell colSpan={5} align="center">Nothing is assigned to you</TableCell></TableRow>
              )}
            </TableBody>
          </Table>
        </TableContainer>
      </Paper>
    </>
  );
}
