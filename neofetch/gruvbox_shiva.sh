#!/bin/bash

# Colors - let's use specific colors for different parts
skin=$(tput setaf 180)      # Light peachy color for skin
hair=$(tput setaf 235)      # Dark for hair
third_eye=$(tput setaf 196)  # Red for third eye
blue_skin=$(tput setaf 109)  # Blue-ish tint (Shiva is often depicted with blue skin)
orange=$(tput setaf 208)     # Orange for accents/ornaments
gold=$(tput setaf 214)       # Gold/yellow for ornaments
purple=$(tput setaf 140)     # Purple for mystical elements
white=$(tput setaf 255)      # White for highlights
gray=$(tput setaf 245)       # Gray for shadows
reset=$(tput sgr0)

# Create temp files
art_file=$(mktemp)
info_file=$(mktemp)

# Store colored ASCII art with more targeted coloring
cat > "$art_file" << 'EOF'
                           ${blue_skin}@@ @${reset}                                    
                                     ${blue_skin}@@@@@@${reset}                                   
                        ${blue_skin}@@${reset}         ${hair}@@@@@@@@@${reset}                                  
                           ${blue_skin}@${reset}      ${hair}@@@@@@@@@@@ @${reset}                               
                           ${blue_skin}@${reset}     ${hair}@@@@@@@@@@@@ @ @@${reset}                            
                          ${blue_skin}@@${reset}    ${hair}@@@@@@@@@@@@@@${reset}     ${blue_skin}@@${reset}                         
                        ${blue_skin}@@@${reset}       ${skin}@@@@@@@${reset}  ${skin}@@@@@${reset}    ${blue_skin}@@${reset}                        
                        ${blue_skin}@@@@${reset}  ${skin}@@@@@@@ ${third_eye}@${reset} ${skin}@@@@@@@@${reset}    ${blue_skin}@@${reset}                        
                        ${blue_skin}@@@@@@@@@@@@@@@@@@@@@@@@@@ @@@${reset}  ${blue_skin}@ @${reset}                   
                   ${blue_skin}@@@${reset}    ${blue_skin}@@@@@@@@@@@@@@@@@@@@@@@@@@${reset}  ${blue_skin}@${reset}                       
                  ${blue_skin}@@${reset}  ${blue_skin}@${reset}   ${gold}@@@ @@@${reset}  ${skin}@@@@@@@@${reset}  ${gold}@@@ @@@${reset}  ${blue_skin}@${reset}   ${blue_skin}@@${reset}                  
                ${blue_skin}@@${reset}   ${blue_skin}@@${reset}  ${skin}@@@@@@ @@@@@@@@@@@@@@ @@@@@@${reset}    ${blue_skin}@${reset}  ${blue_skin}@@${reset}                
                ${blue_skin}@@@${reset}     ${skin}@@@@@@@@@@@${reset}  ${skin}@@@@@${reset} ${skin}@@@@@@@@@@@${reset}     ${blue_skin}@@@${reset}                
                  ${blue_skin}@@@@@${reset} ${purple}@@@@@@@@${reset}               ${purple}@@@@@@@${reset} ${blue_skin}@@@@@${reset}                  
                  ${blue_skin}@@@${reset} ${purple}@@@@@@@@@@${reset}  ${gold}@@@@@@@@@@${reset}   ${purple}@@@@@@@@@${reset}  ${blue_skin}@@${reset}                  
             ${blue_skin}@@@${reset} ${blue_skin}@${reset}  ${blue_skin}@@@${reset} ${gold}@@@@@@@${reset}       ${white}@@${reset}       ${gold}@@@@@@@${reset} ${blue_skin}@@${reset}   ${blue_skin}@${reset}   ${blue_skin}@@${reset}            
          ${blue_skin}@@${reset}         ${gold}@@@@@@@@@@@@@@@@@${reset}  ${gold}@@@@@@@@@@@@@@@@@${reset}      ${blue_skin}@@ @${reset}           
            ${blue_skin}@${reset}  ${blue_skin}@${reset}  ${blue_skin}@${reset}   ${gold}@@@@@@@@@@${gray}-=*${gold}@@@${reset}  ${gold}@@@${reset}   ${gold}@@@@@@@@@@${reset}   ${blue_skin}@${reset}  ${blue_skin}@ @${reset}             
           ${blue_skin}@@${reset} ${blue_skin}@${reset}   ${orange}@@@@${reset}  ${gold}@@@@@@${gray}#@@@@@@%${reset}  ${gold}@#@@@@@@@@@@@@@${reset} ${orange}@@@@@${reset}   ${blue_skin}@${reset}  ${blue_skin}@${reset}           
          ${blue_skin}@@${reset}  ${orange}@@@@@@@@@@@@@@@@${reset}                 ${purple}+@@@@@@@@@@@@@@@@@${reset} ${blue_skin}@@${reset}           
        ${blue_skin}@@@@${reset} ${blue_skin}@${reset} ${purple}@@@@@${reset} ${gold}@@@@@@@@@@${reset}                ${purple}@@@@@@@@@@@@@@@@${reset}   ${blue_skin}@@@@${reset}        
      ${blue_skin}@${reset}     ${blue_skin}@@@${reset}    ${gold}@@@@${gray}%@*@@@@@@%${reset}   ${white}%@@@@@${reset}   ${purple}%@@@@@@@@@@@@@${reset}    ${blue_skin}@@@${reset}     ${blue_skin}@${reset}      
      ${blue_skin}@${reset}  ${blue_skin}@@${reset} ${purple}@@@@@@@@@@@${gray}%=@@#@@@@@${reset}    ${white}@@*@${reset}     ${purple}@@@@@@@@@@@@@@@@@@@@@${reset} ${blue_skin}@@${reset}  ${blue_skin}@${reset}      
       ${blue_skin}@${reset} ${blue_skin}@@${reset}   ${orange}@@@${reset} ${gold}@@@@${gray}=@@@@%@@@@@${reset}         ${white}@${reset}  ${purple}@@@@@@@@@@@@@@@@@@@${reset}   ${blue_skin}@@${reset}         
      ${blue_skin}@@${reset}   ${purple}@@@@@@@@@@@@@@@ @@@@@@@${reset}   ${white}@@@@${reset}   ${purple}%@@@@@@ @@@@@@@@@@@@@@@${reset}   ${blue_skin}@@${reset}      
         ${blue_skin}@${reset}   ${gold}@@@@@@@@@@@@${reset}  ${purple}@@@@@@@@${reset}        ${purple}@@@@@@@@${reset}  ${gold}@@@@@@@@@@@@@${reset}  ${blue_skin}@${reset}         
       ${blue_skin}@@${reset}   ${blue_skin}@${reset}   ${blue_skin}@@${reset} ${gold}@@@@${gray}=@${reset}  ${gray}%%${reset} ${purple}@@@@@@@@@@@@@@@@@@@@@${reset}  ${gold}@@@@@@@@@${reset}   ${blue_skin}@${reset}  ${blue_skin}@@${reset}        
       ${blue_skin}@${reset}  ${blue_skin}@@${reset} ${purple}@@@@@@@@ @${reset} ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset} ${blue_skin}@@${reset}  ${blue_skin}@${reset}       
         ${blue_skin}@@@@${reset}   ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset}  ${blue_skin}@@@@@${reset}         
        ${blue_skin}@@${reset}   ${blue_skin}@@@@${reset} ${blue_skin}@@${reset} ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset}  ${blue_skin}@@@${reset}   ${blue_skin}@@${reset}        
         ${blue_skin}@${reset} ${blue_skin}@@${reset}  ${blue_skin}@@${reset}  ${purple}@@@@@ @@@@${gray}%@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset}  ${blue_skin}@@${reset}  ${blue_skin}@@ @${reset}         
           ${gold}@@@@@@@@@${reset} ${purple}@@@@@ @@ @@@@@@@@@@@@@@@@ @@ @ @@@@@${reset}${gold}@@@@@@@@@${reset}           
           ${blue_skin}@@@${reset}    ${blue_skin}@${reset} ${purple}@@@@@@@ @@@@@@@@@@@@@ @@@ @@ @ @@@@@@@@${reset}     ${blue_skin}@@@${reset}           
          ${blue_skin}@@@@${reset}   ${blue_skin}@@${reset} ${purple}@@@@@@ @ @@@ @@@@@@@@@@@@ @@  @@ @@@ @@@ @@${reset} ${blue_skin}@@@${reset}           
                      ${purple}@@@${reset}  ${blue_skin}@${reset} ${purple}@@@@ @@@@@@@@@${reset}    ${blue_skin}@${reset} ${blue_skin}@@${reset}  ${purple}@@@${reset}                      
                   ${blue_skin}@@@@${reset} ${blue_skin}@@${reset}   ${blue_skin}@${reset}  ${gold}@@@${reset}  ${gold}@@@@${reset}    ${blue_skin}@@${reset} ${blue_skin}@${reset} ${blue_skin}@@${reset}   ${blue_skin}@@@@${reset}                   
                   ${blue_skin}@${reset}          ${blue_skin}@@${reset}   ${blue_skin}@${reset} ${gold}@@@@${reset}  ${blue_skin}@@${reset} ${blue_skin}@@@${reset}         ${blue_skin}@${reset}                   
                              ${blue_skin}@@@@${reset}    ${blue_skin}@${reset}      ${blue_skin}@@@${reset}                              
                                      ${blue_skin}@${reset}                                       
EOF

# Substitute color variables in the art file
while IFS= read -r line; do
    line="${line//\$\{skin\}/$skin}"
    line="${line//\$\{hair\}/$hair}"
    line="${line//\$\{third_eye\}/$third_eye}"
    line="${line//\$\{blue_skin\}/$blue_skin}"
    line="${line//\$\{orange\}/$orange}"
    line="${line//\$\{gold\}/$gold}"
    line="${line//\$\{purple\}/$purple}"
    line="${line//\$\{white\}/$white}"
    line="${line//\$\{gray\}/$gray}"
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