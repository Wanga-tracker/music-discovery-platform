#!/bin/bash

SIPUTZX_API="https://api.siputzx.my.id/api/s/youtube"
RAW_DIR="data/raw"

echo "🌍 GLOBAL COLLECTION - 15 COUNTRIES"
echo "======================================"
echo "Starting overnight collection..."
echo ""

# ============ CHINA ============
CHINA_SECULAR=(
    "Jay Chou" "JJ Lin" "G.E.M." "Joker Xue" "Li Ronghao"
    "Eason Chan" "Wang Leehom" "Kris Wu" "Luhan" "Tao"
    "Lay Zhang" "Kun" "Jackson Wang" "VaVa" "Higher Brothers"
    "Bohan Phoenix" "Lexie Liu" "Tia Ray" "Diamond Zhang" "Jane Zhang"
    "Faye Wong" "Jacky Cheung" "Andy Lau" "Aaron Kwok" "Leon Lai"
    "Wakin Chau" "Emil Chau" "A-Mei" "Jolin Tsai" "S.H.E."
    "Mayday" "Sodagreen" "Tanya Chua" "Karen Mok" "Sandy Lam"
    "Na Ying" "Han Hong" "Liu Huan" "Sun Nan" "Yang Kun"
    "Hua Chenyu" "Mao Buyi" "Zhou Shen" "Tengger" "Pu Shu"
)

CHINA_GOSPEL=(
    "Xiaomin Church Choir" "Canaan Hymns" "Lü Xiaomin" "Heavenly Voice" "Grace Music China"
    "Stream of Praise" "Morning Star" "Zion Church" "Bethel China" "Spring of Life"
    "Harvest Church" "Joshua Band" "Mandarin Praise" "Hillsong Chinese" "New Wine China"
)

# ============ UNITED KINGDOM ============
UK_SECULAR=(
    "The Beatles" "Queen" "Elton John" "David Bowie" "Rolling Stones"
    "Led Zeppelin" "Pink Floyd" "Adele" "Ed Sheeran" "Harry Styles"
    "Dua Lipa" "Sam Smith" "Stormzy" "Dave" "Central Cee"
    "Fredo" "AJ Tracey" "J Hus" "Skepta" "Arctic Monkeys"
    "Oasis" "Coldplay" "Radiohead" "Muse" "Gorillaz"
    "Calvin Harris" "Disclosure" "Burial" "Goldie" "Roni Size"
    "Amy Winehouse" "Adele" "Sam Fender" "Lewis Capaldi" "Tom Grennan"
    "Rita Ora" "Charli XCX" "FKA Twigs" "Little Simz" "Michael Kiwanuka"
)

UK_GOSPEL=(
    "Stormzy" "Dave" "J Hus" "Guvna B" "Lurine Cato"
    "Muyiwa" "Guvna B" "Faith Child" "J Vessel" "Becca Folkes"
    "Volney Morgan" "New Ye" "Kingdom Choir" "Sarah Téibo" "CalledOut Music"
    "NaffymaR" "Deborah Ayorinde" "Andrew Bello" "Tneek" "S.O."
)

# ============ UNITED STATES ============
USA_SECULAR=(
    "Beyonce" "Taylor Swift" "Kendrick Lamar" "Drake" "Billie Eilish"
    "The Weeknd" "Ariana Grande" "Bruno Mars" "Post Malone" "Travis Scott"
    "Eminem" "Jay-Z" "Kanye West" "Rihanna" "Lady Gaga"
    "Justin Bieber" "Olivia Rodrigo" "Doja Cat" "SZA" "Frank Ocean"
    "Tyler the Creator" "J. Cole" "Lil Nas X" "Bad Bunny" "Drake"
    "Future" "Metro Boomin" "21 Savage" "Migos" "Lil Baby"
    "Gunna" "Young Thug" "Playboi Carti" "Lil Uzi Vert" "DaBaby"
    "Megan Thee Stallion" "Cardi B" "Nicki Minaj" "Chris Brown" "Usher"
)

