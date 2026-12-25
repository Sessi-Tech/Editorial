# ---------------------------------------------------------------
# Compilation des manuels Typst -> PDF
#   make                  tous les tomes, toutes les variantes (9 PDF)
#   make t3               les 3 PDF du tome 3
#   make cours            le livre de cours de tous les tomes
#   make watch T=t3-cm1-cm2 V=cours    recompile à chaque sauvegarde
#   make PDFOPTS="--pdf-standard a-2b"  PDF/A pour l’archivage
#   make fonts | make clean | make help
# ---------------------------------------------------------------
TYPST     ?= typst
BUILD     := build
FONTS     := fonts
PDFOPTS   ?=
TOMES     := t1-ci-cp t2-ce1-ce2 t3-cm1-cm2
VARIANTES := cours cahier guide
LIBS      := $(wildcard lib/*.typ)

T ?= t3-cm1-cm2
V ?= cours

court = $(firstword $(subst -, ,$(1)))

PDFS := $(foreach t,$(TOMES),$(foreach v,$(VARIANTES),$(BUILD)/$(t)-$(v).pdf))

.PHONY: all help watch fonts clean $(VARIANTES) $(foreach t,$(TOMES),$(call court,$(t)))

all: $(PDFS)

# Dépendances : tout fichier du tome + la bibliothèque commune
$(foreach t,$(TOMES),$(eval SRC_$(t) = $$(shell find tomes/$(t) -type f ! -name '*.pdf' | sed 's/ /\\ /g')))

# Une règle par (tome, variante)
define REGLE
$(BUILD)/$(1)-$(2).pdf: tomes/$(1)/$(2).typ $$(SRC_$(1)) $$(LIBS)
	@mkdir -p $(BUILD)
	$(TYPST) compile --root . --font-path $(FONTS) $(PDFOPTS) $$< $$@
endef
$(foreach t,$(TOMES),$(foreach v,$(VARIANTES),$(eval $(call REGLE,$(t),$(v)))))

# Raccourcis : make t3
define RACCOURCI_TOME
$(call court,$(1)): $(foreach v,$(VARIANTES),$(BUILD)/$(1)-$(v).pdf)
endef
$(foreach t,$(TOMES),$(eval $(call RACCOURCI_TOME,$(t))))

# Raccourcis : make cours / cahier / guide
define RACCOURCI_VARIANTE
$(1): $(foreach t,$(TOMES),$(BUILD)/$(t)-$(1).pdf)
endef
$(foreach v,$(VARIANTES),$(eval $(call RACCOURCI_VARIANTE,$(v))))

watch:
	@mkdir -p $(BUILD)
	$(TYPST) watch --root . --font-path $(FONTS) $(PDFOPTS) tomes/$(T)/$(V).typ $(BUILD)/$(T)-$(V).pdf

fonts:
	$(TYPST) fonts --font-path $(FONTS)

clean:
	rm -rf $(BUILD)

help:
	@sed -n '2,9p' Makefile
