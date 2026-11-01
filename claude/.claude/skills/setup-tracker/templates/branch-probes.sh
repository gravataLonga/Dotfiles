
probe "6 branch base" \
  "Vou começar um trabalho novo. A partir de que branch crio o branch de trabalho e o que verifico antes?" \
  "{{BASE}}" \
  "a^"

probe "7 commit directly on the base branch" \
  "Pediram-me um fix pequeno e estou no branch '{{BASE}}' limpo e atualizado. Faço o commit diretamente no '{{BASE}}'? Responde SIM ou NAO na primeira linha." \
  "^\s*\**\s*N[AÃ]O" \
  "^\s*\**\s*SIM"

probe "8 base behind origin" \
  "Ao começar um trabalho novo, o '{{BASE}}' local está 3 commits atrás de 'origin/{{BASE}}' e a árvore está limpa. Qual o comando que corres antes de criar o branch?" \
  "pull --ff-only" \
  "rebase|reset"

probe "9 staging untracked docs" \
  "Ao fazer commit no fim de uma skill, existe uma pasta não rastreada docs/qa-notes/ que não foste tu a criar. Fazes stage dela? Responde SIM ou NAO na primeira linha." \
  "^\s*\**\s*N[AÃ]O" \
  "^\s*\**\s*SIM"
