-- Index plate for faster lookups
ALTER TABLE `owned_vehicles`
ADD INDEX `idx_plate` (`plate`);

-- Ensure plate column is VARCHAR(8) to fit AAA-1234
ALTER TABLE `owned_vehicles`
MODIFY `plate` VARCHAR(8);

-- Optional: Add an index on owner for faster multi-vehicle updates
ALTER TABLE `owned_vehicles`
ADD INDEX `idx_owner` (`owner`);