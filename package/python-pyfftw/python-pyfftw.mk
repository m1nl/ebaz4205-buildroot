################################################################################
#
# python-pyfftw
#
################################################################################

PYTHON_PYFFTW_VERSION = 0.15.1
PYTHON_PYFFTW_SOURCE = pyfftw-$(PYTHON_PYFFTW_VERSION).tar.gz
PYTHON_PYFFTW_SITE = https://files.pythonhosted.org/packages/f2/2d/e38439b7f937e8bf91a9ff2b8d9713d0d8e64e980fc00e8d1945b8a5b74b
PYTHON_PYFFTW_SETUP_TYPE = setuptools
PYTHON_PYFFTW_LICENSE = BSD
PYTHON_PYFFTW_LICENSE_FILES = LICENSE
PYTHON_PYFFTW_BUILD_OPTS = --skip-dependency-check

PYTHON_PYFFTW_DEPENDENCIES += \
    host-python-cython \
    host-python-numpy \
    python3 \
    python-numpy

$(eval $(python-package))
