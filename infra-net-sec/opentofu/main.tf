# ===========================================================================
# main.tf - rack01: the "phisical rack" that hosts our ContainerLab topology
# ===========================================================================
# Design prnciples:
#   1. Fully declarative. no manual steps in Proxmox, no shell scripts
#   2. The golden image is downloaded ONCE and reused by every rack
#   3. Each rack is an independent VM Imported disk), NOT a clone/template
#      Destroying rack01 never affects the golden image or future racks
# ===========================================================================
#
