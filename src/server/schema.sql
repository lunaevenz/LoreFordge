-- LoreForge Core Schema

-- Worlds Table
CREATE TABLE worlds (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

-- Characters Table
CREATE TABLE characters (
  id TEXT PRIMARY KEY,
  world_id TEXT NOT NULL,
  name TEXT NOT NULL,
  race TEXT,
  occupation TEXT,
  personality TEXT,
  goals TEXT,
  appearance TEXT,
  history TEXT,
  relationships_json TEXT, -- JSON string for quick retrieval of direct links
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (world_id) REFERENCES worlds(id) ON DELETE CASCADE
);

-- Locations Table
CREATE TABLE locations (
  id TEXT PRIMARY KEY,
  world_id TEXT NOT NULL,
  name TEXT NOT NULL,
  type TEXT, -- city, country, region, landmark, etc.
  description TEXT,
  parent_location_id TEXT,
  map_coordinates TEXT, -- e.g. "x,y" or JSON
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (world_id) REFERENCES worlds(id) ON DELETE CASCADE,
  FOREIGN KEY (parent_location_id) REFERENCES locations(id) ON DELETE SET NULL
);

-- Events Table
CREATE TABLE events (
  id TEXT PRIMARY KEY,
  world_id TEXT NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  date_string TEXT, -- display date (e.g. "1420 3rd Age")
  date_order INTEGER, -- numeric value for sorting
  event_type TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (world_id) REFERENCES worlds(id) ON DELETE CASCADE
);

-- Organizations Table
CREATE TABLE organizations (
  id TEXT PRIMARY KEY,
  world_id TEXT NOT NULL,
  name TEXT NOT NULL,
  type TEXT, -- faction, religion, guild, government, etc.
  description TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (world_id) REFERENCES worlds(id) ON DELETE CASCADE
);

-- Lore Entries Table (Magic systems, languages, creatures, etc.)
CREATE TABLE lore_entries (
  id TEXT PRIMARY KEY,
  world_id TEXT NOT NULL,
  entry_type TEXT NOT NULL, -- generic, magic-system, language, creature, etc.
  title TEXT NOT NULL,
  content TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (world_id) REFERENCES worlds(id) ON DELETE CASCADE
);

-- Relationships Table (Explicit links between entities)
CREATE TABLE relationships (
  id TEXT PRIMARY KEY,
  world_id TEXT NOT NULL,
  source_entity_id TEXT NOT NULL,
  source_entity_type TEXT NOT NULL, -- character, location, organization, etc.
  target_entity_id TEXT NOT NULL,
  target_entity_type TEXT NOT NULL,
  relationship_type TEXT NOT NULL,
  description TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (world_id) REFERENCES worlds(id) ON DELETE CASCADE
);

-- Entry Embeddings (For AI Canon Checker and Semantic Search)
CREATE TABLE entry_embeddings (
  id TEXT PRIMARY KEY,
  entry_id TEXT NOT NULL,
  world_id TEXT NOT NULL,
  entry_type TEXT NOT NULL, -- character, location, event, lore_entry, organization
  embedding BLOB NOT NULL, -- 1536 float32 values
  content_hash TEXT NOT NULL, -- SHA256 of entry text (for cache invalidation)
  model TEXT NOT NULL DEFAULT 'text-embedding-3-small',
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (world_id) REFERENCES worlds(id) ON DELETE CASCADE
);

-- World Entries (Polymorphic join table for unified search/listing)
CREATE TABLE world_entries (
  id TEXT PRIMARY KEY,
  world_id TEXT NOT NULL,
  entry_type TEXT NOT NULL, -- character, location, event, lore_entry, organization
  entry_id TEXT NOT NULL,
  title TEXT NOT NULL,
  summary TEXT,
  FOREIGN KEY (world_id) REFERENCES worlds(id) ON DELETE CASCADE
);

-- AI Usage Log
CREATE TABLE ai_usage_log (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  world_id TEXT,
  endpoint TEXT NOT NULL,
  model TEXT NOT NULL,
  prompt_tokens INTEGER NOT NULL DEFAULT 0,
  completion_tokens INTEGER NOT NULL DEFAULT 0,
  cost_cents REAL NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (world_id) REFERENCES worlds(id) ON DELETE SET NULL
);

-- Indexes for performance
CREATE INDEX idx_worlds_name ON worlds(name);
CREATE INDEX idx_characters_world ON characters(world_id);
CREATE INDEX idx_locations_world ON locations(world_id);
CREATE INDEX idx_events_world ON events(world_id);
CREATE INDEX idx_events_date_order ON events(date_order);
CREATE INDEX idx_organizations_world ON organizations(world_id);
CREATE INDEX idx_lore_entries_world ON lore_entries(world_id);
CREATE INDEX idx_relationships_world ON relationships(world_id);
CREATE INDEX idx_relationships_source ON relationships(source_entity_id);
CREATE INDEX idx_relationships_target ON relationships(target_entity_id);
CREATE INDEX idx_embeddings_world_type ON entry_embeddings(world_id, entry_type);
CREATE INDEX idx_embeddings_hash ON entry_embeddings(content_hash);
CREATE INDEX idx_world_entries_world ON world_entries(world_id);
CREATE INDEX idx_ai_usage_user_date ON ai_usage_log(user_id, created_at);
