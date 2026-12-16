#	Bash Aliases


###	---


##	Minor shortcuts to improve speed
alias cls='clear'
alias dir='ls -ahl'
###	faster to type, DOS-alike commands
function ding() { echo -ne '\007'; }
###	Create a Beep [will only make a system beep if output is redirected to a local or unused console]
####	This is an option to locate a device with a beeper or speaker or indicate said device completed an operation (i.e. bootup or login).
####	It's used by some OSes/distributions like pfSense: https://docs.netgate.com/pfsense/en/latest/hardware/disable-sounds.html
alias unixtime='date +%s'
###		Output Unixtime
####	Useable as a relatively stupid versioning / timestamping method, provided one doesn't need precision smaller than 2 seconds, as it's timer'd in seconds.


###	---


##	Useful commands
alias flushcache='sudo sh -c "sync; echo 3 > /proc/sys/vm/drop_caches"'
###	Flush the RAM forcefully
###	See:	https://www.cyberithub.com/drop-flush-clear-cache-memory-ram-in-linux/


### ---


##	Random Password Generator Functions
###	random UUID
alias uuid='cat /proc/sys/kernel/random/uuid'
###	128 digits
alias pw128='</dev/urandom tr -dc '0123456789AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz@!?~+#-_' | head -c128; echo;'
###	126 digits
alias pw126='< /dev/urandom tr -dc _A-Z-a-z-0-9 | head -c${1:-126};echo;'
###	64 digits
alias pw64='</dev/urandom tr -dc '0123456789AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz@!?~+#-_' | head -c64; echo;'
###	62 digits
alias pw62='< /dev/urandom tr -dc _A-Z-a-z-0-9 | head -c${1:-62};echo;'
###	32 digits
alias pw32='</dev/urandom tr -dc '0123456789AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz@!?~+#-_' | head -c32; echo;'
###	30 digits
alias pw30='< /dev/urandom tr -dc _A-Z-a-z-0-9 | head -c${1:-30};echo;'
###	16 digits
alias pw16='</dev/urandom tr -dc '0123456789AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz@!?~+#-_' | head -c16; echo;'
###	14 digits
alias pw14='< /dev/urandom tr -dc _A-Z-a-z-0-9 | head -c${1:-14};echo;'
###	Random 8 digit One Time Password
alias rotp='< /dev/urandom tr -dc A-Z-a-z-0-9 | head -c${1:-8};echo;'
###	Random 8 digit TAN
alias rtan='< /dev/urandom tr -dc 0-9 | head -c${1:-8};echo;'
###	Random 4 digit PIN
alias rpin='< /dev/urandom tr -dc 0-9 | head -c${1:-4};echo;'
###		see:	https://www.howtogeek.com/howto/30184/10-ways-to-generate-a-random-password-from-the-command-line/
####	/dev/urandom, unlike /dev/random is NOT blocking when entropy is low, but since these aliases are being used manually the consumed entropy is low.
#####	If you need higher amounts, please use a hardware RNG or at least /dev/random as well as a reasonable query speed.

###	Alternative Method
###	See:	https://osxdaily.com/2011/05/10/generate-random-passwords-command-line/ for details
alias pw127='openssl rand -base64 127 | head -c 127; echo'
alias pw63='openssl rand -base64 63 | head -c 63; echo'
alias pw31='openssl rand -base64 31 | head -c 31; echo'
alias pw15='openssl rand -base64 15 | head -c 15; echo'
alias pw7='openssl rand -base64 7 | head -c 7; echo'

###	More flexible option
function shex() { openssl rand -hex "$1" | head -c "$1"; echo; }
function rpaw() { < /dev/urandom tr -dc _A-Z-a-z-0-9 | head -c "$1"; echo; }
function rpas() { < /dev/urandom tr -dc '0123456789AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz@!?~+#-_' | head -c "$1"; echo; }
function rnum() { < /dev/urandom tr -dc 0-9 | head -c "$1"; echo; }
function spas() { openssl rand -base64 "$1" | head -c "$1"; echo; }
####	Lenght = $1 (intreger number)
#####	In theory it can do way more than 128 digits, but for practical reasons one will likely use way shorter ones.

