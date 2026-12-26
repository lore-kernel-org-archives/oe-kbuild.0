Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310791;
	b=doufwnLSgj88ZQUAV+2jhrFDUYGCihTMBJxV4C0jsDxpf26W6gOAIlLwk74PVwfFekr9
	 cwlvDiAJmUqdn0wzhuPSVfI+oCY6uQJxLh0KWfWRY4O+JiSyIzelJsZ4rTLJ7p3pNZne0
	 gfAOVrMYS5Kx0vhkS6ZbGxK0q21xBwqjxe2pxb7+MqkdhAnataat9DNVdgrEIfuZVxZ1/
	 6quQoLVXLnLePCG5vghiMTiXj7AbARWVE6iry4O20z7SwvtrnXSZdub+Ga7na6UjkXBlo
	 Z8COk5ORdmePq/qCQzLQPOgTEuJuKsDdM1An56QMZ0CgNcG8HPOIsuMRu9JgXIYYDDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310791;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=WHrAIbTWBPcP8Jm1lUw6NUvclWDr76bjsQGZB8N08e8=;
	b=mQWPhldj3S1xcz6/rintLLRla1I8QrEZqFaVrF07bsR0FTLRCEr1qhx2kj9uKIRsSFy8
	 GeDgU68atSeFbNzT2P84bamnHumbBpnXfr1AcdRN1RJUYmLeTUrTAVeT+KseKwJ1n6Hp5
	 sG7hWKOtFBEdNhxgvY9R4cQkL4+Xd5O95D0ZF7eWDnXkLwJexeFMNoaQSUw4fIfjqo1NV
	 npEnJ/2m3eWvQudIFt3rOv02zW5P+Wp5HSIZ2tOqa15F1K8I2S8E7/xr3OO+LIPHRgcH1
	 higAbpH2s67YoxCAscvc9no437a+w1g9d5lpQ5Ne6+LqiaLsI2IXHnwC6i7G9eethGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hI5NJxVR;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84D2606A31F
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 18:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D84D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hI5NJxVR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798310790; x=1829846790;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=WHrAIbTWBPcP8Jm1lUw6NUvclWDr76bjsQGZB8N08e8=;
  b=hI5NJxVRojjfkY+9qKBxso546fs53Wsx9GtbOJcVsZYPXH1iF7yzSMrI
   rmLnBsz6YMhGn8PJIZXindzzVWbMDmi4zLJOpqxRxRyX4eOEpbNtteZ6i
   XIZSExXHl8e438o5jisiUjv1xq1MZCPFNsepfIZZqV9TqWBbVqqyXUbiQ
   6TV51tN0oOMynSLCY5M1iDivuG/tlvDWXzHVQagbPcml3jbjkoCZVZj1o
   Q+UbVaY3zNihgymW1ufZsrcl8/Z4w7D8id1CvE2gEEEItCwgi67h2oWPJ
   3JU7dXqG3Mg5ud8p52LcsNafRYfUmKMwzmvppQ7DcziMYxkkUNMXZrcUC
   w==;
X-CSE-ConnectionGUID: /fomnVXeSNSZOV5eetfjig==
X-CSE-MsgGUID: wVjbBo+CTrSPvfSHJZASjg==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7277444"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7277444"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 10:46:29 -0800
X-CSE-ConnectionGUID: whCg+pLvRQOQykyc9EqDdg==
X-CSE-MsgGUID: Vjjz0uOLTrSJiKbzSeve2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="19781944"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 26 Dec 2026 10:46:28 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhWmf-0000000033V-3QaW;
	Sat, 26 Dec 2026 18:46:25 +0000
