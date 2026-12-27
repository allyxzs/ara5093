CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5093-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5093 demo
grafico:
	./bin/ara5093 grafico assets/grafico.svg
serve:
	./bin/ara5093 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5093 demo
	./bin/ara5093 grafico /tmp/ara5093-grafico.svg
	diff assets/grafico.svg /tmp/ara5093-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5093-bin
clean:
	rm -f bin/ara5093-bin
