nmcli -t -f active,ssid dev wifi | grep '^yes' | cut -d: -f2- | LC_ALL=C tr -cd ' -~' | sed 's/ *$//'
