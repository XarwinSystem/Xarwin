# version.nix - PureDarwin's versions, in release file names and the system's SystemVersion.plist
#
# release: PureDarwin's own version, the year and month it ships (a hotfix is 2026.12.1), the one people see
# version: the macOS version the system is compatible with, the one applications check
# build:   the macOS build that goes with it
#
# Xarwin fields (xarwin-*.1, 2026-12-29): the product name and version shown in SystemVersion.plist,
# loginwindow and About. ProductVersion and ProductBuildVersion stay at the Darwin/macOS values so
# applications built for macOS 26.5 keep finding what they expect.
# Copyright (c) 2026 The PureDarwin Project and Xarwin contributors, SPDX-License-Identifier: MPL-2.0 OR BSD-2-Clause
{
  release = "2026.12.1";
  version = "26.5";
  build = "25F74";

  productName = "Xarwin";
  productRelease = "1.0";
  productCopyright = "1983-2026 PureDarwin and Xarwin contributors. Darwin is a trademark of Apple Inc.";
}
