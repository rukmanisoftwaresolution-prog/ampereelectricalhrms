import { useEffect, useRef, useState } from 'react';
import {
  Alert, Box, Button, Chip, Dialog, DialogActions, DialogContent, DialogTitle, Stack,
  TextField, Typography, CircularProgress,
} from '@mui/material';
import CameraAltIcon from '@mui/icons-material/CameraAlt';
import FingerprintIcon from '@mui/icons-material/Fingerprint';
import MyLocationIcon from '@mui/icons-material/MyLocation';
import CheckCircleIcon from '@mui/icons-material/CheckCircle';

export interface PunchPayload {
  latitude?: number;
  longitude?: number;
  selfieUrl?: string;
  faceVerified: boolean;
  biometricVerified: boolean;
  deviceId: string;
  tasksCompleted?: string;
  workSummary?: string;
  issuesFaced?: string;
}

interface Props {
  open: boolean;
  mode: 'IN' | 'OUT';
  /** Where the employee must be to punch (their assigned sub location); null when not restricted. */
  workSite?: WorkSite | null;
  submitting?: boolean;
  serverError?: string | null;
  onClose: () => void;
  onConfirm: (payload: PunchPayload) => void;
}

export interface WorkSite {
  name: string;
  latitude: number;
  longitude: number;
  radiusMeters: number;
}

function distanceMeters(lat1: number, lng1: number, lat2: number, lng2: number): number {
  const toRad = (d: number) => (d * Math.PI) / 180;
  const a = Math.sin(toRad(lat2 - lat1) / 2) ** 2
    + Math.cos(toRad(lat1)) * Math.cos(toRad(lat2)) * Math.sin(toRad(lng2 - lng1) / 2) ** 2;
  return 6371000 * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
}

function getDeviceId(): string {
  let id = localStorage.getItem('hrms_device_id');
  if (!id) {
    id = (crypto.randomUUID?.() ?? `dev-${Date.now()}-${Math.random().toString(16).slice(2)}`);
    localStorage.setItem('hrms_device_id', id);
  }
  return id;
}

