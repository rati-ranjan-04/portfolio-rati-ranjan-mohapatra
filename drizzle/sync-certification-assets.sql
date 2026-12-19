-- Reproducible data sync for the certificate evidence assets.
-- Safe to run repeatedly after the certifications table exists.
-- The public CDN URLs keep the portfolio compatible with Manus and external hosts.

DELETE FROM certifications
WHERE LOWER(title) LIKE '%be10x%'
   OR LOWER(issuer) LIKE '%be10x%'
   OR LOWER(provider) LIKE '%be10x%';

UPDATE certifications
SET imageUrl = 'https://files.manuscdn.com/user_upload_by_module/session_file/310519663669412242/ciAKycJhbuviYTan.png'
WHERE id = 1;

UPDATE certifications
SET imageUrl = 'https://files.manuscdn.com/user_upload_by_module/session_file/310519663669412242/XgLGgYkhhrokGhCq.png'
WHERE id = 2;

UPDATE certifications
SET imageUrl = 'https://files.manuscdn.com/user_upload_by_module/session_file/310519663669412242/ODRdVFsjPTbzYRzO.png'
WHERE id = 3;

UPDATE certifications
SET issuer = 'Accenture/FutureLearn', date = '09 Jun 2026',
    imageUrl = '/deploy-assets/futurelearn-accenture-digital-skills-ai-certificate.png',
    validationUrl = NULL,
    description = 'Completed the Accenture Digital Skills: Artificial Intelligence course through FutureLearn.',
    provider = 'Accenture/FutureLearn', duration = '3-WEEK ONLINE COURSE'
WHERE id = 7;

UPDATE certifications
SET issuer = 'IndiaAI', date = '19 Apr 2026',
    imageUrl = '/deploy-assets/indiaai-yuva-ai-for-all-certificate.png',
    validationUrl = NULL,
    description = 'Completed the YUVA AI for ALL online course authorised by IndiaAI and offered through Coursera.',
    provider = 'IndiaAI', duration = 'COURSE CERTIFICATE'
WHERE id = 8;

UPDATE certifications
SET issuer = 'Red Team Leaders', date = '12 Apr 2026',
    imageUrl = '/deploy-assets/red-team-leaders-digital-forensics-certificate.jpg',
    validationUrl = 'https://courses.redteamleaders.com/completion/21303de82fe53ab5',
    description = 'Completed focused training in digital forensics and incident investigation.',
    provider = 'Red Team Leaders', duration = 'VERIFIED CERTIFICATION'
WHERE id = 12;

INSERT INTO certifications (title, issuer, date, imageUrl, validationUrl, isFeatured, description, provider, duration, type)
SELECT 'Cyber Job Simulation', 'Deloitte', '28 Jun 2025',
       '/deploy-assets/deloitte-cyber-job-simulation-certificate.png', NULL, 0,
       'Completed Deloitte''s Cyber Job Simulation, including practical tasks in cybersecurity.',
       'Deloitte / Forage', 'JOB SIMULATION', 'certificate'
WHERE NOT EXISTS (SELECT 1 FROM certifications WHERE title = 'Cyber Job Simulation');

UPDATE certifications
SET title = 'Wireshark for Packet Capture: Analyze web traffic',
    issuer = 'Coursera',
    date = 'Jan 12, 2026',
    imageUrl = '/deploy-assets/certificates/wireshark-packet-capture.jpeg',
    validationUrl = 'https://coursera.org/verify/FI09V63ADIMR',
    description = 'Coursera project certificate for analysing web traffic with Wireshark.',
    provider = 'Coursera',
    duration = 'VERIFIED CERTIFICATION'
WHERE id = 5;

UPDATE certifications
SET title = 'Introduction to Python for Cybersecurity',
    issuer = 'Infosec via Coursera',
    date = 'Jan 29, 2026',
    imageUrl = '/deploy-assets/certificates/python-cybersecurity.jpeg',
    validationUrl = 'https://coursera.org/verify/UFZ6TBOZQ9Y',
    description = 'Coursera course certificate issued for completing Introduction to Python for Cybersecurity.',
    provider = 'Infosec via Coursera',
    duration = 'VERIFIED CERTIFICATION'
WHERE id = 6;

UPDATE certifications
SET title = 'Data Structures with C: Upgrade a Rocket Display Module',
    issuer = 'Coursera',
    date = 'Jan 6, 2026',
    imageUrl = '/deploy-assets/certificates/data-structures-c.jpeg',
    validationUrl = 'https://coursera.org/verify/IEGFBV1NROOP',
    description = 'Coursera project certificate for upgrading a rocket display module with C data structures.',
    provider = 'Coursera',
    duration = 'VERIFIED CERTIFICATION'
WHERE id = 9;

INSERT INTO certifications (title, issuer, date, imageUrl, validationUrl, isFeatured, description, provider, duration, type)
SELECT 'Cybersecurity Assessment: CompTIA Security+ & CYSA+', 'IBM', 'September 11, 2026',
       '/deploy-assets/certificates/ibm-comptia-cysa.jpeg',
       'https://www.coursera.org/account/accomplishments/records/FRUFFDYR6D4O', 0,
       'Official Coursera record confirms successful completion of the IBM-authorized Cybersecurity Assessment: CompTIA Security+ & CYSA+ course.',
       'IBM / Coursera', '8 HOURS · PROFESSIONAL CYBERSECURITY CERTIFICATION', 'certificate'
WHERE NOT EXISTS (
  SELECT 1 FROM certifications WHERE title = 'Cybersecurity Assessment: CompTIA Security+ & CYSA+'
);

UPDATE certifications
SET issuer = 'IBM',
    date = 'September 11, 2026',
    imageUrl = '/deploy-assets/certificates/ibm-comptia-cysa.jpeg',
    validationUrl = 'https://www.coursera.org/account/accomplishments/records/FRUFFDYR6D4O',
    description = 'Official Coursera record confirms successful completion of the IBM-authorized Cybersecurity Assessment: CompTIA Security+ & CYSA+ course.',
    provider = 'IBM / Coursera',
    duration = '8 HOURS · PROFESSIONAL CYBERSECURITY CERTIFICATION',
    type = 'certificate'
WHERE title = 'Cybersecurity Assessment: CompTIA Security+ & CYSA+';
