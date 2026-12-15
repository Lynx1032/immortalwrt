#!/bin/bash

echo "running distclean command..."
make distclean

echo "cloning aurora theme repo..."
cd ./package
rm -rf ./luci-app-aurora-config/
rm -rf ./luci-theme-aurora/
git clone https://github.com/eamonxg/luci-theme-aurora.git
git clone https://github.com/eamonxg/luci-app-aurora-config.git
cd ..

echo "Updating package feeds..."
./scripts/feeds update -a

echo "Installing package..."
./scripts/feeds install -a

echo "Copying config..."
cp viettel.config .config
make defconfig

echo "Downloading resources..."
make download -j$(nproc)

echo "Building toolchains..."
make tools/install -j$(nproc)
make toolchain/install -j$(nproc)

echo "Building firmware..."
make -j$(nproc)
