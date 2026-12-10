TYPST ?= typst
BUILD_DIR := build

.PHONY: all tz tz-title tz-body threat-model report-zt watch-tz clean

all: tz threat-model report-zt

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

tz: $(BUILD_DIR)
	$(TYPST) compile --root . tz/main.typ $(BUILD_DIR)/tz.pdf

tz-title: $(BUILD_DIR)
	$(TYPST) compile --root . --input mode=title tz/main.typ $(BUILD_DIR)/tz-title.pdf

tz-body: $(BUILD_DIR)
	$(TYPST) compile --root . --input mode=body tz/main.typ $(BUILD_DIR)/tz-body.pdf

threat-model: $(BUILD_DIR)
	$(TYPST) compile --root . threat-model/main.typ $(BUILD_DIR)/threat-model.pdf

report-zt: $(BUILD_DIR)
	$(TYPST) compile --root . report-zt/main.typ $(BUILD_DIR)/report-zt.pdf

watch-tz: $(BUILD_DIR)
	$(TYPST) watch --root . tz/main.typ $(BUILD_DIR)/tz.pdf

clean:
	rm -rf $(BUILD_DIR)
