-- Seed data for LoreForge

-- Insert a sample world
INSERT INTO worlds (id, name, description) 
VALUES ('world-1', 'Aetheria', 'A high-fantasy world where magic flows through the atmosphere like currents of wind.');

-- Insert characters
INSERT INTO characters (id, world_id, name, race, occupation, personality, goals, appearance, history)
VALUES 
('char-1', 'world-1', 'King Aldric', 'Human', 'King of Solis', 'Wise but aging, burdened by the weight of his crown.', 'To ensure a peaceful succession for his daughter.', 'Tall, with a flowing white beard and piercing blue eyes.', 'Ascended the throne after the Great War, ruling for 40 years of prosperity.'),
('char-2', 'world-1', 'Princess Elara', 'Human', 'Heir to the Throne', 'Determined, skilled in both diplomacy and magic.', 'To modernize the kingdom''s magical infrastructure.', 'Athletic build, often seen in practical travel gear rather than royal silks.', 'Trained under the Archmage since she was seven.');

-- Insert locations
INSERT INTO locations (id, world_id, name, type, description)
VALUES 
('loc-1', 'world-1', 'Solis', 'city', 'The golden capital of Aetheria, built around the Sunspire.'),
('loc-2', 'world-1', 'The Sunspire', 'landmark', 'The tallest tower in the world, where the Royal Court resides.');

UPDATE locations SET parent_location_id = 'loc-1' WHERE id = 'loc-2';

-- Insert events
INSERT INTO events (id, world_id, title, description, date_string, date_order, event_type)
VALUES 
('event-1', 'world-1', 'The Great War', 'A decade-long conflict between the Solis Empire and the Shadow Wastes.', '350 - 360 AE', 350, 'war'),
('event-2', 'world-1', 'Coronation of Aldric', 'Aldric is crowned King of Solis following the death of King Marcus.', '361 AE', 361, 'ceremony');

-- Insert organizations
INSERT INTO organizations (id, world_id, name, type, description)
VALUES 
('org-1', 'world-1', 'The Sunspire Guard', 'guild', 'Elite protectors of the royal family and the capital city.'),
('org-2', 'world-1', 'The Arcane Order', 'religion', 'A group of scholars and mages dedicated to the study of Aether.');

-- Insert lore entries
INSERT INTO lore_entries (id, world_id, entry_type, title, content)
VALUES 
('lore-1', 'world-1', 'magic-system', 'Aether Flow', 'Aether is the primary source of magic in Aetheria. It is most concentrated at high altitudes.'),
('lore-2', 'world-1', 'creature', 'Sky-Whales', 'Gigantic, gentle creatures that float through the clouds, feeding on Aether currents.');

-- Insert relationships
INSERT INTO relationships (id, world_id, source_entity_id, source_entity_type, target_entity_id, target_entity_type, relationship_type, description)
VALUES 
('rel-1', 'world-1', 'char-1', 'character', 'char-2', 'character', 'parent-child', 'Aldric is Elara''s father.'),
('rel-2', 'world-1', 'char-2', 'character', 'org-2', 'organization', 'member', 'Elara is a high-ranking member of the Arcane Order.');

-- Insert into world_entries for unified search
INSERT INTO world_entries (id, world_id, entry_type, entry_id, title, summary)
VALUES 
('we-1', 'world-1', 'character', 'char-1', 'King Aldric', 'The wise ruler of Solis.'),
('we-2', 'world-1', 'character', 'char-2', 'Princess Elara', 'The magically gifted heir to the throne.'),
('we-3', 'world-1', 'location', 'loc-1', 'Solis', 'The golden capital.'),
('we-4', 'world-1', 'event', 'event-1', 'The Great War', 'A major historical conflict.');
