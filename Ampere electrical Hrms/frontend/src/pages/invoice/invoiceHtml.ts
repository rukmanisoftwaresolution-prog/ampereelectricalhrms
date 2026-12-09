import type { Partner } from '@/api/partnerApi';
import type { CompanyProfile } from '@/api/invoiceApi';

export type TaxMode = 'CGST_SGST' | 'IGST';

export const BILL_TYPES = ['Supply', 'Erection', 'O&M', 'Design', 'RA Bill', 'Other'];

export interface InvoiceLine {
  slNo: string;
  description: string;
  unit: string;
  qty: number | null;
  rate: number | null;
  amount: number;
  /** Rows with only a description (e.g. "LOCATION/SCHEME- TALABASTA") are shown as bold headings. */
  heading: boolean;
}

export interface InvoiceDetails {
  client: Partner;
  invoiceNo: string;
  invoiceDate: string;
  billPeriod: string;
  workOrderNo: string;
  workOrderDate: string;
  sectionHeading: string;
  projectName: string;
  taxMode: TaxMode;
  gstRate: number;
}

export interface InvoiceTotals {
  subTotal: number;
  cgst: number;
  sgst: number;
  igst: number;
  grandTotal: number;
}

export const round2 = (n: number) => Math.round((n + Number.EPSILON) * 100) / 100;

/** "Megha Engineering & Infrastructures Ltd" => "MEIL" (first letter of each word; symbols like & are skipped). */
export function clientAbbreviation(name: string): string {
  return name.split(/\s+/).map((w) => w.match(/[A-Za-z0-9]/)?.[0] ?? '').join('').toUpperCase();
}

/** Indian financial year (April to March) of an ISO date, e.g. 2026-12-07 => "26-27". */
export function financialYear(isoDate: string): string {
  const [y, m] = isoDate.split('-').map(Number);
  if (!y || !m) return '';
  const start = m >= 4 ? y : y - 1;
  return `${String(start).slice(-2)}-${String(start + 1).slice(-2)}`;
}

/** "AE/MEIL/26-27" - the invoice number without its running number. */
export function invoicePrefix(clientName: string, isoDate: string): string {
  const abbr = clientAbbreviation(clientName);
  const fy = financialYear(isoDate);
  return abbr && fy ? `AE/${abbr}/${fy}` : '';
}

/** Splits "AE/MEIL/26-27/12" into its prefix and running number; null when it does not end in a number. */
export function splitInvoiceNo(invoiceNo: string): { prefix: string; number: number } | null {
  const m = invoiceNo.trim().match(/^(.+)\/(\d+)$/);
  return m ? { prefix: m[1], number: Number(m[2]) } : null;
}

export function parseNumber(value: string | undefined | null): number | null {
  if (value == null) return null;
  const cleaned = String(value).replace(/[₹,\s]/g, '').replace(/^Rs\.?/i, '');
  if (cleaned === '' || cleaned === '-') return null;
  const n = Number(cleaned);
  return Number.isFinite(n) ? n : null;
}

export const formatInr = (n: number) =>
  n.toLocaleString('en-IN', { minimumFractionDigits: 2, maximumFractionDigits: 2 });

const formatQty = (n: number | null) =>
  n == null ? '' : n.toLocaleString('en-IN', { maximumFractionDigits: 3 });

/** Same-state supply (matching GSTIN state codes) => CGST+SGST, otherwise IGST. */
export function autoTaxMode(clientGstin: string | null | undefined, ourGstin: string | null | undefined): TaxMode {
  const clientState = (clientGstin ?? '').trim().slice(0, 2);
  const ourState = (ourGstin ?? '').trim().slice(0, 2);
  if (!/^\d{2}$/.test(clientState) || !/^\d{2}$/.test(ourState)) return 'CGST_SGST';
  return clientState === ourState ? 'CGST_SGST' : 'IGST';
}

export function computeTotals(lines: InvoiceLine[], taxMode: TaxMode, gstRate: number): InvoiceTotals {
  const subTotal = round2(lines.reduce((sum, l) => sum + (l.heading ? 0 : l.amount), 0));
  if (taxMode === 'IGST') {
    const igst = round2((subTotal * gstRate) / 100);
    return { subTotal, cgst: 0, sgst: 0, igst, grandTotal: round2(subTotal + igst) };
  }
  const half = round2((subTotal * gstRate) / 200);
  return { subTotal, cgst: half, sgst: half, igst: 0, grandTotal: round2(subTotal + half * 2) };
}