USA_GOSPEL=(
    "Kirk Franklin" "Tasha Cobbs Leonard" "Marvin Sapp" "Tamela Mann" "Donnie McClurkin"
    "Yolanda Adams" "Fred Hammond" "CeCe Winans" "Shirley Caesar" "Mary Mary"
    "Kanye West" "Sunday Service Choir" "Maverick City Music" "Elevation Worship" "Hillsong United"
    "Bethel Music" "Tye Tribbett" "Israel Houghton" "William McDowell" "Smokie Norful"
    "Hezekiah Walker" "Kierra Sheard" "Jonathan McReynolds" "Todd Dulaney" "Travis Greene"
)

# ============ GERMANY ============
GERMANY_SECULAR=(
    "Rammstein" "Kraftwerk" "Scorpions" "Tokio Hotel" "Nena"
    "Falco" "Modern Talking" "Boney M" "Scooter" "ATB"
    "Paul van Dyk" "Robin Schulz" "Felix Jaehn" "Zedd" "Topic"
    "Capital Bra" "Bonez MC" "RAF Camora" "Apache 207" "Ufo361"
    "Sido" "Bushido" "Kollegah" "Fler" "Farid Bang"
    "Helene Fischer" "Sarah Connor" "Xavier Naidoo" "Mark Forster" "Max Giesinger"
    "Silbermond" "Die Toten Hosen" "Die Ärzte" "Wir sind Helden" "Juli"
    "Peter Schilling" "Alphaville" "Sandra" "Enigma" "Tangerine Dream"
)

GERMANY_GOSPEL=(
    "Albert Frey" "Juri Friesen" "DMMK" "Outbreakband" "Hillsong Germany"
    "Normal ist anders" "Jeden Tag" "Feiert Jesus" "Jugend mit Einer Mission" "Christona"
    "Samuel Harfst" "Andi Weiss" "Sefora Nelson" "Dania König" "Lothar Kosse"
)

# ============ JAPAN ============
JAPAN_SECULAR=(
    "Utada Hikaru" "Arashi" "AKB48" "BTS" "Twice"
    "Kenshi Yonezu" "Official HIGE DANdism" "YOASOBI" "Radwimps" "One Ok Rock"
    "Babymetal" "X Japan" "L'Arc-en-Ciel" "Glay" "Mr. Children"
    "Bump of Chicken" "Sekai no Owari" "King Gnu" "Perfume" "Kyary Pamyu Pamyu"
    "Aimyon" "Lisa" "Eve" "Ado" "Fujii Kaze"
    "Vaundy" "NiziU" "Snow Man" "SixTONES" "Nogizaka46"
    "Hinatazaka46" "Sakurazaka46" "Naniwa Danshi" "Sexy Zone" "King & Prince"
    "Misia" "Hoshino Gen" "Yazima Beauty Salon" "Kobukuro" "Ikimono-gakari"
)

JAPAN_GOSPEL=(
    "Migiwa" "Hillsong Japan" "Jesus Lifehouse" "J-Gospel" "Seeds of Love"
    "New Hope Japan" "Tokyo Antioch Church" "Rutsuko Fujii" "Shino" "Grace Tokyo"
    "Yuki Music" "Zion Japan" "Bethel Japan" "Canaan Worship" "Living Water Japan"
)

# ============ SOUTH KOREA ============
KOREA_SECULAR=(
    "BTS" "Blackpink" "Twice" "EXO" "Red Velvet"
    "NCT" "Stray Kids" "Ateez" "Seventeen" "Tomorrow X Together"
    "Enhypen" "Ive" "Aespa" "Le Sserafim" "NewJeans"
    "G-Idle" "Itzy" "Got7" "Monsta X" "Winner"
    "iKON" "Big Bang" "2NE1" "Girls Generation" "Shinee"
    "Super Junior" "TVXQ" "BoA" "Rain" "PSY"
    "IU" "Taeyeon" "Sunmi" "Chungha" "Hyuna"
    "CL" "Zico" "Jay Park" "Dean" "Crush"
)

