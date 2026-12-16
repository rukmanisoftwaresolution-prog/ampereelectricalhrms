import { Box, Container, Typography } from '@mui/material';
import { HEADING_FONT, SUPPLY_IMAGES, SUPPLY_INTRO, SUPPLY_LIST, img } from './siteContent';
import { PageHero } from './PublicLayout';

export default function SupplyPage() {
  return (
    <>
      <PageHero title="Supply Products" image={img('ImageForArticle_182621.webp')} height={460} bold />

      <Box sx={{ bgcolor: '#f5f5f5', py: 5 }}>
        <Container maxWidth={false} sx={{ maxWidth: 1180 }}>
          <Typography component="h2" sx={{ fontFamily: HEADING_FONT, fontWeight: 500, fontSize: 26, mb: 2 }}>
            Supply Products
          </Typography>
          <Typography sx={{ fontSize: 14.5, lineHeight: 1.9, color: '#444' }}>{SUPPLY_INTRO}</Typography>
        </Container>
      </Box>

      <Container maxWidth={false} sx={{ maxWidth: 1180, py: 4 }}>
        <Box sx={{ display: 'grid', gap: 4, gridTemplateColumns: { xs: '1fr', md: '1fr 1fr' }, alignItems: 'start' }}>
          <Box component="ul" sx={{ listStyle: 'none', m: 0, p: 0 }}>
            {SUPPLY_LIST.map((item) => (
              <Box component="li" key={item} sx={{ display: 'flex', alignItems: 'center', gap: 1.5, py: 0.75, color: '#555', fontSize: 14.5 }}>
                <Box sx={{ width: 12, height: 3, bgcolor: '#e91e63', flexShrink: 0 }} />
                {item}
              </Box>
            ))}
          </Box>
          <Box sx={{ display: 'grid', gap: 1.5, gridTemplateColumns: { xs: 'repeat(2, 1fr)', sm: 'repeat(4, 1fr)' } }}>
            {SUPPLY_IMAGES.map((src) => (
              <Box key={src} component="img" src={src} alt="" loading="lazy"
                sx={{ width: '100%', aspectRatio: '3 / 2', objectFit: 'cover', display: 'block' }} />
            ))}
          </Box>
        </Box>
      </Container>
    </>
  );
}
