Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561744;
	b=vyd4AxeGQ77lURjuGZ+oM/o0TfwqaA68nhYorsUjbPUGKS0COFRZKSVZL7I9NThrS8BY
	 XbiQXWy7Nzhl8+ikSKP76JTH5isc4x8l8Is76EJmX2SspupmrCVJC45mB+FItV7wgxJ6l
	 m4RDgS7b4fTW/FIMUPufrAfJwNxlqwGxxW1BAYpq74pxkHXSwbxz74wZ7BFwyohbBZkXT
	 MhSLoZoruhov3+WqlfTbQiFDZJLBR2PfwVaLpvvd65UQVo9ivfjQ1/HalOXoYNhVa0Bqg
	 q/X4HK2vQoqZZBxR/GkEm1TOnmHXB3/p/1mFOk25MdHlxvGd/8dYAZmlnjfOBHkqwYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561744;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=M5cqKlnQCpA5J+3lC3EoZ1PAXvosqU3tVRt0R2k3y/o=;
	b=NEmahXpTZqzNHyKjye6oBy9LzkRSa6XcRVOoPKpwq/iTQ1vIIsG7WiuyDgftgkVXg2Qj
	 tD5IA2r9FjSwgb6FINoOmFJxiqPZ85ESH9nPljcrHIZa5/54zsodZ0bwjiJDWWXuuYqNM
	 CfDLR1BsaPsYnxInh+U2dln+xVNHUasA4qNa5meVl5IuFhF5tyxyBLaBhOdx8oUeJT6aA
	 iMeiUvKQyjmREBFTI7vrmqt+kUg5g9K8ulcg1rPzD5q1ouxuWtIdcOqGJp+dYudaWP5d8
	 I5RsuQWwX9sXK3bUNClclI5dU6hR+DAsxa+JgnLwn6YZEucCD1v2kTVuFQWETyAzHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="MRfoYmc/";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AB8606A682
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 16:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AB8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MRfoYmc/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798561744; x=1830097744;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=M5cqKlnQCpA5J+3lC3EoZ1PAXvosqU3tVRt0R2k3y/o=;
  b=MRfoYmc/Vcq4oCj+6JY6uIGyreI9CBeuU0iNTtIyr/BQOc3krwdT5zUe
   WGBf11Csbrk6C2Co38Jq9L5SwwqBy/pK6ftHSToh7lzUe4q51JfEfVD4H
   3815I6V8QscyHEc1qkfB6yY0+9cd3LETil05YxSs6TB6pzSfgFBzhyT9w
   UPCBjDmKH/d1Ylc+JfFoxMQOsCMuZ7BsOgJkv2qzD+r05bceKFgcWsEd9
   xnOqwDmnpxbwZ0TsITdFrWcsMOEWof8VggzzlUvz1nz1fPGqZ14pPcy8y
   IK95sKH9WTKsJIejY5Q4Qm67FFshsBkEFv5RndYetxtt7gx+JXCQtd30U
   Q==;
X-CSE-ConnectionGUID: DUzKiB9tTTOmODs98qDMmg==
X-CSE-MsgGUID: BGKHP/INR0qD5meCbLHgVg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7390979"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7390979"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:29:04 -0800
X-CSE-ConnectionGUID: hBQuPVM5Qf+Ejlcrb1lyLw==
X-CSE-MsgGUID: AfkAxic/SDWdzbq2tHlWIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20543750"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 08:29:02 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xia4K-000000004Gj-1E96;
	Tue, 29 Dec 2026 16:29:00 +0000
Date: Tue, 29 Dec 2026 17:28:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [dtor-input:next 76/87]
 arch/arm/boot/dts/hisilicon/hi3620-hi4511.dtb: gpio-keys (gpio-keys): 'call'
 does not match any of the regexes:
 =?us-ascii?Q?'^(button|event|key|switch|(button|event|key|switch)-[a-z0-?=
 =?us-ascii?Q?9-]+|[a-z0-9-]+-(button|event|key|switch))$'?=