KOREA_GOSPEL=(
    "J-US" "Heritage" "Wondering" "Jayeon" "Song Jung Mi"
    "Markers" "J Rabbit" "All Nations Church" "Yoido Full Gospel Church Choir" "Korean CCM"
    "Hillsong Korea" "Bethel Korea" "Sons of God" "Jesus Generation" "Worship Korea"
)

# ============ FRANCE ============
FRANCE_SECULAR=(
    "Daft Punk" "David Guetta" "Dj Snake" "Martin Solveig" "Justice"
    "Air" "Phoenix" "Christine and the Queens" "Stromae" "Aya Nakamura"
    "MHD" "Ninho" "PNL" "Booba" "Maitre Gims"
    "Dadju" "Soprano" "Nekfeu" "Orelsan" "Jul"
    "Edith Piaf" "Charles Aznavour" "Serge Gainsbourg" "Johnny Hallyday" "Francoise Hardy"
    "Vanessa Paradis" "Mylene Farmer" "Indila" "Zaz" "Louane"
    "Clara Luciani" "Angèle" "Vitaa" "Slimane" "Kendji Girac"
    "Sexion d'Assaut" "IAM" "NTM" "MC Solaar" "Passi"
)

FRANCE_GOSPEL=(
    "Hillsong Paris" "Gospel Pour 100 Voix" "Marcel Boungou" "Maggie Blanchard" "Isabelle Voitier"
    "Dan Luiten" "Sebastien Demrey" "LTC" "Pierre Nicolas de Katow" "Les Pretres"
    "Glorious" "JEM" "Joyce Jonathan" "Natasha St-Pier" "Helene Segara"
)

# ============ AUSTRALIA ============
AUSTRALIA_SECULAR=(
    "AC/DC" "INXS" "Kylie Minogue" "Sia" "Tame Impala"
    "5 Seconds of Summer" "Vance Joy" "Gotye" "Empire of the Sun" "Flume"
    "Pendulum" "The Wiggles" "Midnight Oil" "Crowded House" "Bee Gees"
    "Keith Urban" "Troye Sivan" "Dean Lewis" "Tones and I" "The Kid Laroi"
    "Iggy Azalea" "Savage Garden" "Silverchair" "Wolfmother" "Jet"
    "Parkway Drive" "The Amity Affliction" "Northlane" "Knife Party" "What So Not"
)

AUSTRALIA_GOSPEL=(
    "Hillsong United" "Hillsong Worship" "Planetshakers" "Youth Alive" "C3 Church"
    "CityAlight" "Darlene Zschech" "Brooke Fraser" "Joel Houston" "Marty Sampson"
    "Matt Crocker" "Taya Smith" "Jad Gillies" "David Ware" "Luke Munns"
)

# ============ SOUTH KOREA (K-Pop Focus) ============
# Already covered above

# ============ ARGENTINA ============
ARGENTINA_SECULAR=(
    "Soda Stereo" "Gustavo Cerati" "Charly Garcia" "Luis Alberto Spinetta" "Fito Paez"
    "Andres Calamaro" "Patricio Rey" "Bersuit Vergarabat" "Los Fabulosos Cadillacs" "Babasonicos"
    "Tini" "Lali" "Nicki Nicole" "Duki" "Trueno"
    "Wos" "Ca7riel" "Paco Amoroso" "Maria Becerra" "Tiago PZK"
    "Lit Killah" "Emilia" "Bizarrap" "Milo J" "YSY A"
    "Neo Pistea" "Khea" "Seven Kayne" "Ecko" "FMK"
    "Rusherking" "Luck Ra" "Tini Stoessel" "Bandalos Chinos" "Miranda!"
)

ARGENTINA_GOSPEL=(
    "Marcos Witt" "Daniel Calveti" "Julio Melgar" "Miel San Marcos" "Barak"
    "Christine D'Clario" "Danilo Montero" "Marco Barrientos" "Ingrid Rosario" "Funky"
    "Alex Zurdo" "Lilly Goodman" "Tercer Cielo" "Jesed" "Kike Pavon"
)

