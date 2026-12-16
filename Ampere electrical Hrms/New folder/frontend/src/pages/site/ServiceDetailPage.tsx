import { Navigate, useParams } from 'react-router-dom';
import { Box, Container, Typography } from '@mui/material';
import { BODY_FONT, HEADING_FONT, SERVICES, ServiceBlock } from './siteContent';
import { PageHero } from './PublicLayout';

const bodySx = { fontSize: 14.5, lineHeight: 1.95, color: '#222' } as const;

function BlockText({ block }: { block: ServiceBlock }) {
  return (
    <Box>
      {block.title && (
        <Typography component="h2" sx={{ fontFamily: HEADING_FONT, fontWeight: 400, fontSize: { xs: 22, md: 26 }, lineHeight: 1.7, mb: 2 }}>
          {block.title}
        </Typography>
      )}
      {block.paragraphs?.map((p) => (
        <Typography key={p.slice(0, 40)} sx={{ ...bodySx, mb: 2, textAlign: 'justify' }}>{p}</Typography>
      ))}
      {block.sections?.map((s, i) => (
        <Box key={s.heading ?? i} sx={{ mb: 2 }}>
          {s.heading && (
            <Typography component="h3" sx={{ fontWeight: 700, fontSize: 18, color: '#444', my: 1.5 }}>{s.heading}</Typography>
          )}
          {s.items && (
            <Box component="ul" sx={{ m: 0, pl: 3, ...bodySx, '& li': { mb: 1 } }}>
              {s.items.map((it) => (
                <li key={it.label ?? it.text.slice(0, 30)}>
                  {it.label && <strong>{it.label.endsWith(':') ? it.label : `${it.label}:`} </strong>}{it.text}
                </li>
              ))}
            </Box>
          )}
          {s.paragraphs?.map((p) => (
            <Typography key={p.slice(0, 40)} sx={{ ...bodySx, mt: 2 }}>{p}</Typography>
          ))}
        </Box>
      ))}
    </Box>
  );
}

export default function ServiceDetailPage() {
  const { slug } = useParams();
  const service = SERVICES.find((s) => s.slug === slug);
  if (!service) return <Navigate to="/services" replace />;

  return (
    <Box sx={{ fontFamily: BODY_FONT }}>
      <PageHero title={service.title} image={service.hero} height={310} />

      <Container maxWidth={false} sx={{ maxWidth: 1180, py: { xs: 4, md: 8 } }}>
        {service.blocks.map((block) => {
          const image = (
            <Box component="img" src={block.image} alt={service.title}
              sx={{ width: '100%', maxHeight: 640, borderRadius: '10px', display: 'block', objectFit: 'cover' }} />
          );
          return (
            <Box key={block.image} sx={{
              display: 'grid', gap: { xs: 3, md: 6 }, alignItems: 'center', mb: { xs: 5, md: 9 },
              gridTemplateColumns: { xs: '1fr', md: '1fr 1fr' },
            }}>
              {block.side === 'left' ? <>{image}<BlockText block={block} /></> : <><BlockText block={block} />{image}</>}
            </Box>
          );
        })}

        <Box sx={{ display: 'grid', gap: 2.5, gridTemplateColumns: { xs: '1fr', sm: 'repeat(3, 1fr)' } }}>
          {service.gallery.map((src) => (
            <Box key={src} component="img" src={src} alt="" loading="lazy"
              sx={{ width: '100%', height: { xs: 220, md: 270 }, objectFit: 'cover', display: 'block' }} />
          ))}
        </Box>
      </Container>
    </Box>
  );
}
