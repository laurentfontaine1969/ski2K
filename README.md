# Ski — Commodore 64

Version assembleur 6502 avec ACME, pour Commodore 64. Le programme charge à `$0801` et démarre par `RUN` (ou `SYS 2061`). Le PRG assemblé est inférieur à 2028 octets.

- Joystick sur le port 2 : gauche/droite pour déplacer le skieur.
- Un skieur et trois sapins sont affichés en sprites VIC-II.
- Le décor neigeux défile en diagonale grâce au scroll fin horizontal et vertical. Les sapins remontent en glissant vers la gauche ; une collision termine la partie.

Assemblage : `acme -f cbm ski.asm` (produit `ski.prg`).