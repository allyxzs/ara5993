CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5993-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5993 demo
grafico:
	./bin/ara5993 grafico assets/grafico.svg
serve:
	./bin/ara5993 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5993 demo
	./bin/ara5993 grafico /tmp/ara5993-grafico.svg
	diff assets/grafico.svg /tmp/ara5993-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5993-bin
clean:
	rm -f bin/ara5993-bin
