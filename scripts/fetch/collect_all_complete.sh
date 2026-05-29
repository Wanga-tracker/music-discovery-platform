#!/bin/bash

SIPUTZX_API="https://api.siputzx.my.id/api/s/youtube"
RAW_DIR="data/raw"

echo "🌍 COMPLETE COLLECTION - 50+ ARTISTS PER COUNTRY"
echo "================================================="
echo ""

# ============ NIGERIA ============
NIGERIA_SECULAR=(
    "Burna Boy" "Wizkid" "Davido" "Tiwa Savage" "Yemi Alade"
    "Olamide" "Flavor" "Tekno" "Mr Eazi" "Fireboy DML"
    "Joeboy" "Omah Lay" "Rema" "Asake" "Ayra Starr"
    "Kizz Daniel" "Adekunle Gold" "Simi" "Tems" "Ruger"
    "Zlatan" "Seyi Vibez" "Young Jonn" "Spyro" "Oxlade"
    "Ckay" "Victony" "Buju" "Phyno" "Kcee"
    "Patoranking" "Timaya" "2Baba" "Dbanj" "Ice Prince"
    "MI Abaga" "Falz" "Vector" "Runtown" "Maleek Berry"
    "Mayorkun" "Rema" "Reekado Banks" "Korede Bello" "Dija"
    "Johnny Drille" "Chike" "Omawumi" "Waje" "Niniola"
)

NIGERIA_GOSPEL=(
    "Sinach" "Frank Edwards" "Nathaniel Bassey" "Mercy Chinwo" "Dunsin Oyekan"
    "Tim Godfrey" "Joe Praize" "Eben" "Tope Alabi" "Ada Ehi"
    "Steve Crown" "Judikay" "GUC" "Moses Bliss" "Lara George"
    "Tasha Cobbs" "Donnie McClurkin" "Chandler Moore" "Travis Greene" "William McDowell"
    "Bidemi Olaoba" "Sunmisola Agbebi" "Yinka Okeleye" "Mr M & Revelation" "David G"
    "Jimmy D Psalmist" "Samsong" "Monique" "Prospa Ochimana" "Chris Morgan"
    "Gabriel Eziashi" "Kunle Ojo" "Toluwani" "Pastor Saki" "Tosin Bee"
)

# ============ TANZANIA ============
TANZANIA_SECULAR=(
    "Diamond Platnumz" "Harmonize" "Rayvanny" "Alikiba" "Nandy"
    "Mbosso" "Zuchu" "Marioo" "Juma Jux" "Vanessa Mdee"
    "Lady Jaydee" "Ben Pol" "Bill Nass" "Lava Lava" "Maua Sama"
    "Rosa Ree" "Barnaba" "TID" "Amani" "Linah"
    "Shilole" "Dayoo" "Mimi Mars" "Joh Makini" "Dully Sykes"
    "Professor Jay" "Dogo Janja" "Nikki Wa Pili" "Country Boy" "Mzee Yusuf"
    "Ibraah" "Kusah" "Kinata" "Maby" "Killy"
    "Whozu" "Rich Mavoko" "Queen Darleen" "Baddie B" "Tommy Flavour"
    "Abby Chams" "Jux" "Nuh Mziwanda" "Bushoke" "Mwasiti"
)

TANZANIA_GOSPEL=(
    "Christina Shusho" "Rose Muhando" "Upendo Nkone" "Florence Andenyi" "Christopher Mwahangila"
    "Martha Mwaipaja" "Paul Clement" "Sarah K" "Bahati" "Willy Paul"
    "Guardian Angel" "Size 8" "Mercy Masika" "Eunice Njeri" "Daddy Owen"
    "Eko Dydda" "Ruth Matete" "Sammy Irungu" "Pitson" "Gloria Muliro"
    "Janet Otieno" "Alice Kamande" "Kambua" "Mbuvi" "Evelyn Wanjiru"
    "Goodluck Gozbert" "Timeless Noel" "Moji Short Baba" "Dafari" "Nimo Gachuiri"
    "M.O.G" "Kanjii Mbugua" "Zoravo" "Makena" "Lydia Ndwiga"
)

