Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564206;
	b=lI4WltifXpFn+YRnEyJt3oHrGF/auoNbznRCSI1A7B/pUmbKvYokmbwjyXXvpXUVakFs
	 6wMjJmUx9D7N09641vbLwPCdbAXIQzIdeW5v3lQISewC+/RrLjUmvImsggKYvfdw3+NrB
	 db7JvMYOlGfOoKpbw6HE5UgaeIP+E5gvSek8mcTHobpE6tPUaItExd6SYsd8XnAbd6QsE
	 HpoJjKXulZtn3svJB5nspLboZP4YiQD2/Vy7CP9AMgS1+EJ53XqpfDhOTvp/vkhgkqm7l
	 ZRMWqof0Q2SaLhLDHnXrL83+e9WaFAZwDCTufTjtoBLv46A58AWZW+KHdh5LFTg6BIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564206;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZmsDTzRrDke/rauNdyHw7UJFRNbCbZhVtE6K8g0GdWA=;
	b=OmpklZu708VSvqarnudDi9wpv8zKuLpLwO4FF5vug4ZyapXcClUaz075aKmhYQXSxJ/E
	 W9creJ05gka8beRMOCxN0BYsDlXXLsOQrCFpaOTiBta/av9XpLD5ynXf+k7cX4UahmyjJ
	 MBDJLKFG5nZd0Rfi4J3IdSPgDLSLbdrOwqW3ZJ5NH8fjlEvc+5FBJedp29ws+XXGSrmA2
	 csGh7ekH1KmLYriw6yGbBtghOEVEvCl9eeGab0jX98B5tmJv5JD/JJVnivfet8slJPNf4
	 vhf7+fJ9SmiaZjnDrl4joQqre5cxNfus67MOIKCzrePfftDgyCNj43DCVD2fgHD00+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AjBgOi4q;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A1F606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 17:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AjBgOi4q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798564205; x=1830100205;
  h=date:from:to:cc:subject:message-id;
  bh=ZmsDTzRrDke/rauNdyHw7UJFRNbCbZhVtE6K8g0GdWA=;
  b=AjBgOi4qUlPPdDYuiU0ny9KXi2D+Iu67CJtBav9tK6V+3/eErXkuHodd
   xGxVYX4Ky33NEUghO/d4nMhUo0xWz/ceZvIw4UZmiRUAspXKV6Dg7c52B
   4un/E7v5B3iazyqB0jVuDlvb+clufc+36eDiuDsOa3oRNNuRlEWCO1BE4
   fBwd46WNs8mP1xom1PklZzVjBfTOq54Bo28ahljRPbaY8eKs86WYGkgJe
   hReOQsQmq63kFr4GN0Qzd++0QfdLxBCK2jH+rZ4JHnbGgeXmh6HEt4KwY
   W/VF+79u3/A8on83Or5il5XsHUDD2XlSBb0pks96+cSVEQMBvSXxgIldT
   Q==;
X-CSE-ConnectionGUID: pcWGa0fhRf+r/ezvpoaYTg==
X-CSE-MsgGUID: enPi3fznStGulQNr3C8DrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7413710"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7413710"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 09:10:05 -0800
X-CSE-ConnectionGUID: YSah6hhGTyK4lacYD96Vow==
X-CSE-MsgGUID: LLeJHiNjT/Ozt8CrfUFInw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="22155913"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 29 Dec 2026 09:10:03 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiai1-000000004HX-1xPg;
	Tue, 29 Dec 2026 17:10:01 +0000
Date: Tue, 29 Dec 2026 18:09:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 5/84]
 arch/arm/boot/dts/xilinx/zynq-cc108.dtb: clkc@100 (xlnx,ps7-clkc):
 fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array',
 'boolean', 'null'
