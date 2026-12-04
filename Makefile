.PHONY: setup build test unit integration invariant ablation coverage gas harness deploy-local reproduce clean
export PATH := $(HOME)/.foundry/bin:$(PATH)

setup:
	 ./scripts/setup.sh
build:
	 forge build
test:
	 forge test
unit:
	 forge test --match-path 'test/unit/*' -vv
integration:
	 forge test --match-path 'test/integration/*' -vv
invariant:
	 forge test --match-path 'test/invariant/*'
ablation:
	 ./scripts/run_ablation_fuzz.sh
coverage:
	 forge coverage --report summary --no-match-coverage "(test|script)/" --ir-minimum
gas:
	 forge test --gas-report --no-match-path 'test/invariant/*'
harness:
	 python3 -m harness.scenarios
deploy-local:
	 ./scripts/deploy_local.sh
reproduce:
	 ./scripts/reproduce.sh
clean:
	 forge clean; rm -rf broadcast cache
