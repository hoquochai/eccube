# EC-CUBE Deployment Guide for Railway

This guide will help you deploy your EC-CUBE application to Railway.

## Prerequisites

- A [Railway](https://railway.app) account (free tier available)
- Git repository with your EC-CUBE code
- GitHub/GitLab account (recommended for automatic deployments)

## Quick Start

### Option 1: Deploy from GitHub (Recommended)

1. **Push your code to GitHub**
   ```bash
   git add .
   git commit -m "Prepare for Railway deployment"
   git push origin main
   ```

2. **Connect to Railway**
   - Go to [railway.app](https://railway.app)
   - Click "Start a New Project"
   - Select "Deploy from GitHub repo"
   - Choose your EC-CUBE repository

3. **Add PostgreSQL Database**
   - In your Railway project, click "New"
   - Select "Database" → "Add PostgreSQL"
   - Railway will automatically create the database and set the `DATABASE_URL` environment variable

4. **Configure Environment Variables**
   
   In Railway dashboard, go to your EC-CUBE service → Variables tab and add:

   ```
   APP_ENV=prod
   APP_DEBUG=0
   DATABASE_SERVER_VERSION=14
   DATABASE_CHARSET=utf8
   ECCUBE_AUTH_MAGIC=your-random-secret-here
   TRUSTED_HOSTS=^.+\.railway\.app$
   ECCUBE_ADMIN_USER=admin
   ECCUBE_ADMIN_PASS=your-secure-password
   ```

   **Note:** Railway automatically provides `DATABASE_URL` when you add PostgreSQL.

5. **Configure Build Settings**
   - Go to Settings → Deploy
   - Set "Root Directory" to `/` (or leave empty)
   - Set "Dockerfile Path" to `deployment/Dockerfile.railway`
   - Railway will automatically detect and build your Docker image

6. **Deploy**
   - Railway will automatically deploy on every push to your main branch
   - First deployment takes 5-10 minutes
   - Access your app via the generated Railway URL (e.g., `https://your-app.railway.app`)

### Option 2: Deploy using Railway CLI

1. **Install Railway CLI**
   ```bash
   npm install -g @railway/cli
   # or
   brew install railway
   ```

2. **Login to Railway**
   ```bash
   railway login
   ```

3. **Initialize Project**
   ```bash
   cd /path/to/ec-cube
   railway init
   ```

4. **Add PostgreSQL**
   ```bash
   railway add --plugin postgresql
   ```

5. **Set Environment Variables**
   ```bash
   railway variables set APP_ENV=prod
   railway variables set APP_DEBUG=0
   railway variables set DATABASE_SERVER_VERSION=14
   railway variables set DATABASE_CHARSET=utf8
   railway variables set ECCUBE_AUTH_MAGIC=$(openssl rand -hex 32)
   railway variables set ECCUBE_ADMIN_USER=admin
   railway variables set ECCUBE_ADMIN_PASS=your-secure-password
   ```

6. **Deploy**
   ```bash
   railway up
   ```

## Environment Variables Reference

### Required Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `DATABASE_URL` | PostgreSQL connection string | Auto-set by Railway |
| `DATABASE_SERVER_VERSION` | PostgreSQL version | `14` |
| `APP_ENV` | Application environment | `prod` |
| `ECCUBE_AUTH_MAGIC` | Secret key for authentication | Random 32-char string |

### Optional Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `APP_DEBUG` | Enable debug mode | `0` (disabled) |
| `TRUSTED_HOSTS` | Allowed host patterns | `^.+\.railway\.app$` |
| `ECCUBE_LOCALE` | Application locale | `ja` |
| `ECCUBE_TIMEZONE` | Timezone | `Asia/Tokyo` |
| `ECCUBE_CURRENCY` | Currency code | `JPY` |
| `ECCUBE_ADMIN_ROUTE` | Admin panel route | `admin` |
| `ECCUBE_ADMIN_USER` | Default admin username | `admin` |
| `ECCUBE_ADMIN_PASS` | Default admin password | `password` |
| `ECCUBE_FORCE_SSL` | Force HTTPS | `true` |

## Important Notes

### 1. File Storage
Railway uses ephemeral storage. For production, you should:
- Store uploaded files in external storage (S3, Cloudinary, etc.)
- Configure EC-CUBE to use external storage for assets

### 2. Database Persistence
- Railway PostgreSQL automatically persists data
- Regular backups are included in paid plans
- Free tier: Database persists but consider regular exports

### 3. Domain Configuration
- Railway provides a free subdomain: `*.railway.app`
- Custom domains available in paid plans
- Update `TRUSTED_HOSTS` when using custom domain

### 4. Performance
- First deployment is slow (builds Docker image)
- Subsequent deployments are faster (cached layers)
- Consider upgrading Railway plan for better performance

### 5. Logs
View logs in Railway dashboard or via CLI:
```bash
railway logs
```

## Troubleshooting

### Build Fails
- Check Dockerfile path in Railway settings
- Verify all dependencies in composer.json
- Check build logs for specific errors

### Database Connection Issues
```bash
# Verify DATABASE_URL is set
railway variables

# Test database connection
railway run bin/console doctrine:query:sql "SELECT 1"
```

### Permission Issues
Railway containers run as non-root by default. The Dockerfile is configured to handle this.

### Memory Issues
- Free tier: 512MB RAM
- Upgrade plan if needed for higher traffic

## Deployment Checklist

- [ ] Code pushed to GitHub
- [ ] Railway project created
- [ ] PostgreSQL database added
- [ ] Environment variables configured
- [ ] Dockerfile path set correctly
- [ ] First deployment successful
- [ ] Admin panel accessible
- [ ] Test user registration/login
- [ ] Configure custom domain (optional)
- [ ] Set up monitoring/alerts
- [ ] Configure external file storage (production)

## Maintenance

### Update Application
```bash
git add .
git commit -m "Update application"
git push origin main
# Railway auto-deploys
```

### Database Backup
```bash
# Using Railway CLI
railway run pg_dump $DATABASE_URL > backup.sql
```

### View Metrics
- Railway dashboard shows CPU, memory, network usage
- Set up alerts for high resource usage

## Cost Optimization

**Free Tier Limits:**
- $5 credit/month
- 512MB RAM
- 1GB storage
- All Railway services share the credit

**Tips:**
- Use free tier for development/staging
- Upgrade to Hobby ($5/month) or Pro ($20/month) for production
- Monitor usage in Railway dashboard

## Support

- Railway Documentation: https://docs.railway.app
- EC-CUBE Documentation: https://doc.ec-cube.net
- Railway Discord: https://discord.gg/railway
- GitHub Issues: https://github.com/EC-CUBE/ec-cube/issues

## Next Steps

After deployment:
1. Access admin panel: `https://your-app.railway.app/admin`
2. Change default admin password
3. Configure payment gateways
4. Set up email delivery (SMTP)
5. Configure external storage for uploads
6. Set up monitoring and logging
7. Configure CDN for static assets (optional)

---

**Need Help?** Check Railway logs or EC-CUBE logs for detailed error messages.

