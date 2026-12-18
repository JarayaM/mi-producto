#!/usr/bin/env bash
# Cuenta temas del análisis de feedback sobre C01–C109.
# Uso: bash 2026-12-18-1300-feedback-alternativas-cava.sh 2026-12-18-1300-feedback-alternativas-cava.tsv
# Una entrada cuenta una vez por parte (máx. 2 partes por entrada).
# "a favor" = tipo praise; "en contra" = complaint, bug, usability o request.
f="$1"
echo "== Total de entradas y por fuente =="
awk -F'\t' 'NR>1{n++; s[$2]++} END{print "total", n; for(k in s) print k, s[k]}' "$f"
echo
echo "== Por parte: entradas, % de 109, por fuente, a favor / en contra =="
awk -F'\t' '
NR>1{
  np=split($3,p,","); nt=split($4,t,",")
  fav=0; con=0
  for(i=1;i<=nt;i++){ if(t[i]=="praise") fav=1; else con=1 }
  for(i=1;i<=np;i++){
    k=p[i]; n[k]++; src[k","$2]++
    if(fav) F[k]++; if(con) C[k]++
    for(j=1;j<=nt;j++) ty[k","t[j]]++
  }
  tot++
}
END{
  split("ComplaintsBoard AppStore justuseapp Foros",S," ")
  split("praise complaint bug usability request",T," ")
  for(k in n){
    line=sprintf("%-12s %3d  %5.1f%%  |", k, n[k], 100*n[k]/tot)
    for(i=1;i<=4;i++) line=line sprintf(" %s:%d", S[i], src[k","S[i]]+0)
    line=line sprintf("  | a_favor:%d en_contra:%d |", F[k]+0, C[k]+0)
    for(i=1;i<=5;i++) line=line sprintf(" %s:%d", T[i], ty[k","T[i]]+0)
    print line
  }
}' "$f" | sort -k2 -nr
