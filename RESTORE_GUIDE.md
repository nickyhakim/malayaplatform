# Malaya Creator - Storage Restore Guide

## Overview
This backup contains metadata and instructions for restoring all creator profile images and cover images to a new Manus account.

## What's Included
- `storage-metadata.sql` - SQL query showing all image URLs from database
- `manifest.json` - Storage manifest with file references
- `RESTORE_GUIDE.md` - This file

## Storage Architecture
Manus uses S3-compatible storage with URLs served via `/manus-storage/{key}` path.

### Image Types
1. **profileImage** - Creator profile photo (uploaded via dashboard)
2. **coverImage** - Creator cover/banner image (uploaded via dashboard)

## Restore Process

### Step 1: Export Current Images
The images are stored in Manus S3 storage. To restore them:

```bash
# Get all image URLs from database
mysql -h YOUR_HOST -u YOUR_USER -p YOUR_PASSWORD YOUR_DB < storage-metadata.sql
```

### Step 2: Download Images from Current Account
Images are accessible via `/manus-storage/{key}` URLs:
- Visit: `https://your-current-domain.manus.space/manus-storage/{key}`
- Or use: `curl https://your-current-domain.manus.space/manus-storage/{key} -o image.png`

### Step 3: Upload to New Manus Account
In your new Manus account, use the storage API:

```typescript
import { storagePut } from "./server/storage";

// Read image file
const imageBuffer = fs.readFileSync('./image.png');

// Upload to new storage
const { url, key } = await storagePut(
  'creators/profile-images/image.png',
  imageBuffer,
  'image/png'
);

// Update database with new URL
await db.update(creators)
  .set({ profileImage: url })
  .where(eq(creators.id, creatorId));
```

### Step 4: Verify Restoration
- Check creator profiles display images correctly
- Verify Explore page shows cover images
- Test dashboard image uploads

## Database Update Script

After uploading images to new storage, update the database:

```sql
-- Update creator with new image URLs
UPDATE creators 
SET profileImage = '/manus-storage/new-key-1',
    coverImage = '/manus-storage/new-key-2'
WHERE id = 120001;
```

## Important Notes
- Images are tied to Manus storage keys
- Each Manus account has separate S3 storage
- URLs must be updated when migrating to new account
- Keep original image files as backup

## Troubleshooting

### Images not displaying
- Check URL is correct: `/manus-storage/{key}`
- Verify database has correct URLs
- Check image file exists in storage

### Upload fails
- Ensure storagePut() is called from server-side code
- Check BUILT_IN_FORGE_API_KEY and BUILT_IN_FORGE_API_URL are set
- Verify image file is readable

### Database connection fails
- Check DATABASE_URL environment variable
- Verify MySQL credentials
- Ensure database is running

## Support
For issues with storage restoration, refer to:
- Manus documentation: https://docs.manus.im
- Storage API reference: server/storage.ts
