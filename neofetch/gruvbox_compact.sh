#!/bin/bash

# Compact Gruvbox colored ASCII art
orange=$(tput setaf 208)    
yellow=$(tput setaf 214)    
green=$(tput setaf 142)     
red=$(tput setaf 167)       
blue=$(tput setaf 109)      
purple=$(tput setaf 175)    
aqua=$(tput setaf 108)      
gray=$(tput setaf 245)      
reset=$(tput sgr0)

# Create a temporary file for neofetch to use
temp_file=$(mktemp)

# Write the colored ASCII to temp file with ANSI codes
cat > "$temp_file" << EOF
                      ${orange}@@ @${reset}
                  ${orange}@@@@@@${reset}
            ${orange}@@${reset}   ${yellow}@@@@@@@@@${reset}
             ${orange}@${reset}  ${yellow}@@@@@@@@@@@ @${reset}
             ${orange}@${reset} ${yellow}@@@@@@@@@@@@ @ @@${reset}
            ${orange}@@${reset} ${yellow}@@@@@@@@@@@@@@${reset}  ${orange}@@${reset}
          ${orange}@@@${reset}  ${green}@@@@@@@${reset} ${aqua}@@@@@${reset}  ${orange}@@${reset}
         ${orange}@@@@${reset} ${green}@@@@@@@ @ @@@@@@@@${reset} ${orange}@@${reset}
         ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@ @@@${reset} ${orange}@ @${reset}
     ${orange}@@@${reset}  ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@${reset} ${orange}@${reset}
    ${orange}@@${reset} ${orange}@${reset}  ${red}@@@ @@@${reset} ${green}@@@@@@@@${reset} ${red}@@@ @@@${reset} ${orange}@${reset}  ${orange}@@${reset}
   ${orange}@@${reset}  ${orange}@@${reset} ${blue}@@@@@@ @@@@@@@@@@@@@@ @@@@@@${reset}  ${orange}@${reset} ${orange}@@${reset}
   ${orange}@@@${reset}   ${blue}@@@@@@@@@@@${reset} ${green}@@@@@${reset} ${blue}@@@@@@@@@@@${reset}   ${orange}@@@${reset}
    ${orange}@@@@@${reset} ${purple}@@@@@@@@${reset}       ${purple}@@@@@@@${reset} ${orange}@@@@@${reset}
    ${orange}@@@${reset} ${purple}@@@@@@@@@@${reset} ${yellow}@@@@@@@@@@${reset}  ${purple}@@@@@@@@@${reset} ${orange}@@${reset}
  ${orange}@@@${reset} ${orange}@${reset} ${orange}@@@${reset} ${green}@@@@@@@${reset}   ${gray}@@${reset}   ${green}@@@@@@@${reset} ${orange}@@${reset}  ${orange}@${reset}  ${orange}@@${reset}
 ${orange}@@${reset}    ${aqua}@@@@@@@@@@@@@@@@@${reset} ${yellow}@@@@@@@@@@@@@@@@@${reset}   ${orange}@@ @${reset}
   ${orange}@${reset} ${orange}@${reset} ${orange}@${reset}  ${aqua}@@@@@@@@@@${gray}-=*${aqua}@@@${reset} ${yellow}@@@${reset}  ${aqua}@@@@@@@@@@${reset}  ${orange}@${reset} ${orange}@ @${reset}
  ${orange}@@${reset} ${orange}@${reset}  ${red}@@@@${reset} ${aqua}@@@@@@${gray}#@@@@@@%${reset} ${yellow}@#@@@@@@@@@@@@@${reset} ${red}@@@@@${reset}  ${orange}@${reset} ${orange}@${reset}
 ${orange}@@${reset} ${red}@@@@@@@@@@@@@@@@${reset}        ${blue}+@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset}