Message-ID: <20261229180552.WQ8WqiMN-lkp@intel.com>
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
TO: Boris Brezillon <bbrezillon@kernel.org>
CC: Miquel Raynal <miquel.raynal@bootlin.com>

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: c9f1c5d3884f37297df67f459c785e3dd2c92b57 [5/84] ARM: dts: zynq: Add minimal DT for Macronix board
:::::: branch date: 5 days ago
:::::: commit date: 6 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261229/20261229180552.WQ8WqiMN-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229180552.WQ8WqiMN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261229180552.WQ8WqiMN-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/xilinx/zynq-cc108.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-cc108.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-cc108.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-cc108.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-cc108.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-cc108.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-cc108.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-cc108.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-cc108.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-cc108.dtb: tpiu@f8803000 (arm,coresight-tpiu): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-tpiu.yaml
--
   arch/arm/boot/dts/xilinx/zynq-microzed.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-microzed.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-microzed.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-microzed.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-microzed.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-microzed.dtb: clkc@100 (xlnx,ps7-clkc): ps-clk-frequency: b'\x01\xfc\xa0U' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-microzed.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-microzed.dtb: pinctrl@700 (xlnx,pinctrl-zynq): usb0-default:conf: 'io-standard' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/pinctrl/xlnx,pinctrl-zynq.yaml
   arch/arm/boot/dts/xilinx/zynq-microzed.dtb: conf: io-standard: b'\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-microzed.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
--
   	from schema $id: http://devicetree.org/schemas/display/bridge/adi,adv7511.yaml
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: hdmi-tx@39 (adi,adv7511): 'dvdd-3v-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/adi,adv7511.yaml
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: hdmi-tx@39 (adi,adv7511): 'bgvdd-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/adi,adv7511.yaml
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: /axi/i2c@e0004000/i2c-mux@74/i2c@7/hwmon@34: failed to match any schema with compatible: ['ti,ucd9248']
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: /axi/i2c@e0004000/i2c-mux@74/i2c@7/hwmon@35: failed to match any schema with compatible: ['ti,ucd9248']
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: /axi/i2c@e0004000/i2c-mux@74/i2c@7/hwmon@36: failed to match any schema with compatible: ['ti,ucd9248']
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zc702.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: clkc@100 (xlnx,ps7-clkc): ps-clk-frequency: b'\x01\xfc\xa0U' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc702.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
--
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: hdmi-tx@39 (adi,adv7511): 'dvdd-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/adi,adv7511.yaml
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: hdmi-tx@39 (adi,adv7511): 'pvdd-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/adi,adv7511.yaml
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: hdmi-tx@39 (adi,adv7511): 'dvdd-3v-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/adi,adv7511.yaml
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: hdmi-tx@39 (adi,adv7511): 'bgvdd-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/display/bridge/adi,adv7511.yaml
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zc706.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: clkc@100 (xlnx,ps7-clkc): ps-clk-frequency: b'\x01\xfc\xa0U' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc706.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
--
   arch/arm/boot/dts/xilinx/zynq-zc770-xm010.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm010.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm010.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm010.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zc770-xm010.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm010.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm010.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm010.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm010.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm010.dtb: tpiu@f8803000 (arm,coresight-tpiu): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-tpiu.yaml
--
   arch/arm/boot/dts/xilinx/zynq-zc770-xm011.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm011.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm011.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm011.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zc770-xm011.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm011.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm011.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm011.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm011.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm011.dtb: tpiu@f8803000 (arm,coresight-tpiu): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-tpiu.yaml
--
   arch/arm/boot/dts/xilinx/zynq-zc770-xm012.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm012.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm012.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm012.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zc770-xm012.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm012.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm012.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm012.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm012.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm012.dtb: tpiu@f8803000 (arm,coresight-tpiu): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-tpiu.yaml
--
   arch/arm/boot/dts/xilinx/zynq-zc770-xm013.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm013.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm013.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm013.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zc770-xm013.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm013.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zc770-xm013.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm013.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm013.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zc770-xm013.dtb: tpiu@f8803000 (arm,coresight-tpiu): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-tpiu.yaml
--
   arch/arm/boot/dts/xilinx/zynq-zed.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-zed.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-zed.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zed.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zed.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zed.dtb: clkc@100 (xlnx,ps7-clkc): ps-clk-frequency: b'\x01\xfc\xa0U' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zed.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zed.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zed.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zed.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
