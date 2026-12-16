import type { ReactNode } from 'react';
import { Accordion, AccordionDetails, AccordionSummary, Chip, Typography } from '@mui/material';
import ExpandMoreIcon from '@mui/icons-material/ExpandMore';

interface Props {
  title: string;
  count: number;
  children: ReactNode;
}

/** Collapsible section of the organization page; starts expanded and shows how many active entries it holds. */
export default function OrgSection({ title, count, children }: Props) {
  const id = title.toLowerCase().replace(/\s+/g, '-');
  return (
    <Accordion defaultExpanded disableGutters>
      <AccordionSummary expandIcon={<ExpandMoreIcon />} id={`${id}-header`} aria-controls={`${id}-content`}>
        <Typography variant="h6">{title}</Typography>
        <Chip size="small" label={count} sx={{ ml: 1.5, alignSelf: 'center' }} />
      </AccordionSummary>
      <AccordionDetails id={`${id}-content`}>{children}</AccordionDetails>
    </Accordion>
  );
}
