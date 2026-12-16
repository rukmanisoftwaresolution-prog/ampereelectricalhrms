import { useState } from 'react';
import { useForm } from 'react-hook-form';
import { Alert, Box, Button, Container, TextField, Typography } from '@mui/material';
import PhoneIcon from '@mui/icons-material/Phone';
import EmailIcon from '@mui/icons-material/Email';
import LocationOnIcon from '@mui/icons-material/LocationOn';
import AccessTimeFilledIcon from '@mui/icons-material/AccessTimeFilled';
import { CONTACT, HEADING_FONT, NAVY, img } from './siteContent';
import { PageHero } from './PublicLayout';

interface MessageForm { name: string; email: string; message: string }

const fieldLabel = { fontFamily: HEADING_FONT, fontSize: 14, mb: 0.75, mt: 2 } as const;

function InfoRow({ icon, title, children }: { icon: React.ReactNode; title: string; children: React.ReactNode }) {
  return (
    <Box sx={{ display: 'flex', gap: 2, mb: 3, alignItems: 'flex-start' }}>
      <Box sx={{ pt: 0.5 }}>{icon}</Box>
      <Box>
        <Typography sx={{ fontFamily: HEADING_FONT, fontWeight: 600, fontSize: 22, lineHeight: 1.3 }}>{title}</Typography>
        {children}
      </Box>
    </Box>
  );
}

export default function ContactPage() {
  const { register, handleSubmit, reset, formState: { errors } } = useForm<MessageForm>();
  const [sent, setSent] = useState(false);

  // There is no mail endpoint on the backend, so the message is handed to the visitor's email app.
  const onSubmit = (data: MessageForm) => {
    const subject = `Website enquiry from ${data.name}`;
    const body = `${data.message}\n\nName: ${data.name}\nEmail: ${data.email}`;
    window.location.href = `mailto:${CONTACT.emails[0]}?subject=${encodeURIComponent(subject)}&body=${encodeURIComponent(body)}`;
    setSent(true);
    reset();
  };

  return (
    <>
      <PageHero title="Contact" image={img('pexels-photo-189524-189524-scaled.jpg')} height={290} bold />

      <Container maxWidth={false} sx={{ maxWidth: 1180, py: { xs: 4, md: 9 } }}>
        <Box sx={{ display: 'grid', gap: { xs: 4, md: 5 }, gridTemplateColumns: { xs: '1fr', md: '1.1fr 1.4fr' }, alignItems: 'start' }}>
          <Box sx={{ bgcolor: NAVY, color: '#fff', p: 2.5, pb: 1 }}>
            <Typography component="h2" sx={{ fontFamily: HEADING_FONT, fontWeight: 500, fontSize: 32 }}>Get in Touch</Typography>
            <Box sx={{ width: 85, height: 2, bgcolor: '#ffc107', mt: 1, mb: 4 }} />

            <InfoRow icon={<PhoneIcon />} title="Phone Number">
              <Typography sx={{ fontFamily: HEADING_FONT, fontWeight: 500 }}>{CONTACT.phone}</Typography>
            </InfoRow>
            <InfoRow icon={<EmailIcon />} title="Email">
              {CONTACT.emails.map((e) => (
                <Typography key={e} sx={{ fontFamily: HEADING_FONT, fontSize: 13.5, mt: 1.5, wordBreak: 'break-all' }}>{e}</Typography>
              ))}
            </InfoRow>
            <InfoRow icon={<LocationOnIcon />} title="Address">
              <Typography sx={{ fontFamily: HEADING_FONT, fontWeight: 500, lineHeight: 1.7 }}>{CONTACT.address.join(' ')}</Typography>
            </InfoRow>
            <InfoRow icon={<AccessTimeFilledIcon />} title="Business Hours">
              {CONTACT.hours.map((h) => (
                <Typography key={h} sx={{ fontFamily: HEADING_FONT, fontWeight: 500, lineHeight: 1.7 }}>{h}</Typography>
              ))}
            </InfoRow>
          </Box>

          <Box component="form" noValidate onSubmit={handleSubmit(onSubmit)}>
            <Typography component="h2" sx={{ fontFamily: HEADING_FONT, fontWeight: 500, fontSize: 32, mb: 2 }}>Send Us a Message</Typography>
            {sent && <Alert severity="success" sx={{ mb: 1 }} onClose={() => setSent(false)}>Your email app has been opened with the message.</Alert>}

            <Typography sx={fieldLabel}>Name</Typography>
            <TextField fullWidth size="small" placeholder="Name"
              {...register('name', { required: 'Name is required' })}
              error={!!errors.name} helperText={errors.name?.message} />

            <Typography sx={fieldLabel}>Email</Typography>
            <TextField fullWidth size="small" placeholder="Email" type="email"
              {...register('email', {
                required: 'Email is required',
                pattern: { value: /^[^\s@]+@[^\s@]+\.[^\s@]+$/, message: 'Enter a valid email address' },
              })}
              error={!!errors.email} helperText={errors.email?.message} />

            <Typography sx={fieldLabel}>Message</Typography>
            <TextField fullWidth multiline minRows={4} placeholder="Message"
              {...register('message', { required: 'Message is required' })}
              error={!!errors.message} helperText={errors.message?.message} />

            <Button type="submit" fullWidth variant="contained" size="large"
              sx={{ mt: 3, bgcolor: NAVY, borderRadius: 1, '&:hover': { bgcolor: '#000070' } }}>
              Send
            </Button>
          </Box>
        </Box>
      </Container>
    </>
  );
}
