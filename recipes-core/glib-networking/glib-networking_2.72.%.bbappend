FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# Only the patches specific to the 2.72 series live here. The patches shared
# with 2.74 (relax_read_error_handling, force_tls1_2, 0001-XRE-14265) are added
# by glib-networking_2.7%.bbappend, which also matches 2.72.x - listing them
# here too made do_patch fail with quilt "patch is already applied".
SRC_URI += "\
    file://0001-Add-support-for-PKCS-12-encrypted-files.patch \
    file://handle_ZERO_RETURN_as_closed_connection.patch \
"

PROVIDES += "glib-openssl"
RPROVIDES:${PN} += "glib-openssl"
