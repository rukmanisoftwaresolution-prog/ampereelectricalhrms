import { createTheme } from '@mui/material/styles';

export const BLUE = '#2a9ad9';
export const NAVY = '#00008b';
export const LIGHT_BLUE = '#c9daff';
export const BODY_FONT = '"Open Sans", "Segoe UI", Roboto, Arial, sans-serif';
export const HEADING_FONT = '"Poppins", "Open Sans", "Segoe UI", Arial, sans-serif';

// The public website is always light, whatever the dashboard theme is set to.
export const siteTheme = createTheme({
  palette: {
    mode: 'light',
    primary: { main: '#2196e0' },
    background: { default: '#ffffff', paper: '#ffffff' },
  },
  shape: { borderRadius: 8 },
  typography: { fontFamily: BODY_FONT },
  components: {
    MuiButton: { defaultProps: { disableElevation: true }, styleOverrides: { root: { textTransform: 'none' } } },
  },
});

export const img = (file: string) => `/site/${file}`;

export const CONTACT = {
  phone: '8688386229',
  whatsapp: '918688386229',
  emails: ['info@ampereelectricals.in', 'ampereelectricals@outlook.com'],
  address: ['Baidyanath Nagar,1st lane', 'Berhampur, Ganjam, Odisha, 760010'],
  hours: ['Monday — Saturday', '9:30am – 6pm', 'Sunday — Closed'],
  instagram: 'https://www.instagram.com/ampereelectricals23/',
  linkedin: 'http://www.linkedin.com/in/ampere-electricals-639347326',
};

export const COMPANY_BLURB =
  'Ampere Electricals is an electrical supply and service company that typically focuses on providing a range of electrical products, equipment, and services to various sectors.';

export interface BulletItem { label?: string; text: string }
export interface Section { heading?: string; items?: BulletItem[]; paragraphs?: string[] }
export interface ServiceBlock {
  image: string;
  side: 'left' | 'right';
  title?: string;
  paragraphs?: string[];
  sections?: Section[];
}
export interface Service {
  slug: string;
  navTitle: string;
  title: string;
  hero: string;
  summary: string;
  blocks: ServiceBlock[];
  gallery: string[];
}

