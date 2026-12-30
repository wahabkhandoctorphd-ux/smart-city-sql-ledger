CREATE TABLE power_grid (
  grid_id INT PRIMARY KEY,
  grid_name VARCHAR(120) NOT NULL,
  max_capacity DECIMAL(12,2) NOT NULL CHECK (max_capacity > 0),
  current_load DECIMAL(12,2) NOT NULL CHECK (current_load >= 0),
  status VARCHAR(40) NOT NULL
);

CREATE TABLE personnel (
  staff_id INT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  role VARCHAR(80) NOT NULL
);

CREATE TABLE personnel_skills (
  staff_id INT NOT NULL REFERENCES personnel(staff_id),
  skill VARCHAR(80) NOT NULL,
  PRIMARY KEY (staff_id, skill)
);

CREATE TABLE contractor (
  contractor_id INT PRIMARY KEY,
  contractor_name VARCHAR(120) NOT NULL,
  specialization VARCHAR(100) NOT NULL
);

CREATE TABLE government_agency (
  agency_id INT PRIMARY KEY,
  agency_name VARCHAR(120) NOT NULL,
  jurisdiction VARCHAR(100) NOT NULL
);

CREATE TABLE housing_complex (
  complex_id INT PRIMARY KEY,
  complex_name VARCHAR(120) NOT NULL,
  location VARCHAR(160) NOT NULL
);

CREATE TABLE construction_project (
  project_id INT PRIMARY KEY,
  grid_id INT NOT NULL REFERENCES power_grid(grid_id),
  budget DECIMAL(14,2) NOT NULL CHECK (budget >= 0),
  start_date DATE NOT NULL,
  end_date DATE,
  project_address VARCHAR(200) NOT NULL
);

CREATE TABLE sub_project (
  parent_project_id INT NOT NULL REFERENCES construction_project(project_id),
  child_project_id INT NOT NULL REFERENCES construction_project(project_id),
  PRIMARY KEY (parent_project_id, child_project_id),
  CHECK (parent_project_id <> child_project_id)
);

CREATE TABLE project_unit (
  project_id INT NOT NULL REFERENCES construction_project(project_id),
  unit_number VARCHAR(40) NOT NULL,
  PRIMARY KEY (project_id, unit_number)
);

CREATE TABLE permit (
  permit_no VARCHAR(60) PRIMARY KEY,
  project_id INT NOT NULL REFERENCES construction_project(project_id),
  contractor_id INT REFERENCES contractor(contractor_id),
  agency_id INT NOT NULL REFERENCES government_agency(agency_id),
  issue_date DATE NOT NULL,
  status VARCHAR(40) NOT NULL
);

CREATE TABLE project_workforce (
  project_id INT NOT NULL REFERENCES construction_project(project_id),
  staff_id INT NOT NULL REFERENCES personnel(staff_id),
  allocation_hours DECIMAL(8,2) NOT NULL CHECK (allocation_hours >= 0),
  start_date DATE NOT NULL,
  end_date DATE,
  PRIMARY KEY (project_id, staff_id)
);

CREATE TABLE site_allocation (
  complex_id INT NOT NULL REFERENCES housing_complex(complex_id),
  project_id INT NOT NULL REFERENCES construction_project(project_id),
  unit_count INT NOT NULL CHECK (unit_count >= 0),
  allocation_status VARCHAR(40) NOT NULL,
  PRIMARY KEY (complex_id, project_id)
);