# ============ SOUTH AFRICA ============
SOUTH_AFRICA_SECULAR=(
    "Master KG" "Nasty C" "Cassper Nyovest" "Kabza De Small" "DJ Maphorisa"
    "Ami Faku" "Nomcebo" "Makhadzi" "Prince Kaybee" "Mlindo The Vocalist"
    "Sjava" "K.O" "Emtee" "Focalistic" "Vigro Deep"
    "Kelvin Momo" "De Mthuda" "Sir Trill" "Daliwonga" "Musa Keys"
    "Pabi Cooper" "Boohle" "Azana" "Simmy" "Sha Sha"
    "Sun-EL Musician" "Black Coffee" "AKA" "Riky Rick" "Shasha"
    "Major League DJz" "Msaki" "Lady Du" "Busta 929" "Mr JazziQ"
    "Soa Mattrix" "Dinky Kunene" "Ntokzin" "Josiah De Disciple" "Mdu Aka Trp"
    "Sino Msolo" "Madumane" "Zakes Bantwini" "Kamo Mphela" "Tyla"
)

SOUTH_AFRICA_GOSPEL=(
    "Benjamin Dube" "Rebecca Malope" "Winnie Mashaba" "Solly Moholo" "Lusanda Spiritual Group"
    "Hlengiwe Mhlaba" "Ntokozo Mbambo" "Sipho Ngwenya" "Dumi Mkokstad" "Joyous Celebration"
    "Spirit Of Praise" "Ayanda Ntanzi" "Ncwane" "Thina Zungu" "Jumbo"
    "Malusi Mbokazi" "Sfiso Ncwane" "Lundi Tyamara" "Deborah Fraser" "Vuyo Mokoena"
    "Takie Ndou" "Dr Tumi" "Lebohang Kgapola" "Khaya Mthethwa" "Uche"
    "Sbu Noie" "Nqubeko Mbatha" "Soweto Gospel Choir" "Donny" "Xolani Jwaga"
)

# ============ INDIA ============
INDIA_SECULAR=(
    "Arijit Singh" "Shreya Ghoshal" "A.R. Rahman" "Badshah" "Neha Kakkar"
    "Jubin Nautiyal" "Guru Randhawa" "Diljit Dosanjh" "AP Dhillon" "Karan Aujla"
    "Sidhu Moose Wala" "Divine" "Raftaar" "Yo Yo Honey Singh" "Mika Singh"
    "Sonu Nigam" "Sunidhi Chauhan" "Atif Aslam" "Rahat Fateh Ali Khan" "Pritam"
    "Anirudh Ravichander" "Shankar Mahadevan" "Alka Yagnik" "Kailash Kher" "Papon"
    "Mohit Chauhan" "Vishal Dadlani" "Benny Dayal" "Shalmali Kholgade" "Neeti Mohan"
    "Darshan Raval" "Tony Kakkar" "Tulsi Kumar" "Dhvani Bhanushali" "Armaan Malik"
    "Aastha Gill" "Asees Kaur" "Akasa" "B Praak" "Jaani"
    "Nusrat Fateh Ali Khan" "Sukhwinder Singh" "Shaan" "KK" "Lucky Ali"
)

INDIA_GOSPEL=(
    "Amit Kamble" "Benny Prasad" "Asha Scaria" "Reuben John" "Vijay Benedict"
    "John Jebaraj" "Benny Joshua" "Jikki Nair" "Samir Samuel" "Ashish Masih"
    "Reji Narayanan" "Praise George" "Rahul Rajkhowa" "Christy John" "Anand Chavan"
    "Nehemiah Paul" "Rubina Singh" "Hosanna Ministries" "Shreya Peter" "Naveen Kumar"
    "A.R. Rahman" "K.J. Yesudas" "Sadhana Sargam" "Suresh Wadkar" "Anuradha Paudwal"
)

