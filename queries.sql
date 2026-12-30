-- 1. Power grid utilization & headroom check
SELECT
  grid_id,
  grid_name,
  current_load,
  max_capacity,
  ROUND((current_load / NULLIF(max_capacity, 0)) * 100, 2) AS utilization_pct
FROM power_grid
ORDER BY utilization_pct DESC;

-- 2. Project budget, permit status & assigned workforce hours
SELECT
  cp.project_id,
  pg.grid_name,
  cp.budget,
  COALESCE(p.status, 'Pending') AS permit_status,
  COALESCE(SUM(pw.allocation_hours), 0) AS total_hours
FROM construction_project cp
JOIN power_grid pg ON pg.grid_id = cp.grid_id
LEFT JOIN permit p ON p.project_id = cp.project_id
LEFT JOIN project_workforce pw ON pw.project_id = cp.project_id
GROUP BY cp.project_id, pg.grid_name, cp.budget, p.status
ORDER BY cp.project_id;