${orange}@@@@${reset} ${orange}@${reset} ${purple}@@@@@${reset} ${aqua}@@@@@@@@@@${reset}       ${blue}@@@@@@@@@@@@@@@@${reset}  ${orange}@@@@${reset}
${orange}@${reset}   ${orange}@@@${reset}  ${aqua}@@@@${gray}%@*@@@@@@%${reset}  ${gray}%@@@@@${reset}  ${blue}%@@@@@@@@@@@@@${reset}  ${orange}@@@${reset}   ${orange}@${reset}
${orange}@${reset} ${orange}@@${reset} ${purple}@@@@@@@@@@@${gray}%=@@#@@@@@${reset}  ${gray}@@*@${reset}   ${blue}@@@@@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset} ${orange}@${reset}
 ${orange}@${reset} ${orange}@@${reset}  ${red}@@@${reset} ${aqua}@@@@${gray}=@@@@%@@@@@${reset}     ${gray}@${reset} ${blue}@@@@@@@@@@@@@@@@@@@${reset}  ${orange}@@${reset}
${orange}@@${reset}  ${purple}@@@@@@@@@@@@@@@ @@@@@@@${reset}  ${gray}@@@@${reset}  ${blue}%@@@@@@ @@@@@@@@@@@@@@@${reset}  ${orange}@@${reset}
  ${orange}@${reset}  ${green}@@@@@@@@@@@@${reset} ${blue}@@@@@@@@${reset}     ${blue}@@@@@@@@${reset} ${green}@@@@@@@@@@@@@${reset} ${orange}@${reset}
 ${orange}@@${reset}  ${orange}@${reset}  ${orange}@@${reset} ${green}@@@@${gray}=@${reset} ${gray}%%${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@${reset} ${green}@@@@@@@@@${reset}  ${orange}@${reset} ${orange}@@${reset}
 ${orange}@${reset} ${orange}@@${reset} ${purple}@@@@@@@@ @${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset} ${orange}@${reset}
  ${orange}@@@@${reset}  ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset} ${orange}@@@@@${reset}
 ${orange}@@${reset}  ${orange}@@@@${reset} ${orange}@@${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset} ${orange}@@@${reset}  ${orange}@@${reset}
  ${orange}@${reset} ${orange}@@${reset} ${orange}@@${reset} ${blue}@@@@@ @@@@${gray}%@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset} ${orange}@@${reset} ${orange}@@ @${reset}
    ${purple}@@@@@@@@@${reset} ${blue}@@@@@ @@ @@@@@@@@@@@@@@@@ @@ @ @@@@@${reset}${purple}@@@@@@@@@${reset}
    ${orange}@@@${reset}  ${orange}@${reset} ${blue}@@@@@@@ @@@@@@@@@@@@@ @@@ @@ @ @@@@@@@@${reset}   ${orange}@@@${reset}
   ${orange}@@@@${reset}  ${orange}@@${reset} ${blue}@@@@@@ @ @@@ @@@@@@@@@@@@ @@  @@ @@@ @@@ @@${reset} ${orange}@@@${reset}
            ${blue}@@@${reset} ${orange}@${reset} ${blue}@@@@ @@@@@@@@@${reset}  ${orange}@${reset} ${orange}@@${reset} ${blue}@@@${reset}
         ${orange}@@@@${reset} ${orange}@@${reset}  ${orange}@${reset} ${aqua}@@@${reset} ${green}@@@@${reset}  ${orange}@@${reset} ${orange}@${reset} ${orange}@@${reset}  ${orange}@@@@${reset}
         ${orange}@${reset}      ${orange}@@${reset}  ${orange}@${reset} ${green}@@@@${reset} ${orange}@@${reset} ${orange}@@@${reset}     ${orange}@${reset}
               ${orange}@@@@${reset}  ${orange}@${reset}   ${orange}@@@${reset}
                    ${orange}@${reset}
EOF

# Now run neofetch with this colored ASCII
neofetch --source "$temp_file" --config /Users/t3rpz/.config/neofetch/config.conf

# Cleanup
rm "$temp_file"