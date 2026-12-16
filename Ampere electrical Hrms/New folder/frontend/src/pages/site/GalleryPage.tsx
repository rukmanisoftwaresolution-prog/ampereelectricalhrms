import { useState } from 'react';
import { Box, Container, Dialog, IconButton, Typography } from '@mui/material';
import CloseIcon from '@mui/icons-material/Close';
import { GALLERY_GROUPS, HEADING_FONT, img } from './siteContent';
import { PageHero } from './PublicLayout';

export default function GalleryPage() {
  const [selected, setSelected] = useState<string | null>(null);

  return (
    <>
      <PageHero title="Gallery" image={img('building-electrical-1.jpg')} height={270} bold />

      <Container maxWidth={false} sx={{ maxWidth: 1180, py: { xs: 3, md: 5 } }}>
        {GALLERY_GROUPS.map((group) => (
          <Box key={group.title} sx={{ mb: 6 }}>
            <Typography component="h2" sx={{ fontFamily: HEADING_FONT, fontWeight: 400, color: '#6bb6e0', textAlign: 'center', fontSize: { xs: 28, md: 36 }, mb: 4 }}>
              {group.title}
            </Typography>
            <Box sx={{
              display: 'grid', gap: 1.25,
              gridTemplateColumns: { xs: 'repeat(2, 1fr)', md: `repeat(${group.columns}, 1fr)` },
            }}>
              {group.images.map((src) => (
                <Box key={src} component="button" type="button" onClick={() => setSelected(src)}
                  aria-label={`Open ${group.title} photo`}
                  sx={{ p: 0, border: 0, bgcolor: 'transparent', cursor: 'zoom-in', display: 'block', overflow: 'hidden' }}>
                  <Box component="img" src={src} alt="" loading="lazy"
                    sx={{ width: '100%', height: { xs: 140, md: group.columns === 5 ? 150 : 182 }, objectFit: 'cover', display: 'block', transition: 'transform .25s', '&:hover': { transform: 'scale(1.05)' } }} />
                </Box>
              ))}
            </Box>
          </Box>
        ))}
      </Container>

      <Dialog open={!!selected} onClose={() => setSelected(null)} maxWidth="lg"
        PaperProps={{ sx: { bgcolor: 'transparent', boxShadow: 'none', overflow: 'visible' } }}>
        <IconButton aria-label="Close" onClick={() => setSelected(null)}
          sx={{ position: 'absolute', top: -44, right: 0, color: '#fff' }}>
          <CloseIcon />
        </IconButton>
        {selected && <Box component="img" src={selected} alt="" sx={{ maxWidth: '100%', maxHeight: '85vh', display: 'block', mx: 'auto' }} />}
      </Dialog>
    </>
  );
}