const ONES = ['', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine', 'Ten', 'Eleven',
  'Twelve', 'Thirteen', 'Fourteen', 'Fifteen', 'Sixteen', 'Seventeen', 'Eighteen', 'Nineteen'];
const TENS = ['', '', 'Twenty', 'Thirty', 'Forty', 'Fifty', 'Sixty', 'Seventy', 'Eighty', 'Ninety'];

function belowHundred(n: number): string {
  if (n < 20) return ONES[n];
  return `${TENS[Math.floor(n / 10)]}${n % 10 ? ` ${ONES[n % 10]}` : ''}`;
}

function belowThousand(n: number): string {
  const h = Math.floor(n / 100);
  const rest = n % 100;
  return [h ? `${ONES[h]} Hundred` : '', rest ? belowHundred(rest) : ''].filter(Boolean).join(' ');
}

/** Indian numbering system words, e.g. 472000 => "Four Lakh Seventy Two Thousand". */
function integerToWords(n: number): string {
  if (n === 0) return 'Zero';
  const parts: string[] = [];
  const crore = Math.floor(n / 10000000);
  n %= 10000000;
  const lakh = Math.floor(n / 100000);
  n %= 100000;
  const thousand = Math.floor(n / 1000);
  n %= 1000;
  if (crore) parts.push(`${integerToWords(crore)} Crore`);
  if (lakh) parts.push(`${belowHundred(lakh)} Lakh`);
  if (thousand) parts.push(`${belowHundred(thousand)} Thousand`);
  if (n) parts.push(belowThousand(n));
  return parts.join(' ');
}

export function amountInWords(amount: number): string {
  const rupees = Math.floor(Math.abs(amount));
  const paise = Math.round((Math.abs(amount) - rupees) * 100);
  let words = `Rupees ${integerToWords(rupees)}`;
  if (paise) words += ` and ${belowHundred(paise)} Paise`;
  return `${words} Only`;
}

const esc = (v: unknown) =>
  String(v ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]!));

const formatDate = (iso: string) => {
  if (!iso) return '';
  const [y, m, d] = iso.split('-');
  return y && m && d ? `${d}.${m}.${y}` : iso;
};

/** Letterhead logo (frontend/public/ampere-logo.png); absolute so it also loads inside the srcDoc preview. */
const LOGO_URL = `${window.location.origin}${import.meta.env.BASE_URL}ampere-logo.png`;

/** A stored invoice may carry the address it was made at; point its logo at the current one. */
export const withCurrentLogo = (html: string) => html.replace(/src="[^"]*ampere-logo\.png"/, `src="${LOGO_URL}"`);

const ICON_PHONE = '<svg viewBox="0 0 24 24" fill="#fff"><path d="M6.6 10.8c1.4 2.8 3.8 5.1 6.6 6.6l2.2-2.2c.3-.3.7-.4 1-.2 1.1.4 2.3.6 3.6.6.6 0 1 .4 1 1V20c0 .6-.4 1-1 1C10.6 21 3 13.4 3 4c0-.6.4-1 1-1h3.5c.6 0 1 .4 1 1 0 1.3.2 2.5.6 3.6.1.3 0 .7-.2 1l-2.3 2.2z"/></svg>';
const ICON_WEB = '<svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18"/></svg>';
const ICON_MAIL = '<svg viewBox="0 0 24 24"><rect x="2" y="5" width="20" height="14" rx="1.5" fill="#fff"/><path d="M2 7l10 7 10-7" stroke="#0f3d9c" fill="none" stroke-width="2"/></svg>';

