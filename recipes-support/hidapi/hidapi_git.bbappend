# libmanette 1.0's HID backend (manette-hid-backend.c) uses the hidapi >= 0.13.0
# device-info API: hid_get_device_info(), struct hid_device_info.bus_type, and
# the HID_API_BUS_* enum. The default recipe ships 0.11.2, which lacks all of
# these, so libmanette fails to compile. Bump to 0.14.0.
#
# 0.14.0 still ships the autotools build (configure.ac/bootstrap), so the base
# recipe's "inherit autotools" is unchanged. The hidapi API is additive across
# 0.11 -> 0.14 (only new functions added), so existing consumers (libsdl2,
# libsigrok) keep building against the same symbols.
SRCREV = "d3013f0af3f4029d82872c1a9487ea461a56dee4"
PV = "0.14.0"
