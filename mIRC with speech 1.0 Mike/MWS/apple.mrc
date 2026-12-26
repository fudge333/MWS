;Auto function script  version 1.3
;written by Fudge@thefudge.net
;Any feature requests contact me live on irc.blufudge.net or through web chat on www.blufudge.net
;Loading instructions at the end
; Start up Section
;This Joins all your servers and channels when you start mIRC
;Automatically opering and/or identifying to NickServ
;Please read this script in it's entirety
;Be sure to complete the alias ghost, alias release and alias IdleLogin scripts

;at the bottom of the script.

;this is what happens when you  start mIRC
on 1:start: {
  ;Recommended servers
  ;Feel free to change
  ;Add all your favourite servers and watch mIRC join them all on connect
  ;The first one does not need the -m option as -m means new server window
  ;the -a switch adds that server name to your server list 
  ;Standard port to connect on is 6667, this is assumed if not specified
  ;Any port number after the server address prefixed with a "+" means it's an SSL port
  ;You need to have the SSL .dll files to connect with a secure connection
  ;If you do not have the *.dll SLL files 
  ;obtain  them from http://thefudge.net/mirc/ssl/mirc-ssl.zip
  ;and dump them in your mIRC folder
  ;
  ;Placing -j after the server name makes me join that/those channel[s]
  .server -a irc.blufudge.net +6667 -j #BluFudge,#IdleRPG,#NVDA,#CAVI,#Linux,#Accessible-Games
  ;second server I can connect to if I want
  .server -ma irc.thefudge.net +6698 -j #Collective
  ;third and so on, copy line above like:
  ;.server -m irc.thefudge.net -j #blufudge
  ;those three addresses above all connect to blufudge so only one is needed.
  ;Just serve for examples
}
;calling alias control F1 on connect to a server
;You can push control f1 anytime to perform these actions. 
on 1:connect: Cf1
;Now for the control F1 alias
;Do not put halts in where they are not suppose to be
;Else risk breaking this script
alias CF1 {
  ;Use a specific network/server below
  ;After they're processed, if you use one NickServ password everywhere
  ;Place it there, to save doing all your passwords for every server
  ;Network example
  ;Find the network name in your Status title window or
  ;Type //say $network at anytime whilst on a channel
  if ($network == BluFudge) {
    /.oper Apple password
    /.identify wazzow
    halt 
  }

  ;Server example
  ;Find the server name in your Status title window or
  ;Type //say $server at anytime whilst on a channel
  if ($server == home.thefudge.net) {
    ;If you are an IRCop you can also choose to oper when you connect
    ;If you put a "." in front of the command it hides it from any logs 
    ;or on screen display once <enter> is pushed

    /.identify wazzow
    halt 
  }

  ;Multiple networks/servers example
  ;Simply put your standard NickServ password here
  ;When you connect this password will be sent to NickServ
  ;Remove the ";" to stop treating these as comments
  ;this is my normal password on any other server
  ;dont use /identify in case the server doesnt have alias forwards setup
  ;use the full command /msg nickserv
  ;Make sure you uncomment this and fill out your nick and password
  /.msg NickServ identify wazzow
  halt 
}
;that's all the auto connect stuff

; other aliases
;Remember to fill in your NICK and PASSWORDS here
;Auto identify when NickServ asks you to
on 1:notice:*:*: {
  if ($nick == NickServ) {
    if ($uptime(server,3) > 30) && (This nick is owned by someone else. Please choose another one. isin $1-) || (This nickname is registered and protected.  If it is your isin $1-) cf1
    if (You can't ghost yourself! isin $1-) .release
  } 
}
;

;For those who play the famous IdleRPG
on me:1:join:#idleRPG: .msg idleRPG WhoAmI
on 1:join:#idleRPG: if ($nick == idleRPG) .msg idleRPG WhoAmI
on 1:text:You are not logged in.:?: if ($nick == idlerpg) .IdleLogin 
alias idleLogin {
  ;Make sure you uncomment this and fill out your nick and password
  .msg idlerpg login apple wazzow
}
;Remove the ";" to stop treating these as comments

;If your nickname is in use this should ghost it
raw 433:*: .ghost
alias ghost { 
  ;Remove the ";" to stop treating these as comments
  ;Make sure you uncomment this and fill out your nick and password
  .msg NickServ ghost Apple wazzow
}
alias release { 
  ;Remove the ";" to stop treating these as comments
  ;Make sure you uncomment this and fill out your nick and password
  .msg NickServ release Apple wazzow
}
;
;Auto script completed
;For any questions or suggestions contact me on BluFudge.net
;/server irc.blufudge.net -j #BluFudge
;
;///
;Ok now I have configured all of this how do I load it.
;Simple:
;Copy this file into your mIRC directory.
;Go to your mIRC window and type in
;/load -rs Apple.mrc
;Expect a warning due to the startup events.
;This is the warning to expect:
;Script Warning
;One or more scripts have been loaded that include initialization commands.
;You should only allow the initialization commands to be run if you know what this script does.
;Run initialization commands? 
;Answer yes and discard, it's safe.
;Now when you next start mIRC you will be happier.
;
;End of file
