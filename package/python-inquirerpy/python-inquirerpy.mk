################################################################################
#
# python-inquirerpy
#
################################################################################
PYTHON_INQUIRERPY_VERSION = 0.3.4
PYTHON_INQUIRERPY_SOURCE = InquirerPy-$(PYTHON_INQUIRERPY_VERSION).tar.gz
PYTHON_INQUIRERPY_SITE = https://files.pythonhosted.org/packages/64/73/7570847b9da026e07053da3bbe2ac7ea6cde6bb2cbd3c7a5a950fa0ae40b
PYTHON_INQUIRERPY_SETUP_TYPE = poetry
PYTHON_INQUIRERPY_LICENSE = MIT
PYTHON_INQUIRERPY_LICENSE_FILES = LICENSE

$(eval $(python-package))
