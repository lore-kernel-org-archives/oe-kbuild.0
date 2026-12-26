Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301547;
	b=bPvn6tWe3TlhHFVWbYYDhaB4L9KJ4pANwIqwSo5xEzmfNK4CCRTalU8sPI7KgBB9QbkB
	 5CHR+ucskwwoVeME+IuNI1X/rfNeBV8ODm39k2lECGtiXYzTX88a2G1f5CWO9cCuZuKSn
	 aouZWTFCjxZnyQchlr7qFmE+/j0e/iLbOM15p1zU/zjeS8LD2eoICf4aGAK+0ypRsSZQl
	 YHql8/+l5KaFmISTYuQVJ50ujt6/RgfU6//BQ5vrV9K0z7G0PsrxjkFFi3x47sH9zXyE/
	 ed6UqyPe2f8JadL7CCZlmsVsimv5+UB1PnrOtIiucdHJFMMrF38oPtgJMcAirdPMvbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301547;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=gEHaUcYNfQaByxaDmjwOgaQFTarFBwqF0Xo9V1+qG1k=;
	b=w6MaOFUsdwpiHzqhNLRe9+hljDAJzPe41VpcXELPUz38z3uQS8szrfZJd0P480+37XGF
	 QuZ5BKQGIUAZoj1qfEhfK6T7uyPOFU4lf3Jo5brJe+bDyh1xJ87kz9tlfsSJ6TIAMaeBJ
	 4h2WxYPkF5qkiJafv3U4tnVAF1wJbVTviuNSSRMEsUMN8/RiMfEpLQvtYSY0PfbblWT0r
	 B4q/sgekkZJfDrdq/6vMxyRnzN/kiwyzkzghEGN9dUKJeoQw6lDNyhRJGzjpVtc7W9Pqv
	 06gyDaZ/K/o0McjZ7/A8QrRUY/+6H2Jx4DM+/Vk3NE38SBBtZFJ+fttnMIdIHP0Sj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KyQ81n6i;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3F2606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 16:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KyQ81n6i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798301547; x=1829837547;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=gEHaUcYNfQaByxaDmjwOgaQFTarFBwqF0Xo9V1+qG1k=;
  b=KyQ81n6ikL5uE8622Sxx8G1jMVr20ZMjxxknDjHlGHOrsD8UKpFmj5hV
   bHYU7WAks2Jq30TF9jLTqt91dA/RSmZaMfIcRWhLTJiFNJIYUQohP9DEc
   9H4dtevh22GWYvghRZ7rnrH4eGTrv/rtZXoHbHToVLcpd2rlaMQ5k+Uae
   c30a2DVO9QhfswxqRHawmwKw+jyTgsU8Dx5eib1miWz3tdRhKw3iOcpSJ
   y6xmrMQWcqhA/LSZ49XDbpw+SSJDUkSLm1jH4/9cnplFVdt3oVoCG8kXJ
   z47i3v6WSODQ5/+TnN/8VaQT7oRyYJQMnf7tdlt16rU4oBvtwK0ggxSJK
   g==;
X-CSE-ConnectionGUID: SSynVf4GQv6M2Kiti0AGwQ==
X-CSE-MsgGUID: OaFZJWAOSUCmhde1axi2fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7254545"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7254545"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 08:12:26 -0800
X-CSE-ConnectionGUID: pFI95krTR+iLYLFyP6dCdw==
X-CSE-MsgGUID: u5PqteQhQ5mMt6CZD9BdXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="19848087"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 26 Dec 2026 08:12:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhUNa-0000000030R-2Dg0;
	Sat, 26 Dec 2026 16:12:22 +0000
Date: Sat, 26 Dec 2026 17:11:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY support
Message-ID: <20261226171046.Ca8orHbJ-lkp@intel.com>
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
:::::: branch date: 31 hours ago
:::::: commit date: 31 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261226/20261226171046.Ca8orHbJ-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226171046.Ca8orHbJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261226171046.Ca8orHbJ-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12a-radxa-zero.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12a-sei510.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12a-u200.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12a-x96-max.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-bananapi-m2s.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-cm4io.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-bananapi-cm4-mnt-reform2.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-one.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-dreambox-two.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gsking-x.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking-pro.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-gtking.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-libretech-cc.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-go-ultra.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2-plus.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2l.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-radxa-zero2.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-bananapi-m2s.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-s922x-khadas-vim3.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-g12b-ugoos-am6.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air-gbit.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-a95xf3-air.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m2-pro.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-bananapi-m5.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-h96-max.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-s905d3-libretech-cc.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-c4.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-odroid-hc4.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-sei610.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air-gbit.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1690.7-33: Warning (reg_format): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec:reg: property has invalid length (16 bytes) (#address-cells == 2, #size-cells == 1)
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (pci_device_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (pci_device_bus_num): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (simple_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (i2c_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (spi_bus_reg): Failed prerequisite 'reg_format'
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #address-cells value
   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi:1687.30-1692.8: Warning (avoid_default_addr_size): /soc/bus@ff600000/bus@3c000/system-controller@0/video-dac@2ec: Relying on default #size-cells value
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (avoid_unnecessary_addr_size): Failed prerequisite 'avoid_default_addr_size'
   arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: Warning (unique_unit_address_if_enabled): Failed prerequisite 'avoid_default_addr_size'
>> arch/arm64/boot/dts/amlogic/meson-sm1-x96-air.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
>> arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am-brcm.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
>> arch/arm64/boot/dts/amlogic/meson-g12a-fbx8am-realtek.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
>> arch/arm64/boot/dts/amlogic/meson-g12b-a311d-khadas-vim3-ts050.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
--
>> arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l-ts050.dtb: system-controller@0 (amlogic,meson-gx-hhi-sysctrl): 'video-dac@2ec' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
