#!/bin/bash

SIPUTZX_API="https://api.siputzx.my.id/api/s/youtube"
RAW_DIR="data/raw"

echo "🌍 EAST AFRICA - 5 MORE COUNTRIES"
echo "===================================="
echo ""

# ============ UGANDA ============
UGANDA_SECULAR=(
    "Eddy Kenzo" "Sheebah" "Bebe Cool" "Rema Namakula" "Jose Chameleone"
    "David Lutalo" "Winnie Nwagi" "Vinka" "Spice Diana" "John Blaq"
    "Fik Fameica" "Pallaso" "Lydia Jazmine" "Ykee Benda" "King Saha"
    "Carol Nantongo" "Azawi" "Gravity Omutujju" "Mudra" "Daddy Andre"
    "Chris Evans" "Geosteady" "Nina Roz" "Karole Kasita" "Ziza Bafana"
    "Cindy Sanyu" "Liam Voice" "Acidic Vokoz" "Rema" "Lil Pazo"
    "Chosen Becky" "Fresh Kid" "MC Africa" "Big Eye" "Nutty Neithan"
    "Doctor Sasha" "Feffe Bussi" "Kapa Cat" "Sasha Brighton" "T-Paul"
    "Alien Skin" "Rickman Manrick" "Zex Bilangilangi" "Rodney Yandex" "Kataleya & Kandle"
)

UGANDA_GOSPEL=(
    "Coopy Bly" "Levixone" "Pastor Wilson Bugembe" "Betty Nakibuuka" "Florence Mureebe"
    "Princess Sheillah" "Moses Mukisa" "Gabriel K" "Brian Lubega" "Kambua"
    "Sarah K" "Janet Otieno" "Rose Muhando" "Christina Shusho" "Bahati"
    "Mercy Masika" "Eunice Njeri" "Daddy Owen" "Guardian Angel" "Willy Paul"
    "Size 8" "Gloria Muliro" "Pitson" "Alice Kamande" "Evelyn Wanjiru"
)

# ============ RWANDA ============
RWANDA_SECULAR=(
    "The Ben" "Meddy" "Bruce Melodie" "Juno Kizigenza" "Ish Kevin"
    "Nel Ngabo" "Yverry" "Social Mula" "Yampano" "Dany Nanone"
    "Yvan Buravan" "Christopher Muneza" "Kitoko" "Ama G The Black" "Paccy"
    "Urban Boyz" "Knowless Butera" "Serge Iyamuremye" "Ally Soudy" "Diplomate"
    "Tom Close" "Dream Boys" "Riderman" "Bull Dogg" "Kivumbi King"
    "Aline Gahongayire" "Cecile Kayirebwa" "Niyo Bosco" "Dany Nanone" "Calvin Mbanda"
    "Mistaek" "Lil G" "Jay Polly" "Fireman" "Queen Cha"
    "Kamichi" "Miss Shanel" "Man Martin" "Teta Diana" "Butera Knowless"
)

RWANDA_GOSPEL=(
    "Alain Uyisenga" "Patient Bizimana" "Bosco Nshuti" "Elie Bahati" "Serge Iradukunda"
    "Claudine Ishimwe" "Amalon" "Theogene Niyibizi" "Felix Dusabe" "Grace Bandora"
    "Jean Paul Samputu" "Josephine Uwimana" "Sam Ip" "Moise Iradukunda" "Elsa Kanyindo"
    "David Niyonzima" "Gaby Kamanzi" "Israel Mbonyi" "Aime Uwimana" "Yvan Kwizera"
    "Clarisse Karasira" "Alphonse Niyodusenga" "Simon Kabera" "Innocent Niyonzima" "Alice Mujawayezu"
)

# ============ BURUNDI ============
BURUNDI_SECULAR=(
    "Khadja Nin" "Sat-B" "Big Fizzo" "D-One" "Lion Story"
    "Gakisa Dieudonne" "M-Pro" "Yoya" "Papy Kero" "El Pro"
    "All Stars" "Best Life Music" "Mani Martin" "Tresor" "Willy Baby"
    "Junior Mbere" "M-Pro" "Titi" "Dany Beats" "Big Daddi"
    "Merry" "D-One" "R Flow" "Gaby" "T-Max"
    "Kedjevara" "Aziz" "Akilimali" "Kirah" "Chanyachance"
    "Joyce Mbabazi" "Fabregas Le Metis Noir" "Innoss'B" "Dena Mwana" "Mike Kayihura"
)

BURUNDI_GOSPEL=(
    "Aime Uwimana" "Israel Mbonyi" "Clarisse Karasira" "Simon Kabera" "Alain Uyisenga"
    "Serge Iradukunda" "Patient Bizimana" "Bosco Nshuti" "Gaby Kamanzi" "Sam Ip"
    "Moise Iradukunda" "Elsa Kanyindo" "David Niyonzima" "Theogene Niyibizi" "Felix Dusabe"
    "Grace Bandora" "Claudine Ishimwe" "Jean Paul Samputu" "Josephine Uwimana" "Yvan Kwizera"
    "Alice Mujawayezu" "Alphonse Niyodusenga" "Innocent Niyonzima" "Elie Bahati" "Amalon"
)

