Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612975;
	b=wpz2T8eTq3poFDr3TW9uNDmyMnC6DwUkBpYDYLVqjy5VPYOf3MnZVweQVo7W3n7eVFui
	 ZZpvafYlQyb1RUwtXsTsTBPm8+9wZ//6v8rk1JPz9hxiD12WJpU+x15SPkwjbR0t+q+mF
	 UN4ug6PypaPkSZd0sO/11k5OIm3Dz8hPUXsrMhY2c3m61Pa6IGPCRUzcXkRlQcy3S0zra
	 eYXxQ4EmwsNcg+ahsnxSKkgKkeEMWUkeNqnKQFSlUzn98jg3uxbs3V45ah3GmlfvG9YcH
	 Pi8qiUxphccFk25yuACc9Kq/Sax1UB7ZWyWJem1nW9DHs5DxC7uF6rABIWbcy7dyQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612975;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HRS5Ten/hsKoDGmCqRjpaTNo6UiVOOJCMdGIoZwLitE=;
	b=JvsL5A4zwqXFvR11tQKfIFLj5g9SjmDSkBVkNkVJs2xK0KfYyS6VhfJE4ZTbDwKYHWLG
	 e5EU3NmFBQwCAmI/tuqKtax5F8biufa7urGL4kXwzFpM5AxZLV3GC0LBqpnokJAz7KiJy
	 p9DEUi2gVvcH1uSYki8fgJttt+nsnfqC8LQ6kLx2VX97yMb9j6KnrUGYfCQ7kcMCU73UM
	 KivlzTVvAGtIxxp5oszcHbAn7YZsPv00YwU97S9XLjnr45PYKCuEnfm2Sxf/AwhF57sOn
	 nc6VoJ3BsEMk+8mDyvEkky9YtAAZOJjkspS99x+dY0HUUIZ7gY7W9+ngkOWdCfcUT2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grguq9SX;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D36606A326
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 03:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D36606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grguq9SX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796612975; x=1828148975;
  h=date:from:to:cc:subject:message-id;
  bh=HRS5Ten/hsKoDGmCqRjpaTNo6UiVOOJCMdGIoZwLitE=;
  b=grguq9SXNTrK+Edhl0JsN3ba7vrIahH83cvKt7JMzlfnVijDe1NRgXIg
   U015JmriyVPP9xvjZTmI21HcIYP0TLA7b6BsVfA0is5AuXtRO52xEh0wJ
   O3lcgjsG5PqXZLyEKqtc0dwummn3ANNGtsp2ftoSwWpN2JkBYR5sRMZTq
   p9wWn4xO/0mw34BRvH7fxI4GqFN56lUPGaul0o49gw8S2Nfenqs96u++i
   fUqX4Hbt1rQuweiAGkVHo0GWQYm3Y9l/wTWny/qEanCh89OuWyVSUOLVi
   Is0S+JczkTN7bjHTKR03ZpHkT0wkjM8RY13bW0hp4o1lCUdzdnR3+xyW9
   w==;
X-CSE-ConnectionGUID: MVxEfKtmSNeY76kKp9fMNw==
X-CSE-MsgGUID: JcoRSRO/SimBI1n5TY0vpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5589044"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5589044"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 19:09:35 -0800
X-CSE-ConnectionGUID: N0//bdupT5Kjs+MHldHNYQ==
X-CSE-MsgGUID: 17ZujjkfQmeLtSGgi1/7gA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14573101"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 06 Dec 2026 19:09:33 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaP6Z-000000005NC-1B5B;
	Mon, 07 Dec 2026 03:09:31 +0000
Date: Mon, 07 Dec 2026 04:08:45 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [khilman-omap:omap-testing 9/22]
 arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0:
 failed to match any schema with compatible: ['ti,omap4-hsmmc']
Message-ID: <20261207040559.xrljl7P6-lkp@intel.com>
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
TO: Andrew Goodbody <andrew.goodbody@linaro.org>
CC: "Kevin Hilman (TI)" <khilman@baylibre.com>
CC: Ettore Chimenti <ettore.chimenti@linaro.org>
CC: Andreas Kemnade <andreas@kemnade.info>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git omap-testing
head:   e7c3652351d5c511cd9a70bf4b2a1733e8265a93
commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713 [9/22] ARM: dts: omap: dm816x: refactor and align MMC node
:::::: branch date: 2 days ago
:::::: commit date: 5 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207040559.xrljl7P6-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207040559.xrljl7P6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207040559.xrljl7P6-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/ethernet@4a120000: failed to match any schema with compatible: ['ti,dm816-emac']
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-reg-offset: b'\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-mod-reg-offset: b'\x00\x00\t\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-ram-offset: b'\x00\x00 \x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: ethernet@4a120000 (ti,dm816-emac): ti,davinci-ctrl-ram-size: b'\x00\x00 \x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/spi@48030000/flash@0: failed to match any schema with compatible: ['w25x32']
>> arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0: failed to match any schema with compatible: ['ti,omap4-hsmmc']
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: serial@48020000 (ti,am3352-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['ti,am3352-uart', 'ti,omap3-uart'] is too long
   	'ti,am3352-uart' is not one of ['ti,am64-uart', 'ti,j721e-uart']
   	'ti,am654-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/8250_omap.yaml
   arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: serial@48022000 (ti,am3352-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['ti,am3352-uart', 'ti,omap3-uart'] is too long
   	'ti,am3352-uart' is not one of ['ti,am64-uart', 'ti,j721e-uart']
   	'ti,am654-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/8250_omap.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
