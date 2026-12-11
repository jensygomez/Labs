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
# ---------------------------------------------------------------------------
# RESOURCE 1: Golden image - Debian 12 cloud image
# ---------------------------------------------------------------------------
# This resorce is idempotent by design:
#   - If the file already exits on the datastore, Proxmox skips the download
#   - If you wipe Proxmox and run 'tofu apply', it downloads again automaticall
# The Proxmox node itself performs the download (API call), so no SSH,
# no local-exec, no wget on your Parrot laptop is involved
# 
# NOTE on content_type: we use "iso" even though this is a qcow2 file
# The newer "import" content type requires extra datastore configuration
# "iso" works everywhere and 'import_from' accepts it without issues
resource "proxmox_virtual_enviroment_download_file" "debian12_golden" {
  node_name      = "infra"
  datastore_id   = "local" # 'local' is the directory storage (/var/lib/vz)
  content_type   = "iso"   # lands in /var/lib/vz/template/iso/

  url            = "https://cloud.debian.org/images/cloud/bookworm/latest/debian-12-generic-amd64.qcow2"
  file_name      = "debian-12-generic-amd64.qcow2" # pin the name, do not let it be derived
  
}