Message-ID: <20261229171947.avpfiNBy-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-input@vger.kernel.org
TO: Kendall Willis <k-willis@ti.com>
CC: Dmitry Torokhov <dmitry.torokhov@gmail.com>
CC: "Rob Herring (Arm)" <robh@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git next
head:   26438f9d325ab6c71b192a52414b60a8127e0c85
commit: ef66b3327298a513fe238d40ba39cfb3bd2bcfbf [76/87] dt-bindings: input: gpio-keys: add pinctrl states
:::::: branch date: 3 days ago
:::::: commit date: 4 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261229/20261229171947.avpfiNBy-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229171947.avpfiNBy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261229171947.avpfiNBy-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/hisilicon/hi3620.dtsi:66.11-574.4: Warning (unit_address_vs_reg): /amba-bus: node has a reg or ranges property, but no unit name
   arch/arm/boot/dts/hisilicon/hi3620.dtsi:74.24-80.5: Warning (unit_address_vs_reg): /amba-bus/cache-controller: node has a reg or ranges property, but no unit name
   arch/arm/boot/dts/hisilicon/hi3620.dtsi:74.24-80.5: Warning (simple_bus_reg): /amba-bus/cache-controller: simple-bus unit address format error, expected "100000"
   arch/arm/boot/dts/hisilicon/hi3620.dtsi:544.23-563.5: Warning (avoid_unnecessary_addr_size): /amba-bus/pinmux@803000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm/boot/dts/hisilicon/hi3620.dtsi:565.23-573.5: Warning (avoid_unnecessary_addr_size): /amba-bus/pinmux@803800: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm/boot/dts/hisilicon/hi3620-hi4511.dtb: amba-bus (simple-bus): cache-controller: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
>> arch/arm/boot/dts/hisilicon/hi3620-hi4511.dtb: gpio-keys (gpio-keys): 'call' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
--
   	from schema $id: http://devicetree.org/schemas/watchdog/atmel,at91rm9200-wdt.yaml
   arch/arm/boot/dts/microchip/mpa1600.dtb: /ahb/nand@40000000: failed to match any schema with compatible: ['atmel,at91rm9200-nand']
   arch/arm/boot/dts/microchip/mpa1600.dtb: nand@40000000 (atmel,at91rm9200-nand): atmel,nand-addr-offset: b'\x00\x00\x00\x15' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/microchip/mpa1600.dtb: nand@40000000 (atmel,at91rm9200-nand): atmel,nand-cmd-offset: b'\x00\x00\x00\x16' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/microchip/mpa1600.dtb: i2c-gpio-0 (i2c-gpio): $nodename:0: 'i2c-gpio-0' does not match '^i2c(@.+|-[a-z0-9]+)?$'
   	from schema $id: http://devicetree.org/schemas/i2c/i2c-gpio.yaml
   arch/arm/boot/dts/microchip/mpa1600.dtb: i2c-gpio-0 (i2c-gpio): Unevaluated properties are not allowed ('#address-cells', '#size-cells' were unexpected)
   	from schema $id: http://devicetree.org/schemas/i2c/i2c-gpio.yaml
