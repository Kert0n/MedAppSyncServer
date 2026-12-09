TYPST ?= typst
BUILD_DIR := build

.PHONY: tz tz-title tz-body watch-tz clean

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

tz: $(BUILD_DIR)
	$(TYPST) compile --root . tz/main.typ $(BUILD_DIR)/tz.pdf

tz-title: $(BUILD_DIR)
	$(TYPST) compile --root . --input mode=title tz/main.typ $(BUILD_DIR)/tz-title.pdf

tz-body: $(BUILD_DIR)
	$(TYPST) compile --root . --input mode=body tz/main.typ $(BUILD_DIR)/tz-body.pdf

watch-tz: $(BUILD_DIR)
	$(TYPST) watch --root . tz/main.typ $(BUILD_DIR)/tz.pdf

clean:
	rm -rf $(BUILD_DIR)