###	Bad Speudorandom Generators
alias pr128='unixtime | sha512sum | head -c 128; echo;'
alias pr64='unixtime | sha256sum | head -c 64; echo;'
alias pr40='unixtime | sha1sum | head -c 40; echo;'
alias pr32='unixtime | md5sum | head -c 32; echo;'
####	Using unixtime instead of date for transparency.


###	---


##	Checksumming Files
function md5() { md5sum "$1" | head -c 32; echo; }
###	MD-5 Checksum
function sha1() { sha1sum "$1" | head -c 40; echo; }
###	SHA-1 Checksum
function sha256() { sha256sum "$1" | head -c 64; echo; }
###	SHA-256 Checksum
function sha512() { sha512sum "$1" | head -c 128; echo; }
###	SHA-512 Checksum


###	---


##	Cryptographic Functions and Routines often used
alias enc='$HOME/.apps/enc/enc'
###	Addning enc to the toolchain
###	See:	https://github.com/life4/enc	for details
###	See:	https://github.com/life4/enc/releases/latest	for Downloads
function encrypt() { cat "$1" | enc encrypt --key "$2" | enc armor > "$1.encrypted.asc" ; }
###	Encrypts file $1 with PGP pubkey in file $2 and saves it as ASCII-armoured message in file $1.encrypted.pgp
###	See:	https://github.com/life4/enc#encryptdecrypt-with-a-key
function decrypt() { cat "$1" | enc dearmor | enc decrypt --key "$2" > $1.decrypted ; }
###	Decrypts file $1 with PGP privkey in file $2 and saves it as plaintext message in file $1.decrypted
###	See:	https://github.com/life4/enc#use-public-key-generate-and-encrypt
function sign() { cat $1 | enc sig create --key $2 | enc sig armor > $1.sig ; }
###	Signs file $1 with key $2 and saves the signature as $1.sig
###	See:	https://github.com/life4/enc#sign
function verify() { cat $1 | enc sig verify --key $2 -- signature $1.sig ; }
###	Verifies file $1 against key $2 and signature $1.sig
###	See:	https://github.com/life4/enc#verify-signature
function keygen() { enc key generate -b 8192 -c "$1" -e "$2" -n "$3" --ttl "128y" | enc armor > $2.seckey.asc && echo '$2.seckey.asc generated!' && cat $2.seckey.asc | enc dearmor | enc key public | enc armor > $2.pubkey.asc && echo 'pubkey is $2.pubkey.asc' ; }
###	Generates public-private keypair with comment $1, email $2 name $3 and shoves that into $2.seckey.asc
###	See:	https://github.com/life4/enc#generate-a-key
####	And also extracts public key and shoves it into a seperate file: $2.pubkey.asc
####	See:	https://github.com/life4/enc#use-public-key-generate-and-encrypt

##	OpenSSL - based alternative functions
###	These use passwords for AES-256 - CBC encryption.
####	See:	https://linuxconfig.org/using-openssl-to-encrypt-messages-and-files-on-linux for details
function sencrypt() { openssl enc -aes-256-cbc -salt -pbkdf2 -binary -in "$1" -out "$1".enc -pass pass:"$2" ; }
####	Encrypts file $1 with password $2 and saves it as $1.enc
function senc() { openssl enc -aes-256-cbc -salt -pbkdf2 -binary -in "$1" -out "$1".enc ; }
####	Interactive version asking for a password
function sdecrypt() { openssl enc -aes-256-cbc -d -salt -pbkdf2 -binary -in "$1" -out "$1".dec -pass pass:"$2" ; }
####	Decrypts file $1 with password $2 and saves it as $1.dec
function sdec() { openssl enc -aes-256-cbc -d -salt -pbkdf2 -binary -in "$1" -out "$1".dec ; }
####	Interactive version asking for a password

