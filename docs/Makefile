TYPST ?= typst
FONT ?= Times New Roman
BUILD_DIR := build

.PHONY: all tz tz-title tz-body threat-model report-zt watch-tz clean

all: tz threat-model report-zt

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

tz: $(BUILD_DIR)
	$(TYPST) compile --root . --input font="$(FONT)" tz/main.typ $(BUILD_DIR)/tz.pdf

tz-title: $(BUILD_DIR)
	$(TYPST) compile --root . --input mode=title --input font="$(FONT)" tz/main.typ $(BUILD_DIR)/tz-title.pdf

tz-body: $(BUILD_DIR)
	$(TYPST) compile --root . --input mode=body --input font="$(FONT)" tz/main.typ $(BUILD_DIR)/tz-body.pdf

threat-model: $(BUILD_DIR)
	$(TYPST) compile --root . --input font="$(FONT)" threat-model/main.typ $(BUILD_DIR)/threat-model.pdf

report-zt: $(BUILD_DIR)
	$(TYPST) compile --root . --input font="$(FONT)" report-zt/main.typ $(BUILD_DIR)/report-zt.pdf

watch-tz: $(BUILD_DIR)
	$(TYPST) watch --root . --input font="$(FONT)" tz/main.typ $(BUILD_DIR)/tz.pdf

clean:
	rm -rf $(BUILD_DIR)
