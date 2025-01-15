.PHONY: dev_db prod_db

dev_db:
	bash -c "./scripts/ssh.sh dev"

prod_db:
	bash -c "./scripts/ssh.sh prod"