# ============ ETHIOPIA ============
ETHIOPIA_SECULAR=(
    "Teddy Afro" "Gigi" "Mahmoud Ahmed" "Aster Aweke" "Mulatu Astatke"
    "Tilahun Gessesse" "Neway Debebe" "Alemayehu Eshete" "Kuku Sebsibe" "Dawit Tsige"
    "Mikaya Behailu" "Zeritu Kebede" "Yared Negu" "Ephrem Tamiru" "Wendimu Jira"
    "Tigist Shibabaw" "Esubalew Yitayew" "Henok Mehari" "Dawit Nega" "Helen Berhe"
    "Rophnan" "Jano Band" "Lij Michael" "Betty G" "Samson Gebremariam"
    "Hachalu Hundessa" "Tarik Abebe" "Girma Wolde" "Binyam Alemayehu" "Gizachew Teshome"
    "Meseret Wondwossen" "Ablaye Cissoko" "Ephrem Amare" "Mekdes Debebe" "Dereje Degefaw"
)

ETHIOPIA_GOSPEL=(
    "Meserete Kristos Choir" "Dagmawi Tilahun" "Betelhem Tezera" "Yosef Kassa" "Tiblets Tsegaye"
    "Maranatha Singers" "Sofia Shibabaw" "Henok Addis" "Yidnekachew Teka" "Saron Tesfaye"
    "Eyerusalem Getahun" "Micheale Mamo" "Tiruwork Tilahun" "Fikremariam Getu" "Yohannes Belay"
    "Dawit Yifter" "Meron Alemayehu" "Wongel Tesfaye" "Ermias Kifle" "Medhanit Gidey"
    "Tesfaye Challa" "Zema for Christ" "Nigussie Mulugeta" "Aster Abebe" "Etsubdenek Tsegaye"
)

# ============ DR CONGO ============
DRC_SECULAR=(
    "Fally Ipupa" "Koffi Olomide" "Werrason" "Ferre Gola" "Innoss'B"
    "Dadju" "Maitre Gims" "Hiro" "Fabregas Le Metis Noir" "Robinio Mundibu"
    "Héritier Watanabe" "JB Mpiana" "Awilo Longomba" "Gaz Mawete" "MHD"
    "Dena Mwana" "But Na Fillet" "Bill Clinton" "Tresor" "Keen'V"
    "Franco Luambo" "Tabu Ley Rochereau" "Papa Wemba" "M'bilia Bel" "Tshala Muana"
    "Abeti Masikini" "Bozi Boziana" "Emeneya" "King Kester Emeneya" "Defao"
    "MJ30" "Gally Garvey" "Ya Levis" "Bazzarba" "Singuila"
)

DRC_GOSPEL=(
    "Moise Mbiye" "Mike Kalambay" "Charles Mombaya" "L'or Mbongo" "Marie Misamu"
    "Alain Moloto" "Frere Patrice" "Soeur Olivia" "Pasteur Gino" "Deborah Lukalu"
    "Dena Mwana" "Henri Papa" "Rosny Kayiba" "Rachel Anyeme" "Jonathan Munghongwa"
    "Kool Matope" "Jean Sylvain Akumba" "Noel Ngandu" "Moise Matuta" "Lord Lombo"
    "Sandra Mbuyi" "Fiston Mbuyi" "Aime Nkanu" "Rene Lokua" "Pasteur Emmanuel"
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
        sleep 1.5
    done
    echo "   📊 $success/$total successful"
    echo ""
}

# Process all 5
echo "🇺🇬 UGANDA (45 secular)"
download_country "uganda" "secular" "${UGANDA_SECULAR[@]}"
echo "🇺🇬 UGANDA (25 gospel)"
download_country "uganda" "gospel" "${UGANDA_GOSPEL[@]}"

echo "🇷🇼 RWANDA (40 secular)"
download_country "rwanda" "secular" "${RWANDA_SECULAR[@]}"
echo "🇷🇼 RWANDA (25 gospel)"
download_country "rwanda" "gospel" "${RWANDA_GOSPEL[@]}"

echo "🇧🇮 BURUNDI (35 secular)"
download_country "burundi" "secular" "${BURUNDI_SECULAR[@]}"
echo "🇧🇮 BURUNDI (25 gospel)"
download_country "burundi" "gospel" "${BURUNDI_GOSPEL[@]}"

echo "🇪🇹 ETHIOPIA (35 secular)"
download_country "ethiopia" "secular" "${ETHIOPIA_SECULAR[@]}"
echo "🇪🇹 ETHIOPIA (25 gospel)"
download_country "ethiopia" "gospel" "${ETHIOPIA_GOSPEL[@]}"

echo "🇨🇩 DR CONGO (35 secular)"
download_country "drc" "secular" "${DRC_SECULAR[@]}"
echo "🇨🇩 DR CONGO (25 gospel)"
download_country "drc" "gospel" "${DRC_GOSPEL[@]}"

echo "========================="
echo "✅ EAST AFRICA DONE!"
echo ""
echo "Run: python3 process_all_countries.py"