--
   arch/arm/boot/dts/xilinx/zynq-zturn.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-zturn.dtb: accelerometer@53 (adi,adxl345): 'interrupt-names' is a dependency of 'interrupts'
   	from schema $id: http://devicetree.org/schemas/iio/accel/adi,adxl345.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zturn.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zturn.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn.dtb: clkc@100 (xlnx,ps7-clkc): ps-clk-frequency: b'\x01\xfc\xa0U' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zturn.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
--
   arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: accelerometer@53 (adi,adxl345): 'interrupt-names' is a dependency of 'interrupts'
   	from schema $id: http://devicetree.org/schemas/iio/accel/adi,adxl345.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: clkc@100 (xlnx,ps7-clkc): ps-clk-frequency: b'\x01\xfc\xa0U' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zturn-v5.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
--
   arch/arm/boot/dts/xilinx/zynq-zybo.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-zybo.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-zybo.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zybo.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zybo.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zybo.dtb: clkc@100 (xlnx,ps7-clkc): ps-clk-frequency: b'\x02\xfa\xf0\x80' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zybo.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zybo.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zybo.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zybo.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
--
   arch/arm/boot/dts/xilinx/zynq-zybo-z7.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-zybo-z7.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
   arch/arm/boot/dts/xilinx/zynq-zybo-z7.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
   arch/arm/boot/dts/xilinx/zynq-zybo-z7.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-zybo-z7.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zybo-z7.dtb: clkc@100 (xlnx,ps7-clkc): ps-clk-frequency: b'\x01\xfc\xa0U' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/xilinx/zynq-zybo-z7.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
   arch/arm/boot/dts/xilinx/zynq-zybo-z7.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zybo-z7.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
   arch/arm/boot/dts/xilinx/zynq-zybo-z7.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
--
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: / (mxicy,zynq-mxic-picozed): compatible: 'oneOf' conditional failed, one must be fixed:
   	['mxicy,zynq-mxic-picozed', 'xlnx,zynq-7000'] is too short
   	['mxicy,zynq-mxic-picozed', 'xlnx,zynq-7000'] does not contain items matching the given schema
   	'mxicy,zynq-mxic-picozed' is not one of ['adapteva,parallella', 'digilent,zynq-zybo', 'digilent,zynq-zybo-z7', 'ebang,ebaz4205', 'myir,zynq-zturn-v5', 'myir,zynq-zturn', 'xlnx,zynq-cc108', 'xlnx,zynq-zc702', 'xlnx,zynq-zc706', 'xlnx,zynq-zc770-xm010', 'xlnx,zynq-zc770-xm011', 'xlnx,zynq-zc770-xm012', 'xlnx,zynq-zc770-xm013']
   	'avnet,zynq-microzed' was expected
   	'avnet,zynq-zed' was expected
   	'mxicy,zynq-mxic-picozed' is not one of ['xlnx,zynqmp-zc1751']
   	'xlnx,zynqmp-zc1232-revA' was expected
   	'xlnx,zynqmp-zc1254-revA' was expected
   	'xlnx,zynqmp-zcu1275-revA' was expected
   	'xlnx,zynqmp-zcu100-revC' was expected
