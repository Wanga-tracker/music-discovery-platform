#!/bin/bash

SIPUTZX_API="https://api.siputzx.my.id/api/s/youtube"
RAW_DIR="data/raw"

echo "🌍 WEST AFRICA - NEXT 5 COUNTRIES"
echo "===================================="

# ============ GHANA ============
GHANA_SECULAR=(
    "Sarkodie" "Shatta Wale" "Stonebwoy" "Black Sherif" "Kuami Eugene"
    "KiDi" "King Promise" "Gyakie" "Amaarae" "M.anifest"
    "R2Bees" "Efya" "Becca" "Samini" "Ofori Amponsah"
    "Daddy Lumba" "Kojo Antwi" "Lord Kenya" "Reggie Rockstone" "Obrafour"
    "Tic Tac" "VIP" "4x4" "Captain Planet" "Edem"
    "Yaa Pono" "Kwaw Kese" "Sarkodie" "Medikal" "Joey B"
    "Pappy Kojo" "EL" "Cina Soul" "Adina" "Wendy Shay"
    "Fameye" "Kofi Kinaata" "Akwaboah" "Joe Mettle" "Diana Hamilton"
    "Celestine Donkor" "Ohemaa Mercy" "Empress Gifty" "MOG Music" "Piesie Esther"
)

GHANA_GOSPEL=(
    "Joe Mettle" "Diana Hamilton" "Empress Gifty" "Ohemaa Mercy" "Celestine Donkor"
    "MOG Music" "Piesie Esther" "Nacee" "Joyce Blessing" "Nicholas Omane Acheampong"
    "Sonnie Badu" "Cwesi Oteng" "I.K Aning" "Amy Newman" "Philipa Baafi"
    "Bernice Offei" "Yaw Sarpong" "Esther Smith" "Kwaku Gyasi" "Hannah Marfo"
)

# ============ MALI ============
MALI_SECULAR=(
    "Salif Keita" "Ali Farka Toure" "Toumani Diabate" "Oumou Sangare" "Rokia Traore"
    "Amadou & Mariam" "Bassekou Kouyate" "Vieux Farka Toure" "Tinariwen" "Bombino"
    "Sidiki Diabate" "Fatoumata Diawara" "Ballake Sissoko" "Kasse Mady Diabate" "Kandia Kouyate"
    "Baba Sissoko" "Habib Koite" "Issa Bagayogo" "Mamadou Diabate" "Afel Bocoum"
    "Cheick Hamala Diabate" "Djeneba Seck" "Babani Kone" "Mory Kante" "Sekouba Bambino"
)

MALI_GOSPEL=(
    "Salif Keita" "Rokia Traore" "Oumou Sangare" "Kasse Mady Diabate" "Kandia Kouyate"
    "Djeneba Seck" "Babani Kone" "Amy Koita" "Tata Bambo Kouyate" "Mah Damba"
    "Nahawa Doumbia" "Sali Sidibe" "Awa Sangho" "Inna Modja" "Mamani Keita"
)

# ============ SENEGAL ============
SENEGAL_SECULAR=(
    "Youssou N'Dour" "Baaba Maal" "Ismael Lo" "Akon" "Cheikh Lo"
    "Orchestra Baobab" "Thione Seck" "Coumba Gawlo" "Viviane Ndour" "Pape Diouf"
    "Wally Seck" "Titi" "Sidy Samb" "Pape Thiopet" "Dip Doundou Guiss"
    "Ngaaka Blinde" "Canabasse" "Simon" "Carlou D" "Awadi"
    "Positive Black Soul" "Daara J" "Pee Froiss" "Gelongal" "BM Jaay"
)

SENEGAL_GOSPEL=(
    "Youssou N'Dour" "Baaba Maal" "Coumba Gawlo" "Viviane Ndour" "Thione Seck"
    "Pape Diouf" "Wally Seck" "Sidy Samb" "Carlou D" "Sister Fa"
    "Julia Sarr" "Aida Samb" "Fafadi" "Mame Diarra" "Aby Ndour"
)

# ============ IVORY COAST ============
IVORY_COAST_SECULAR=(
    "Magic System" "Alpha Blondy" "Tiken Jah Fakoly" "Serge Beynaud" "DJ Arafat"
    "Debordo Leekunfa" "Meiway" "Fally Ipupa" "Kerozen" "Suspect 95"
    "Mix Premier" "Elown" "Josey" "Didi B" "Ariel Sheney"
    "Bebi Philip" "Revolution" "Yabongo Lova" "Vitaa" "Soumbil"
    "Molare" "Yode & Siro" "Les Garagistes" "Anti Palu" "Mareshal"
)

