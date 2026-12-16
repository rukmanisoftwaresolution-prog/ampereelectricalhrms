import { Link as RouterLink } from 'react-router-dom';
import { Box, Button, Container, Typography } from '@mui/material';
import { BLUE, HEADING_FONT, SERVICES, img } from './siteContent';
import { PageHero } from './PublicLayout';

// The live site's Services page is empty; this hub lists every service page in the same visual style.
export default function ServicesPage() {
  const cards = [
    ...SERVICES.map((s) => ({ to: `/services/${s.slug}`, title: s.navTitle, text: s.summary, image: s.hero })),
    {
      to: '/supply', title: 'Supply Products', image: img('ImageForArticle_182621.webp'),
      text: 'Top-quality electrical supplies for residential and commercial customers: cables, panels, switchgear, lighting and more.',
    },
  ];
  return (
    <>
      <PageHero title="Services" image={img('building-electrical-1.jpg')} height={270} bold />
      <Container maxWidth={false} sx={{ maxWidth: 1180, py: { xs: 4, md: 7 } }}>
        <Box sx={{ display: 'grid', gap: 3, gridTemplateColumns: { xs: '1fr', sm: 'repeat(2, 1fr)', md: 'repeat(3, 1fr)' } }}>
          {cards.map((c) => (
            <Box key={c.to} sx={{ border: '1px solid #e3e3e3', borderRadius: 2, overflow: 'hidden', display: 'flex', flexDirection: 'column' }}>
              <Box sx={{ height: 190, backgroundImage: `url("${c.image}")`, backgroundSize: 'cover', backgroundPosition: 'center' }} />
              <Box sx={{ p: 2.5, display: 'flex', flexDirection: 'column', flex: 1 }}>
                <Typography component="h3" sx={{ fontFamily: HEADING_FONT, fontWeight: 600, fontSize: 17, lineHeight: 1.4, mb: 1 }}>{c.title}</Typography>
                <Typography sx={{ fontSize: 14, color: '#555', lineHeight: 1.7, flex: 1 }}>{c.text}</Typography>
                <Button component={RouterLink} to={c.to} sx={{ alignSelf: 'flex-start', mt: 2, color: BLUE, fontWeight: 600, p: 0 }}>
                  Read more →
                </Button>
              </Box>
            </Box>
          ))}
        </Box>
      </Container>
    </>
  );
}
