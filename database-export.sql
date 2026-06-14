-- Malaya Creator - Database Export for Storage Restoration
-- This file contains all creator data including image URLs

-- Export all creators with their image references
SELECT 
  id,
  username,
  email,
  displayName,
  bio,
  profileImage,
  coverImage,
  niches,
  theme,
  plan,
  createdAt,
  updatedAt
FROM creators
ORDER BY id;

-- Export all niches for reference
SELECT DISTINCT niches FROM creators WHERE niches IS NOT NULL;

-- Export user data
SELECT 
  id,
  openId,
  email,
  name,
  role,
  createdAt,
  updatedAt
FROM users
ORDER BY id;
