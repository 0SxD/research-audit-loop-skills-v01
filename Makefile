.PHONY: verify package release clean help

help:
	@echo "Targets:"
	@echo "  verify    Run privacy and conformance gate (scripts/verify_self.sh)"
	@echo "  package   Pack the text bundle for drag-and-drop hosts"
	@echo "  release   Tag a release (usage: make release VERSION=0.1.0)"
	@echo "  clean     Remove dist/ artifacts"

verify:
	bash scripts/verify_self.sh

package: verify
	bash scripts/pack_text_bundle.sh

release: verify
	@if [ -z "$(VERSION)" ]; then echo "Usage: make release VERSION=0.1.0"; exit 2; fi
	git tag -a "v$(VERSION)" -m "Release v$(VERSION)"
	@echo "Tagged v$(VERSION). Run 'git push --tags' to publish."

clean:
	rm -rf dist/
