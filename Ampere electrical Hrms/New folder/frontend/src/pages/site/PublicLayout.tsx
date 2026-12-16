import { ReactNode, useEffect, useState } from 'react';
import { Link as RouterLink, useLocation } from 'react-router-dom';
import {
  Box, Button, Container, Divider, Drawer, Fab, IconButton, Link, List, ListItemButton,
  ListItemText, Menu, MenuItem, ThemeProvider, Typography,
} from '@mui/material';
import MenuIcon from '@mui/icons-material/Menu';
import CloseIcon from '@mui/icons-material/Close';
import KeyboardArrowDownIcon from '@mui/icons-material/KeyboardArrowDown';
import KeyboardArrowUpIcon from '@mui/icons-material/KeyboardArrowUp';
import WhatsAppIcon from '@mui/icons-material/WhatsApp';
import PhoneIcon from '@mui/icons-material/Phone';
import EmailIcon from '@mui/icons-material/Email';
import LocationOnIcon from '@mui/icons-material/LocationOn';
import InstagramIcon from '@mui/icons-material/Instagram';
import LinkedInIcon from '@mui/icons-material/LinkedIn';
import { useAppSelector } from '@/store/hooks';
import {
  BLUE, BODY_FONT, COMPANY_BLURB, CONTACT, HEADING_FONT, NAVY, SERVICES, img, siteTheme,
} from './siteContent';

const NAV_COLOR = '#666';

interface HeroProps {
  title: string;
  image: string;
  height?: number;
  bold?: boolean;
}

export function PageHero({ title, image, height = 300, bold }: HeroProps) {
  return (
    <Box sx={{
      height: { xs: Math.round(height * 0.7), md: height },
      backgroundImage: `linear-gradient(rgba(0,0,0,0.38), rgba(0,0,0,0.38)), url("${image}")`,
      backgroundSize: 'cover', backgroundPosition: 'center',
      display: 'flex', alignItems: 'center', justifyContent: 'center', px: 2,
    }}>
      <Typography
        component="h1"
        sx={{
          color: '#fff', textAlign: 'center', maxWidth: 1180,
          fontFamily: HEADING_FONT,
          fontWeight: bold ? 700 : 300,
          fontSize: bold ? { xs: '2.2rem', md: '3.6rem' } : { xs: '1.5rem', md: '2.4rem' },
          lineHeight: 1.15,
        }}
      >
        {title}
      </Typography>
    </Box>
  );
}

function ServiceMenu({ active }: { active: boolean }) {
  const [anchor, setAnchor] = useState<null | HTMLElement>(null);
  return (
    <>
      <Button
        onClick={(e) => setAnchor(e.currentTarget)}
        endIcon={<KeyboardArrowDownIcon />}
        sx={{ color: active ? BLUE : NAV_COLOR, fontSize: 16, fontWeight: 400, px: 2 }}
      >
        Service
      </Button>
      <Menu anchorEl={anchor} open={!!anchor} onClose={() => setAnchor(null)}
        PaperProps={{ sx: { maxWidth: 460 } }}>
        <MenuItem component={RouterLink} to="/services" onClick={() => setAnchor(null)}
          sx={{ whiteSpace: 'normal', fontWeight: 600 }}>
          All Services
        </MenuItem>
        {SERVICES.map((s) => (
          <MenuItem key={s.slug} component={RouterLink} to={`/services/${s.slug}`}
            onClick={() => setAnchor(null)} sx={{ whiteSpace: 'normal', fontSize: 14 }}>
            {s.navTitle}
          </MenuItem>
        ))}
        <MenuItem component={RouterLink} to="/supply" onClick={() => setAnchor(null)}
          sx={{ whiteSpace: 'normal', fontSize: 14 }}>
          Supply Products
        </MenuItem>
      </Menu>
    </>
  );
}

