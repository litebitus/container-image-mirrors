.PHONY: mirrored-images

MOTO_SOURCE_IMAGE = docker.io/motoserver/moto:5.2.6
MOTO_IMAGE = ghcr.io/litebitus/motoserver/moto:5.2.6

mirrored-images:
	@echo "$(MOTO_SOURCE_IMAGE) $(MOTO_IMAGE)"