--
   	'xlnx,zynq-7000' is not one of ['xlnx,zynqmp-sm-k26-rev2', 'xlnx,zynqmp-sm-k26-rev1', 'xlnx,zynqmp-sm-k26-revB', 'xlnx,zynqmp-sm-k26-revA', 'xlnx,zynqmp-sm-k26', 'xlnx,zynqmp']
   	'xlnx,zynq-7000' is not one of ['xlnx,zynqmp-smk-k26-rev2', 'xlnx,zynqmp-smk-k26-rev1', 'xlnx,zynqmp-smk-k26-revB', 'xlnx,zynqmp-smk-k26-revA', 'xlnx,zynqmp-smk-k26', 'xlnx,zynqmp']
   	'xlnx,zynq-7000' is not one of ['xlnx,zynqmp-sk-kd240-rev1', 'xlnx,zynqmp-sk-kd240-revB', 'xlnx,zynqmp-sk-kd240-revA', 'xlnx,zynqmp-sk-kd240', 'xlnx,zynqmp']
   	'xlnx,zynq-7000' is not one of ['xlnx,zynqmp-sk-kr260-revA', 'xlnx,zynqmp-sk-kr260-revY', 'xlnx,zynqmp-sk-kr260-revZ', 'xlnx,zynqmp-sk-kr260', 'xlnx,zynqmp']
   	'xlnx,zynq-7000' is not one of ['xlnx,zynqmp-sk-kr260-rev2', 'xlnx,zynqmp-sk-kr260-rev1', 'xlnx,zynqmp-sk-kr260-revB', 'xlnx,zynqmp-sk-kr260', 'xlnx,zynqmp']
   	'xlnx,zynq-7000' is not one of ['xlnx,zynqmp-sk-kv260-revA', 'xlnx,zynqmp-sk-kv260-revY', 'xlnx,zynqmp-sk-kv260-revZ', 'xlnx,zynqmp-sk-kv260', 'xlnx,zynqmp']
   	'xlnx,zynq-7000' is not one of ['xlnx,zynqmp-sk-kv260-rev2', 'xlnx,zynqmp-sk-kv260-rev1', 'xlnx,zynqmp-sk-kv260-revB', 'xlnx,zynqmp-sk-kv260', 'xlnx,zynqmp']
   	'amd,mbv' was expected
   	'xlnx,zynq-7000' is not one of ['xlnx,versal-net-vnx-revA', 'xlnx,versal-net-vnx', 'xlnx,versal-net']
   	from schema $id: http://devicetree.org/schemas/soc/xilinx/xilinx.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: /: failed to match any schema with compatible: ['mxicy,zynq-mxic-picozed', 'xlnx,zynq-7000']
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: pmu@f8891000 (arm,cortex-a9-pmu): 'reg' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/pmu.yaml
   arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: /axi/adc@f8007100: failed to match any schema with compatible: ['xlnx,zynq-xadc-1.00.a']
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: /axi/slcr@f8000000: failed to match any schema with compatible: ['xlnx,zynq-slcr', 'syscon', 'simple-mfd']
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: /axi/slcr@f8000000/clkc@100: failed to match any schema with compatible: ['xlnx,ps7-clkc']
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: clkc@100 (xlnx,ps7-clkc): fclk-enable: b'\x00\x00\x00\x0f' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: clkc@100 (xlnx,ps7-clkc): ps-clk-frequency: b'\x01\xfc\xa0U' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: /axi/slcr@f8000000/rstc@200: failed to match any schema with compatible: ['xlnx,zynq-reset']
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: etb@f8801000 (arm,coresight-etb10): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: etb@f8801000 (arm,coresight-etb10): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: etb@f8801000 (arm,coresight-etb10): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etb10.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: tpiu@f8803000 (arm,coresight-tpiu): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-tpiu.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: tpiu@f8803000 (arm,coresight-tpiu): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-tpiu.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: tpiu@f8803000 (arm,coresight-tpiu): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-tpiu.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: funnel@f8804000 (arm,coresight-static-funnel): 'clock-names', 'clocks', 'reg' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-static-funnel.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: funnel@f8804000 (arm,coresight-static-funnel): compatible: ['arm,coresight-static-funnel', 'arm,primecell'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-static-funnel.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: ptm@f889c000 (arm,coresight-etm3x): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etm.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: ptm@f889c000 (arm,coresight-etm3x): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etm.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: ptm@f889c000 (arm,coresight-etm3x): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etm.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: ptm@f889d000 (arm,coresight-etm3x): clock-names:1: 'atclk' was expected
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etm.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: ptm@f889d000 (arm,coresight-etm3x): clock-names: ['apb_pclk', 'dbg_trc', 'dbg_apb'] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etm.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: ptm@f889d000 (arm,coresight-etm3x): clocks: [[1, 27], [1, 46], [1, 47]] is too long
   	from schema $id: http://devicetree.org/schemas/arm/arm,coresight-etm.yaml
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: /axi/clkwizard@43c20000: failed to match any schema with compatible: ['xlnx,clk-wizard-5.1']
>> arch/arm/boot/dts/xilinx/zynq-mxic-picozed.dtb: clkwizard@43c20000 (xlnx,clk-wizard-5.1): xlnx,clk-wizard-num-outputs: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
