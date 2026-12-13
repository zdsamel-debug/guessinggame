.PHONY: all README.md

all: README.md

README.md: guessinggame.sh Makefile
	@{ \
		printf '# Guessing Game\n\n'; \
		printf 'Generated: %s\n\n' "$$(date '+%Y-%m-%d %H:%M:%S %Z')"; \
		printf 'Lines of code in guessinggame.sh: %s\n' "$$(wc -l < guessinggame.sh | tr -d '[:space:]')"; \
	} > README.md
