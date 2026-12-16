import { useEffect, useState } from 'react';
import { Link as RouterLink } from 'react-router-dom';
import { Box, Button, Container, IconButton, Typography } from '@mui/material';
import ChevronLeftIcon from '@mui/icons-material/ChevronLeft';
import ChevronRightIcon from '@mui/icons-material/ChevronRight';
import FormatQuoteIcon from '@mui/icons-material/FormatQuote';
import StarIcon from '@mui/icons-material/Star';
import { BLUE, BODY_FONT, HEADING_FONT, img } from './siteContent';

const SLIDES = [
  'pexels-photo-189524-189524-scaled.jpg',
  'ImageForArticle_182621.webp',
  'Solar-Project-1.webp',
  'building-electrical-1.jpg',
].map(img);

const TREBUCHET = '"Trebuchet MS", "Open Sans", Arial, sans-serif';

const AUDIENCE_CARDS = [
  {
    title: 'Commercial Services',
    image: img('commercial-electrical-work-500x500-1.webp'),
    text: 'We provide comprehensive electrical solutions for businesses, including wiring, maintenance, lighting systems, and emergency repairs, ensuring your operations run smoothly.',
  },
  {
    title: 'Residential Services',
    image: img('electrical-contractor-service-500x500-1.webp'),
    text: 'From new home wiring to lighting installations and electrical repairs, we handle all aspects of residential electrical services with precision and care.',
  },
  {
    title: 'Industrial Services',
    image: img('electrical-work-500x500-1.webp'),
    text: 'Our team is skilled in managing complex industrial electrical systems, including power distribution, machinery installation, and maintenance services, tailored to meet industry standards.',
  },
];

const SOLUTIONS = [
  'Our electricians are fully licensed, insured and trained in the latest industry standards and safety practices.',
  'We use only high-quality materials and cutting-edge technology to ensure durable and efficient electrical systems.',
  'We pride ourselves on delivering exceptional customer service, with a focus on clear communication, transparency and timely completion of projects.',
  'Wiring and Rewiring: Professional installation and replacement of electrical wiring in homes, ensuring compliance with safety standards.',
  'Lighting Solutions: Customized lighting designs and installations, including energy-efficient LED lighting, smart lighting systems and outdoor lighting.',
  'Electrical System Design: Tailored electrical system designs for commercial buildings, ensuring optimal performance and energy efficiency.',
  'HVAC Electrical Services: Installation and maintenance of electrical components for heating, ventilation and air conditioning systems.',
];

const TILES = [
  { label: 'WATER', to: '/services/water-sector', image: img('Water-Projects-1.webp'), span: 4 },
  { label: 'POWER', to: '/services/power-sector', image: img('Power-Project-1.jpg'), span: 4 },
  { label: 'ELECTRONICS', to: '/supply', image: img('Electrical-Design-6.jpg'), span: 4 },
  { label: 'BUILDING', to: '/services/residential-commercial-building', image: img('maxresdefault.jpg'), span: 5 },
  { label: 'ELECTRICAL DESIGN & ESTIMATION', to: '/services/electrical-design-estimation', image: img('Electrical-Design-4.jpg'), span: 7 },
];

const TESTIMONIALS = [
  { name: 'Swagatika Prusty', rating: 5, text: 'Just like an electric current, success flows to those who are prepared and persistent.' },
];