# ============ MEXICO ============
MEXICO_SECULAR=(
    "Luis Miguel" "Juan Gabriel" "Vicente Fernandez" "Alejandro Fernandez" "Pepe Aguilar"
    "Thalia" "Paulina Rubio" "Gloria Trevi" "Alejandra Guzman" "Julieta Venegas"
    "Natalia Lafourcade" "Carla Morrison" "Mon Laferte" "Ximena Sarinana" "Zoe"
    "Cafe Tacvba" "Molotov" "Maná" "Jaguares" "Caifanes"
    "Peso Pluma" "Natanael Cano" "Junior H" "Fuerza Regida" "Grupo Firme"
    "Bad Bunny" "Rauw Alejandro" "J Balvin" "Maluma" "Ozuna"
    "Becky G" "Sofia Reyes" "Danna Paola" "Mau y Ricky" "Reik"
)

MEXICO_GOSPEL=(
    "Marcos Witt" "Jesús Adrian Romero" "Lilly Goodman" "Tercer Cielo" "Enrique Bremer"
    "Yiyo Sarante" "Alex Campos" "Danilo Montero" "Marcos Barrientos" "Julio Melgar"
    "Miel San Marcos" "Coalo Zamorano" "Funky" "Alex Zurdo" "Rescate"
)

# ============ COLOMBIA ============
COLOMBIA_SECULAR=(
    "Shakira" "Juanes" "Carlos Vives" "J Balvin" "Maluma"
    "Karol G" "Sebastian Yatra" "Camilo" "Greeicy" "Manuel Turizo"
    "Feid" "Blessd" "Ryan Castro" "Ovy On The Drums" "Piso 21"
    "Morat" "Bomba Estereo" "Systema Solar" "ChocQuibTown" "Herencia de Timbiqui"
    "Aterciopelados" "Andrea Echeverri" "Fonseca" "Santiago Cruz" "Andres Cepeda"
)

COLOMBIA_GOSPEL=(
    "Alex Campos" "Marcos Witt" "Danilo Montero" "Julio Melgar" "Miel San Marcos"
    "Lilly Goodman" "Barak" "Christine D'Clario" "Ingrid Rosario" "Funky"
    "Alex Zurdo" "Tercer Cielo" "Jesed" "Marco Barrientos" "Kike Pavon"
)

# ============ EGYPT ============
EGYPT_SECULAR=(
    "Amr Diab" "Mohamed Mounir" "Tamer Hosny" "Sherine" "Mohamed Ramadan"
    "Wegz" "Marwan Pablo" "Abyusif" "Marwan Moussa" "Afroto"
    "Elissa" "Nancy Ajram" "Haifa Wehbe" "Ruby" "Angham"
    "Assala Nasri" "Hussain Al Jassmi" "Balqees" "Ahlam" "Majid Al Mohandis"
    "Umm Kulthum" "Abdel Halim Hafez" "Farid Al-Atrash" "Mohammed Abdel Wahab" "Sayyid Darwish"
)

EGYPT_GOSPEL=(
    "Fairuz" "Julia Boutros" "Majida El Roumi" "Sami Yusuf" "Maher Zain"
    "Mesut Kurtis" "Raef" "Harris J" "Native Deen" "Siedd"
    "Ahmed Bukhatir" "Ibrahim Aldardasawi" "Mohamed Tarek" "Mohamed Youssef" "Omar Esa"
)

# ============ SAUDI ARABIA ============
SAUDI_SECULAR=(
    "Mohammed Abdu" "Rabeh Saqer" "Rashed Al Majed" "Majid Al Mohandis" "Abdul Majeed Abdullah"
    "Khalid Abdul Rahman" "Ahlam" "Asala" "Nawal Al Kuwaitia" "Aseel Abu Bakr"
    "Dalal" "Waleed Al Shami" "Fahad Al Kubaisi" "Mutref Al Mutref" "Abadi Al Johar"
    "Talal Maddah" "Tariq Abdul Hakim" "Ghrid Al-Shammari" "Saud Abu Sultan" "Abdullah Al Rowaished"
    "Miami Band" "Rola Saad" "Aseel Hameem" "Balqees" "Diana Haddad"
)