export default function PunchCaptureDialog({ open, mode, workSite, submitting, serverError, onClose, onConfirm }: Props) {
  const videoRef = useRef<HTMLVideoElement>(null);
  const canvasRef = useRef<HTMLCanvasElement>(null);
  const streamRef = useRef<MediaStream | null>(null);

  const [coords, setCoords] = useState<{ lat?: number; lng?: number }>({});
  const [geoStatus, setGeoStatus] = useState<'pending' | 'ok' | 'unavailable'>('pending');
  const [selfie, setSelfie] = useState<string | null>(null);
  const [cameraError, setCameraError] = useState<string | null>(null);
  const [bioStatus, setBioStatus] = useState<'idle' | 'verifying' | 'ok' | 'error'>('idle');
  const [bioAvailable, setBioAvailable] = useState(true);
  const [report, setReport] = useState({ tasksCompleted: '', workSummary: '', issuesFaced: '' });

  useEffect(() => {
    if (!open) return;
    // 1) Geolocation
    setGeoStatus('pending');
    if (navigator.geolocation) {
      navigator.geolocation.getCurrentPosition(
        (p) => { setCoords({ lat: p.coords.latitude, lng: p.coords.longitude }); setGeoStatus('ok'); },
        () => setGeoStatus('unavailable'),
        // A fresh, accurate fix matters when punching is limited to a small radius.
        workSite
          ? { enableHighAccuracy: true, timeout: 10000, maximumAge: 0 }
          : { timeout: 5000, maximumAge: 60000 }
      );
    } else {
      setGeoStatus('unavailable');
    }

    // 2) Camera
    startCamera();

    // 3) Biometric availability
    (window as any).PublicKeyCredential?.isUserVerifyingPlatformAuthenticatorAvailable?.()
      .then((ok: boolean) => setBioAvailable(!!ok))
      .catch(() => setBioAvailable(false));

    return () => stopCamera();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open]);

  const startCamera = async () => {
    setCameraError(null);
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ video: { facingMode: 'user' }, audio: false });
      streamRef.current = stream;
      if (videoRef.current) {
        videoRef.current.srcObject = stream;
        await videoRef.current.play().catch(() => undefined);
      }
    } catch {
      setCameraError('Camera unavailable or permission denied.');
    }
  };

  const stopCamera = () => {
    streamRef.current?.getTracks().forEach((t) => t.stop());
    streamRef.current = null;
  };

  const captureSelfie = () => {
    const video = videoRef.current;
    const canvas = canvasRef.current;
    if (!video || !canvas) return;
    canvas.width = 240;
    canvas.height = 180;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;
    ctx.drawImage(video, 0, 0, canvas.width, canvas.height);
    setSelfie(canvas.toDataURL('image/jpeg', 0.6));
  };

  const verifyBiometric = async () => {
    setBioStatus('verifying');
    try {
      const challenge = crypto.getRandomValues(new Uint8Array(32));
      const userId = crypto.getRandomValues(new Uint8Array(16));
      await navigator.credentials.create({
        publicKey: {
          challenge,
          rp: { name: 'HRMS Workforce' },
          user: { id: userId, name: 'employee@hrms', displayName: 'Employee' },
          pubKeyCredParams: [{ type: 'public-key', alg: -7 }, { type: 'public-key', alg: -257 }],
          authenticatorSelection: { authenticatorAttachment: 'platform', userVerification: 'required' },
          timeout: 60000,
          attestation: 'none',
        },
      });
      setBioStatus('ok');
    } catch {
      setBioStatus('error');
    }
  };

  const handleClose = () => { stopCamera(); onClose(); };

  // Biometric is optional for now; the selfie and (on punch-out) the work report are still required.
  const reportComplete = mode === 'IN' || (!!report.tasksCompleted && !!report.workSummary);
  const siteDistance = workSite && geoStatus === 'ok' && coords.lat != null && coords.lng != null
    ? distanceMeters(coords.lat, coords.lng, workSite.latitude, workSite.longitude)
    : null;
  const atSite = !workSite || (siteDistance != null && siteDistance <= workSite.radiusMeters);
  const canConfirm = !!selfie && reportComplete && atSite && !submitting;

  const confirm = () => {
    onConfirm({
      latitude: coords.lat,
      longitude: coords.lng,
      selfieUrl: selfie ? `selfie://captured/${Date.now()}` : undefined,
      faceVerified: !!selfie,
      biometricVerified: bioStatus === 'ok',
      deviceId: getDeviceId(),
      ...(mode === 'OUT' ? report : {}),
    });
  };

  return (
    <Dialog open={open} onClose={handleClose} maxWidth="sm" fullWidth>
      <DialogTitle>{mode === 'IN' ? 'Punch In' : 'Punch Out'} — Verify Identity</DialogTitle>
      <DialogContent>
        {serverError && <Alert severity="error" sx={{ mb: 2 }}>{serverError}</Alert>}

        {/* Geolocation */}
        <Stack direction="row" spacing={1} alignItems="center" sx={{ mb: 2 }}>
          <MyLocationIcon color={geoStatus === 'ok' ? 'success' : 'disabled'} />
          {geoStatus === 'pending' && <Chip size="small" label="Locating…" />}
          {geoStatus === 'ok' && (
            <Chip size="small" color="success"
              label={`GPS ${coords.lat?.toFixed(4)}, ${coords.lng?.toFixed(4)}`} />
          )}
          {geoStatus === 'unavailable' && <Chip size="small" label="GPS unavailable" />}
        </Stack>

        {workSite && (
          <Alert severity={atSite ? 'success' : 'warning'} sx={{ mb: 2 }}>
            {siteDistance == null
              ? `You can punch only within ${workSite.radiusMeters} m of ${workSite.name}. Turn on GPS to continue.`
              : atSite
                ? `You are ${Math.round(siteDistance)} m from ${workSite.name}, within ${workSite.radiusMeters} m.`
                : `You are ${Math.round(siteDistance)} m from ${workSite.name}. Move within ${workSite.radiusMeters} m to punch.`}
          </Alert>
        )}

        {/* Face capture */}
        <Typography variant="subtitle2" gutterBottom>Face Capture</Typography>
        {cameraError && <Alert severity="warning" sx={{ mb: 1 }}>{cameraError}</Alert>}
        <Box sx={{ display: 'flex', gap: 2, alignItems: 'center', mb: 2 }}>
          <Box sx={{ position: 'relative', width: 240, height: 180, bgcolor: '#000', borderRadius: 1, overflow: 'hidden' }}>
            {!selfie ? (
              <video ref={videoRef} playsInline muted
                style={{ width: '100%', height: '100%', objectFit: 'cover' }} />
            ) : (
              <img src={selfie} alt="selfie" style={{ width: '100%', height: '100%', objectFit: 'cover' }} />
            )}
          </Box>
          <Stack spacing={1}>
            <Button variant="outlined" startIcon={<CameraAltIcon />} onClick={captureSelfie} disabled={!!cameraError}>
              {selfie ? 'Retake' : 'Capture'}
            </Button>
            {selfie && <Chip icon={<CheckCircleIcon />} color="success" size="small" label="Face captured" />}
          </Stack>
        </Box>
        <canvas ref={canvasRef} style={{ display: 'none' }} />

        {/* Biometric */}
        <Typography variant="subtitle2" gutterBottom>Biometric Verification (optional)</Typography>
        <Stack direction="row" spacing={1} alignItems="center" sx={{ mb: 2 }}>
          <Button variant="outlined" startIcon={<FingerprintIcon />}
            onClick={verifyBiometric} disabled={!bioAvailable || bioStatus === 'verifying' || bioStatus === 'ok'}>
            {bioStatus === 'verifying' ? 'Verifying…' : bioStatus === 'ok' ? 'Verified' : 'Verify (Fingerprint/Face)'}
          </Button>
          {bioStatus === 'ok' && <Chip icon={<CheckCircleIcon />} color="success" size="small" label="Biometric verified" />}
          {bioStatus === 'error' && <Chip color="error" size="small" label="Biometric failed — you can still continue" />}
          {!bioAvailable && <Chip size="small" label="No biometric device (optional)" />}
        </Stack>

        {/* Work report on punch-out */}
        {mode === 'OUT' && (
          <>
            <Typography variant="subtitle2" gutterBottom>Work Report (required)</Typography>
            <Stack spacing={2}>
              <TextField label="Tasks Completed" size="small" multiline rows={2} required
                value={report.tasksCompleted} onChange={(e) => setReport({ ...report, tasksCompleted: e.target.value })} />
              <TextField label="Work Summary" size="small" multiline rows={2} required
                value={report.workSummary} onChange={(e) => setReport({ ...report, workSummary: e.target.value })} />
              <TextField label="Issues Faced" size="small" multiline rows={2}
                value={report.issuesFaced} onChange={(e) => setReport({ ...report, issuesFaced: e.target.value })} />
            </Stack>
          </>
        )}
      </DialogContent>
      <DialogActions>
        <Button onClick={handleClose}>Cancel</Button>
        <Button variant="contained" onClick={confirm} disabled={!canConfirm}
          startIcon={submitting ? <CircularProgress size={16} /> : undefined}>
          {mode === 'IN' ? 'Punch In' : 'Submit & Punch Out'}
        </Button>
      </DialogActions>
    </Dialog>
  );
}
