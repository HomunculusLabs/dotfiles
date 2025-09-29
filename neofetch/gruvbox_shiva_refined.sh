#!/bin/bash

# Refined color scheme for Shiva
blue=$(tput setaf 75)        # Lighter blue for Shiva's skin
dark_blue=$(tput setaf 68)   # Darker blue for shadows
red=$(tput setaf 196)        # Bright red for third eye/tilak
orange=$(tput setaf 208)     # Orange for ornaments/fire
yellow=$(tput setaf 220)     # Bright yellow for divine glow
purple=$(tput setaf 141)     # Light purple for mystical elements  
brown=$(tput setaf 94)       # Brown for rudraksha/beads
white=$(tput setaf 231)      # Pure white for moon/highlights
gray=$(tput setaf 246)       # Gray for shadows
dark=$(tput setaf 236)       # Very dark for hair
gold=$(tput setaf 178)       # Gold for ornaments
reset=$(tput sgr0)

# Create temp files
art_file=$(mktemp)
info_file=$(mktemp)

# Store colored ASCII art - more precise coloring for Shiva
cat > "$art_file" << 'EOF'
                           ${blue}@@ @${reset}                                    
                                     ${blue}@@@@@@${reset}                                   
                        ${blue}@@${reset}         ${dark}@@@@@@@@@${reset}                                  
                           ${blue}@${reset}      ${dark}@@@@@@@@@@@${reset} ${blue}@${reset}                               
                           ${blue}@${reset}     ${dark}@@@@@@@@@@@@${reset} ${blue}@${reset} ${blue}@@${reset}                            
                          ${blue}@@${reset}    ${dark}@@@@@@@@@@@@@@${reset}     ${blue}@@${reset}                         
                        ${blue}@@@${reset}       ${blue}@@@@@@@${reset}  ${blue}@@@@@${reset}    ${blue}@@${reset}                        
                        ${blue}@@@@${reset}  ${blue}@@@@@@@${reset} ${red}@${reset} ${blue}@@@@@@@@${reset}    ${blue}@@${reset}                        
                        ${dark_blue}@@@@@@@@@@@@@@@@@@@@@@@@@@ @@@${reset}  ${blue}@ @${reset}                   
                   ${blue}@@@${reset}    ${dark_blue}@@@@@@@@@@@@@@@@@@@@@@@@@@${reset}  ${blue}@${reset}                       
                  ${blue}@@${reset}  ${blue}@${reset}   ${gold}@@@ @@@${reset}  ${blue}@@@@@@@@${reset}  ${gold}@@@ @@@${reset}  ${blue}@${reset}   ${blue}@@${reset}                  
                ${blue}@@${reset}   ${blue}@@${reset}  ${blue}@@@@@@${reset} ${blue}@@@@@@@@@@@@@@${reset} ${blue}@@@@@@${reset}    ${blue}@${reset}  ${blue}@@${reset}                
                ${blue}@@@${reset}     ${blue}@@@@@@@@@@@${reset}  ${gold}@@@@@${reset} ${blue}@@@@@@@@@@@${reset}     ${blue}@@@${reset}                
                  ${blue}@@@@@${reset} ${purple}@@@@@@@@${reset}               ${purple}@@@@@@@${reset} ${blue}@@@@@${reset}                  
                  ${blue}@@@${reset} ${purple}@@@@@@@@@@${reset}  ${gold}@@@@@@@@@@${reset}   ${purple}@@@@@@@@@${reset}  ${blue}@@${reset}                  
             ${blue}@@@${reset} ${blue}@${reset}  ${blue}@@@${reset} ${gold}@@@@@@@${reset}       ${white}@@${reset}       ${gold}@@@@@@@${reset} ${blue}@@${reset}   ${blue}@${reset}   ${blue}@@${reset}            
          ${blue}@@${reset}         ${yellow}@@@@@@@@@@@@@@@@@${reset}  ${yellow}@@@@@@@@@@@@@@@@@${reset}      ${blue}@@ @${reset}           
            ${blue}@${reset}  ${blue}@${reset}  ${blue}@${reset}   ${yellow}@@@@@@@@@@${gray}-=*${yellow}@@@${reset}  ${yellow}@@@${reset}   ${yellow}@@@@@@@@@@${reset}   ${blue}@${reset}  ${blue}@ @${reset}             
           ${blue}@@${reset} ${blue}@${reset}   ${brown}@@@@${reset}  ${yellow}@@@@@@${gray}#@@@@@@%${reset}  ${gold}@#@@@@@@@@@@@@@${reset} ${brown}@@@@@${reset}   ${blue}@${reset}  ${blue}@${reset}           
          ${blue}@@${reset}  ${orange}@@@@@@@@@@@@@@@@${reset}                 ${purple}+@@@@@@@@@@@@@@@@@${reset} ${blue}@@${reset}           
        ${blue}@@@@${reset} ${blue}@${reset} ${purple}@@@@@${reset} ${gold}@@@@@@@@@@${reset}                ${purple}@@@@@@@@@@@@@@@@${reset}   ${blue}@@@@${reset}        
      ${blue}@${reset}     ${blue}@@@${reset}    ${gold}@@@@${gray}%@*@@@@@@%${reset}   ${white}%@@@@@${reset}   ${purple}%@@@@@@@@@@@@@${reset}    ${blue}@@@${reset}     ${blue}@${reset}      
      ${blue}@${reset}  ${blue}@@${reset} ${purple}@@@@@@@@@@@${gray}%=@@#@@@@@${reset}    ${white}@@*@${reset}     ${purple}@@@@@@@@@@@@@@@@@@@@@${reset} ${blue}@@${reset}  ${blue}@${reset}      
       ${blue}@${reset} ${blue}@@${reset}   ${brown}@@@${reset} ${gold}@@@@${gray}=@@@@%@@@@@${reset}         ${white}@${reset}  ${purple}@@@@@@@@@@@@@@@@@@@${reset}   ${blue}@@${reset}         
      ${blue}@@${reset}   ${purple}@@@@@@@@@@@@@@@ @@@@@@@${reset}   ${white}@@@@${reset}   ${purple}%@@@@@@${reset} ${purple}@@@@@@@@@@@@@@@${reset}   ${blue}@@${reset}      
         ${blue}@${reset}   ${gold}@@@@@@@@@@@@${reset}  ${purple}@@@@@@@@${reset}        ${purple}@@@@@@@@${reset}  ${gold}@@@@@@@@@@@@@${reset}  ${blue}@${reset}         
       ${blue}@@${reset}   ${blue}@${reset}   ${blue}@@${reset} ${gold}@@@@${gray}=@${reset}  ${gray}%%${reset} ${purple}@@@@@@@@@@@@@@@@@@@@@${reset}  ${gold}@@@@@@@@@${reset}   ${blue}@${reset}  ${blue}@@${reset}        
       ${blue}@${reset}  ${blue}@@${reset} ${purple}@@@@@@@@${reset} ${purple}@${reset} ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset} ${blue}@@${reset}  ${blue}@${reset}       
         ${blue}@@@@${reset}   ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset}  ${blue}@@@@@${reset}         
        ${blue}@@${reset}   ${blue}@@@@${reset} ${blue}@@${reset} ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset}  ${blue}@@@${reset}   ${blue}@@${reset}        
         ${blue}@${reset} ${blue}@@${reset}  ${blue}@@${reset}  ${purple}@@@@@${reset} ${purple}@@@@${gray}%${purple}@@@@@@@@@@@@@@@@@@@@@@@${reset} ${purple}@@@@@${reset}  ${blue}@@${reset}  ${blue}@@ @${reset}         
           ${gold}@@@@@@@@@${reset} ${purple}@@@@@${reset} ${purple}@@${reset} ${purple}@@@@@@@@@@@@@@@@${reset} ${purple}@@${reset} ${purple}@${reset} ${purple}@@@@@${reset}${gold}@@@@@@@@@${reset}           
           ${blue}@@@${reset}    ${blue}@${reset} ${purple}@@@@@@@${reset} ${purple}@@@@@@@@@@@@@${reset} ${purple}@@@${reset} ${purple}@@${reset} ${purple}@${reset} ${purple}@@@@@@@@${reset}     ${blue}@@@${reset}           
          ${blue}@@@@${reset}   ${blue}@@${reset} ${purple}@@@@@@${reset} ${purple}@${reset} ${purple}@@@${reset} ${purple}@@@@@@@@@@@@${reset} ${purple}@@${reset}  ${purple}@@${reset} ${purple}@@@${reset} ${purple}@@@${reset} ${purple}@@${reset} ${blue}@@@${reset}           
                      ${purple}@@@${reset}  ${blue}@${reset} ${purple}@@@@${reset} ${purple}@@@@@@@@@${reset}    ${blue}@${reset} ${blue}@@${reset}  ${purple}@@@${reset}                      
                   ${blue}@@@@${reset} ${blue}@@${reset}   ${blue}@${reset}  ${gold}@@@${reset}  ${gold}@@@@${reset}    ${blue}@@${reset} ${blue}@${reset} ${blue}@@${reset}   ${blue}@@@@${reset}                   
                   ${blue}@${reset}          ${blue}@@${reset}   ${blue}@${reset} ${gold}@@@@${reset}  ${blue}@@${reset} ${blue}@@@${reset}         ${blue}@${reset}                   
                              ${blue}@@@@${reset}    ${blue}@${reset}      ${blue}@@@${reset}                              
                                      ${blue}@${reset}                                       
EOF

# Substitute color variables in the art file
while IFS= read -r line; do
    line="${line//\$\{blue\}/$blue}"
    line="${line//\$\{dark_blue\}/$dark_blue}"
    line="${line//\$\{red\}/$red}"
    line="${line//\$\{orange\}/$orange}"
    line="${line//\$\{yellow\}/$yellow}"
    line="${line//\$\{purple\}/$purple}"
    line="${line//\$\{brown\}/$brown}"
    line="${line//\$\{white\}/$white}"
    line="${line//\$\{gray\}/$gray}"
    line="${line//\$\{dark\}/$dark}"
    line="${line//\$\{gold\}/$gold}"
    line="${line//\$\{reset\}/$reset}"
    echo "$line"
done < "$art_file" > "${art_file}.colored"

# Get system info
neofetch --off 2>/dev/null | tail -n +2 > "$info_file"

# Display side by side with proper alignment
paste "${art_file}.colored" "$info_file" | awk -F'\t' '
{
    # Print ASCII art padded to 85 characters, then system info
    printf "%-85s%s\n", $1, $2
}'

# Cleanup
rm "$art_file" "${art_file}.colored" "$info_file"