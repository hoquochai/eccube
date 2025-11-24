# Railway Deployment Troubleshooting Guide

## Health Check Failing

### Symptoms
- Health check shows "service unavailable"
- Apache is running but Railway can't connect
- Deployment fails after timeout

### Solutions

#### 1. Check Port Configuration
Railway expects HTTP on port 80. Make sure:
- Dockerfile exposes port 80: `EXPOSE 80`
- Apache is listening on port 80 (default)
- No SSL configuration blocking HTTP

#### 2. Verify Health Check Endpoint
The health check uses `/health.php`. Verify:
```bash
# In Railway logs, check if health.php is accessible
railway logs | grep health
```

#### 3. Check Environment Variables
Critical variables must be set:
```bash
railway variables | grep -E "DATABASE_URL|APP_ENV"
```

Required:
- `DATABASE_URL` (auto-set by PostgreSQL plugin)
- `APP_ENV=prod`
- `APP_DEBUG=0`

#### 4. Database Connection Issues
If database isn't ready:
- Wait for PostgreSQL to be fully initialized
- Check database connection in logs:
  ```bash
  railway logs | grep -i database
  ```

#### 5. Application Errors
Check for PHP errors:
```bash
railway logs | grep -i "fatal\|error\|warning"
```

Common issues:
- Missing vendor dependencies
- Permission errors
- Missing .env file

#### 6. Test Locally
Test the Docker image locally:
```bash
docker build -f deployment/Dockerfile.railway -t ec-cube-railway .
docker run -p 8080:80 -e DATABASE_URL="postgres://..." ec-cube-railway
curl http://localhost:8080/health.php
```

## Common Errors

### "DATABASE_URL was undefined"
**Solution:** Add PostgreSQL database via Railway dashboard:
1. Go to your project
2. Click "New" → "Database" → "Add PostgreSQL"
3. Railway will auto-set DATABASE_URL

### "Service unavailable" on health check
**Solution:** 
1. Check if Apache is running: `railway logs | grep apache`
2. Verify port 80 is exposed in Dockerfile
3. Check health.php endpoint exists
4. Increase healthcheckTimeout in railway.toml

### "Permission denied" errors
**Solution:** The entrypoint script handles permissions, but if issues persist:
- Check file ownership in logs
- Verify www-data user exists
- Check file permissions on var/ directory

### Build fails during composer install
**Solution:**
- Check composer.json is valid
- Verify all dependencies are available
- Check network connectivity during build
- Review build logs for specific package errors

## Debugging Commands

```bash
# View all logs
railway logs --tail 200

# Follow logs in real-time
railway logs --follow

# Check service status
railway status

# View environment variables
railway variables

# Test database connection
railway run bin/console doctrine:query:sql "SELECT 1"

# Check Apache status
railway run ps aux | grep apache

# Test health endpoint manually
railway run curl http://localhost/health.php
```

## Still Having Issues?

1. **Check Railway Status Page**: https://status.railway.app
2. **Review Railway Documentation**: https://docs.railway.app
3. **Check EC-CUBE Logs**: Look in `var/log/` directory
4. **Enable Debug Mode Temporarily**: Set `APP_DEBUG=1` to see detailed errors
5. **Check Railway Community**: https://discord.gg/railway

