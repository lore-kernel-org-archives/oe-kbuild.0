Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947122;
	b=c4EetLylltRDfIMsqLjn6uQqYOWehwYfCMzDsv3MS4myupd1pxkv9UT6e5jYh7JjI3jJ
	 zU83D9B68buZnj4RfsoxzxV0TYzti9W+6y+SjF+jhaiy8LXQ7jUBXBUSZai/qnwBayEGH
	 3aOJscqMrMCzrZAUALWmDQexFobhQmSklffJlJPYJSpzNtibfUC60fkMHMQu53v5KN1h8
	 I42FaIVCZs2nuaYKQcs+OZKqB8E6l/F5fZTXxufV4zAJtryfewJPUA+k7unrf2XYSxC9J
	 hmWc4T3MPAoxJforHjmK9zNcnDKvylGe4D3Sc55estG2IMX/BUU+B3UyHjtN1G0NJYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947122;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JE2DoAi5r6L3I7FaOUSIr72KJHbD2UxN0DH7arrokTg=;
	b=L4iSGiKtZR0xO3rhfhNnR7ptkiC6Pu5tQGQRMxZd+1LDIqgCzyguIXwBm8XHSPYGKckW
	 kUtmz2uwDylGLsNX1vH/hf/vaMdxkFO3SOk2AeYPT9n9sHg1NM/vRwMTTDkmk15z/jEmn
	 +B+6oTIJqq+oLAYE5pPM6OEJjwLR84Yp2Nhe5gqsiHPUfMrXJr4jnWbxvAeAuxKtyR3vN
	 w0HTM0iIyR59vkHJSpqPIcJxz8ccdNHZovRwGV6Z6/eoHvkAhwo1jJGyR3xdlAvlSZQY9
	 wmTuvN1j5Foz3SE7AB6H8p91hrmKmA4g9aVdaLUoGFzDgsPJQSOzo8Ya3YdKJTrODhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GVIDalGy;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAB5606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 23:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GVIDalGy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796947121; x=1828483121;
  h=date:from:to:cc:subject:message-id;
  bh=JE2DoAi5r6L3I7FaOUSIr72KJHbD2UxN0DH7arrokTg=;
  b=GVIDalGyMMFW84AJ85QdhoOJeP+bp92fU7M6BZoRq4FGAaQJ2/whgU2f
   Nnkqq0AUoRBaLfXwXRI496PGjTxVVsKds57iIBIaVv9fCHPLnhvBlCeyw
   ExsVK7QBa2sUQ0+sRZaWccR4sEz56fwv175ztK0JPNXr/FPwSua5skRCv
   XOyo7anfEgtmGG2mq9TyJvxFjlBt74VAOL3XfbFgLCZcfm18JnNLno9J4
   6yPmXkbni0orvAwV6ATBIH8yUllsrwRj7eGtcg2rNk2ax5cGs0FoKwOij
   gvbBS+V885OuBigk9WjabDPsYYJk8T8U9Zivqm3a1yakr/YUhwSqUdzUf
   g==;
X-CSE-ConnectionGUID: yI5jMVvCR160WFYxa/e3Zw==
X-CSE-MsgGUID: gXLFyyX3S1Cg3zcWsquZVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6082749"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6082749"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 15:58:40 -0800
X-CSE-ConnectionGUID: 20oyAbzoQ8ewqNKZohk0nA==
X-CSE-MsgGUID: yekTxQ6DTgGqi+zNcuzvig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15880574"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 10 Dec 2026 15:58:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbo21-000000001fb-1aQd;
	Thu, 10 Dec 2026 23:58:37 +0000
Date: Fri, 11 Dec 2026 00:58:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [khilman-omap:omap-testing 9/22]
 arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0:
 failed to match any schema with compatible: ['ti,omap4-hsmmc']
Message-ID: <20261211004608.NGaByd96-lkp@intel.com>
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
head:   5ce86751fbdc2832a460f12984abcc7f0a37cbae
commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713 [9/22] ARM: dts: omap: dm816x: refactor and align MMC node
:::::: branch date: 4 hours ago
:::::: commit date: 9 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261211/20261211004608.NGaByd96-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211004608.NGaByd96-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211004608.NGaByd96-lkp@intel.com/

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
