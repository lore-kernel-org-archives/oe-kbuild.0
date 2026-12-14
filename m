Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212754;
	b=H5dVndg278bF4Og8WoI1Gm0HbRhJkMteagHHlcw21BJ1a7Zl02092n/gJMY1aZRjzqbM
	 ng/lASZjO0WsS2tXhn8AhQdY9r4Fad17JDYAgFCNv7VWwCNTBFBQswks4Hjf8nSaV/xOa
	 nmtU9/v7xMbaBQ9gNT4PrhkjIgE5HtgS55AIhvK73a0Sz+nZ5JJLPQu0kgTCoWzEs5GW5
	 QHfehfdX6X5lSC1iIsvKXBys2tPmSGoeE8zXyhRRx5fF1KIUyVmreWJA8knD2MncYlax/
	 uwWQgdEgwieLLOc5HqwMnM1gLVMp40Prw7ifZGBMG2jmY84UmdpU/52wKGMlXsJFkPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212754;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3YM6YI8qVyY9O5Z5egr7NKDfE//ISBkk+a3nYw5Dk/8=;
	b=PtSBkycipNveiS0KCDXMXL9d4yd7Zch2Ul0stDDJJVLEGYgwaNE8MIFMQd65Lau+vhAg
	 kCTtwhO071S/5yIXF6WX/0Ai3kJKLUid4kyIXdyZFN9prC7m/frBAdd5nA7QX5+7VYgF1
	 uVkuqeotBHJlWyW8WRV1zzC9CbbOPCg2GnX7cKklRyzXSHAvMN+Rwf9oPcqSOpTwrG70y
	 mI7xcqOzzsnUfF2uuplJlXP2gSqPbWojjyB0JTE6hCywitKpwIJ7ZK4eUhBq29o9ugXZx
	 pIvu+JejLtEe0o3bxzMq98Slu+cCPCU+/H275wUlPCZCfF/1lygY+qyo7x+P9HPKTug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hvOPsdIg;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA344606A31D
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 01:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA344606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hvOPsdIg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797212753; x=1828748753;
  h=date:from:to:cc:subject:message-id;
  bh=3YM6YI8qVyY9O5Z5egr7NKDfE//ISBkk+a3nYw5Dk/8=;
  b=hvOPsdIgXEr3MGyoHrjPHioTjpVod0dfAol03TGh1Kchl0wm3ryxs6LU
   LqfuXjfwfRJ5CeI3hjK9zHgr3rYlgsyicsmd1CyEzVA/pfYEVKWWWfsTF
   J/smGIg1XaqhtKX+5sOluZ7wxRncON/aWx8ljZCJkUEL3J8ragsU9424X
   UoYZ3Y0TTPt9K0YKMc3piNlA74HIGQVY1pt1Y2tYQObdvKyMbtDz/324R
   45zaPHK/BJCNF6KVWCQCjxQ13w1pvKD73DpkOeAppMXxYDM9Y11ZaFBwd
   xKVXL8aoIP1ZQ66f6KcY1/YxmLp3unGyjDa0kzPpf+xv9V/VW/DnUERUp
   g==;
X-CSE-ConnectionGUID: CIlZgLrORFWIJOixS7L4pA==
X-CSE-MsgGUID: vU8fKaUWT7+jGXaNmuagow==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6149511"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6149511"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 17:45:52 -0800
X-CSE-ConnectionGUID: srAr/agVS0iEdEI5WnnnlA==
X-CSE-MsgGUID: DrHbBcn8Qpygh1+Il7EqXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16380550"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 13 Dec 2026 17:45:51 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcv8O-000000002jp-3R7n;
	Mon, 14 Dec 2026 01:45:48 +0000
Date: Mon, 14 Dec 2026 02:45:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linusw-pinctrl:for-next 9/9]
 arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb:
 /soc/pinctrl@2000000: failed to match any schema with compatible:
 ['allwinner,sun55i-a523-pinctrl']
Message-ID: <20261214024051.IWf1wL9H-lkp@intel.com>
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
CC: linux-gpio@vger.kernel.org
TO: Linus Walleij <linusw@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git for-next
head:   88af039582e5ac3100a9735a2e90270ffd20da98
commit: 88af039582e5ac3100a9735a2e90270ffd20da98 [9/9] Merge branch 'devel' into for-next
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214024051.IWf1wL9H-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214024051.IWf1wL9H-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214024051.IWf1wL9H-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi:108.6-1146.4: Warning (unit_address_vs_reg): /soc: node has a reg or ranges property, but no unit name
>> arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: /soc/pinctrl@2000000: failed to match any schema with compatible: ['allwinner,sun55i-a523-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: mmc0-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: mmc1-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: mmc2-pins: allwinner,pinmux: b'\x00\x00\x00\x03' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: rgmii0-pins: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: rgmii1-pins: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: uart0-pb-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: /soc/pinctrl@7022000: failed to match any schema with compatible: ['allwinner,sun55i-a523-r-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun55i-a527-cubie-a5e.dtb: r-i2c-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
--
   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi:108.6-1146.4: Warning (unit_address_vs_reg): /soc: node has a reg or ranges property, but no unit name
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: /soc/pinctrl@2000000: failed to match any schema with compatible: ['allwinner,sun55i-a523-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: mmc0-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: mmc1-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: mmc2-pins: allwinner,pinmux: b'\x00\x00\x00\x03' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: rgmii0-pins: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: rgmii1-pins: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: spdif-ph-pin: allwinner,pinmux: b'\x00\x00\x00\x04' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: uart0-pb-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: /soc/pinctrl@7022000: failed to match any schema with compatible: ['allwinner,sun55i-a523-r-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: r-i2c-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-h728-x96qpro+.dtb: r-ir-rx-pl-pin: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
--
   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi:108.6-1146.4: Warning (unit_address_vs_reg): /soc: node has a reg or ranges property, but no unit name
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: /soc/pinctrl@2000000: failed to match any schema with compatible: ['allwinner,sun55i-a523-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: ir-rx-pi-pin: allwinner,pinmux: b'\x00\x00\x00\x03' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: ledc-ph-pin: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: mmc0-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: mmc1-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: mmc2-pins: allwinner,pinmux: b'\x00\x00\x00\x03' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: rgmii0-pins: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: rgmii1-pins: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: spi0-pj-pins: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: spi0-cs0-pj-pin: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: spi0-hold-pj-pin: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: spi0-wp-pj-pin: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: uart0-pb-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: /soc/pinctrl@7022000: failed to match any schema with compatible: ['allwinner,sun55i-a523-r-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun55i-t527-avaota-a1.dtb: r-i2c-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
--
   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi:108.6-1146.4: Warning (unit_address_vs_reg): /soc: node has a reg or ranges property, but no unit name
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: /soc/pinctrl@2000000: failed to match any schema with compatible: ['allwinner,sun55i-a523-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: mmc0-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: mmc1-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: mmc2-pins: allwinner,pinmux: b'\x00\x00\x00\x03' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: rgmii0-pins: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: rgmii1-pins: allwinner,pinmux: b'\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: spi0-pc-pins: allwinner,pinmux: b'\x00\x00\x00\x04' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: spi0-cs0-pc-pin: allwinner,pinmux: b'\x00\x00\x00\x04' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: uart0-pb-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: uart1-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: uart1-rts-cts-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: /soc/pinctrl@7022000: failed to match any schema with compatible: ['allwinner,sun55i-a523-r-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun55i-t527-orangepi-4a.dtb: r-i2c-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