function Header() {
  const { pathname } = useLocation();
  const token = useAppSelector((s) => s.auth.accessToken);
  const [open, setOpen] = useState(false);
  const isActive = (path: string) => (path === '/' ? pathname === '/' : pathname.startsWith(path));
  const serviceActive = pathname.startsWith('/services') || pathname === '/supply';

  const linkSx = (path: string) => ({
    color: isActive(path) ? BLUE : NAV_COLOR, fontSize: 16, fontWeight: 400, px: 2,
  });

  const mobileLinks: { label: string; to: string }[] = [
    { label: 'Home', to: '/' },
    { label: 'About', to: '/about' },
    { label: token ? 'Dashboard' : 'Login', to: token ? '/dashboard' : '/login' },
    { label: 'Service', to: '/services' },
    ...SERVICES.map((s) => ({ label: s.navTitle, to: `/services/${s.slug}` })),
    { label: 'Supply Products', to: '/supply' },
    { label: 'Gallery', to: '/gallery' },
    { label: 'Contact Us', to: '/contact-us' },
  ];

  return (
    <Box component="header" sx={{ bgcolor: '#fff', borderBottom: '1px solid #e6e6e6', position: 'sticky', top: 0, zIndex: 1100 }}>
      <Container maxWidth={false} sx={{ maxWidth: 1180, display: 'flex', alignItems: 'center', justifyContent: 'space-between', height: { xs: 80, md: 120 } }}>
        <Link component={RouterLink} to="/" sx={{ display: 'flex' }}>
          <Box component="img" src={img('logo.png')} alt="Ampere Electricals"
            sx={{ height: { xs: 70, md: 112 }, width: 'auto' }} />
        </Link>

        <Box sx={{ display: { xs: 'none', md: 'flex' }, alignItems: 'center' }}>
          <Button component={RouterLink} to="/" sx={linkSx('/')}>Home</Button>
          <Button component={RouterLink} to="/about" sx={linkSx('/about')}>About</Button>
          <Button
            component={RouterLink} to={token ? '/dashboard' : '/login'}
            variant="outlined" size="small"
            sx={{ mx: 1, fontSize: 15, borderColor: BLUE, color: BLUE, '&:hover': { bgcolor: BLUE, color: '#fff', borderColor: BLUE } }}
          >
            {token ? 'Dashboard' : 'Login'}
          </Button>
          <ServiceMenu active={serviceActive} />
          <Button component={RouterLink} to="/gallery" sx={linkSx('/gallery')}>Gallery</Button>
          <Button component={RouterLink} to="/contact-us" sx={linkSx('/contact-us')}>Contact Us</Button>
        </Box>

        <IconButton sx={{ display: { md: 'none' } }} onClick={() => setOpen(true)} aria-label="Open menu">
          <MenuIcon />
        </IconButton>
      </Container>

      <Drawer anchor="right" open={open} onClose={() => setOpen(false)}>
        <Box sx={{ width: 300 }}>
          <Box sx={{ display: 'flex', justifyContent: 'flex-end', p: 1 }}>
            <IconButton onClick={() => setOpen(false)} aria-label="Close menu"><CloseIcon /></IconButton>
          </Box>
          <List dense>
            {mobileLinks.map((l) => (
              <ListItemButton key={l.to + l.label} component={RouterLink} to={l.to} onClick={() => setOpen(false)}
                selected={pathname === l.to}>
                <ListItemText primary={l.label} primaryTypographyProps={{ fontSize: 14 }} />
              </ListItemButton>
            ))}
          </List>
        </Box>
      </Drawer>
    </Box>
  );
}

const footerLink = {
  color: '#fff', fontSize: 14, lineHeight: 1.5, display: 'block', textDecoration: 'none', mb: 1.5,
  '&:hover': { textDecoration: 'underline' },
} as const;

function FooterHeading({ children }: { children: ReactNode }) {
  return (
    <Typography sx={{ fontFamily: HEADING_FONT, fontWeight: 700, fontSize: 18, color: '#fff', mb: 2.5 }}>
      {children}
    </Typography>
  );
}

