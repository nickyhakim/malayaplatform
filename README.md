# Malaya Creator - Storage Backup

This branch contains storage metadata and restore instructions for all creator profile images and cover images.

## Contents

- **RESTORE_GUIDE.md** - Complete guide for restoring images to a new Manus account
- **storage-metadata.sql** - SQL query to export all image URLs from database
- **database-export.sql** - Full database export with creator data and image references
- **manifest.json** - Storage manifest file

## Quick Start

1. Read `RESTORE_GUIDE.md` for detailed restoration steps
2. Use `storage-metadata.sql` to query image URLs from your database
3. Download images from your current Manus account
4. Upload to new account using `storagePut()` API
5. Update database with new URLs

## Storage Architecture

- Images stored in Manus S3 storage
- URLs format: `/manus-storage/{key}`
- Each Manus account has separate storage
- Images must be re-uploaded when migrating accounts

## For More Information

See the main code repository branches for:
- `main` - Full application code with git history
- `storage-backup` - This branch with storage metadata

Visit: https://github.com/nickyhakim/malayaplatform