##	LUKS Mounting
function mount-luks() { sudo cryptsetup luksOpen /dev/$1 $2 && sudo mount /dev/mapper/$2 /media/$USER/$2 && echo '/dev/$1 has been mounted on /media/$USER/$2' ; }
###	Mount & unlock LUKS partition named $2 located on /dev/$1 to /media/$USER/$2
####	This is vital for encrypted drives on servers that won't be automounted for security reasons!
####	For permanent use, setup manual scripts / per-device functions that use /dev/disk/by-uuid/ instead to enshure uniqueness of the media, as disks may get different /dev/ designators depending on when they get initialized or where they get plugged in!

##	Tor Keypair Generation
###	Used for Authorized-Only Setups demanding .auth & .auth_private files
####	See:	https://community.torproject.org/onion-services/advanced/client-auth/ for details!
####	Requires OpenSSL & basez to be installed!
#####	As Administrator of a Service, you may want to do these steps yourself on a seperate, "semi-airgapped" (unidirectional-only) machine and only provide the user with the client.auth_private file & client.sec.key content as a matter of principle.
function torauthkeysgen() { x25519keygen && torseckeyextract && torpubkeyextract && torauthfilegen && torauthprivatefilegen ; }
####	This is the main function to automate this multi-step process. The sub-steps are listed below:
function x25519keygen() { openssl genpkey -algorithm x25519 -out ./x25519.sec.pem ; }
####	Generate a X25519 Key and save it to disk.
#####	Keep this one secure!
function torseckeyextract() { cat ./x25519.sec.pem | grep -v " PRIVATE KEY" | base64pem -d | tail --bytes=32 | base32 | sed 's/=//g' > ./client.sec.key ; }
####	Converting the private key to the format that Tor Expects and extracting it into a seperate client.sec.key - file.
#####	Keep this one secure!
function torpubkeyextract() { openssl pkey -in ./x25519.sec.pem -pubout | grep -v " PUBLIC KEY" | base64pem -d | tail --bytes=32 | base32 | sed 's/=//g' > ./client.pub.key ; }
####	Extracting and Converting the public key to the format that Tor Expects and extracting it into a seperate client.pub.key - file.
#####	You need to share the contents of the the client.pub.key - file to the administrator of said service.
function torauthfilegen() { printf 'descriptor:x25519:' >> ./client.auth && cat ./client.pub.key >> ./client.auth ; }
####	Converting the client.pub.key into a .auth - file to allow the user accessing.
#####	Some Administrators may only want this (and in fact, only need this) on their end to add a user to the authorized ones.
#####	Tor expects one file with a single line *for each user seperately* inside the <HiddenServiceDir>/authorized_clients/ folder!
function torauthprivatefilegen() { printf 'onionservice:descriptor:x25519:' >> ./client.auth_private && cat ./client.sec.key >> ./client.auth_private ; }
####	You need to adjust the `onionservice` in the client.auth_private - file and replace it with the 56-digit OnionV3 address.
####	Tor expects one file with a single line *for each user and/or Onion Service seperately* inside the <ClientOnionAuthDir>/ folder!
####	Users of Tor Browser just copy the contents of client.sec.key into the the corresponding field when connecting to the Onion Service for the first time.
#####	Keep this one secure!


###	---


##	Upload files and send notifications
UPLOAD_SRV="no valid upload server specified!"
alias show_uploadsrv='echo "$UPLOAD_SRV"'
function upload() { curl -T $1 $UPLOAD_SRV ; }
###	Uploads file $1 to $UPLOAD_SRV (i.e. https://oshi.at)
###	See:	https://oshi.at/cmd
####	You may also want to consider wsend ( https://wsend.net/ )
#####	Their client is GPLv3 licensed: https://github.com/abemassry/wsend
NTFY_SRV="ntfy.sh"
alias show_notfysrv='echo "$NTFY_SRV'
function notify() { curl -d "$1" $NTFY_SRV/$2 ; }
###	Sends message ""$1" to $NTFY_SRV/$2 (i.e. ntfy.sh)
###	See:	https://docs.ntfy.sh/publish for details
####	Since you can self-host ntfy, you may want to consider setting up your own server.
#####	See: https://github.com/binwiederhier/ntfy & https://docs.ntfy.sh/install/ for details.


###	---


