Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260733;
	b=DYDIsPEJhK1k6/OLI3KGuacs3xJRC73GsOAFur1E5Pw2sRCrN7cz2YJeecFlcRbOM/or
	 yRKtvsjXq8Ny3WB9rUYCYPox33u05PlvBWeve2pUfT7KQQD93TD0hq1llB/UsQ6s4adPu
	 6nx3znoR0vNHkXij4/6/BhTPgIVEHIb8jKTKQxZNF3GLZslRMcDdEkyIwxYs6QiZ0EDXb
	 vn4Ib/CYvMM1h12j13SzO3RtF9QU6ushJHmgqHXugKvkVMqAhezoLzhXOVYaATlpObnC/
	 AxZJkneYQVp0zSde7dMYc/dN96jkqNIP3c08k8DsKLAdK7CX59pQQT+H/juCT+OJczg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260733;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Z3fz8hDpWnYRWqb7o8LW0PXERC1OvFEIwGHtqmw5pMw=;
	b=E9nr7lSlKG5gHtaT+XT8K5AEyPVKYR2jJhCLxG2bEoD4S8jaCLgVY+C4+rE6A4sid0uD
	 KeUTWGsPPaCnWH86UhzkT9/2JsZFQN+/j66sfryMFZVYUzmQG+Cq6Fu8ioB4RW+s6xn8G
	 klz6IpNJDkyMOlH0EaRvyByqdr0BLUZcUzReL/T0dKcnfV9LaYrfgl372M+u9XxSlxpk4
	 o6RpvQ/jRcCZFgpbOPGXJlRAf+Re/4/lkYCcH065IZGndO+GopCWe4gGzXGaVt6ErziiJ
	 p52+XMPWo57q1yAa+M3IDt7jC56xEK54LuokX8DY9LPM0YdwnPUAi4F5BbpM5aXFtuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jo4IyFMg;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1332B606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 04:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1332B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jo4IyFMg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798260731; x=1829796731;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Z3fz8hDpWnYRWqb7o8LW0PXERC1OvFEIwGHtqmw5pMw=;
  b=jo4IyFMgPNS4KMw5fPjvLfnR/EovpuZrkdzymXphvCzoRSVbT4cnAY/b
   faUYeUcNk5RHEXoa9hHAIwk2dQVgofGt0WrNPgppwmp3R9FVFPq2uzFF4
   h6697BSHsLn51pFESDyqaLaLitruBoYWH2Gf616rdQ82GkOssoVQDmy7Y
   sw73Hy0FEOVvP6A734/Zfe0JXOG69IG+itjKT1Kx9JEpTot4gHBmLU3sk
   LIhkZvJxvBtrtvxXYQCqliAG2JfdmVC5/KMphEXj/+HHYKVm/w3sPN8Eh
   KFQxubb61b2ZtAaY3C5DqS06A2+hgoNWc3WFUs0R2ivcBUve3Wf/XNzxF
   g==;
X-CSE-ConnectionGUID: fG+9qMaiT/qpC0U/uaaNPQ==
X-CSE-MsgGUID: IwLGDxrkT8yTc2f6bn7WkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7161349"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7161349"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 20:52:10 -0800
X-CSE-ConnectionGUID: MHQZHnOpQjGkuVlse4Wwmg==
X-CSE-MsgGUID: J6BR3DXnQqCawsVz6pER7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="21477401"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 25 Dec 2026 20:52:09 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhJlH-000000002nr-0XwC;
	Sat, 26 Dec 2026 04:52:07 +0000
Date: Sat, 26 Dec 2026 05:51:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY support
Message-ID: <20261226055003.ZGS3c3UK-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261225044953.2099654-1-cheng.li@amlogic.com>
References: <20261225044953.2099654-1-cheng.li@amlogic.com>
TO: Cheng Li <cheng.li@amlogic.com>
TO: vkoul@kernel.org
TO: neil.armstrong@linaro.org
TO: mani@kernel.org
TO: robh@kernel.org
TO: krzk+dt@kernel.org
TO: conor+dt@kernel.org
TO: khilman@baylibre.com
TO: jbrunet@baylibre.com
TO: martin.blumenstingl@googlemail.com
TO: maarten.lankhorst@linux.intel.com
TO: mripard@kernel.org
TO: tzimmermann@suse.de
TO: airlied@gmail.com
TO: simona@ffwll.ch
CC: linux-phy@lists.infradead.org
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-amlogic@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: dri-devel@lists.freedesktop.org
CC: cheng.li@amlogic.com

Hi Cheng,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Cheng-Li/dt-bindings-phy-Add-bindings-for-the-Amlogic-Meson-CVBS-DAC/20261225-044153
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/20261225044953.2099654-1-cheng.li%40amlogic.com
patch subject: [PATCH 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY support
:::::: branch date: 20 hours ago
:::::: commit date: 20 hours ago
config: arm64-randconfig-r2308-20261225 (https://download.01.org/0day-ci/archive/20261226/20261226055003.ZGS3c3UK-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226055003.ZGS3c3UK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261226055003.ZGS3c3UK-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