SAUDI_GOSPEL=(
    "Maher Zain" "Sami Yusuf" "Mesut Kurtis" "Raef" "Harris J"
    "Native Deen" "Siedd" "Ahmed Bukhatir" "Ibrahim Aldardasawi" "Mohamed Tarek"
    "Mohamed Youssef" "Omar Esa" "Nader Khan" "Zain Bhikha" "Yusuf Islam"
)

# ============ TURKEY ============
TURKEY_SECULAR=(
    "Tarkan" "Sezen Aksu" "Sertab Erener" "Kenan Dogulu" "Hadise"
    "Murat Boz" "Aleyna Tilki" "Mustafa Sandal" "Mahmut Orhan" "Burak Yeter"
    "Ceza" "Sagopa Kajmer" "Ezhel" "Ben Fero" "Norm Ender"
    "Baris Manco" "Cem Karaca" "Erkin Koray" "Selda Bagcan" "MFO"
    "Duman" "Mor ve Otesi" "Manga" "Athena" "MFÖ"
    "Zeki Muren" "Müslüm Gürses" "Ibrahim Tatlises" "Orhan Gencebay" "Ferdi Tayfur"
)

TURKEY_GOSPEL=(
    "Coskun Elcil" "Gulsen" "Sami Yusuf" "Maher Zain" "Mesut Kurtis"
    "Ebru Gundes" "Muazzez Ersoy" "Yildiz Tilbe" "Sibel Can" "Muazzez Abaci"
)

# ============ ITALY ============
ITALY_SECULAR=(
    "Eros Ramazzotti" "Laura Pausini" "Andrea Bocelli" "Zucchero" "Vasco Rossi"
    "Ligabue" "Jovanotti" "Tiziano Ferro" "Giorgia" "Elisa"
    "Mahmood" "Maneskin" "Blanco" "Sfera Ebbasta" "Fedez"
    "Ghali" "Lazza" "Salmo" "Marracash" "Guè Pequeno"
    "Fabri Fibra" "Club Dogo" "Emis Killa" "Rkomi" "Ultimo"
    "Adriano Celentano" "Mina" "Lucio Battisti" "Pino Daniele" "Franco Battiato"
)

ITALY_GOSPEL=(
    "Coro Santa Cecilia" "Gen Rosso" "Gen Verde" "Mauro Maur" "Mina"
    "Andrea Bocelli" "Celine Dion" "Il Volo" "Andrea Bocelli" "Pavarotti"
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
        
        if [ -f "$file" ] && [ $(wc -c < "$file") -gt 1000 ]; then
            success=$((success + 1))
            echo "   [$count/$total] $artist ✅ (cached)"
            continue
        fi
        
        local downloaded=false
        for attempt in 1 2 3; do
            curl -s --max-time 15 "$SIPUTZX_API?query=${artist// /%20}" > "$file"
            if [ $(wc -c < "$file") -gt 1000 ]; then
                success=$((success + 1))
                echo "   [$count/$total] $artist ✅"
                downloaded=true
                break
            fi
            [ $attempt -lt 3 ] && sleep 4
        done
        
        if [ "$downloaded" = false ]; then
            echo "   [$count/$total] $artist ❌"
        fi
        sleep 1.2
    done
    echo "   📊 $success/$total successful"
    echo ""
}

# CHINA
echo "🇨🇳 CHINA (45 secular)"
download_country "china" "secular" "${CHINA_SECULAR[@]}"
echo "🇨🇳 CHINA (15 gospel)"
download_country "china" "gospel" "${CHINA_GOSPEL[@]}"

# UK
echo "🇬🇧 UK (40 secular)"
download_country "uk" "secular" "${UK_SECULAR[@]}"
echo "🇬🇧 UK (20 gospel)"
download_country "uk" "gospel" "${UK_GOSPEL[@]}"