##	Download Videos and Audio
function mp3dl() { yt-dlp -x --audio-format mp3 "$@"; }
###	download a video's audio as mp3
####	requires yt-dlp & ffmpeg to be installed
function vdl() { yt-dlp "$@"; }
###	download a video
####	requires yt-dlp to be installed


###	---


#	Update the .bash_aliases file
alias aliasupdate='./aliasupdate.sh'
###	update aliases


###	---


#   Connectivity Diagnostics
function isup() { ping -a -b -c 1 -D "$@"; }
###	Single Ping attempt to a specific host which has to be specified i.e. "isup duckduckgo.com"
###	This is done to see if a host "is up"...
alias pubip='curl https://wtfismyip.com/text ; echo;'
###	find public IP adress
###	NOTE:	Lack of connectivity will result in a 404 error!
####	alternative Service:	ipinfo.io/ip
####	see:	https://stackoverflow.com/questions/14594151/methods-to-detect-public-ip-address-in-bash/14594304#14594304
alias pub4='curl http://ip4only.me/api/ ; echo;'
###	find public IPv4 adress
###	see:	http://ip4only.me/
###	NOTE:	Lack of IPv4 connectivity will result in a 404 error!
alias pub5='curl http://api64.ipify.org ; echo;'
###	find public IPv4 or IPv6 based off OS & Network preference
###	see:	https://www.ipify.org/
###	NOTE:	Lack of connectivity will result in a 404 error!
alias pub6='curl https://ip6only.me/api/ ; echo;'
###	find public IPv6 adress
###	see:	https://ip6only.me/
###	NOTE:	Lack of IPv6 connectivity will result in a 404 error!
function udpup() { sudo nmap -sU -p $@; }
###	Check if service on host & port reachable via UDP
###	it needs to be written port host [i.e. 80 host.domain.example]
function tcpup() { sudo nmap -sT -p $@; }
###	Check if service on host & port is reachable via TCP
###	it needs to be written port host [i.e. 9001 host.domain.example]
alias qst='speedtest -p no -P 8 -b --selection details -v'
###	Quick Speed Test
####	Requires speedtest-cli installed
####	see: https://www.speedtest.net/apps/cli
#####	Speedtest is subject to the license terms and terms of use by Speedtest.net
#####	see: https://www.speedtest.net/about/terms
function tracer() { traceroute -I -m 255 -q 1 --resolve-hostnames -w 1 $@ ; }
###	Traceroute with extras
function traces() { traceroute -M udp -m 255 -p 22 -q 1 --resolve-hostnames -w 1 $@; }
###	Traceroute to SSH
function traceh() { traceroute -I -m 255 -p 443 -q 1 --resolve-hostnames -w 1 $@; }
###	Traceroute to HTTPS
function traceo() { traceroute -I -m 255 -p 80 -q 1 --resolve-hostnames -w 1 $@; }
###	Traceroute to HTTP
function traceo() { traceroute -I -m 255 -p 21 -q 1 --resolve-hostnames -w 1 $@; }
###	Traceroute to HTTP
function tracel() { traceroute -I -m 255 -q 1 --resolve-hostnames -w 60 $@; }
###	Traceroute in slow/laggy networks


###	---


##	Distro-Specific Parts
###	Ubuntu
alias ubdate='sudo apt-get update'
alias ubgrade='sudo apt-get dist-upgrade && sudo apt-get autoremove && sudo apt-get autoclean && sudo snap refresh'
###	Update the System and Packages on Ubuntu - based distros


###	---


##	VirusTotal API functions
####	These are subject to the terms of Service for VirusTotal and subsequent account limits.
#####	Please see: https://docs.virustotal.com/reference/getting-started for details
###	All functions have been built for & tested with VirusTotal API v3.

