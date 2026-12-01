.PHONY: install uninstall package test validate clean

install:
	./scripts/install.sh

uninstall:
	./scripts/uninstall.sh

package:
	./scripts/build-release.sh

test:
	node tests/test-time.js
	node tests/test-weather.js

validate:
	python3 -c 'import json, xml.etree.ElementTree as ET; json.load(open("package/metadata.json", encoding="utf-8")); ET.parse("package/contents/config/main.xml"); print("metadata.json and main.xml are valid")'

clean:
	rm -rf dist
