# ---------------------------------------------------------------
# Compilation des manuels Typst -> PDF
#   make                  tous les tomes, toutes les variantes (9 PDF)
#   make tome-03          les 3 PDF du tome 3 (alias : make t3)
#   make cours            le livre de cours de tous les tomes
#   make watch T=tome-03 V=cours    recompile à chaque sauvegarde
#   make PDFOPTS="--pdf-standard a-2b"  PDF/A pour l’archivage
#   make fonts | make clean | make help
# ---------------------------------------------------------------
TYPST     ?= typst
BUILD     := build
FONTS     := fonts
PDFOPTS   ?=
TOMES     := tome-01 tome-02 tome-03
VARIANTES := cours cahier guide
LIBS      := $(wildcard lib/*.typ)

T ?= tome-03
V ?= cours

PDFS := $(foreach t,$(TOMES),$(foreach v,$(VARIANTES),$(BUILD)/$(t)-$(v).pdf))

.PHONY: all help watch fonts clean $(VARIANTES) $(TOMES) t1 t2 t3

all: $(PDFS)

# Dépendances : tout fichier du tome (hors PDF) + la bibliothèque commune
$(foreach t,$(TOMES),$(eval SRC_$(t) = $$(shell find $(t) -type f ! -name '*.pdf' | sed 's/ /\\ /g')))

# Une règle par (tome, variante)
define REGLE
$(BUILD)/$(1)-$(2).pdf: $(1)/$(2).typ $$(SRC_$(1)) $$(LIBS)
	@mkdir -p $(BUILD)
	$(TYPST) compile --root . --font-path $(FONTS) $(PDFOPTS) $$< $$@
endef
$(foreach t,$(TOMES),$(foreach v,$(VARIANTES),$(eval $(call REGLE,$(t),$(v)))))

# Raccourcis : make tome-03 (et alias t3)
define RACCOURCI_TOME
$(1): $(foreach v,$(VARIANTES),$(BUILD)/$(1)-$(v).pdf)
endef
$(foreach t,$(TOMES),$(eval $(call RACCOURCI_TOME,$(t))))
t1: tome-01
t2: tome-02
t3: tome-03

# Raccourcis : make cours / cahier / guide
define RACCOURCI_VARIANTE
$(1): $(foreach t,$(TOMES),$(BUILD)/$(t)-$(1).pdf)
endef
$(foreach v,$(VARIANTES),$(eval $(call RACCOURCI_VARIANTE,$(v))))

watch:
	@mkdir -p $(BUILD)
	$(TYPST) watch --root . --font-path $(FONTS) $(PDFOPTS) $(T)/$(V).typ $(BUILD)/$(T)-$(V).pdf

fonts:
	$(TYPST) fonts --font-path $(FONTS)

clean:
	rm -rf $(BUILD)

help:
	@sed -n '2,9p' Makefile
