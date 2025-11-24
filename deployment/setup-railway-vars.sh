#!/bin/bash
# Quick script to set all required Railway environment variables

echo "🔧 Setting Railway environment variables..."

# Generate random secret
RANDOM_SECRET=$(openssl rand -hex 32)

railway variables \
  --set "APP_ENV=prod" \
  --set "APP_DEBUG=0" \
  --set "DATABASE_SERVER_VERSION=14" \
  --set "DATABASE_CHARSET=utf8" \
  --set "ECCUBE_AUTH_MAGIC=$RANDOM_SECRET" \
  --set "ECCUBE_LOCALE=ja" \
  --set "ECCUBE_TIMEZONE=Asia/Tokyo" \
  --set "ECCUBE_CURRENCY=JPY" \
  --set "ECCUBE_ADMIN_ROUTE=admin" \
  --set "ECCUBE_FORCE_SSL=false" \
  --set "TRUSTED_HOSTS=^.+\.railway\.app$"

echo ""
echo "✅ Environment variables set!"
echo ""
echo "⚠️  IMPORTANT: Set your admin credentials:"
echo 'railway variables --set "ECCUBE_ADMIN_USER=your_username" --set "ECCUBE_ADMIN_PASS=your_secure_password"'
echo ""
echo "🗄️  Make sure PostgreSQL is added to your Railway project via the dashboard"
echo ""
echo "📋 View all variables:"
echo "railway variables"