function HeroSlider() {
  const [index, setIndex] = useState(0);
  useEffect(() => {
    const t = window.setInterval(() => setIndex((i) => (i + 1) % SLIDES.length), 5000);
    return () => window.clearInterval(t);
  }, []);
  const go = (delta: number) => setIndex((i) => (i + delta + SLIDES.length) % SLIDES.length);

  return (
    <Box sx={{ position: 'relative', height: { xs: 240, sm: 380, md: 560 }, overflow: 'hidden', bgcolor: '#222' }}>
      {SLIDES.map((src, i) => (
        <Box key={src} sx={{
          position: 'absolute', inset: 0, backgroundImage: `url("${src}")`, backgroundSize: 'cover',
          backgroundPosition: 'center', opacity: i === index ? 1 : 0, transition: 'opacity 0.8s ease',
        }} />
      ))}
      <IconButton aria-label="Previous slide" onClick={() => go(-1)}
        sx={{ position: 'absolute', left: 8, top: '50%', transform: 'translateY(-50%)', color: '#fff' }}>
        <ChevronLeftIcon fontSize="large" />
      </IconButton>
      <IconButton aria-label="Next slide" onClick={() => go(1)}
        sx={{ position: 'absolute', right: 8, top: '50%', transform: 'translateY(-50%)', color: '#fff' }}>
        <ChevronRightIcon fontSize="large" />
      </IconButton>
      <Box sx={{ position: 'absolute', bottom: 16, left: 0, right: 0, display: 'flex', justifyContent: 'center', gap: 1 }}>
        {SLIDES.map((s, i) => (
          <Box key={s} component="button" aria-label={`Slide ${i + 1}`} onClick={() => setIndex(i)}
            sx={{
              width: 9, height: 9, borderRadius: '50%', border: 0, p: 0, cursor: 'pointer',
              bgcolor: i === index ? '#e8590c' : 'rgba(255,255,255,0.65)',
            }} />
        ))}
      </Box>
    </Box>
  );
}

function Testimonials() {
  const [i, setI] = useState(0);
  const t = TESTIMONIALS[i];
  const go = (d: number) => setI((n) => (n + d + TESTIMONIALS.length) % TESTIMONIALS.length);
  return (
    <Box sx={{ py: 6, bgcolor: '#fff' }}>
      <Container maxWidth={false} sx={{ maxWidth: 1180, display: 'flex', alignItems: 'center', gap: 2 }}>
        <IconButton aria-label="Previous testimonial" onClick={() => go(-1)} sx={{ color: '#b9a4d6' }}><ChevronLeftIcon /></IconButton>
        <Box sx={{ flex: 1, textAlign: 'center', minHeight: 180 }}>
          <Typography sx={{ fontFamily: HEADING_FONT, fontSize: 22, color: '#333' }}>{t.name}</Typography>
          <FormatQuoteIcon sx={{ fontSize: 48, color: '#b9a4d6', transform: 'rotate(180deg)' }} />
          <Box sx={{ color: '#fdd835' }}>
            {Array.from({ length: t.rating }).map((_, n) => <StarIcon key={n} />)}
          </Box>
          <Typography sx={{ fontStyle: 'italic', color: '#666', mt: 1.5 }}>{t.text}</Typography>
        </Box>
        <IconButton aria-label="Next testimonial" onClick={() => go(1)} sx={{ color: '#b9a4d6' }}><ChevronRightIcon /></IconButton>
      </Container>
    </Box>
  );
}

