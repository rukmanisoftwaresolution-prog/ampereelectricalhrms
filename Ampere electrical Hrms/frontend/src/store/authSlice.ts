import { createSlice, PayloadAction } from '@reduxjs/toolkit';
import { UserSummary } from '@/types';

interface AuthState {
  accessToken: string | null;
  refreshToken: string | null;
  user: UserSummary | null;
}

const persisted = (() => {
  try {
    const raw = localStorage.getItem('hrms_auth');
    return raw ? (JSON.parse(raw) as AuthState) : null;
  } catch {
    return null;
  }
})();

const initialState: AuthState = persisted ?? {
  accessToken: null,
  refreshToken: null,
  user: null,
};

const persist = (state: AuthState) => {
  localStorage.setItem('hrms_auth', JSON.stringify(state));
};

const authSlice = createSlice({
  name: 'auth',
  initialState,
  reducers: {
    setCredentials: (
      state,
      action: PayloadAction<{ accessToken: string; refreshToken: string; user: UserSummary }>
    ) => {
      state.accessToken = action.payload.accessToken;
      state.refreshToken = action.payload.refreshToken;
      state.user = action.payload.user;
      persist(state);
    },
    updateAccessToken: (
      state,
      action: PayloadAction<{ accessToken: string; refreshToken: string }>
    ) => {
      state.accessToken = action.payload.accessToken;
      state.refreshToken = action.payload.refreshToken;
      persist(state);
    },
    logout: (state) => {
      state.accessToken = null;
      state.refreshToken = null;
      state.user = null;
      localStorage.removeItem('hrms_auth');
    },
  },
});

export const { setCredentials, updateAccessToken, logout } = authSlice.actions;
export default authSlice.reducer;
