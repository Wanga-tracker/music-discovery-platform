#!/bin/bash

API_BASE="https://apis.megan.qzz.io"
KEY="megan_admin_master"
DATA_DIR="data/countries"

mkdir -p "$DATA_DIR"

echo "🎵 MUSIC DATA COLLECTION SCRIPT"
echo "================================"
echo ""

# Test with 3 countries first
COUNTRIES=(
    "nigeria"
    "kenya"
    "south africa"
)

collect_country_data() {
    local country="$1"
    local safe_name="${country// /_}"
    local output_file="$DATA_DIR/${safe_name}.json"
    
    echo "🌍 Collecting: $country"
    echo "   Searching for secular music..."
    
    # Search for popular music in country
    local secular_results=$(curl -s "$API_BASE/api/music/search?q=${country// /%20}%20popular%20music&apikey=$KEY")
    
    echo "   Searching for gospel music..."
    local gospel_results=$(curl -s "$API_BASE/api/music/search?q=${country// /%20}%20gospel%20music&apikey=$KEY")
    
    echo "   Searching for traditional music..."
    local traditional_results=$(curl -s "$API_BASE/api/music/search?q=${country// /%20}%20traditional%20music&apikey=$KEY")
    
    echo "   Searching for Islamic music..."
    local islamic_results=$(curl -s "$API_BASE/api/music/search?q=${country// /%20}%20islamic%20music&apikey=$KEY")
    
    # Save all results to country file
    cat > "$output_file" << JSONEND
{
    "country": "$country",
    "collected_at": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")",
    "secular_results": $secular_results,
    "gospel_results": $gospel_results,
    "traditional_results": $traditional_results,
    "islamic_results": $islamic_results
}
JSONEND
    
    echo "   ✅ Saved to: $output_file"
    echo ""
}

# Main collection loop
for country in "${COUNTRIES[@]}"; do
    collect_country_data "$country"
    # Small delay to avoid rate limiting
    sleep 2
done

echo "✅ Collection complete!"
echo ""
echo "📊 Checking results..."

# Show summary
for country in "${COUNTRIES[@]}"; do
    safe_name="${country// /_}"
    file="$DATA_DIR/${safe_name}.json"
    
    if [ -f "$file" ]; then
        secular_count=$(python3 -c "import json; data=json.load(open('$file')); print(len(data.get('secular_results', {}).get('results', [])))" 2>/dev/null || echo "0")
        gospel_count=$(python3 -c "import json; data=json.load(open('$file')); print(len(data.get('gospel_results', {}).get('results', [])))" 2>/dev/null || echo "0")
        
        echo "   $country: $secular_count secular, $gospel_count gospel songs found"
    fi
done

echo ""
echo "🎵 Check the data/countries/ folder for results!"