/** Full printable HTML document; used both for the on-screen preview and for "Print / Save as PDF". */
export function renderInvoiceHtml(details: InvoiceDetails, lines: InvoiceLine[], company: CompanyProfile): string {
  const { client } = details;
  const totals = computeTotals(lines, details.taxMode, details.gstRate);
  const half = details.gstRate / 2;
  const addressLine = [company.addressLine1, company.addressLine2].filter(Boolean).join(' ');
  const bankBranch = company.bankBranch ? `, ${company.bankBranch} Branch` : '';
  const joinParts = (parts: (string | null | undefined | false)[]) =>
    parts.filter(Boolean).map((p) => esc(p)).join(' &nbsp; ');
  const bankCodes = joinParts([company.ifscCode && `IFSC: ${company.ifscCode}`, company.micr && `MICR: ${company.micr}`]);
  const taxIds = joinParts([company.gstin && `GSTIN: ${company.gstin}`, company.pan && `PAN: ${company.pan}`]);
  const clientAddress = [client.addressLine, [client.city, client.state].filter(Boolean).join(', '),
    client.pincode ? `PIN - ${client.pincode}` : ''].filter(Boolean);

  // Heading rows keep the Description column width so every description wraps uniformly.
  const headingRow = (slNo: string, text: string) =>
    `<tr><td class="c">${esc(slNo)}</td><td class="heading">${esc(text)}</td><td></td><td></td><td></td><td></td></tr>`;

  const rowsHtml = [
    details.sectionHeading ? headingRow('', details.sectionHeading) : '',
    ...lines.map((l) => (l.heading
      ? headingRow(l.slNo, l.description)
      : `<tr>
          <td class="c">${esc(l.slNo)}</td>
          <td>${esc(l.description)}</td>
          <td class="c">${esc(l.unit)}</td>
          <td class="r">${esc(formatQty(l.qty))}</td>
          <td class="r">${l.rate == null ? '' : formatInr(l.rate)}</td>
          <td class="r">${formatInr(l.amount)}</td>
        </tr>`)),
  ].join('');

  const taxRows = details.taxMode === 'IGST'
    ? `<tr><td colspan="5" class="r b">IGST @ ${esc(details.gstRate)}%</td><td class="r">${formatInr(totals.igst)}</td></tr>`
    : `<tr><td colspan="5" class="r b">CGST @ ${esc(half)}%</td><td class="r">${formatInr(totals.cgst)}</td></tr>
       <tr><td colspan="5" class="r b">SGST @ ${esc(half)}%</td><td class="r">${formatInr(totals.sgst)}</td></tr>`;

  const workOrder = [details.workOrderNo, details.workOrderDate ? `Dt. ${formatDate(details.workOrderDate)}` : '']
    .filter(Boolean).join(' ');

  return `<!DOCTYPE html>
<html><head><meta charset="utf-8" />
<title>Invoice ${esc(details.invoiceNo)}</title>
<style>
  @page { size: A4; margin: 12mm; }
  * { box-sizing: border-box; }
  body { font-family: Arial, Helvetica, sans-serif; font-size: 11px; color: #000; margin: 0; padding: 12px; background: #fff; }
  .sheet { max-width: 780px; margin: 0 auto; }
  .letterhead { margin-bottom: 4px; }
  .swoosh { display: block; width: 100%; height: 40px; }
  .lh-main { display: flex; align-items: center; gap: 14px; padding: 4px 6px 8px; }
  .lh-logo { width: 92px; height: auto; flex: none; }
  .brand { font-size: 30px; font-weight: 800; letter-spacing: 0.5px; color: #0f3d9c; line-height: 1.1; }
  .tagline { font-size: 10.5px; font-weight: 800; color: #0f3d9c; text-transform: uppercase; margin-top: 2px; }
  .lh-address { font-size: 10px; margin-top: 6px; color: #0f3d9c; text-decoration: underline; }
  .lh-bar { background: #0f3d9c; color: #fff; display: flex; justify-content: center; gap: 22px; padding: 6px 8px; font-size: 11px; }
  .lh-bar span { display: inline-flex; align-items: center; gap: 6px; }
  .lh-bar svg { width: 13px; height: 13px; }
  .title { text-align: center; font-size: 16px; font-weight: 700; margin: 10px 0; text-decoration: underline; letter-spacing: 1px; }
  table { width: 100%; border-collapse: collapse; }
  .meta td { border: 1px solid #000; padding: 5px 6px; vertical-align: top; }
  .items { margin-top: 10px; }
  .items th, .items td { border: 1px solid #000; padding: 4px 6px; vertical-align: top; }
  .items th { background: #e8eef9; font-weight: 700; text-align: center; }
  .items tr { page-break-inside: avoid; }
  .c { text-align: center; } .r { text-align: right; white-space: nowrap; } .b { font-weight: 700; }
  .heading { font-weight: 700; text-decoration: underline; }
  .grand td { font-weight: 700; background: #f3f3f3; }
  .words { border: 1px solid #000; border-top: none; padding: 6px; }
  .footer { display: flex; justify-content: flex-end; margin-top: 14px; gap: 16px; page-break-inside: avoid; }
  .bank { line-height: 1.5; margin-top: 8px; padding-top: 6px; border-top: 1px solid #999; }
  .sign { text-align: center; min-width: 220px; display: flex; flex-direction: column; justify-content: space-between; }
  .sign .space { height: 60px; }
  @media print {
    body { padding: 0; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
    .items thead { display: table-header-group; }
  }
</style></head>
<body><div class="sheet">
  <div class="letterhead">
    <svg class="swoosh" viewBox="0 0 800 56" preserveAspectRatio="none" aria-hidden="true">
      <path d="M0 0 H800 V6 C610 46 260 56 0 42 Z" fill="#0f2f7f"/>
      <path d="M0 0 H700 C570 24 260 34 0 24 Z" fill="#1f55d6"/>
      <path d="M735 0 H800 V26 C780 12 760 5 735 0 Z" fill="#0f2f7f"/>
    </svg>
    <div class="lh-main">
      <img class="lh-logo" src="${LOGO_URL}" alt="" />
      <div>
        <div class="brand">${esc(company.companyName)}</div>
        ${company.tagline ? `<div class="tagline">${esc(company.tagline)}</div>` : ''}
        ${addressLine ? `<div class="lh-address">${esc(addressLine)}</div>` : ''}
      </div>
    </div>
    <div class="lh-bar">
      ${company.phone ? `<span>${ICON_PHONE}${esc(company.phone)}</span>` : ''}
      ${company.website ? `<span>${ICON_WEB}${esc(company.website)}</span>` : ''}
      ${company.email ? `<span>${ICON_MAIL}${esc(company.email)}</span>` : ''}
    </div>
  </div>

  <div class="title">TAX INVOICE</div>

  <table class="meta"><tr>
    <td style="width:55%">
      <div class="b">TO,</div>
      <div class="b">${esc(client.name)}</div>
      ${clientAddress.map((l) => `<div>${esc(l)}</div>`).join('')}
      ${client.gstin ? `<div><span class="b">GSTIN:</span> ${esc(client.gstin)}</div>` : ''}
      ${client.ourVendorCode ? `<div><span class="b">Vendor Code:</span> ${esc(client.ourVendorCode)}</div>` : ''}
      <div class="bank">
        <div class="b">Bank Details</div>
        ${company.bankAccountName ? `<div>A/c Name: ${esc(company.bankAccountName)}</div>` : ''}
        ${company.bankAccountNo ? `<div>A/c No: ${esc(company.bankAccountNo)}</div>` : ''}
        ${company.bankName ? `<div>Bank: ${esc(company.bankName)}${esc(bankBranch)}</div>` : ''}
        ${bankCodes ? `<div>${bankCodes}</div>` : ''}
        ${taxIds ? `<div>${taxIds}</div>` : ''}
      </div>
    </td>
    <td>
      <div><span class="b">Invoice No:</span> ${esc(details.invoiceNo)}</div>
      <div><span class="b">Invoice Date:</span> ${esc(formatDate(details.invoiceDate))}</div>
      ${details.billPeriod ? `<div><span class="b">Bill Period:</span> ${esc(details.billPeriod)}</div>` : ''}
      ${workOrder ? `<div><span class="b">Work Order No:</span> ${esc(workOrder)}</div>` : ''}
      ${company.gstin ? `<div><span class="b">Our GSTIN:</span> ${esc(company.gstin)}</div>` : ''}
    </td>
  </tr>
  ${details.projectName ? `<tr><td colspan="2"><span class="b">Project:</span> ${esc(details.projectName)}</td></tr>` : ''}
  </table>

  <table class="items">
    <thead><tr>
      <th style="width:7%">Sl.No</th>
      <th>Description of Works/Services</th>
      <th style="width:8%">Per</th>
      <th style="width:9%">Qty</th>
      <th style="width:13%">Unit Price</th>
      <th style="width:15%">Total Amount</th>
    </tr></thead>
    <tbody>
      ${rowsHtml}
      <tr><td colspan="5" class="r b">Total Amount</td><td class="r b">${formatInr(totals.subTotal)}</td></tr>
      ${taxRows}
      <tr class="grand"><td colspan="5" class="r">Grand Total</td><td class="r">${formatInr(totals.grandTotal)}</td></tr>
    </tbody>
  </table>
  <div class="words"><span class="b">Amount in words:</span> ${esc(amountInWords(totals.grandTotal))}</div>

  <div class="footer">
    <div class="sign">
      <div class="b">For ${esc(company.companyName)}</div>
      <div class="space"></div>
      <div>Authorised Signatory${company.signatureLine ? `<br/>${esc(company.signatureLine)}` : ''}</div>
    </div>
  </div>
</div></body></html>`;
}
