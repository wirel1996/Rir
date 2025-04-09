##
# @example
# make up
# make console
# make test spec/models/offer_spec.rb
#
# AUTOCOMPLETE:
# add to ~/.bash_profile for autocomplete:
# complete -W "`([[ -r Makefile ]] && grep -oE '^[a-zA-Z0-9_-]+:([^=]|$)' Makefile || cat /dev/null) | sed 's/[^a-zA-Z0-9_-]*$//'`" make
# Do not forget to run `source ~/.bash_profile` after changing ~/.bash_profile

RUN_ARGS := $(wordlist 2, $(words $(MAKECMDGOALS)), $(MAKECMDGOALS))
DOCKER_COMPOSE_FILE := docker-compose.yml

help: #: display available commands for make
	@grep "#:" Makefile | grep -v "@grep" | sed "s/\([A-Za-z_ -]*\):.*#\(.*\)/$$(tput setaf 3)\1$$(tput sgr0)\2/g"

# empty rule for unknown targets
%:
	@:

ps: #: list containers
	docker-compose ps

up: #: build images before starting containers
	docker-compose -f $(DOCKER_COMPOSE_FILE) up

build: #: build images before starting containers
	docker-compose -f $(DOCKER_COMPOSE_FILE) build

up-daemon: #: start containers in detached mode
	docker-compose -f $(DOCKER_COMPOSE_FILE) up --build -d

down: #: stop containers
	docker-compose -f $(DOCKER_COMPOSE_FILE) down

down-remove: #: stop containers and remove local images
	docker-compose -f $(DOCKER_COMPOSE_FILE) down --rmi local

down-remove-all: #: stop containers and remove all images
	docker-compose -f $(DOCKER_COMPOSE_FILE) down --rmi all

web: #: run given command inside web container
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web $(RUN_ARGS)

shell: #: run bash inside web container
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web sh

rails: #: run given rails command
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web rails $(RUN_ARGS)

rake: #: run given rake command
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web rake $(RUN_ARGS)

console: #: run rails console
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web rails console

rubocop: #: run rubocop
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web bundle exec rubocop $(RUN_ARGS)

rubocop-fix: #: run rubocop
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web bundle exec rubocop -a $(RUN_ARGS)

rubocop-force-fix: #: run rubocop
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web bundle exec rubocop -A $(RUN_ARGS)

init: #: init database and run initial scripts
	docker-compose -f $(DOCKER_COMPOSE_FILE) run web rake db:drop db:create
	docker-compose -f $(DOCKER_COMPOSE_FILE) run web rake db:migrate db:seed

cache-clear: # rake tmp:cache:clear
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web rake tmp:cache:clear

db-migrate: #: rails db:migrate
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web rake db:migrate

db-rollback: #: rails db:rollback
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec web rake db:rollback

test-rake: #: run rake command in the TEST env
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec -e RAILS_ENV=test web rake $(RUN_ARGS)

test-db-migrate: #: (TEST) rails db:migraate
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec -e RAILS_ENV=test web rake db:migrate

test-db-load: #: (TEST) rails db:test:load
	docker-compose -f $(DOCKER_COMPOSE_FILE) exec -e RAILS_ENV=test web rake db:test:load

test-single-run: #: run tests in sequential mode or run a single test
	docker-compose -f $(DOCKER_COMPOSE_FILE) run -e RAILS_ENV=test web rspec --format=doc $(RUN_ARGS)

swaggerize:
	docker-compose -f ${DOCKER_COMPOSE_FILE} exec -e RAILS_ENV=test web bundle exec rake rswag:specs:swaggerize

annotate:
	docker-compose -f ${DOCKER_COMPOSE_FILE} exec web bundle exec annotate --models -i -p after

# aliases
db-test-load: test-db-load #: alias for test-db-load
sh: shell                  #: alias for shell
c: console                 #: alias for console
migrate: db-migrate        #: alias for db-migrate
test: test-single-run      #: alias for test-single-run
spring: test-spring-shell  #: alias for test-spring-shell

