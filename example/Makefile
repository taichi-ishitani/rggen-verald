# The example: rggen-sample's block_0 and block_1 with AXI4-Lite, the RTL
# from rggen-veryl and the register model from rggen-verald, tested over
# verald-vip's AXI VIP on Veryl's simulator.
#
#   make generate         the RTL and the register models from rggen-sample
#   make                  every test (`make -k` goes on past a failure)
#   make BitBashTest      one test
#   make SEED=5           with a seed
#   make ARGS="--runtime-arg=VERALD_LOG_LEVEL=debug"
#                         with more runtime arguments

RGGEN_SAMPLE ?= ../../rggen-sample
RGGEN ?= rggen
TESTS := RalTest HwResetTest BitBashTest
VERYL ?= veryl +local

.PHONY: all generate clean $(TESTS)

all: $(TESTS)

generate:
	$(RGGEN) --plugin rggen-veryl --plugin ../lib/rggen/verald.rb \
		--enable veryl,verald -c config.yml -o src \
		$(RGGEN_SAMPLE)/block_0.yml $(RGGEN_SAMPLE)/block_1.yml

$(TESTS):
	$(VERYL) test $(if $(SEED),--seed $(SEED)) --runtime-arg=VERALD_TESTNAME=$@ $(ARGS)

clean:
	$(VERYL) clean
	cargo clean