>> arch/arm/boot/dts/microchip/mpa1600.dtb: gpio_keys (gpio-keys): 'monitor_mute' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
--
   arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: /ahb/apb/hsmc@f8014000: failed to match any schema with compatible: ['atmel,sama5d2-smc', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: /ahb/apb/hsmc@f8014000/ecc-engine@f8014070: failed to match any schema with compatible: ['atmel,sama5d2-pmecc']
   arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: pwm@f802c000 (atmel,sama5d2-pwm): Unevaluated properties are not allowed ('clocks', 'interrupts' were unexpected)
   	from schema $id: http://devicetree.org/schemas/pwm/atmel,at91sam-pwm.yaml
   arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: /ahb/apb/sfr@f8030000: failed to match any schema with compatible: ['atmel,sama5d2-sfr', 'syscon']
   arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: sram@f8044000 (atmel,sama5d2-securam): 'export', 'uboot@1400' do not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: watchdog@f8048040 (atmel,sama5d4-wdt): Unevaluated properties are not allowed ('clocks' was unexpected)
   	from schema $id: http://devicetree.org/schemas/watchdog/atmel,sama5d4-wdt.yaml
   arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: /ahb/apb/pinctrl@fc038000: failed to match any schema with compatible: ['atmel,sama5d2-pinctrl']
>> arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: gpio-keys (gpio-keys): 'pinctrl-2', 'pinctrl-3', 'pinctrl-4' do not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
>> arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: gpio-keys (gpio-keys): pinctrl-names:1: 'wakeup' was expected
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
>> arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: gpio-keys (gpio-keys): pinctrl-names: ['default', 'default', 'default', 'default', 'default'] is too long
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
   arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: gpio-keys (gpio-keys): pinctrl-names: ['default', 'default', 'default', 'default', 'default'] has non-unique elements
   	from schema $id: http://devicetree.org/schemas/pinctrl/pinctrl-consumer.yaml
--
   arch/arm/boot/dts/microchip/sama5d35ek.dtb: nand@3: atmel,rb: b'\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/microchip/sama5d35ek.dtb: flash@0,0 (cfi-flash): Unevaluated properties are not allowed ('atmel,smc-bus-width', 'atmel,smc-ncs-rd-pulse-ns', 'atmel,smc-ncs-rd-setup-ns', 'atmel,smc-ncs-wr-pulse-ns', 'atmel,smc-ncs-wr-setup-ns', 'atmel,smc-nrd-cycle-ns', 'atmel,smc-nrd-pulse-ns', 'atmel,smc-nrd-setup-ns', 'atmel,smc-nwe-cycle-ns', 'atmel,smc-nwe-pulse-ns', 'atmel,smc-nwe-setup-ns', 'atmel,smc-read-mode', 'atmel,smc-tdf-ns', 'atmel,smc-write-mode' were unexpected)
   	from schema $id: http://devicetree.org/schemas/mtd/mtd-physmap.yaml
   arch/arm/boot/dts/microchip/sama5d35ek.dtb: flash@0,0 (cfi-flash): atmel,smc-read-mode: b'nrd\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/microchip/sama5d35ek.dtb: flash@0,0 (cfi-flash): atmel,smc-write-mode: b'nwe\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/microchip/sama5d35ek.dtb: flash@0,0 (cfi-flash): atmel,smc-bus-width: b'\x00\x00\x00\x10' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm/boot/dts/microchip/sama5d35ek.dtb: gpio_keys (gpio-keys): 'pb_user1' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
--
   arch/arm/boot/dts/ti/davinci/da850-lcdk.dtb: cs3: 'clocks' is a dependency of 'clock-ranges'
   	from schema $id: http://devicetree.org/schemas/clock/clock.yaml
   arch/arm/boot/dts/ti/davinci/da850-lcdk.dtb: cs3: ti,cs-chipselect: b'\x00\x00\x00\x03' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/davinci/da850-lcdk.dtb: nand@2000000,0 (ti,davinci-nand): #size-cells: 0 was expected
   	from schema $id: http://devicetree.org/schemas/mtd/ti,davinci-nand.yaml
   arch/arm/boot/dts/ti/davinci/da850-lcdk.dtb: nand@2000000,0 (ti,davinci-nand): $nodename:0: 'nand@2000000,0' does not match '^nand-controller(@.*)?'
   	from schema $id: http://devicetree.org/schemas/mtd/ti,davinci-nand.yaml
   arch/arm/boot/dts/ti/davinci/da850-lcdk.dtb: nand@2000000,0 (ti,davinci-nand): Unevaluated properties are not allowed ('#address-cells', '#size-cells' were unexpected)
   	from schema $id: http://devicetree.org/schemas/mtd/ti,davinci-nand.yaml
>> arch/arm/boot/dts/ti/davinci/da850-lcdk.dtb: gpio-keys (gpio-keys): 'user1', 'user2' do not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
   arch/arm/boot/dts/ti/davinci/da850-lcdk.dtb: vga-bridge (ti,ths8135): '#address-cells', '#size-cells' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/bridge/simple-bridge.yaml
--
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: /ocp@68000000/dss@48050000: failed to match any schema with compatible: ['ti,omap3-dss']
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: /ocp@68000000/dss@48050000/dispc@48050400: failed to match any schema with compatible: ['ti,omap3-dispc']
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: /ocp@68000000/dss@48050000/encoder@4804fc00: failed to match any schema with compatible: ['ti,omap3-dsi']
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: /ocp@68000000/dss@48050000/encoder@48050800: failed to match any schema with compatible: ['ti,omap3-rfbi']
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: /ocp@68000000/dss@48050000/encoder@48050c00: failed to match any schema with compatible: ['ti,omap3-venc']
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: endpoint: ti,channels: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: /ocp@68000000/ssi-controller@48058000: failed to match any schema with compatible: ['ti,omap3-ssi']
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: /ocp@68000000/ssi-controller@48058000/ssi-port@4805a000: failed to match any schema with compatible: ['ti,omap3-ssi-port']
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: /ocp@68000000/ssi-controller@48058000/ssi-port@4805b000: failed to match any schema with compatible: ['ti,omap3-ssi-port']
>> arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: gpio_keys (gpio-keys): 'user' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: encoder0 (ti,tfp410): 'ti,deskew' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/ti,tfp410.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: etm@54010000 (arm,coresight-etm3x): 'cpu' is a required property
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etm.yaml
--
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: /ocp@68000000/dss@48050000: failed to match any schema with compatible: ['ti,omap3-dss']
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: /ocp@68000000/dss@48050000/dispc@48050400: failed to match any schema with compatible: ['ti,omap3-dispc']
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: /ocp@68000000/dss@48050000/encoder@4804fc00: failed to match any schema with compatible: ['ti,omap3-dsi']
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: /ocp@68000000/dss@48050000/encoder@48050800: failed to match any schema with compatible: ['ti,omap3-rfbi']
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: /ocp@68000000/dss@48050000/encoder@48050c00: failed to match any schema with compatible: ['ti,omap3-venc']
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: endpoint: ti,channels: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: /ocp@68000000/ssi-controller@48058000: failed to match any schema with compatible: ['ti,omap3-ssi']
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: /ocp@68000000/ssi-controller@48058000/ssi-port@4805a000: failed to match any schema with compatible: ['ti,omap3-ssi-port']
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: /ocp@68000000/ssi-controller@48058000/ssi-port@4805b000: failed to match any schema with compatible: ['ti,omap3-ssi-port']
>> arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: gpio_keys (gpio-keys): 'user' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: encoder0 (ti,tfp410): 'ti,deskew' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/ti,tfp410.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: etm@54010000 (arm,coresight-etm3x): 'cpu' is a required property
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etm.yaml
--
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm.dtb: /ocp@68000000/ssi-controller@48058000/ssi-port@4805b000: failed to match any schema with compatible: ['ti,omap3-ssi-port']
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm.dtb: /ocp@68000000/regulator-abb-mpu: failed to match any schema with compatible: ['ti,abb-v1']
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm.dtb: regulator-abb-mpu (ti,abb-v1): ti,tranxdone-status-mask: b'\x04\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm.dtb: regulator-abb-mpu (ti,abb-v1): ti,settling-time: b'\x00\x00\x00\x1e' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm.dtb: regulator-abb-mpu (ti,abb-v1): ti,clock-cycles: b'\x00\x00\x00\x08' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm.dtb: regulator-abb-mpu (ti,abb-v1): ti,abb_info: b'\x00\x0fs\x14\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x12O\x80\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x147\xc8\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x14\xfb\x18\x00\x00\x00\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm/boot/dts/ti/omap/omap3-beagle-xm.dtb: gpio_keys (gpio-keys): 'user' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm.dtb: encoder0 (ti,tfp410): 'ti,deskew' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/ti,tfp410.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm.dtb: etm@54010000 (arm,coresight-etm3x): 'cpu' is a required property
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etm.yaml
--
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm-ab.dtb: /ocp@68000000/ssi-controller@48058000/ssi-port@4805b000: failed to match any schema with compatible: ['ti,omap3-ssi-port']
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm-ab.dtb: /ocp@68000000/regulator-abb-mpu: failed to match any schema with compatible: ['ti,abb-v1']
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm-ab.dtb: regulator-abb-mpu (ti,abb-v1): ti,tranxdone-status-mask: b'\x04\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm-ab.dtb: regulator-abb-mpu (ti,abb-v1): ti,settling-time: b'\x00\x00\x00\x1e' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm-ab.dtb: regulator-abb-mpu (ti,abb-v1): ti,clock-cycles: b'\x00\x00\x00\x08' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm-ab.dtb: regulator-abb-mpu (ti,abb-v1): ti,abb_info: b'\x00\x0fs\x14\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x12O\x80\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x147\xc8\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x14\xfb\x18\x00\x00\x00\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm/boot/dts/ti/omap/omap3-beagle-xm-ab.dtb: gpio_keys (gpio-keys): 'user' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm-ab.dtb: encoder0 (ti,tfp410): 'ti,deskew' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/ti,tfp410.yaml
   arch/arm/boot/dts/ti/omap/omap3-beagle-xm-ab.dtb: etm@54010000 (arm,coresight-etm3x): 'cpu' is a required property
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etm.yaml
--
   arch/arm/boot/dts/ti/omap/omap3-devkit8000.dtb: /ocp@68000000/ssi-controller@48058000: failed to match any schema with compatible: ['ti,omap3-ssi']
   arch/arm/boot/dts/ti/omap/omap3-devkit8000.dtb: /ocp@68000000/ssi-controller@48058000/ssi-port@4805a000: failed to match any schema with compatible: ['ti,omap3-ssi-port']
   arch/arm/boot/dts/ti/omap/omap3-devkit8000.dtb: /ocp@68000000/ssi-controller@48058000/ssi-port@4805b000: failed to match any schema with compatible: ['ti,omap3-ssi-port']
   arch/arm/boot/dts/ti/omap/omap3-devkit8000.dtb: leds (gpio-leds): led-usr:linux,default-trigger: 'oneOf' conditional failed, one must be fixed:
   	'usr' is not one of ['backlight', 'default-on', 'heartbeat', 'disk-activity', 'disk-read', 'disk-write', 'timer', 'pattern', 'audio-micmute', 'audio-mute', 'bluetooth-power', 'flash', 'gpio', 'kbd-capslock', 'mtd', 'nand-disk', 'netdev', 'none', 'rc-feedback', 'torch', 'usb-gadget', 'usb-host', 'usbport']
   	'usr' does not match '^cpu[0-9]*$'
   	'usr' does not match '^hci[0-9]+-power$'
   	'usr' does not match '^mmc[0-9]+$'
   	'usr' does not match '^phy[0-9]+(rx|tx)$'
   	from schema $id: http://devicetree.org/schemas/leds/leds-gpio.yaml
>> arch/arm/boot/dts/ti/omap/omap3-devkit8000.dtb: gpio_keys (gpio-keys): 'user' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
   arch/arm/boot/dts/ti/omap/omap3-devkit8000.dtb: encoder0 (ti,tfp410): 'ti,deskew' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/ti,tfp410.yaml
--
   arch/arm/boot/dts/ti/omap/omap3-n950.dtb: regulator-abb-mpu (ti,abb-v1): ti,clock-cycles: b'\x00\x00\x00\x08' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-n950.dtb: regulator-abb-mpu (ti,abb-v1): ti,abb_info: b'\x00\x0fs\x14\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x12O\x80\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x147\xc8\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x14\xfb\x18\x00\x00\x00\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-n950.dtb: isp@480bc000 (ti,omap3-isp): ports:port@2:endpoint: Unevaluated properties are not allowed ('crc' was unexpected)
   	from schema $id: http://devicetree.org/schemas/media/ti,omap3isp.yaml
   arch/arm/boot/dts/ti/omap/omap3-n950.dtb: endpoint: crc: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap3-n950.dtb: leds (gpio-leds): 'heartbeat' does not match any of the regexes: '(^led-[0-9a-f]$|led)', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/leds/leds-gpio.yaml
>> arch/arm/boot/dts/ti/omap/omap3-n950.dtb: keys (gpio-keys): 'keypad_slide' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
--
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: /ocp/target-module@58000000/dss@0: failed to match any schema with compatible: ['ti,omap4-dss']
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: /ocp/target-module@58000000/dss@0/target-module@1000/dispc@0: failed to match any schema with compatible: ['ti,omap4-dispc']
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: /ocp/target-module@58000000/dss@0/target-module@3000/encoder@0: failed to match any schema with compatible: ['ti,omap4-venc']
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: /ocp/target-module@58000000/dss@0/target-module@4000/encoder@0: failed to match any schema with compatible: ['ti,omap4-dsi']
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: /ocp/target-module@58000000/dss@0/target-module@5000/encoder@0: failed to match any schema with compatible: ['ti,omap4-dsi']
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: /ocp/target-module@58000000/dss@0/target-module@6000/encoder@0: failed to match any schema with compatible: ['ti,omap4-hdmi']
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: /ocp/target-module@5a000000/iva: failed to match any schema with compatible: ['ti,ivahd']
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: thermal-zones: 'cpu_thermal' does not match any of the regexes: '^[a-zA-Z][a-zA-Z0-9\\-]{1,10}-thermal$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/thermal/thermal-zones.yaml
>> arch/arm/boot/dts/ti/omap/omap4-panda.dtb: gpio_keys (gpio-keys): 'buttonS2' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: /sound: failed to match any schema with compatible: ['ti,abe-twl6040']
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: sound (ti,abe-twl6040): ti,mclk-freq: b'\x02I\xf0\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: sound (ti,abe-twl6040): ti,mcpdm: b'\x00\x00\x00\xb6' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: sound (ti,abe-twl6040): ti,twl6040: b'\x00\x00\x00\x90' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda.dtb: encoder0 (ti,tfp410): 'ti,deskew' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/ti,tfp410.yaml
--
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: /ocp/target-module@58000000/dss@0: failed to match any schema with compatible: ['ti,omap4-dss']
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: /ocp/target-module@58000000/dss@0/target-module@1000/dispc@0: failed to match any schema with compatible: ['ti,omap4-dispc']
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: /ocp/target-module@58000000/dss@0/target-module@3000/encoder@0: failed to match any schema with compatible: ['ti,omap4-venc']
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: /ocp/target-module@58000000/dss@0/target-module@4000/encoder@0: failed to match any schema with compatible: ['ti,omap4-dsi']
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: /ocp/target-module@58000000/dss@0/target-module@5000/encoder@0: failed to match any schema with compatible: ['ti,omap4-dsi']
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: /ocp/target-module@58000000/dss@0/target-module@6000/encoder@0: failed to match any schema with compatible: ['ti,omap4-hdmi']
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: /ocp/target-module@5a000000/iva: failed to match any schema with compatible: ['ti,ivahd']
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: thermal-zones: 'cpu_thermal' does not match any of the regexes: '^[a-zA-Z][a-zA-Z0-9\\-]{1,10}-thermal$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/thermal/thermal-zones.yaml
>> arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: gpio_keys (gpio-keys): 'buttonS2' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: /sound: failed to match any schema with compatible: ['ti,abe-twl6040']
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: sound (ti,abe-twl6040): ti,mclk-freq: b'\x02I\xf0\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: sound (ti,abe-twl6040): ti,mcpdm: b'\x00\x00\x00\xb6' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: sound (ti,abe-twl6040): ti,twl6040: b'\x00\x00\x00\x90' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: encoder0 (ti,tfp410): 'ti,deskew' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/ti,tfp410.yaml
--
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: /ocp/target-module@58000000/dss@0: failed to match any schema with compatible: ['ti,omap4-dss']
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: /ocp/target-module@58000000/dss@0/target-module@1000/dispc@0: failed to match any schema with compatible: ['ti,omap4-dispc']
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: /ocp/target-module@58000000/dss@0/target-module@3000/encoder@0: failed to match any schema with compatible: ['ti,omap4-venc']
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: /ocp/target-module@58000000/dss@0/target-module@4000/encoder@0: failed to match any schema with compatible: ['ti,omap4-dsi']
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: /ocp/target-module@58000000/dss@0/target-module@5000/encoder@0: failed to match any schema with compatible: ['ti,omap4-dsi']
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: /ocp/target-module@58000000/dss@0/target-module@6000/encoder@0: failed to match any schema with compatible: ['ti,omap4-hdmi']
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: /ocp/target-module@5a000000/iva: failed to match any schema with compatible: ['ti,ivahd']
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: thermal-zones: 'cpu_thermal' does not match any of the regexes: '^[a-zA-Z][a-zA-Z0-9\\-]{1,10}-thermal$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/thermal/thermal-zones.yaml
>> arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: gpio_keys (gpio-keys): 'buttonS2' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
   	from schema $id: http://devicetree.org/schemas/input/gpio-keys.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: /sound: failed to match any schema with compatible: ['ti,abe-twl6040']
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: sound (ti,abe-twl6040): ti,mclk-freq: b'\x02I\xf0\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: sound (ti,abe-twl6040): ti,mcpdm: b'\x00\x00\x00\xb8' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: sound (ti,abe-twl6040): ti,twl6040: b'\x00\x00\x00\x92' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: encoder0 (ti,tfp410): 'ti,deskew' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/ti,tfp410.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