# ============ BRAZIL ============
BRAZIL_SECULAR=(
    "Anitta" "Ludmilla" "Pabllo Vittar" "Gloria Groove" "Luisa Sonza"
    "Kevin O Chris" "MC Kevinho" "MC Livinho" "MC Don Juan" "MC Fioti"
    "Gusttavo Lima" "Jorge e Mateus" "Marilia Mendonca" "Ze Neto e Cristiano" "Henrique e Juliano"
    "Wesley Safadao" "Gabriel Diniz" "Caetano Veloso" "Gilberto Gil" "Ivete Sangalo"
    "Claudia Leitte" "Michel Telo" "Luan Santana" "Simone e Simaria" "Maiara e Maraisa"
    "Xand Aviao" "Solange Almeida" "Mano Walter" "Jonas Esticado" "Tayrone"
    "Alok" "Vintage Culture" "DJ Guuga" "Pedro Sampaio" "Dennis DJ"
    "Matheus e Kauan" "Ferrugem" "Dilsinho" "Thiaguinho" "Péricles"
    "Zé Felipe" "Vitor Kley" "Projota" "Haikaiss" "Filipe Ret"
)

BRAZIL_GOSPEL=(
    "Aline Barros" "Fernandinho" "Diante do Trono" "Gabriela Rocha" "Isaias Saad"
    "Andre Valadao" "Giselli Cristina" "Bruna Karla" "Cassiane" "Damares"
    "Eyshila" "Anderson Freire" "Marquinhos Gomes" "Regis Danese" "David Quinlan"
    "Fernanda Brum" "PG" "Jozyanne" "Sergio Lopes" "Ana Paula Valadao"
    "Eli Soares" "Priscila Alcantara" "Thalles Roberto" "Davi Sacer" "Som Do Reino"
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
        
        # Skip if valid cache
        if [ -f "$file" ]; then
            local size=$(wc -c < "$file")
            if [ "$size" -gt 1000 ]; then
                success=$((success + 1))
                echo "   [$count/$total] $artist ✅ (${size}B cached)"
                continue
            fi
        fi
        
        # Download with 3 retries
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

# Process all countries
echo "🇳🇬 NIGERIA (50 secular)"
download_country "nigeria" "secular" "${NIGERIA_SECULAR[@]}"
echo "🇳🇬 NIGERIA (35 gospel)"
download_country "nigeria" "gospel" "${NIGERIA_GOSPEL[@]}"

echo "🇹🇿 TANZANIA (50 secular)"
download_country "tanzania" "secular" "${TANZANIA_SECULAR[@]}"
echo "🇹🇿 TANZANIA (35 gospel)"
download_country "tanzania" "gospel" "${TANZANIA_GOSPEL[@]}"

echo "🇿🇦 SOUTH AFRICA (50 secular)"
download_country "south_africa" "secular" "${SOUTH_AFRICA_SECULAR[@]}"
echo "🇿🇦 SOUTH AFRICA (30 gospel)"
download_country "south_africa" "gospel" "${SOUTH_AFRICA_GOSPEL[@]}"

echo "🇮🇳 INDIA (50 secular)"
download_country "india" "secular" "${INDIA_SECULAR[@]}"
echo "🇮🇳 INDIA (25 gospel)"
download_country "india" "gospel" "${INDIA_GOSPEL[@]}"

echo "🇧🇷 BRAZIL (50 secular)"
download_country "brazil" "secular" "${BRAZIL_SECULAR[@]}"
echo "🇧🇷 BRAZIL (25 gospel)"
download_country "brazil" "gospel" "${BRAZIL_GOSPEL[@]}"

echo "========================="
echo "✅ ALL COUNTRIES DONE!"
echo ""
echo "Run: python3 process_all_countries.py"