export const SERVICES: Service[] = [
  {
    slug: 'water-sector',
    navTitle: 'Electrical Equipment installation, Testing & commissioning of Water Sector',
    title: 'Electrical Equipment installation,Testing & Commissioning of Water Sector',
    hero: img('Water-Projects-1.webp'),
    summary:
      'Reliable electrical installation, testing and commissioning for water treatment plants, pumping stations and distribution networks.',
    blocks: [
      {
        image: img('Water-Projects-2.webp'),
        side: 'left',
        title: 'Electrical Equipment installation,Testing & commissioning of Water sector',
        paragraphs: [
          'In the water sector, the installation, testing, and commissioning of electrical equipment are critical phases that ensure the reliable and efficient operation of water treatment plants, pumping stations, and distribution networks. These activities involve a series of detailed processes that must be carried out by skilled professionals to meet industry standards and project specifications.',
          'The installation phase includes setting up electrical panels, transformers, motors, switchgear, control systems, and other essential components. This stage requires precise alignment, secure connections, and adherence to design layouts to ensure the electrical systems are correctly integrated into the overall water infrastructure.',
        ],
      },
      {
        image: img('Water-Projects-3.jpg'),
        side: 'right',
        sections: [{
          items: [
            { label: 'Insulation Resistance Testing', text: 'Test the insulation resistance of all cables and equipment to ensure there are no faults.' },
            { label: 'Continuity Testing', text: 'Verify the continuity of all electrical circuits and connections to ensure there are no open circuits.' },
            { label: 'High-Pot Testing', text: 'Perform high potential (Hi-Pot) testing on cables and equipment to ensure they can withstand the operating voltage without breaking down.' },
            { label: 'Functional Testing', text: 'Test all electrical components and systems to ensure they operate correctly according to the design parameters.' },
            { label: 'Protection System Testing', text: 'Test the functionality of all protection systems, including circuit breakers, relays, and fuses.' },
          ],
        }],
      },
      {
        image: img('Water-Projects-5.jpg'),
        side: 'left',
        sections: [{
          items: [
            { label: 'Pre-Commissioning Checks', text: 'Verify that all installations and tests have been completed and documented. Ensure that all safety protocols are in place.' },
            { label: 'System Energization', text: 'Carefully energize the electrical systems in phases, starting with low-voltage equipment and progressing to high-voltage systems. Monitor the systems for any abnormalities.' },
            { label: 'Operational Testing', text: 'Conduct operational tests under load conditions to ensure the equipment functions as required. This includes running pumps, motors, and other mechanical systems.' },
            { label: 'Final Inspection & Handover', text: 'Perform a final inspection of the entire electrical system. Address any issues or non-conformities before handing over the project to the client.' },
          ],
        }],
      },
    ],
    gallery: ['Water-Projects-17.jpg', 'Water-Projects-16.jpg', 'Water-Projects-14.jpg', 'Water-Projects-13.jpg', 'Water-Projects-12.jpg', 'Water-Projects-11.jpg'].map(img),
  },
  {
    slug: 'power-sector',
    navTitle: 'Electrical Equipment installation, Testing & commissioning of Power Sector',
    title: 'Electrical Equipment installation,Testing & commissioning of power sector',
    hero: img('Power-Project-1.jpg'),
    summary:
      'Safe and efficient installation, testing and commissioning of equipment for power generation, transmission and distribution systems.',
    blocks: [
      {
        image: img('Power-Project-2.jpg'),
        side: 'right',
        title: 'Electrical Equipment installation,Testing & commissioning of power sector',
        paragraphs: [
          'Electrical equipment installation, testing, and commissioning in the power sector is a critical process that ensures the safe and efficient operation of power generation, transmission, and distribution systems. This process involves several key steps.',
        ],
        sections: [{
          heading: '1. Installation:',
          items: [
            { label: 'Equipment Placement', text: 'Proper installation of electrical equipment such as transformers, switchgear, circuit breakers, and generators at the designated locations.' },
            { label: 'Connection and Integration', text: 'Connecting the installed equipment to the power grid and other systems, ensuring proper alignment and integration with existing infrastructure.' },
            { label: 'Cabling and Wiring', text: 'Laying out and connecting all necessary cables and wiring to link the equipment with control systems and other components.' },
          ],
        }],
      },
      {
        image: img('Power-Project-9.jpg'),
        side: 'left',
        sections: [
          {
            heading: '2. Testing:',
            items: [
              { label: 'Pre-Commissioning Tests', text: 'Conducting initial tests to verify that the equipment has been installed correctly and is ready for operation. This includes insulation resistance testing, continuity checks, and mechanical inspections.' },
              { label: 'Functional Testing', text: 'Testing the functionality of the equipment under various conditions to ensure it operates as expected. This includes load tests, relay calibration, and protection system checks.' },
              { label: 'Safety Testing', text: 'Ensuring all safety mechanisms, such as grounding systems and circuit protection devices, are functioning correctly to prevent accidents and equipment damage.' },
            ],
          },
          {
            heading: '3. Commissioning:',
            items: [
              { label: 'System Integration', text: 'Gradually integrating the equipment into the power system, ensuring it works seamlessly with other components.' },
              { label: 'Performance Testing', text: 'Running the equipment under normal operating conditions to assess its performance and efficiency. This includes monitoring voltage, current, and other critical parameters.' },
              { label: 'Final Verification', text: 'Performing a final set of tests to confirm that all systems are operating correctly and meeting the specified requirements.' },
              { label: 'Handover', text: 'Once all testing and commissioning activities are successfully completed, the equipment is handed over to the client for operational use.' },
            ],
          },
        ],
      },
      {
        image: img('Power-Project-8.jpg'),
        side: 'right',
        sections: [
          {
            heading: '4. Documentation and Training:',
            items: [
              { label: 'Documentation', text: 'Providing detailed reports and documentation on the installation, testing, and commissioning processes, including test results and equipment specifications.' },
              { label: 'Client Training', text: 'Offering training to the client’s operational team on the proper use, monitoring, and maintenance of the newly installed equipment.' },
            ],
            paragraphs: [
              'By following this comprehensive approach, the power sector ensures that electrical equipment is installed correctly, thoroughly tested, and properly commissioned, leading to reliable and safe operation in the power generation and distribution network.',
            ],
          },
        ],
      },
    ],
    gallery: ['Power-Project-1.jpg', 'Power-Project-7.jpg', 'Power-Project-6.jpg'].map(img),
  },
  {
    slug: 'solar-sector',
    navTitle: 'Electrical Equipment installation, Testing & commissioning of Solar Sector',
    title: 'Electrical Equipment installation,Testing & commissioning of Solar Sector',
    hero: img('Solar-Project-1.webp'),
    summary:
      'Installation, testing and commissioning of inverters, panels, transformers and wiring for efficient, safe solar power plants.',
    blocks: [
      {
        image: img('Solar-Project-2.jpg'),
        side: 'left',
        title: 'Electrical Equipment installation,Testing & commissioning of Solar Sector',
        paragraphs: [
          'The installation, testing, and commissioning of electrical equipment in the solar sector are critical steps that ensure the efficient and safe operation of solar power plants. These processes involve a series of meticulous tasks to guarantee that the solar energy system operates optimally and complies with all necessary standards and regulations.',
        ],
        sections: [{
          heading: '1. Installation',
          items: [
            { label: 'Site Preparation:', text: 'This involves clearing the area, leveling the ground, and ensuring that the site is suitable for the installation of solar panels and associated electrical equipment.' },
            { label: 'Mounting Structures:', text: 'The mounting structures for solar panels are installed. These structures must be sturdy and capable of withstanding environmental factors such as wind, rain, and temperature fluctuations.' },
            { label: 'Electrical Wiring:', text: 'Proper electrical wiring is essential for connecting the solar panels to the inverter and the grid. This includes the installation of DC cables, AC cables, and earthing systems.' },
            { label: 'Inverter Installation:', text: 'The inverter, which converts DC electricity generated by the solar panels into AC electricity, is installed. This is a crucial component that must be installed with precision to ensure efficient energy conversion.' },
            { label: 'Electrical Panels and Transformers:', text: 'Installation of electrical panels and transformers is necessary to manage and distribute the electricity generated by the solar power system.' },
          ],
        }],
      },
      {
        image: img('Solar-Project-4.jpg'),
        side: 'right',
        sections: [{
          heading: '2. Testing',
          items: [
            { label: 'Pre-Commissioning Tests:', text: 'Before the commissioning phase, various tests are conducted to ensure that all components are installed correctly and functioning properly. These include insulation resistance testing, continuity testing, and polarity testing.' },
            { label: 'Performance Testing:', text: 'The performance of the solar panels and inverters is tested to ensure they meet the specified output levels. This involves measuring voltage, current, and power output under different conditions.' },
            { label: 'Safety Testing:', text: 'Safety tests are conducted to ensure that the system is safe to operate. This includes testing the earthing system, overcurrent protection devices, and ensuring compliance with safety standards.' },
          ],
        }],
      },
      {
        image: img('Solar-Project-7.webp'),
        side: 'left',
        sections: [
          {
            heading: '3. Commissioning',
            items: [
              { label: 'System Integration:', text: 'During commissioning, the solar power system is integrated with the electrical grid or the intended load. This process involves synchronizing the solar output with the grid or the facility’s electrical system.' },
              { label: 'Final Testing:', text: 'Final tests are performed to verify the functionality of the entire system. This includes load testing, grid compliance testing, and operational readiness checks.' },
              { label: 'Documentation and Handover:', text: 'Once the system passes all tests, documentation is completed, including test results, as-built drawings, and operation manuals. The system is then handed over to the client or operator for regular operation.' },
            ],
          },
          {
            heading: '4. Post-Commissioning',
            items: [
              { label: 'Monitoring and Maintenance:', text: 'After commissioning, the system enters the monitoring and maintenance phase, where its performance is continuously monitored to ensure long-term efficiency. Regular maintenance is conducted to address any issues that may arise and to keep the system operating at peak performance.' },
            ],
          },
        ],
      },
    ],
    gallery: ['Solar-Project-1.webp', 'Solar-Project-2.jpg', 'Solar-Project-4.jpg', 'Solar-Project-5.jpg', 'Solar-Project-6.jpg', 'Solar-Project-9.jpg'].map(img),
  },
  {
    slug: 'residential-commercial-building',
    navTitle: 'Electrical wiring, Lighting & Other electrical items installation of Residential and Commercial Building',
    title: 'Electrical wiring, Lighting & Other electrical items installation of residential and commercial building',
    hero: img('ep-electric-llc-commercial-building-electrical-diagnostic-inspection-philadelphia.jpg'),
    summary:
      'Planning and installation of wiring, lighting, switches, sockets and breakers that keep homes and commercial buildings safe and efficient.',
    blocks: [
      {
        image: img('07cfa3c2-a714-4697-be69-0385bf2e2018.jpg'),
        side: 'right',
        title: 'Electrical wiring, Lighting & Other electrical items installation of residential and commercial building',
        paragraphs: [
          'The installation of electrical wiring, lighting, and other electrical items in residential and commercial buildings is a critical aspect of construction that ensures the safety, functionality, and comfort of the space. This process involves meticulously planning and installing electrical wiring systems that distribute power efficiently throughout the building. Proper installation of lighting fixtures, both inside and outside, enhances the ambiance and utility of the space while ensuring energy efficiency. Additionally, the installation of essential electrical components such as switches, sockets, circuit breakers, and other devices must be done with precision to ensure they operate safely and effectively.',
        ],
      },
      {
        image: img('commercial-electrical-work-500x500-1.webp'),
        side: 'left',
        sections: [{
          items: [
            { label: 'Electrical Wiring', text: 'This includes planning and laying out the wiring system to distribute power throughout the building. It involves selecting the right type of wires, ensuring proper insulation, and following safety codes to prevent potential hazards.' },
            { label: 'Lighting Installation', text: 'Installing lighting fixtures is a vital aspect of making a building livable or usable for business. This includes both interior and exterior lighting, selecting appropriate fixtures, and ensuring that they are installed in locations that maximize efficiency and aesthetics.' },
            { label: 'Installation of Other Electrical Items', text: 'This encompasses a wide range of electrical appliances and systems such as switches, sockets, circuit breakers, fans, and other essential electrical components. Proper installation ensures that these systems operate safely and efficiently.' },
            { label: 'Compliance with Codes and Standards', text: 'All electrical work must comply with local electrical codes and standards to ensure safety and legality. This includes obtaining necessary permits and conducting inspections.' },
          ],
        }],
      },
      {
        image: img('electrical-contractor-service-500x500-1.webp'),
        side: 'right',
        sections: [{
          items: [
            { label: 'Testing and Commissioning', text: 'After installation, thorough testing is conducted to ensure that all systems are working correctly and safely before the building is fully operational.' },
            { label: 'Maintenance and Upkeep', text: 'Regular maintenance is necessary to ensure that the electrical systems continue to function properly and safely over time.' },
          ],
          paragraphs: [
            'This comprehensive approach ensures that residential and commercial buildings are equipped with reliable and safe electrical systems, tailored to their specific needs.',
          ],
        }],
      },
    ],
    gallery: ['istockphoto-1356829357-612x612-1.jpg', 'maxresdefault.jpg', 'electrical-work-500x500-1.webp'].map(img),
  },
  {
    slug: 'electrical-design-estimation',
    navTitle: 'Complete Electrical design & estimate solution for various electrical EPC',
    title: 'Complete Electrical design & estimate solution for various electrical EPC',
    hero: img('Electrical-Design-8.webp'),
    summary:
      'Detailed electrical design and accurate cost estimation for EPC projects: power distribution, lighting, control and safety systems.',
    blocks: [
      {
        image: img('Electrical-Design-7.webp'),
        side: 'left',
        title: 'Complete Electrical design & estimate solution for various electrical EPC',
        paragraphs: [
          'A complete electrical design and estimate solution for various electrical EPC (Engineering, Procurement, and Construction) projects is essential for ensuring the successful execution of electrical systems in diverse settings. This comprehensive service involves developing detailed electrical designs that meet the specific needs of each project, including power distribution, lighting, control systems, and safety features. Accurate cost estimation is also a critical component, covering materials, labor, and other associated expenses to provide a clear budget and financial planning. The solution includes selecting the right equipment and materials, ensuring compliance with industry standards, and integrating innovative technologies to enhance efficiency and sustainability. By providing a thorough design and precise estimates, this service supports the smooth execution of electrical EPC projects, minimizing risks, optimizing resources, and ensuring that the final installation meets all technical, safety, and regulatory requirements.',
        ],
      },
      {
        image: img('Electrical-Design-3.png'),
        side: 'right',
        sections: [
          {
            heading: '1. Initial Assessment and Requirement Gathering:',
            items: [
              { label: 'Site Analysis', text: 'Conducting a thorough analysis of the project site to understand the specific electrical needs and challenges.' },
              { label: 'Client Consultation', text: 'Working closely with the client to gather detailed requirements, including power needs, safety considerations, and any special features or systems required.' },
            ],
          },
          {
            heading: '2. Electrical System Design:',
            items: [
              { label: 'Load Calculation', text: 'Calculating the electrical load to determine the capacity and type of systems required.' },
              { label: 'Power Distribution Design', text: 'Designing a power distribution system that ensures efficient delivery of electricity to all parts of the building or facility.' },
              { label: 'Lighting Design', text: 'Creating a lighting plan that maximizes energy efficiency while meeting the functional and aesthetic needs of the space.' },
              { label: 'Control Systems', text: 'Designing control systems for managing electrical systems, including automation and energy management solutions.' },
              { label: 'Safety Systems', text: 'Integrating safety systems such as circuit breakers, surge protectors, and emergency power supplies.' },
            ],
          },
        ],
      },
      {
        image: img('Electrical-Design-2.jpg'),
        side: 'left',
        sections: [{
          heading: '3. Material and Equipment Selection:',
          items: [
            { label: 'Specification of Materials', text: 'Choosing the appropriate materials and equipment based on the design, ensuring they meet industry standards and project requirements.' },
            { label: 'Vendor Coordination', text: 'Working with vendors to procure the necessary components at the best quality and price.' },
          ],
        }],
      },
    ],
    gallery: ['Electrical-Design-4.jpg', 'Electrical-Design-5.webp', 'Electrical-Design-6.jpg', 'Electrical-Design-7.webp', 'Electrical-Design-8.webp', 'Electrical-Design-3.png'].map(img),
  },
];

