-- Storage Metadata Export for malaya-creator
-- This file contains all image URLs and references from the database
-- Use this to restore images to a new Manus account

-- Creator Profile and Cover Images
SELECT 
  id,
  username,
  email,
  profileImage,
  coverImage,
  createdAt,
  updatedAt
FROM creators
WHERE profileImage IS NOT NULL OR coverImage IS NOT NULL
ORDER BY id;

-- Storage Key Mapping (for reference)
-- profileImage: /manus-storage/{key} - Creator profile photo
-- coverImage: /manus-storage/{key} - Creator cover/banner image
-- These URLs are served via signed redirect from Manus storage

-- Restore Instructions:
-- 1. Export these image URLs
-- 2. Download images from /manus-storage/ paths
-- 3. In new Manus account, upload images using storagePut()
-- 4. Update database with new URLs