export default function HomePage() {
  return (
    <>
      <HeroSlider />

      <Container maxWidth={false} sx={{ maxWidth: 1180, py: { xs: 5, md: 8 } }}>
        <Box sx={{ display: 'grid', gap: 4, alignItems: 'center', gridTemplateColumns: { xs: '1fr', md: '1fr 1fr' } }}>
          <Box>
            <Typography sx={{ fontFamily: TREBUCHET, color: BLUE, fontWeight: 700, fontSize: 28, letterSpacing: 2 }}>
              About Us
            </Typography>
            <Typography component="h2" sx={{ fontFamily: TREBUCHET, fontWeight: 700, fontSize: { xs: 28, md: 34 }, my: 3 }}>
              Welcome to Ampere electricals
            </Typography>
            <Typography sx={{ fontFamily: BODY_FONT, lineHeight: 2, fontSize: 14.5 }}>
              Ampere Electricals is an electrical supply and service company typically focuses on providing a range of
              electrical products equipment and services to various sectors including EPC projects Water projects power
              projects residential commercial and industrial sectors.
            </Typography>
            <Button component={RouterLink} to="/about" variant="contained" sx={{ mt: 4, borderRadius: 0, bgcolor: '#2196e0', fontWeight: 600, px: 3 }}>
              More About Us
            </Button>
          </Box>
          <Box component="img" src={img('home-about.jpg')} alt="Power, industrial, offshore and wind energy"
            sx={{ width: '100%', maxWidth: 450, justifySelf: 'center', borderRadius: '0 12px 12px 90px' }} />
        </Box>
      </Container>

      <Container maxWidth={false} sx={{ maxWidth: 1180, pb: 6 }}>
        <Box sx={{ display: 'grid', gap: 2.5, gridTemplateColumns: { xs: '1fr', md: 'repeat(3, 1fr)' } }}>
          {AUDIENCE_CARDS.map((c) => (
            <Box key={c.title} sx={{
              color: '#fff', textAlign: 'center', p: 4, minHeight: 260,
              backgroundImage: `linear-gradient(rgba(40,40,40,0.82), rgba(40,40,40,0.82)), url("${c.image}")`,
              backgroundSize: 'cover', backgroundPosition: 'center',
            }}>
              <Typography component="h3" sx={{ fontWeight: 600, fontSize: 24, mb: 2 }}>{c.title}</Typography>
              <Typography sx={{ lineHeight: 1.8, fontSize: 15 }}>{c.text}</Typography>
            </Box>
          ))}
        </Box>
      </Container>

      <Container maxWidth={false} sx={{ maxWidth: 1180, py: { xs: 3, md: 6 } }}>
        <Box sx={{ display: 'grid', gap: 5, alignItems: 'center', gridTemplateColumns: { xs: '1fr', md: '1fr 1fr' } }}>
          <Box component="img" src={img('engineers.jpg')} alt="Electrical engineers at work"
            sx={{ width: '100%', maxWidth: 500, justifySelf: 'center' }} />
          <Box>
            <Typography component="h2" sx={{ fontFamily: TREBUCHET, color: BLUE, fontWeight: 700, fontSize: 24, mb: 2 }}>
              Comprehensive Electrical Solutions
            </Typography>
            <Box component="ul" sx={{ m: 0, pl: 3, fontSize: 14.5, lineHeight: 2, '& li': { mb: 0.5 } }}>
              {SOLUTIONS.map((s) => <li key={s}>{s}</li>)}
            </Box>
          </Box>
        </Box>
      </Container>

      <Container maxWidth={false} sx={{ maxWidth: 1180, py: { xs: 4, md: 7 } }}>
        <Typography component="h2" sx={{ fontFamily: TREBUCHET, color: BLUE, fontWeight: 700, textAlign: 'center', fontSize: { xs: 30, md: 38 }, mb: 4 }}>
          Our Services
        </Typography>
        <Box sx={{ display: 'grid', gap: 2.5, gridTemplateColumns: { xs: '1fr', md: 'repeat(12, 1fr)' } }}>
          {TILES.map((t) => (
            <Box key={t.label} component={RouterLink} to={t.to} sx={{
              gridColumn: { md: `span ${t.span}` }, minHeight: { xs: 160, md: 290 }, borderRadius: '24px', overflow: 'hidden',
              display: 'flex', alignItems: 'center', justifyContent: 'center', textDecoration: 'none',
              backgroundImage: `linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)), url("${t.image}")`,
              backgroundSize: 'cover', backgroundPosition: 'center', transition: 'transform .2s',
              '&:hover': { transform: 'translateY(-4px)' },
            }}>
              <Typography sx={{ color: '#fff', fontFamily: HEADING_FONT, fontWeight: 600, fontSize: { xs: 22, md: 26 }, textAlign: 'center', px: 2 }}>
                {t.label}
              </Typography>
            </Box>
          ))}
        </Box>
      </Container>

      <Box sx={{
        minHeight: 300, display: 'flex', alignItems: 'center', justifyContent: 'center', px: 2, textAlign: 'center',
        backgroundImage: `linear-gradient(rgba(5,10,25,0.72), rgba(5,10,25,0.72)), url("${img('building-electrical-1.jpg')}")`,
        backgroundSize: 'cover', backgroundPosition: 'center',
      }}>
        <Typography component="h2" sx={{ color: '#fff', fontFamily: TREBUCHET, fontWeight: 700, fontSize: { xs: 30, md: 48 }, maxWidth: 900 }}>
          Lighting Up Your World Expert Electrical Services
        </Typography>
      </Box>

      <Testimonials />
    </>
  );
}
