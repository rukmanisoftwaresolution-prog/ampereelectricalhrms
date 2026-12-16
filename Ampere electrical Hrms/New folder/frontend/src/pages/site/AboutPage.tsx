import { Box, Container, Typography } from '@mui/material';
import { BLUE, CLIENTS, HEADING_FONT, LIGHT_BLUE, NAVY, PARTNERS, img } from './siteContent';
import { PageHero } from './PublicLayout';

const STATS = [
  { value: '100+', label: 'Happy Client' },
  { value: '20+', label: 'Completed Projects' },
  { value: '2+', label: 'Years of Experience' },
];

function LogoGrid({ items, columns }: { items: { name: string; image: string }[]; columns: number }) {
  return (
    <Box sx={{
      display: 'grid', border: '1px solid #444', maxWidth: columns * 190,
      mx: 'auto', gridTemplateColumns: { xs: 'repeat(2, 1fr)', md: `repeat(${columns}, 1fr)` },
    }}>
      {items.map((c) => (
        <Box key={c.name} sx={{ height: 190, border: '0.5px solid #444', display: 'flex', alignItems: 'center', justifyContent: 'center', p: 1 }}>
          <Box component="img" src={c.image} alt={c.name} sx={{ maxWidth: '100%', maxHeight: '100%', objectFit: 'contain' }} />
        </Box>
      ))}
    </Box>
  );
}

export default function AboutPage() {
  return (
    <>
      <PageHero title="About Us" image={img('building-electrical-1.jpg')} height={270} bold />

      <Container maxWidth={false} sx={{ maxWidth: 1180, py: { xs: 4, md: 7 } }}>
        <Box sx={{ display: 'grid', gap: 5, alignItems: 'center', gridTemplateColumns: { xs: '1fr', md: '1.1fr 1fr' } }}>
          <Box>
            <Typography component="h2" sx={{ color: BLUE, fontWeight: 600, fontSize: 24, mb: 2 }}>
              Ampere Electricals Professionals
            </Typography>
            <Typography sx={{ fontSize: 14.5, lineHeight: 1.9 }}>
              Ampere Electricals is an electrical supply and service company typically focuses on providing a range of
              electrical products equipment and services to various sectors including EPC projects Water projects power
              projects residential commercial and industrial sectors. Ampere Electricals is a prominent provider of
              electrical solutions offering a broad spectrum of services to meet diverse needs. The company excels in
              electrical installations maintenance and repair services ensuring reliable and efficient operation of
              electrical systems for both residential and commercial clients. Ampere Electricals also supplies a wide
              range of high-quality electrical components and provides expert consulting to help design and implement
              customized electrical systems. With a commitment to sustainability, they offer energy-efficient and
              renewable energy solutions reflecting their dedication to innovation and environmental responsibility.
              Their experienced team is focused on delivering top-notch service and ensuring the highest standards of
              safety and performance.
            </Typography>
          </Box>
          <Box component="img" src={img('engineers.jpg')} alt="Ampere Electricals professionals"
            sx={{ width: '100%', maxWidth: 520, justifySelf: 'center' }} />
        </Box>
      </Container>

      <Box sx={{ bgcolor: LIGHT_BLUE, py: 5 }}>
        <Container maxWidth={false} sx={{ maxWidth: 1180 }}>
          <Box sx={{ display: 'grid', gap: 3, gridTemplateColumns: { xs: '1fr', md: 'repeat(3, 1fr)' }, textAlign: 'center' }}>
            {STATS.map((s) => (
              <Box key={s.label}>
                <Typography sx={{ color: NAVY, fontSize: { xs: 54, md: 72 }, fontWeight: 400, lineHeight: 1.1 }}>{s.value}</Typography>
                <Typography sx={{ color: NAVY, fontStyle: 'italic', fontWeight: 700, fontSize: 20, mt: 1 }}>{s.label}</Typography>
              </Box>
            ))}
          </Box>
        </Container>
      </Box>

      <Container maxWidth={false} sx={{ maxWidth: 1180, py: { xs: 4, md: 6 } }}>
        <Box sx={{ display: 'grid', gap: 5, alignItems: 'center', gridTemplateColumns: { xs: '1fr', md: '1.2fr 1fr' } }}>
          <Box>
            <Typography component="h2" sx={{ color: NAVY, fontFamily: HEADING_FONT, fontWeight: 600, fontSize: 36, mb: 2 }}>
              Our Mission
            </Typography>
            <Typography sx={{ fontSize: 14.5, lineHeight: 1.9, color: '#444' }}>
              At Ampere Electricals, our mission is to provide exceptional electrical solutions that ensure safety
              efficiency and reliability for our clients. We are dedicated to delivering high-quality installation
              maintenance and repair services while prioritizing innovation and sustainability. Our goal is to exceed
              customer expectations through expert craftsmanship, cutting-edge technology and a commitment to
              environmental responsibility. By fostering a culture of excellence and integrity, we aim to be a trusted
              partner in powering the future of electrical systems.
            </Typography>
          </Box>
          <Box component="img" src={img('mission.jpg')} alt="Our mission" sx={{ width: '100%', maxWidth: 380, justifySelf: 'center' }} />
        </Box>
      </Container>

      <Box sx={{ bgcolor: LIGHT_BLUE, py: { xs: 4, md: 5 } }}>
        <Container maxWidth={false} sx={{ maxWidth: 1180 }}>
          <Box sx={{ display: 'grid', gap: 5, alignItems: 'center', gridTemplateColumns: { xs: '1fr', md: '1fr 1.3fr' } }}>
            <Box component="img" src={img('vision.png')} alt="Our vision" sx={{ width: '100%', maxWidth: 320, justifySelf: 'center', mixBlendMode: 'multiply' }} />
            <Box>
              <Typography component="h2" sx={{ color: NAVY, fontFamily: HEADING_FONT, fontWeight: 600, fontSize: 36, mb: 2 }}>
                Our Vision
              </Typography>
              <Typography sx={{ fontSize: 14.5, lineHeight: 1.9 }}>
                At Ampere Electricals, our mission is to empower a sustainable future through innovative electrical
                solutions. We are committed to delivering high-quality energy-efficient products that enhance the
                safety comfort and efficiency of our customers’ lives. With a focus on excellence, integrity, and
                environmental stewardship, we strive to lead the industry by setting new standards in technology and
                service, while fostering a culture of continuous improvement and customer satisfaction.
              </Typography>
            </Box>
          </Box>
        </Container>
      </Box>

      <Container maxWidth={false} sx={{ maxWidth: 1180, py: { xs: 4, md: 6 } }}>
        <Typography component="h2" sx={{ color: NAVY, fontFamily: HEADING_FONT, fontWeight: 600, textAlign: 'center', fontSize: 34, mb: 3 }}>
          Our Client
        </Typography>
        <LogoGrid items={CLIENTS} columns={6} />
        <Typography component="h2" sx={{ color: NAVY, fontFamily: HEADING_FONT, fontWeight: 600, textAlign: 'center', fontSize: 34, mt: 5, mb: 3 }}>
          Authorised Channel Partner Of
        </Typography>
        <LogoGrid items={PARTNERS} columns={2} />
      </Container>
    </>
  );
}
