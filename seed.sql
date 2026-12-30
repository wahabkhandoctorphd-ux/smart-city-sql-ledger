INSERT INTO power_grid VALUES
  (1, 'North Grid Zone', 500.00, 392.50, 'Active'),
  (2, 'Central Grid Zone', 350.00, 260.00, 'Active');

INSERT INTO personnel VALUES
  (10, 'Tariq Mehmood', 'Grid Engineer'),
  (11, 'Sana Tariq', 'Compliance Analyst');

INSERT INTO personnel_skills VALUES
  (10, 'Load Balancing'),
  (11, 'SQL Auditing');

INSERT INTO contractor VALUES
  (20, 'Apex Civil Works', 'Substation & Conduit');

INSERT INTO government_agency VALUES
  (30, 'Metro Planning Authority', 'Urban Zoning');

INSERT INTO housing_complex VALUES
  (40, 'Green Valley Enclave', 'Sector B, Peshawar');

INSERT INTO construction_project VALUES
  (100, 1, 2500000.00, '2026-01-15', NULL, 'Plot 14, North Corridor'),
  (101, 2, 1200000.00, '2026-02-01', '2026-11-30', 'Block C, Central Link');

INSERT INTO sub_project VALUES
  (100, 101);

INSERT INTO project_unit VALUES
  (100, 'U-01'),
  (101, 'U-02');

INSERT INTO permit VALUES
  ('PRM-2026-01', 100, 20, 30, '2026-01-10', 'Approved');

INSERT INTO project_workforce VALUES
  (100, 10, 120.00, '2026-01-15', NULL),
  (101, 11, 80.00, '2026-02-01', '2026-11-30');

INSERT INTO site_allocation VALUES
  (40, 100, 48, 'Allocated');