export const SUPPLY_INTRO =
  'Ampere Electricals Supply Services is a dynamic company dedicated to providing top-quality electrical supplies and services to both residential and commercial customers. With a commitment to excellence, we offer a wide range of electrical products, including wiring, lighting, circuit breakers, and other essential components.';

export const SUPPLY_LIST = [
  'HFSR & FCMA Soft starters', 'Batteries', 'Control Panel', 'Earthing Materials',
  'Electrical and control Cables', 'Electrical Packages', 'Generators', 'Junction Box',
  'Lighting Pole', 'Power Distribution Box (pdb)', 'Switchboard', 'Ceiling Fans Exhaust fans',
  'Cable Tray', 'Lighting fixtures', 'Lightning materials', 'Switches And Sockets',
  'Cable Gland', 'Chemical Earthing powder', 'Lighting Panel',
  'Switchgears ( MCB ,MCCB , contactors, Relays etc.)',
  'Transmission line Distribution line and substation materials', 'Electrical saftety materials',
];

export const SUPPLY_IMAGES = [
  'HFSR-FCMA-Soft-starters-5.png', 'WhatsApp-Image-2024-08-27-at-10.48.40-AM.jpeg', 'Control-Panel-5.jpg', 'Earthing-1.png',
  'Earthing-4.jpg', 'Cable-3.jpg', 'Generator-1.webp', 'Junction-Box-5.webp',
  'Light-Pole-1.webp', 'Light-Pole-3.jpg', 'Light-Pole-7.webp', 'PDB-1.jpg',
  'PDB-4.jpg', 'SB-7.jpg', 'SB-8.jpg', 'SB-9.jpg',
  'SB-1.jpg', 'SB-2.jpg', 'SB-3.jpg', 'E-fan-4.webp',
  'C-Fan-1.jpg', 'E-fan-2.jpeg', 'Cable-Tray-1.webp', 'Lightning-5.jpg',
  'WhatsApp-Image-2024-08-27-at-10.50.27-AM.jpeg', 'Cable-ties-3.jpg', 'Earthing-powder-3.webp', '1657619426049.jpg',
].map(img);

