CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4742-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4742 demo
grafico:
	./bin/ara4742 grafico assets/grafico.svg
serve:
	./bin/ara4742 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4742 demo
	./bin/ara4742 grafico /tmp/ara4742-grafico.svg
	diff assets/grafico.svg /tmp/ara4742-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4742-bin
clean:
	rm -f bin/ara4742-bin