Date: Sat, 26 Dec 2026 19:46:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 6/6] arm64: dts: amlogic: gx: add CVBS DAC PHY support
Message-ID: <20261226193922.ALXNrfN2-lkp@intel.com>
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
In-Reply-To: <20261225045637.2132964-1-cheng.li@amlogic.com>
References: <20261225045637.2132964-1-cheng.li@amlogic.com>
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
patch link:    https://lore.kernel.org/r/20261225045637.2132964-1-cheng.li%40amlogic.com
patch subject: [PATCH 6/6] arm64: dts: amlogic: gx: add CVBS DAC PHY support
:::::: branch date: 34 hours ago
:::::: commit date: 34 hours ago
config: arm64-randconfig-r2308-20261225 (https://download.01.org/0day-ci/archive/20261226/20261226193922.ALXNrfN2-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226193922.ALXNrfN2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261226193922.ALXNrfN2-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-hub.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-hub.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-hub.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-hub.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-hub.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-hub.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-hub.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nexbox-a95x.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nexbox-a95x.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nexbox-a95x.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nexbox-a95x.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nexbox-a95x.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nexbox-a95x.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nexbox-a95x.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-telos.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-telos.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-telos.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-telos.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-telos.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-telos.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-telos.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p231.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p231.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p231.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p231.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p231.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p231.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p231.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-p281.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-p281.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-p281.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-p281.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-p281.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-p281.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-p281.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-khadas-vim.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-khadas-vim.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-khadas-vim.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-khadas-vim.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-khadas-vim.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-khadas-vim.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-khadas-vim.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-nexbox-a95x.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-nexbox-a95x.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-nexbox-a95x.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-nexbox-a95x.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-nexbox-a95x.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-nexbox-a95x.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-nexbox-a95x.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p201.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p201.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p201.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p201.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p201.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p201.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p201.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-wetek-core2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-wetek-core2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-wetek-core2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-wetek-core2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-wetek-core2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-wetek-core2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-wetek-core2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-meta.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-meta.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-meta.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-meta.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-meta.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-meta.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-meta.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-minix-neo-u9h.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-minix-neo-u9h.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-minix-neo-u9h.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-minix-neo-u9h.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-minix-neo-u9h.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-minix-neo-u9h.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-minix-neo-u9h.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-vero4k-plus.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-vero4k-plus.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-vero4k-plus.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-vero4k-plus.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-vero4k-plus.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-vero4k-plus.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-vero4k-plus.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-nexbox-a1.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-nexbox-a1.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-nexbox-a1.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-nexbox-a1.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-nexbox-a1.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-nexbox-a1.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-nexbox-a1.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-mecool-kii-pro.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-mecool-kii-pro.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-mecool-kii-pro.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-mecool-kii-pro.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-mecool-kii-pro.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-mecool-kii-pro.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-mecool-kii-pro.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-odroidc2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-odroidc2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-odroidc2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-odroidc2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-odroidc2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-odroidc2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-odroidc2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-q200.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-q200.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-q200.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-q200.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-q200.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-q200.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-q200.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-vega-s96.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-vega-s96.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-vega-s96.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-vega-s96.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-vega-s96.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-vega-s96.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-vega-s96.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805y-xiaomi-aquaman.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805y-xiaomi-aquaman.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805y-xiaomi-aquaman.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805y-xiaomi-aquaman.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805y-xiaomi-aquaman.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805y-xiaomi-aquaman.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805y-xiaomi-aquaman.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-hwacom-amazetv.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-hwacom-amazetv.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-hwacom-amazetv.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-hwacom-amazetv.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-hwacom-amazetv.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-hwacom-amazetv.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-hwacom-amazetv.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-p212.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-p212.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-p212.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-p212.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-p212.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-p212.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-p212.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-pro.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-pro.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-pro.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-pro.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-pro.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-pro.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-vega-s95-pro.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-libretech-pc.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-libretech-pc.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-libretech-pc.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-libretech-pc.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-libretech-pc.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-libretech-pc.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-libretech-pc.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-play2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-play2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-play2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-play2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-play2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-play2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-wetek-play2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-sml5442tw.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-sml5442tw.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-sml5442tw.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-sml5442tw.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-sml5442tw.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-sml5442tw.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-sml5442tw.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-vero4k.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-vero4k.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-vero4k.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-vero4k.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-vero4k.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-vero4k.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-vero4k.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-libretech-ac.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-libretech-ac.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-libretech-ac.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-libretech-ac.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-libretech-ac.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-libretech-ac.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-libretech-ac.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-tx9-pro.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-tx9-pro.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-tx9-pro.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-tx9-pro.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-tx9-pro.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-tx9-pro.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-tx9-pro.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p200.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p200.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p200.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p200.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p200.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p200.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-p200.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-kii-pro.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-kii-pro.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-kii-pro.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-kii-pro.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-kii-pro.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-kii-pro.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-kii-pro.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nanopi-k2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nanopi-k2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nanopi-k2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nanopi-k2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nanopi-k2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nanopi-k2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxbb-nanopi-k2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-gt1-ultimate.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-gt1-ultimate.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-gt1-ultimate.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-gt1-ultimate.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-gt1-ultimate.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-gt1-ultimate.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-gt1-ultimate.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-q201.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-q201.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-q201.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-q201.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-q201.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-q201.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-q201.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc-v2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc-v2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc-v2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc-v2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc-v2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc-v2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905x-libretech-cc-v2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-ugoos-am3.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-ugoos-am3.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-ugoos-am3.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-ugoos-am3.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-ugoos-am3.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-ugoos-am3.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-ugoos-am3.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-khadas-vim2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-khadas-vim2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-khadas-vim2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-khadas-vim2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-khadas-vim2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-khadas-vim2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-khadas-vim2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p230.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p230.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p230.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p230.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p230.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p230.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-p230.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-tx3-mini.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-tx3-mini.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-tx3-mini.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-tx3-mini.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-tx3-mini.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-tx3-mini.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-tx3-mini.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-p241.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-p241.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-p241.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-p241.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-p241.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-p241.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s805x-p241.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-jethome-jethub-j80.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-jethome-jethub-j80.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-jethome-jethub-j80.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-jethome-jethub-j80.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-jethome-jethub-j80.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-jethome-jethub-j80.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905w-jethome-jethub-j80.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-p271.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-p271.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-p271.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-p271.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-p271.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-p271.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-p271.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-mecool-kiii-pro.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-mecool-kiii-pro.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-mecool-kiii-pro.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-mecool-kiii-pro.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-mecool-kiii-pro.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-mecool-kiii-pro.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-mecool-kiii-pro.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-s912-libretech-pc.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-s912-libretech-pc.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-s912-libretech-pc.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-s912-libretech-pc.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-s912-libretech-pc.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-s912-libretech-pc.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-s912-libretech-pc.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-phicomm-n1.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-phicomm-n1.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-phicomm-n1.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-phicomm-n1.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-phicomm-n1.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-phicomm-n1.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxl-s905d-phicomm-n1.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
--
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:600.6-32: Warning (reg_format): /soc/bus@c883c000/system-controller@0/video-dac@2f4:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
>> arch/arm64/boot/dts/amlogic/meson-gxm-rbox-pro.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-rbox-pro.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-rbox-pro.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-rbox-pro.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
>> arch/arm64/boot/dts/amlogic/meson-gxm-rbox-pro.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-gx.dtsi:599.29-602.7: Warning (avoid_default_addr_size): /soc/bus@c883c000/system-controller@0/video-dac@2f4: Relying on default #size-cells value
>> arch/arm64/boot/dts/amlogic/meson-gxm-rbox-pro.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-gxm-rbox-pro.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