# USA
echo "🇺🇸 USA (40 secular)"
download_country "usa" "secular" "${USA_SECULAR[@]}"
echo "🇺🇸 USA (25 gospel)"
download_country "usa" "gospel" "${USA_GOSPEL[@]}"

# GERMANY
echo "🇩🇪 GERMANY (40 secular)"
download_country "germany" "secular" "${GERMANY_SECULAR[@]}"
echo "🇩🇪 GERMANY (15 gospel)"
download_country "germany" "gospel" "${GERMANY_GOSPEL[@]}"

# JAPAN
echo "🇯🇵 JAPAN (45 secular)"
download_country "japan" "secular" "${JAPAN_SECULAR[@]}"
echo "🇯🇵 JAPAN (15 gospel)"
download_country "japan" "gospel" "${JAPAN_GOSPEL[@]}"

# SOUTH KOREA
echo "🇰🇷 KOREA (40 secular)"
download_country "korea" "secular" "${KOREA_SECULAR[@]}"
echo "🇰🇷 KOREA (15 gospel)"
download_country "korea" "gospel" "${KOREA_GOSPEL[@]}"

# FRANCE
echo "🇫🇷 FRANCE (40 secular)"
download_country "france" "secular" "${FRANCE_SECULAR[@]}"
echo "🇫🇷 FRANCE (15 gospel)"
download_country "france" "gospel" "${FRANCE_GOSPEL[@]}"

# AUSTRALIA
echo "🇦🇺 AUSTRALIA (30 secular)"
download_country "australia" "secular" "${AUSTRALIA_SECULAR[@]}"
echo "🇦🇺 AUSTRALIA (15 gospel)"
download_country "australia" "gospel" "${AUSTRALIA_GOSPEL[@]}"

# ARGENTINA
echo "🇦🇷 ARGENTINA (35 secular)"
download_country "argentina" "secular" "${ARGENTINA_SECULAR[@]}"
echo "🇦🇷 ARGENTINA (15 gospel)"
download_country "argentina" "gospel" "${ARGENTINA_GOSPEL[@]}"

# MEXICO
echo "🇲🇽 MEXICO (35 secular)"
download_country "mexico" "secular" "${MEXICO_SECULAR[@]}"
echo "🇲🇽 MEXICO (15 gospel)"
download_country "mexico" "gospel" "${MEXICO_GOSPEL[@]}"

# COLOMBIA
echo "🇨🇴 COLOMBIA (25 secular)"
download_country "colombia" "secular" "${COLOMBIA_SECULAR[@]}"
echo "🇨🇴 COLOMBIA (15 gospel)"
download_country "colombia" "gospel" "${COLOMBIA_GOSPEL[@]}"

# EGYPT
echo "🇪🇬 EGYPT (25 secular)"
download_country "egypt" "secular" "${EGYPT_SECULAR[@]}"
echo "🇪🇬 EGYPT (15 gospel)"
download_country "egypt" "gospel" "${EGYPT_GOSPEL[@]}"

# SAUDI ARABIA
echo "🇸🇦 SAUDI ARABIA (25 secular)"
download_country "saudi_arabia" "secular" "${SAUDI_SECULAR[@]}"
echo "🇸🇦 SAUDI ARABIA (15 gospel)"
download_country "saudi_arabia" "gospel" "${SAUDI_GOSPEL[@]}"

# TURKEY
echo "🇹🇷 TURKEY (30 secular)"
download_country "turkey" "secular" "${TURKEY_SECULAR[@]}"
echo "🇹🇷 TURKEY (10 gospel)"
download_country "turkey" "gospel" "${TURKEY_GOSPEL[@]}"

# ITALY
echo "🇮🇹 ITALY (30 secular)"
download_country "italy" "secular" "${ITALY_SECULAR[@]}"
echo "🇮🇹 ITALY (10 gospel)"
download_country "italy" "gospel" "${ITALY_GOSPEL[@]}"

echo "======================================"
echo "✅ GLOBAL COLLECTION COMPLETE!"
echo "15 countries processed overnight"
echo ""
echo "Total countries now: 26+"
echo "Run: python3 process_all_countries.py"
