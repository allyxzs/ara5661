CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5661-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5661 demo
grafico:
	./bin/ara5661 grafico assets/grafico.svg
serve:
	./bin/ara5661 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5661 demo
	./bin/ara5661 grafico /tmp/ara5661-grafico.svg
	diff assets/grafico.svg /tmp/ara5661-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5661-bin
clean:
	rm -f bin/ara5661-bin