function Footer() {
  return (
    <Box component="footer" sx={{ bgcolor: NAVY, color: '#fff', fontFamily: BODY_FONT }}>
      <Container maxWidth={false} sx={{ maxWidth: 1180, pt: 7, pb: 3 }}>
        <Box sx={{ display: 'grid', gap: 4, gridTemplateColumns: { xs: '1fr', md: '1.1fr 1.7fr 0.8fr 1.2fr' } }}>
          <Box>
            <Box component="img" src={img('logo-square.jpg')} alt="Ampere Electricals"
              sx={{ width: 146, height: 'auto', display: 'block', mb: 2 }} />
            <Typography sx={{ fontFamily: HEADING_FONT, fontSize: 14, lineHeight: 1.7 }}>{COMPANY_BLURB}</Typography>
          </Box>

          <Box>
            <FooterHeading>Services</FooterHeading>
            {SERVICES.map((s) => (
              <Link key={s.slug} component={RouterLink} to={`/services/${s.slug}`} sx={footerLink}>
                {s.navTitle}
              </Link>
            ))}
            <Link component={RouterLink} to="/supply" sx={footerLink}>Supply Products</Link>
          </Box>

          <Box>
            <FooterHeading>Quick Links</FooterHeading>
            <Link component={RouterLink} to="/about" sx={footerLink}>About Us</Link>
            <Link component={RouterLink} to="/gallery" sx={footerLink}>Gallery</Link>
            <Link component={RouterLink} to="/contact-us" sx={footerLink}>Contact Us</Link>
          </Box>

          <Box>
            <FooterHeading>Contact</FooterHeading>
            <Box sx={{ display: 'flex', gap: 2, mb: 1.5, alignItems: 'center' }}>
              <PhoneIcon fontSize="small" />
              <Link href={`tel:${CONTACT.phone}`} sx={{ ...footerLink, mb: 0 }}>{CONTACT.phone}</Link>
            </Box>
            {CONTACT.emails.map((e) => (
              <Box key={e} sx={{ display: 'flex', gap: 2, mb: 1.5, alignItems: 'center' }}>
                <EmailIcon fontSize="small" />
                <Link href={`mailto:${e}`} sx={{ ...footerLink, mb: 0, wordBreak: 'break-all' }}>{e}</Link>
              </Box>
            ))}
            <Box sx={{ display: 'flex', gap: 2, mb: 2, alignItems: 'flex-start' }}>
              <LocationOnIcon fontSize="small" sx={{ mt: 0.3 }} />
              <Typography sx={{ fontSize: 14, lineHeight: 1.7 }}>{CONTACT.address.join(' ')}</Typography>
            </Box>
            <Box sx={{ display: 'flex', gap: 1 }}>
              <IconButton component="a" href={CONTACT.instagram} target="_blank" rel="noopener noreferrer"
                aria-label="Instagram" sx={{ color: '#fff' }}><InstagramIcon fontSize="large" /></IconButton>
              <IconButton component="a" href={CONTACT.linkedin} target="_blank" rel="noopener noreferrer"
                aria-label="LinkedIn" sx={{ color: '#fff' }}><LinkedInIcon fontSize="large" /></IconButton>
            </Box>
          </Box>
        </Box>

        <Divider sx={{ borderColor: 'rgba(255,255,255,0.35)', mt: 5, mb: 3 }} />
        <Typography sx={{ textAlign: 'center', fontFamily: HEADING_FONT, fontWeight: 600, fontSize: 13 }}>
          © {new Date().getFullYear()} Ampere Electricals. All rights reserved.
        </Typography>
      </Container>
    </Box>
  );
}

export default function PublicLayout({ children }: { children: ReactNode }) {
  const { pathname } = useLocation();
  useEffect(() => { window.scrollTo(0, 0); }, [pathname]);

  return (
    <ThemeProvider theme={siteTheme}>
      <Box sx={{ minHeight: '100vh', display: 'flex', flexDirection: 'column', bgcolor: '#fff', color: '#222', fontFamily: BODY_FONT }}>
        <Header />
        <Box component="main" sx={{ flex: 1 }}>{children}</Box>
        <Footer />

        <Box sx={{ position: 'fixed', right: 16, bottom: 24, zIndex: 1200, display: 'flex', flexDirection: 'column', gap: 2, alignItems: 'center' }}>
          <Fab
            component="a" href={`https://wa.me/${CONTACT.whatsapp}`} target="_blank" rel="noopener noreferrer"
            aria-label="WhatsApp us" size="medium"
            sx={{ bgcolor: '#25d366', color: '#fff', '&:hover': { bgcolor: '#1ebe5b' } }}
          >
            <WhatsAppIcon fontSize="large" />
          </Fab>
          <Fab size="small" aria-label="Back to top" onClick={() => window.scrollTo({ top: 0, behavior: 'smooth' })}
            sx={{ bgcolor: 'rgba(120,120,120,0.55)', color: '#fff', borderRadius: 1, boxShadow: 'none' }}>
            <KeyboardArrowUpIcon />
          </Fab>
        </Box>
      </Box>
    </ThemeProvider>
  );
}
