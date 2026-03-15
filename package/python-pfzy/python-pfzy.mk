################################################################################
#
# python-pfzy
#
################################################################################
PYTHON_PFZY_VERSION = 0.3.4
PYTHON_PFZY_SOURCE = pfzy-$(PYTHON_PFZY_VERSION).tar.gz
PYTHON_PFZY_SITE = https://files.pythonhosted.org/packages/d9/5a/32b50c077c86bfccc7bed4881c5a2b823518f5450a30e639db5d3711952e
PYTHON_PFZY_SETUP_TYPE = poetry
PYTHON_PFZY_LICENSE = MIT
PYTHON_PFZY_LICENSE_FILES = LICENSE

$(eval $(python-package))
