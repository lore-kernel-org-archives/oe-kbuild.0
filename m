Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300445;
	b=y1jPhRtjhbQDxlOQpuoiKrde0tve8j/SvEbf1Vro3K+4SBQgw8e2ZABc3lur4XsnnHpJ
	 snuqOHyK1pyOMuNZlvJjVL+AQvl3PeO4F6nDKjs6Uck+tCoQzkXSGmqpFxuhdsqdRTjZB
	 V8J4kFioon/py10xKm6dzZGZ6j16SlAsMEpMOXr8XZ3c/OWeZIX2IQDYxGEXzoQrjIFk4
	 E2XRGlMAcQea37YoHj0krdg74TLI9XShpJ2ZA7FWJ3KA0fGLyi+ottXry3bxBYIPJStvH
	 g340vQn2oimLu0gpYfLx0ObuA0sWMTklkWbn77hiXzl1npflvGoSSK+HJtwfT86ZNAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300445;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CBlP6AsrUudl3WJuSjXABohyy7WdWlaK3UHVnKHxrf0=;
	b=MDihsgt62z1TgEofjQKSwcbzir6jw1HhX8ESA4OBNZ7GQzC8Et4M5KkiXZ9H+2M+fLer
	 cFAB+IDu2odcH85Hh+eWr4XWRz5mBjv5874tubU0C9SKTZQjC0tqSFFQjUrD5UyV+PVNE
	 i9CHAQiHnZOgpR3BFHadyBn89WfAiGWXWLIWuy7puZlDiQZA9vhOpL0myOdBYWTw7Z4AM
	 HOLGMRsigzEyxN5ROjdrPKZrbNBom4yWMvanEgECCpPfy7WzCafichom28dXqmSBmq9Re
	 mwBIgYH9bQYQZ8rGhmtRKQjCmy1yGEq/vzux9OJaSqgdP4cIlhUOy/mVJB10SykhFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lvHFcrYS;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A507606A33E
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 02:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A507606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lvHFcrYS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797300445; x=1828836445;
  h=date:from:to:cc:subject:message-id;
  bh=CBlP6AsrUudl3WJuSjXABohyy7WdWlaK3UHVnKHxrf0=;
  b=lvHFcrYS09qW78W/5pXwRjKR+tZ92AsOmwWWFRwd0aG0UWY7PCILXN52
   Fxvz0x1tGYirg3l2cAi/fZZVgMJHAO7ld2MP6xVKhvMfA6C+5RPr56cDZ
   gDze7ZsfDXbqaJf7OoDdPhTawh+K4k7jFeeLoHPqVpW8wCTd8IIf3OV3H
   sZWF9W8digGZAIrE34rRXsuvXsHf9hxcj5kLeXOZuvkzAI6QTKF7v1t90
   gklX+vGhr+uI9gN77S0aCej+DHd1bxlvc5JYhfqzj7AO5Io+wlR574wzB
   WLqfxiInqvPYUcItnI6D/J1dkAyaDqugukBTJlVRCGqKV16V9Mqsh1Vu3
   w==;
X-CSE-ConnectionGUID: s+w7YP+yTZmGY4Klab9kVQ==
X-CSE-MsgGUID: wlTTtS7dSJyQLMh/wK2l+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6280042"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6280042"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 18:07:25 -0800
X-CSE-ConnectionGUID: VdD0vvOiSu60DMKn62ODCw==
X-CSE-MsgGUID: Y5PUeSz7RiuSYldQOV47Vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16620742"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 18:07:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdHwn-00000000331-0sVy;
	Tue, 15 Dec 2026 02:07:21 +0000
Date: Tue, 15 Dec 2026 03:06:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [robh:alif-e8 6/13] arch/arm/boot/dts/alif/devkit-e8.dtb:
 watchdog@1a300000 (arm,sbsa-gwdt): Unevaluated properties are not allowed
 ('clock-names', 'clocks' were unexpected)
