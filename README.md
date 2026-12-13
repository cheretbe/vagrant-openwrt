# Packer template for building OpenWRT vagrant boxes

* https://downloads.openwrt.org/
* https://openwrt.org/docs/guide-user/virtualization/virtualbox-vm
* https://www.vagrantup.com/
* https://packer.io/
* https://www.virtualbox.org/
* https://libvirt.org/drvqemu.html
* Based on https://github.com/vladimir-babichev/vagrant-openwrt-box

#### Boxes

HCP Vagrant (vagrantcloud.com) shuts down on 2026-12-31, so the `cheretbe/openwrt-25` and
`cheretbe/openwrt-24` boxes will no longer be available there. Build them locally (`task --list`) or
serve them from your own registry and set `config.vm.box_server_url` to it.

#### Publishing

`task publish` uploads a built box over ssh (rsync) to a self-hosted static Vagrant registry and
updates its catalog. Copy `.env.example` to `.env` and set the registry host, data directory and
URL. The ssh agent must hold a key for a user with write access to the data directory.
Use `task publish -- --dry-run` to check what would be published.

#### Usage example

* [examples/isp-router-client](examples/isp-router-client) — multi-VM setup with an OpenWRT 25 router routing between an upstream ISP gateway (WAN) and a LAN client
