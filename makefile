.PHONY: all clean

all: README.md

README.md:
	@echo "# Jeu de Devinette - Projet Unix" > README.md
	@echo "" >> README.md
	@echo "**Date de génération:** $$(date)" >> README.md
	@echo "" >> README.md
	@echo "**Nombre de lignes dans guessinggame.sh:** $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "## Description" >> README.md
	@echo "Ce projet est un jeu interactif où l'utilisateur doit deviner le nombre de fichiers dans le répertoire courant." >> README.md
	@echo "" >> README.md
	@echo "## Comment jouer" >> README.md
	@echo "Exécutez la commande: \`bash guessinggame.sh\`" >> README.md

clean:
	rm -f README.md