Message-ID: <20261215030454.CJIDc0UP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Rob Herring (Arm)" <robh@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git alif-e8
head:   05a79e56fef4f8ee7473cb70e8205cd45d1e430a
commit: 9f0da7bf1ed4e38ee663c7469378e323f1137f9a [6/13] ARM: dts: Add Alif Ensemble E8
:::::: branch date: 5 days ago
:::::: commit date: 4 months ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215030454.CJIDc0UP-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215030454.CJIDc0UP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261215030454.CJIDc0UP-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/alif/devkit-e8.dts:14.3-45: Warning (alias_paths): /aliases:serial0: aliases property is not a valid node (/apb@49010000/serial@4901c000)
>> arch/arm/boot/dts/alif/devkit-e8.dtb: watchdog@1a300000 (arm,sbsa-gwdt): Unevaluated properties are not allowed ('clock-names', 'clocks' were unexpected)
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,sbsa-gwdt.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: /regulator@1a609000: failed to match any schema with compatible: ['alif,ensemble-regulator']
>> arch/arm/boot/dts/alif/devkit-e8.dtb: /rtc@42000000: failed to match any schema with compatible: ['snps,designware-rtc']
>> arch/arm/boot/dts/alif/devkit-e8.dtb: /ahb@48100000/ethernet@0: failed to match any schema with compatible: ['snps,dwc-qos-ethernet-4.10']
>> arch/arm/boot/dts/alif/devkit-e8.dtb: mmc@2000 (snps,dwcmshc-sdhci): interrupts: [[0, 27, 4], [0, 28, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/mmc/snps,dwcmshc-sdhci.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: spi@6000 (snps,dwc-ssi-1.01a): Unevaluated properties are not allowed ('spi-max-frequency' was unexpected)
   	from schema $id: http://devicetree.org/schemas/spi/snps,dw-apb-ssi.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: codec@1a (wlf,wm8904): 'AVDD-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/sound/wlf,wm8904.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: codec@1a (wlf,wm8904): 'CPVDD-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/sound/wlf,wm8904.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: codec@1a (wlf,wm8904): 'DBVDD-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/sound/wlf,wm8904.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: codec@1a (wlf,wm8904): 'DCVDD-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/sound/wlf,wm8904.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: codec@1a (wlf,wm8904): 'MICVDD-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/sound/wlf,wm8904.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: /apb@49020000/clock-controller@f000: failed to match any schema with compatible: ['alif,ensemble-ccps']
>> arch/arm/boot/dts/alif/devkit-e8.dtb: i3c@4000 (snps,dw-i3c-master-1.00a): bmi323_i3c@69:reg:0:1: 0 was expected
   	from schema $id: http://devicetree.org/schemas/i3c/snps,dw-i3c-master.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: i3c@4000 (snps,dw-i3c-master-1.00a): bmi323_i3c@69: 'compatible' is a required property
   	from schema $id: http://devicetree.org/schemas/i3c/snps,dw-i3c-master.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: i3c@4000 (snps,dw-i3c-master-1.00a): Unevaluated properties are not allowed ('#address-cells', '#size-cells', 'bmi323_i3c@69', 'i2c-scl-hz' were unexpected)
   	from schema $id: http://devicetree.org/schemas/i3c/snps,dw-i3c-master.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: i3c@4000 (snps,dw-i3c-master-1.00a): bmi323_i3c@69:reg:0:1: 0 was expected
   	from schema $id: http://devicetree.org/schemas/i3c/i3c.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: i3c@4000 (snps,dw-i3c-master-1.00a): bmi323_i3c@69: 'compatible' is a required property
   	from schema $id: http://devicetree.org/schemas/i3c/i3c.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: npu@2000 (arm,ethos-u85): compatible: 'oneOf' conditional failed, one must be fixed:
   	['arm,ethos-u85'] is too short
   	'arm,ethos-u85' is not one of ['fsl,imx93-npu']
   	'arm,corstone1000-ethos-u85' was expected
   	from schema $id: http://devicetree.org/schemas/npu/arm,ethos.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: dma-controller@60000 (arm,pl330): interrupts: [[0, 288, 4], [0, 289, 4], [0, 290, 4], [0, 291, 4], [0, 292, 4], [0, 293, 4], [0, 294, 4], [0, 295, 4], [0, 296, 4], [0, 297, 4], [0, 298, 4], [0, 299, 4], [0, 300, 4], [0, 301, 4], [0, 302, 4], [0, 303, 4], [0, 304, 4], [0, 305, 4], [0, 306, 4], [0, 307, 4], [0, 308, 4], [0, 309, 4], [0, 310, 4], [0, 311, 4], [0, 312, 4], [0, 313, 4], [0, 314, 4], [0, 315, 4], [0, 316, 4], [0, 317, 4], [0, 318, 4], [0, 319, 4], [0, 320, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/dma/arm,pl330.yaml
>> arch/arm/boot/dts/alif/devkit-e8.dtb: dma-controller@60000 (arm,pl330): Unevaluated properties are not allowed ('#dma-channels', '#dma-requests' were unexpected)
   	from schema $id: http://devicetree.org/schemas/dma/arm,pl330.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
