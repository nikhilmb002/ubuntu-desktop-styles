#!/bin/sh
cd "$(dirname "$0")"
dpkg-deb --root-owner-group --build pkg space-glass_1.0.0_all.deb
