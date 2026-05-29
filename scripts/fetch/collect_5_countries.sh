#!/bin/bash

SIPUTZX_API="https://api.siputzx.my.id/api/s/youtube"
RAW_DIR="data/raw"
mkdir -p "$RAW_DIR/nigeria" "$RAW_DIR/tanzania" "$RAW_DIR/south_africa" "$RAW_DIR/india" "$RAW_DIR/brazil"

echo "🌍 COLLECTING 5 COUNTRIES"
echo "========================="

# Nigeria Artists
NIGERIA_SECULAR=(
    "Burna Boy" "Wizkid" "Davido" "Tiwa Savage" "Yemi Alade"
    "Olamide" "Flavor" "Tekno" "Mr Eazi" "Fireboy DML"
    "Joeboy" "Omah Lay" "Rema" "Asake" "Ayra Starr"
    "Kizz Daniel" "Adekunle Gold" "Simi" "Tems" "Ruger"
    "Zlatan" "Seyi Vibez" "Young Jonn" "Spyro" "Oxlade"
    "Ckay" "Victony" "Buju" "Phyno" "Kcee"
)
NIGERIA_GOSPEL=(
    "Sinach" "Frank Edwards" "Nathaniel Bassey" "Mercy Chinwo" "Dunsin Oyekan"
    "Tim Godfrey" "Joe Praize" "Eben" "Tope Alabi" "Ada Ehi"
    "Steve Crown" "Judikay" "GUC" "Moses Bliss" "Lara George"
    "Tasha Cobbs" "Donnie McClurkin" "Chandler Moore" "Travis Greene" "William McDowell"
)

# Tanzania Artists
TANZANIA_SECULAR=(
    "Diamond Platnumz" "Harmonize" "Rayvanny" "Alikiba" "Nandy"
    "Mbosso" "Zuchu" "Marioo" "Juma Jux" "Vanessa Mdee"
    "Lady Jaydee" "Ben Pol" "Bill Nass" "Lava Lava" "Maua Sama"
    "Rosa Ree" "Barnaba" "TID" "Amani" "Linah"
    "Shilole" "Dayoo" "Mimi Mars" "Joh Makini" "Dully Sykes"
    "Professor Jay" "Dogo Janja" "Nikki Wa Pili" "Country Boy" "Mzee Yusuf"
)
TANZANIA_GOSPEL=(
    "Christina Shusho" "Rose Muhando" "Upendo Nkone" "Florence Andenyi" "Christopher Mwahangila"
    "Martha Mwaipaja" "Paul Clement" "Sarah K" "Bahati" "Willy Paul"
    "Guardian Angel" "Size 8" "Mercy Masika" "Eunice Njeri" "Daddy Owen"
    "Eko Dydda" "Ruth Matete" "Sammy Irungu" "Pitson" "Gloria Muliro"
)

# South Africa Artists
SOUTH_AFRICA_SECULAR=(
    "Master KG" "Nasty C" "Cassper Nyovest" "Kabza De Small" "DJ Maphorisa"
    "Ami Faku" "Nomcebo" "Makhadzi" "Prince Kaybee" "Mlindo The Vocalist"
    "Sjava" "K.O" "Emtee" "Focalistic" "Vigro Deep"
    "Kelvin Momo" "De Mthuda" "Sir Trill" "Daliwonga" "Musa Keys"
    "Pabi Cooper" "Boohle" "Azana" "Simmy" "Sha Sha"
    "Sun-EL Musician" "Black Coffee" "AKA" "Riky Rick" "Shasha"
)
SOUTH_AFRICA_GOSPEL=(
    "Benjamin Dube" "Rebecca Malope" "Winnie Mashaba" "Solly Moholo" "Lusanda Spiritual Group"
    "Hlengiwe Mhlaba" "Ntokozo Mbambo" "Sipho Ngwenya" "Dumi Mkokstad" "Joyous Celebration"
    "Spirit Of Praise" "Ayanda Ntanzi" "Ncwane" "Thina Zungu" "Jumbo"
    "Malusi Mbokazi" "Sfiso Ncwane" "Lundi Tyamara" "Deborah Fraser" "Vuyo Mokoena"
)