###	VirusTotal API Key
VT_APIKEY="no valid VirusTotal API Key specified!"
####	You need to enter your VirusTotal API key for authentification with VirusTotal.
#####   Please see: https://docs.virustotal.com/reference/public-vs-premium-api for terms and conditions.
####	You get a free API key by signing up for a community account.
#####	Note that for commercial use and/or more than 500 requests per day and/or more than 4 requests per minute, you need a Premium Account.
#####	You can find the API Key in your VirusTotal account.
#####	Login on https://virustotal.com/gui and open up https://www.virustotal.com/gui/my-apikey and look at the *"API Key"* box.
#####	You can copy that API Key from it.
######	See: https://docs.virustotal.com/reference/authentication for details.
#####	You may also want to consider VirusTotal's CLI tool as well.
######	See: https://github.com/VirusTotal/vt-cli for details on that one.
###	Show VirusTotal API Key
alias show_vtapikey='echo "$VT_APIKEY"'
#####	this function will spit out your VirusTotal API Key. If you have none setup, it'll say "no valid VirusTotal API Key specified!"
######	If your API key is expired/invalidated/... the API of VirusTotal will tell you with a 401 error.
######	You can out-comment show_vtapikey. It was merely added to help in development.
alias VT_ID='sha256sum $1 | head -c 64; echo ;'
###	Get a SHA-256 checksum.
####	This is used in several functions down the line.

###	Scanning Files
####	See:	https://docs.virustotal.com/reference/files-scan for details
function vtscanfile() { curl --request POST --url https://www.virustotal.com/api/v3/files --header 'accept: application/json' --header 'content-type: multipart/form-data' --header 'x-apikey: $VT_APIKEY' "$1" ; }
###	Scan a regular file: vtscanfile $FILE
####	Note: File Size is limited to 32MB
function vtscanzip() { curl --request POST --url https://www.virustotal.com/api/v3/files --header 'accept: application/json' --header 'content-type: multipart/form-data' --header 'x-apikey: $VT_APIKEY'--form 'password=$2' "$1" ; }
###	Scan an encrypted ZIP file: vtscanzip $FILE $PASSWORD
####	NOTE: File Size is limited to 32MB
function vtuploadurl() { curl --request GET --url https://www.virustotal.com/api/v3/files/upload_url --header 'accept: application/text' --header 'x-apikey: $VT_APIKEY'; "$1"; }
###	Request an upload URL for uploading a file >32MB size, to a maximum of 650MB size.
####	This is generally disrecommended for various reasons.
####	See:	https://docs.virustotal.com/reference/files-upload-url for details.
function vtscanurl() { $1 > $url; curl --request POST --url https://www.virustotal.com/api/v3/urls --header 'accept: application/json' --header 'content-type: application/x-www-form-urlencoded' \ --header 'x-apikey: $VT_APIKEY' \ --data 'url=$url' ; }
###	Request an URL scan
####	See:	https://docs.virustotal.com/reference/scan-url for details.
function vtscandomain() { $1 > $domain; curl --request GET --url https://www.virustotal.com/api/v3/domains/$domain --header 'accept: application/json' --header 'x-apikey: $VT_APIKEY'; }
###	Request a Domain Report
####	See:	https://docs.virustotal.com/reference/domain-info for details.
function vtscanip() { $1 > $ip; curl --request GET --url https://www.virustotal.com/api/v3/ip_addresses/$ip --header 'accept: application/json' --header 'x-apikey: $APIKEY'; }
###	Request a IP Report
####	See:	https://docs.virustotal.com/reference/ip-info for details.
function vtanalyze() { VT_ID $1 > $id; curl --request GET --url https://www.virustotal.com/api/v3/analyses/$id --header 'accept: application/json' --header 'x-apikey: $VT_APIKEY'; }
###	Request a file analysis
####	This may also include previous analysis done before.
####	See:	https://docs.virustotal.com/reference/analysis for details.
function vtrescan() { VT_ID $1 > $id; curl --request POST --url https://www.virustotal.com/api/v3/files/$id/analyse --header 'accept: application/json' --header 'x-apikey: $VT_APIKEY'; }
###	Request a rescan of a file that has been scanned.
####	Caution: This is disrecommend.
####	See:	https://docs.virustotal.com/reference/files-analyse for details.
function vtreport() { VT_ID $1 > $id; curl --request GET --url https://www.virustotal.com/api/v3/files/$id --header 'accept: application/json' --header 'x-apikey: $VT_APIKEY'; }
###	Get a file Report based off it'checksum.
####	This will take any report available.
####	See:	https://docs.virustotal.com/reference/file-info	for details.


###	---