IVORY_COAST_GOSPEL=(
    "Schékina" "Constance Aman" "O'nel Mala" "Brigitte Bekan" "Marie Pascale"
    "Ruth Ahiable" "Debora B." "Freddy Sery" "Pasteur Mohammed Sanogo" "Pasteur Guy Vincent"
    "Soeur Mireille" "Pasteur Eric" "Sister Faveur" "Grace Decca" "Alice Detollenaere"
)

# ============ CAMEROON ============
CAMEROON_SECULAR=(
    "Manu Dibango" "Richard Bona" "Petit Pays" "Wes Madiko" "Sam Fan Thomas"
    "Ben Decca" "Grace Decca" "Kotto Bass" "Tom Yom's" "Longue Longue"
    "Lady Ponce" "Coco Argentee" "K-Tino" "Bebi Philip" "Francoise Nkotti"
    "Henry Njoh" "Ndedi Eyango" "Jean Pierre Essome" "Bobby Shmurda" "Mr Leo"
    "Magasco" "Locko" "Daphne" "Ko-C" "Blanche Bailly"
    "Tzy Panchak" "Mani Bella" "Rexxie" "Salatiel" "Willy Moncler"
)

CAMEROON_GOSPEL=(
    "Esther Tom" "Mere Marie" "Pasteur Moise" "Frere Laurent" "Soeur Rachel"
    "Chorale Sainte Anne" "Pasteur Emmanuel" "Mama Charlotte" "Frere Jean" "Soeur Marie"
    "Pasteur Daniel" "Chorale Saint Michel" "Mere Jeanne" "Pasteur David" "Soeur Elisabeth"
)

download_country() {
    local country_dir="$1"
    local label="$2"
    shift 2
    local artists=("$@")
    local total=${#artists[@]}
    local count=0
    local success=0
    
    mkdir -p "$RAW_DIR/$country_dir"
    
    for artist in "${artists[@]}"; do
        local safe_name="${artist// /_}"
        local file="$RAW_DIR/$country_dir/${label}_${safe_name}.json"
        count=$((count + 1))
        
        if [ -f "$file" ]; then
            local size=$(wc -c < "$file")
            if [ "$size" -gt 1000 ]; then
                success=$((success + 1))
                echo "   [$count/$total] $artist ✅ (cached)"
                continue
            fi
        fi
        
        local downloaded=false
        for attempt in 1 2 3; do
            curl -s --max-time 15 "$SIPUTZX_API?query=${artist// /%20}" > "$file"
            local new_size=$(wc -c < "$file")
            if [ "$new_size" -gt 1000 ]; then
                success=$((success + 1))
                echo "   [$count/$total] $artist ✅ ${new_size}B"
                downloaded=true
                break
            fi
            [ $attempt -lt 3 ] && sleep 3
        done
        
        if [ "$downloaded" = false ]; then
            echo "   [$count/$total] $artist ❌"
        fi
        sleep 1.2
    done
    echo "   📊 $success/$total successful"
    echo ""
}

echo "🇬🇭 GHANA (45 secular)"
download_country "ghana" "secular" "${GHANA_SECULAR[@]}"
echo "🇬🇭 GHANA (20 gospel)"
download_country "ghana" "gospel" "${GHANA_GOSPEL[@]}"

echo "🇲🇱 MALI (25 secular)"
download_country "mali" "secular" "${MALI_SECULAR[@]}"
echo "🇲🇱 MALI (15 gospel)"
download_country "mali" "gospel" "${MALI_GOSPEL[@]}"

echo "🇸🇳 SENEGAL (25 secular)"
download_country "senegal" "secular" "${SENEGAL_SECULAR[@]}"
echo "🇸🇳 SENEGAL (15 gospel)"
download_country "senegal" "gospel" "${SENEGAL_GOSPEL[@]}"

echo "🇨🇮 IVORY COAST (25 secular)"
download_country "ivory_coast" "secular" "${IVORY_COAST_SECULAR[@]}"
echo "🇨🇮 IVORY COAST (15 gospel)"
download_country "ivory_coast" "gospel" "${IVORY_COAST_GOSPEL[@]}"

echo "🇨🇲 CAMEROON (30 secular)"
download_country "cameroon" "secular" "${CAMEROON_SECULAR[@]}"
echo "🇨🇲 CAMEROON (15 gospel)"
download_country "cameroon" "gospel" "${CAMEROON_GOSPEL[@]}"

echo "========================="
echo "✅ WEST AFRICA DONE!"
echo ""
echo "Run: python3 process_all_countries.py"