export interface GalleryGroup { title: string; columns: number; images: string[] }

export const GALLERY_GROUPS: GalleryGroup[] = [
  {
    title: 'Water Sector', columns: 4,
    images: ['Water-Projects-15-scaled.jpg', 'Water-Projects-4-scaled.jpg', 'Water-Projects-8.jpg', 'Water-Projects-9.jpg', 'Water-Projects-17.jpg', 'Water-Projects-10.webp', 'Water-Projects-11.jpg', 'Water-Projects-12.jpg', 'Water-Projects-13.jpg', 'Water-Projects-14.jpg', 'Water-Projects-16.jpg', 'Water-Projects-7.jpg', 'Water-Projects-6.webp', 'Water-Projects-5-1.jpg', 'Water-Projects-3.jpg', 'Water-Projects-2.webp', 'Water-Projects-1.webp'].map(img),
  },
  {
    title: 'Power Sector', columns: 4,
    images: ['Power-Project-3.jpg', 'Power-Project-4.jpeg', 'Power-Project-5.jpg', 'Power-Project-6.jpg', 'Power-Project-7.jpg', 'Power-Project-8.jpg', 'Power-Project-9.jpg', 'Power-Project-1.jpg', 'Power-Project-2.jpg'].map(img),
  },
  {
    title: 'Solar Sector', columns: 4,
    images: ['Solar-Project-9.jpg', 'Solar-Project-8.webp', 'Solar-Project-7.webp', 'Solar-Project-6.jpg', 'Solar-Project-5.jpg', 'Solar-Project-4.jpg', 'Solar-Project-2.jpg', 'Solar-Project-1.webp', 'Solar-Project-10-scaled.jpg', 'Solar-Project-3.jpg'].map(img),
  },
  {
    title: 'Residential and Commercial Building', columns: 4,
    images: ['maxresdefault.jpg', 'istockphoto-1356829357-612x612-1.jpg', 'ep-electric-llc-commercial-building-electrical-diagnostic-inspection-philadelphia.jpg', 'electrical-work-500x500-1.webp', 'electrical-contractor-service-500x500-1.webp', '07cfa3c2-a714-4697-be69-0385bf2e2018.jpg', 'commercial-electrical-work-500x500-1.webp', 'Electrical-Design-8.webp', 'Electrical-Design-7.webp', 'Electrical-Design-6.jpg', 'Electrical-Design-5.webp', 'Electrical-Design-4.jpg', 'Electrical-Design-3.png', 'Electrical-Design-2.jpg'].map(img),
  },
  {
    title: 'Our Supply Products', columns: 5,
    images: ['HFSR-FCMA-Soft-starters-3.jpg', 'HFSR-FCMA-Soft-starters-5.png', 'WhatsApp-Image-2024-08-27-at-10.48.40-AM.jpeg', 'Control-Panel-2.jpg', 'Control-Panel-5.jpg', 'Earthing-1.png', 'Earthing-2.jpg', 'Earthing-4.jpg', 'Cable-1.jpg', 'Cable-2.png', 'Cable-3.jpg', 'Generator-1.webp', 'Generator-2.jpg', 'Generator-6.jpg', 'Generator-7.jpeg', 'Junction-Box-1.jpg', 'Junction-Box-3.jpg', 'Junction-Box-4.jpg', 'Junction-Box-5.webp', 'Junction-Box-6.jpg', 'Light-Pole-1.webp', 'Light-Pole-4.jpg', 'Light-Pole-5.png', 'Light-Pole-6.jpeg', 'PDB-1.jpg', 'PDB-2.webp', 'PDB-5.jpg', 'SB-2.jpg', 'SB-3.jpg', 'E-fan-3.webp', 'C-Fan-5.webp', 'C-Fan-6.webp', 'C-Fan-7.png', 'E-fan-1.jpg', 'Cable-Tray-1.webp', 'Lightning-6.webp', 'Lightning-7.jpg', 'SS-2.webp', 'WhatsApp-Image-2024-08-27-at-10.50.27-AM.jpeg', 'Cable-ties-2.png', 'Cable-ties-4.webp', 'Cable-ties-5.jpg', 'electrical-cable-laying-and-testing-service-500x500-1.webp', 'Earthing-powder-2.jpg', 'Earthing-powder-3.webp', '60998f366894de69d40338d6_Electrical-Safety.jpg', 'inner_substation_safety_insulated_gloves.png'].map(img),
  },
];

export const CLIENTS = [
  { name: 'Indian Hume Pipe', image: img('client-indian-hume-pipe.jpg') },
  { name: 'Kalpa Taru', image: img('client-kalpa-taru.jpg') },
  { name: 'Charge Zone', image: img('client-chargezone.jpg') },
  { name: 'NCC', image: img('client-ncc.jpg') },
  { name: 'Larsen & Toubro', image: img('client-larsen-toubro.jpg') },
  { name: 'MEIL', image: img('client-meil.jpg') },
];

export const PARTNERS = [
  { name: 'Jayashree Group', image: img('partner-jayashree.jpeg') },
  { name: 'Cooper Corp', image: img('partner-cooper.jpg') },
];
