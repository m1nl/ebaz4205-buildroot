#!/bin/sh
# args from BR2_ROOTFS_POST_SCRIPT_ARGS
# $2    board name
INSTALL=install
TARGET=arm-buildroot-linux-gnueabihf

grep -q "tty0" "${TARGET_DIR}/etc/inittab" || sed -i '/GENERIC_SERIAL/a\
\
# Setup framebuffer terminal\
::respawn:/sbin/getty -n -l /bin/autologin 0 tty0' "${TARGET_DIR}/etc/inittab"

# Mount mmcblk0p3 as /data
# Replace earlier entries on incremental builds as well.
sed -i '/^[[:space:]]*\/dev\/mmcblk0p3[[:space:]]/d' "${TARGET_DIR}/etc/fstab"
printf '%s\n' '/dev/mmcblk0p3 /data auto rw,noatime 0 0' >> "${TARGET_DIR}/etc/fstab"

BOARD_DIR="$(dirname $0)"
BOARD_NAME="$(basename ${BOARD_DIR})"
BUILD=`grep device-fw ${BOARD_DIR}/VERSIONS | cut -d ' ' -f 2`

mkdir -p ${TARGET_DIR}/data

${INSTALL} -D -m 0644 ${BOARD_DIR}/input-event-daemon.conf ${TARGET_DIR}/etc/
${INSTALL} -D -m 0644 ${BOARD_DIR}/interfaces ${TARGET_DIR}/etc/network/
${INSTALL} -D -m 0644 ${BOARD_DIR}/libiio.ini ${TARGET_DIR}/etc/
${INSTALL} -D -m 0644 "${BOARD_DIR}/filesystems" "${TARGET_DIR}/etc/filesystems"

${INSTALL} -D -m 0755 ${BOARD_DIR}/S15watchdog ${TARGET_DIR}/etc/init.d/
${INSTALL} -D -m 0755 ${BOARD_DIR}/S21misc ${TARGET_DIR}/etc/init.d/
${INSTALL} -D -m 0755 ${BOARD_DIR}/S99iiod ${TARGET_DIR}/etc/init.d/

${INSTALL} -D -m 0755 ${BOARD_DIR}/autologin ${TARGET_DIR}/bin/

${INSTALL} -D -m 0644 ${BOARD_DIR}/vimrc ${TARGET_DIR}/root/.vimrc