# India Artists
INDIA_SECULAR=(
    "Arijit Singh" "Shreya Ghoshal" "A.R. Rahman" "Badshah" "Neha Kakkar"
    "Jubin Nautiyal" "Guru Randhawa" "Diljit Dosanjh" "AP Dhillon" "Karan Aujla"
    "Sidhu Moose Wala" "Divine" "Raftaar" "Yo Yo Honey Singh" "Mika Singh"
    "Sonu Nigam" "Sunidhi Chauhan" "Atif Aslam" "Rahat Fateh Ali Khan" "Pritam"
    "Anirudh Ravichander" "Shankar Mahadevan" "Alka Yagnik" "Kailash Kher" "Papon"
    "Mohit Chauhan" "Vishal Dadlani" "Benny Dayal" "Shalmali Kholgade" "Neeti Mohan"
)
INDIA_GOSPEL=(
    "Amit Kamble" "Benny Prasad" "Asha Scaria" "Reuben John" "Vijay Benedict"
    "John Jebaraj" "Benny Joshua" "Jikki Nair" "Samir Samuel" "Ashish Masih"
    "Reji Narayanan" "Praise George" "Rahul Rajkhowa" "Christy John" "Anand Chavan"
    "Nehemiah Paul" "Rubina Singh" "Hosanna Ministries" "Shreya Peter" "Naveen Kumar"
)

# Brazil Artists
BRAZIL_SECULAR=(
    "Anitta" "Ludmilla" "Pabllo Vittar" "Gloria Groove" "Luisa Sonza"
    "Kevin O Chris" "MC Kevinho" "MC Livinho" "MC Don Juan" "MC Fioti"
    "Gusttavo Lima" "Jorge e Mateus" "Marilia Mendonca" "Ze Neto e Cristiano" "Henrique e Juliano"
    "Wesley Safadao" "Gabriel Diniz" "Caetano Veloso" "Gilberto Gil" "Ivete Sangalo"
    "Claudia Leitte" "Michel Telo" "Luan Santana" "Simone e Simaria" "Maiara e Maraisa"
    "Xand Aviao" "Solange Almeida" "Mano Walter" "Tayrone" "Jonas Esticado"
)
BRAZIL_GOSPEL=(
    "Aline Barros" "Fernandinho" "Diante do Trono" "Gabriela Rocha" "Isaias Saad"
    "Andre Valadao" "Giselli Cristina" "Bruna Karla" "Cassiane" "Damares"
    "Eyshila" "Anderson Freire" "Marquinhos Gomes" "Regis Danese" "David Quinlan"
    "Fernanda Brum" "PG" "Jozyanne" "Sergio Lopes" "Ana Paula Valadao"
)

fetch_country() {
    local country_dir="$1"
    local category="$2"
    shift 2
    local artists=("$@")
    local total=${#artists[@]}
    local count=0
    
    for artist in "${artists[@]}"; do
        local safe_name="${artist// /_}"
        curl -s --max-time 10 "$SIPUTZX_API?query=${artist// /%20}" > "$RAW_DIR/$country_dir/${category}_${safe_name}.json" &
        count=$((count + 1))
        if [ $((count % 5)) -eq 0 ]; then
            echo "     $count/$total"
        fi
        sleep 0.15
    done
    wait
    echo "     ✅ $count/$total done"
}

echo ""
echo "🇳🇬 Nigeria (30 secular + 20 gospel)"
echo "   Secular:"
fetch_country "nigeria" "secular" "${NIGERIA_SECULAR[@]}"
echo "   Gospel:"
fetch_country "nigeria" "gospel" "${NIGERIA_GOSPEL[@]}"

echo ""
echo "🇹🇿 Tanzania (30 secular + 20 gospel)"
echo "   Secular:"
fetch_country "tanzania" "secular" "${TANZANIA_SECULAR[@]}"
echo "   Gospel:"
fetch_country "tanzania" "gospel" "${TANZANIA_GOSPEL[@]}"

echo ""
echo "🇿🇦 South Africa (30 secular + 20 gospel)"
echo "   Secular:"
fetch_country "south_africa" "secular" "${SOUTH_AFRICA_SECULAR[@]}"
echo "   Gospel:"
fetch_country "south_africa" "gospel" "${SOUTH_AFRICA_GOSPEL[@]}"

echo ""
echo "🇮🇳 India (30 secular + 20 gospel)"
echo "   Secular:"
fetch_country "india" "secular" "${INDIA_SECULAR[@]}"
echo "   Gospel:"
fetch_country "india" "gospel" "${INDIA_GOSPEL[@]}"

echo ""
echo "🇧🇷 Brazil (30 secular + 20 gospel)"
echo "   Secular:"
fetch_country "brazil" "secular" "${BRAZIL_SECULAR[@]}"
echo "   Gospel:"
fetch_country "brazil" "gospel" "${BRAZIL_GOSPEL[@]}"

echo ""
echo "========================="
echo "✅ All 5 countries downloaded!"
echo "Files in data/raw/:"
for dir in nigeria tanzania south_africa india brazil; do
    count=$(ls "data/raw/$dir" 2>/dev/null | wc -l)
    echo "   $dir: $count files"
done
echo ""
echo "Now run: python3 scripts/fetch/process_all.py"
