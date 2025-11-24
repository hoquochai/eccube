#!/bin/bash
# Script to check Railway deployment logs and diagnose issues

echo "🔍 Checking Railway Deployment Status"
echo "======================================"
echo ""

# Check if Railway CLI is available
if ! command -v railway &> /dev/null; then
    echo "❌ Railway CLI is not installed."
    exit 1
fi

echo "📋 Recent deployment logs:"
echo "---------------------------"
railway logs --tail 100

echo ""
echo "📊 Service status:"
echo "------------------"
railway status

echo ""
echo "🔧 Environment variables:"
echo "-------------------------"
railway variables

echo ""
echo "💡 Common issues to check:"
echo "1. Is DATABASE_URL set? (should be auto-set by PostgreSQL plugin)"
echo "2. Are all required EC-CUBE variables set?"
echo "3. Check if the service is actually running"
echo ""
echo "To view logs in real-time:"
echo "  railway logs --follow"

