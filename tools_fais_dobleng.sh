# 1. Update & upgrade Termux
pkg update -y && pkg upgrade -y

# 2. Install nano & git (opsional nanti)
pkg install nano git -y

# 3. Buat folder tools
mkdir -p ~/tools_fais_dobleng
cd ~/tools_fais_dobleng

# 4. Buat file script langsung dengan echo (paste satu blok)
cat > tools_fais_dobleng.sh << 'EOF'
#!/bin/bash
# Script Termux - TOOLS FAIS DOBLENG
# Author: Muji Ndoll
# Menu: Pengetahuan Hati (Sombong & Ujub)
# Arab versi stabil untuk Termux (tanpa harakat)

# Fungsi animasi loading
loading(){
  echo -e "\e[1;37mSedang memuat TOOLS FAIS DOBLENG...\e[0m"
  for i in {1..30}; do
    echo -ne "\e[1;37m█\e[0m"
    sleep 0.1
  done
  echo ""
}

# Fungsi tampilkan logo
logo(){
  clear
  echo -e "\e[1;36m===================================\e[0m"
  echo -e "\e[1;36m       TOOLS FAIS DOBLENG\e[0m"
  echo -e "\e[1;36m===================================\e[0m"
  echo ""
}

# Fungsi menu utama
menu(){
  logo
  echo -e "\e[1;33m1. Sombong (Kibr)\e[0m"
  echo -e "\e[1;33m2. Ujub\e[0m"
  echo ""
  echo -e "\e[1;32mPilih nomor menu (1/2):\e[0m"
  read -p ">> " pilih

  if [ "$pilih" == "1" ]; then
    sombong
  elif [ "$pilih" == "2" ]; then
    ujub
  else
    echo -e "\e[1;31mMenu tidak tersedia!\e[0m"
    sleep 2
    menu
  fi
}

# Fungsi Sombong / Kibr
sombong(){
  logo
  echo -e "\e[1;34m===== SOMBONG / KIBR =====\e[0m"
  echo ""
  echo -e "\e[1;36mالتعريف:\e[0m"
  echo -e "\e[0;37mالكبر هو اعتداد القلب بالنفس ورفض التفاضل للاخرين وازدراء الناس\e[0m"
  echo ""
  echo -e "\e[1;36mالدليل / Hadits:\e[0m"
  echo -e "\e[0;37mرواه مسلم، رقم 91 عن ابو هريرة رضي الله عنه\e[0m"
  echo -e "\e[0;37mليس الكبر ان تكون علينا فخور، ولكن الكبر ان تكون في قلبك وتكره ان يتفاضل عليك الناس\e[0m"
  echo ""
  echo -e "\e[1;36mالترجمة / Artinya:\e[0m"
  echo -e "\e[0;32mBukanlah sombong jika seseorang merasa bangga di hadapan kita, tetapi sombong itu menaruh kebanggaan di hati dan tidak suka orang lain lebih baik darinya.\e[0m"
  echo ""
  echo -e "\e[1;36mKeterangan Ulama:\e[0m"
  echo -e "\e[0;33m- Imam Al-Ghazali: Kebanggaan hati besar bisa membuat amal batal jika tidak diperbaiki."
  echo -e "- Ibnul Qayyim: Kibr bertentangan dengan tawadhu, dan amal sulit diterima jika terus berlanjut.\e[0m"
  echo ""
  echo -e "\e[1;32mTekan Enter untuk kembali ke menu utama\e[0m"
  read
  menu
}

# Fungsi Ujub
ujub(){
  logo
  echo -e "\e[1;34m===== UJUB =====\e[0m"
  echo ""
  echo -e "\e[1;36mالتعريف:\e[0m"
  echo -e "\e[0;37mالعجب هو الاعتزاز بالنفس بسبب عمل او علم او فضل دون نسبه لله تعالى\e[0m"
  echo ""
  echo -e "\e[1;36mالدليل / Hadits:\e[0m"
  echo -e "\e[0;37mرواه الحاكم في المستدرك وقال صحيح على شرط مسلم وصححه الالباني\e[0m"
  echo -e "\e[0;37mمن عرف نفسه فقد عرف ربه\e[0m"
  echo ""
  echo -e "\e[1;36mالترجمة / Artinya:\e[0m"
  echo -e "\e[0;32mBarang siapa mengenal hakikat dirinya, maka ia telah mengenal Tuhannya."
  echo -e "Menyadari kelemahan diri dan ketergantungan pada Allah menjauhkan dari ujub.\e[0m"
  echo ""
  echo -e "\e[1;36mKeterangan Ulama:\e[0m"
  echo -e "\e[0;33m- Imam Al-Ghazali: Ujub termasuk penyakit hati, tapi amal masih bisa diterima jika bertaubat."
  echo -e "- Muhammad bin Abdul Wahhab: Ujub bisa dihilangkan dengan dzikir dan taubat.\e[0m"
  echo ""
  echo -e "\e[1;32mTekan Enter untuk kembali ke menu utama\e[0m"
  read
  menu
}

# Jalankan script
loading
menu
EOF

# 5. Beri izin eksekusi
chmod +x tools_fais_dobleng.sh

# 6. Jalankan
./tools_fais_dobleng.sh