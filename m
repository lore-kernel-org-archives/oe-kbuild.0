Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556598;
	b=FcnTWnG6+h34R0Ujc6gzvp0dTptl/5oUnLTkboj/k9Y0tqzZB9Dm5bYVVCQs0yYZ9Mqc
	 zdICyXMWKAKTwfCtjnNkorAHNzfQ5fuxBaI1+pMH/+Gj95A6yr4mMXQOUkVvCS3opffAd
	 +kvVztWgXc9pWJghvxZHMPjSOiuUn0HTogB6zfdTJ7av1P/1oz34e8UhQYi8BFgT1X9FE
	 XzXk5PhaPiEkKKzh97FD7tIyZ1wLJdD9/Z7/joHHlKgBsk36nzeJp0PeAG5p0ExsRhNXN
	 gL9gUHs4SmIym6PT6NGKWRqihUa+cywyGnBnIDbg4/FaJzhIjHUSY2B4jsR+UIrk8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZF0EMu97gZuC7x3qXmVnWEm4w9HhB2b3R3+VSCrj7oM=;
	b=bxGSiEnUGAaTLRyP+v2aTPIYPgBuslALBDcjILZ5w2I+A1ZoMHB4+yF98Bo7xzBqwl8s
	 HDRpFeqJeHiCxrCc3ZFaQ3oOOtJSfaFjyJad9FZx1gA1FnCelPm8PQrB0oBXzR+O975cY
	 c0LStpswBUvtdGTXC6DMcrhn4cOJr6OnUf5HxWJjk094TRpAx6xrai6sDL7matfmMs/Qd
	 q/vJykBhXbBKSN6BsTRG6ssi8Fz9lMFmKdGM+7UGddBJZhWWFcL2W0sibPq+ek7NzjkBP
	 W2DZ/QUtEXa5+w5y55tuO95BpfaYlhJejBWJv50mUqQRQQMgTWZPdY66538/2itHYGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WEvk+JXw;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898A8606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WEvk+JXw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556597; x=1828092597;
  h=date:from:to:cc:subject:message-id;
  bh=ZF0EMu97gZuC7x3qXmVnWEm4w9HhB2b3R3+VSCrj7oM=;
  b=WEvk+JXwCc5QeOa/bsUKSTMB5v1lKy5It6FdFMuMlopEohIPwjO+hdhM
   hXBI0ieixFNzgaEDrDFNzSV9wuxyBqhvy7uG48fot+JgSoF/kb7oUgHMd
   cAVSdaj/YbB+ryendXcMpIWODGijTCKSiaJ28Ke4FWJHF7fs3qTCW8n8i
   AhNtHvfYYSUcs+6JCaKCToc4PHeULwZPplJqbSA3VSAroYm493+Dsr3W+
   UVneH+i5ClYn+eOhdY0yDx1EDs8Pb2n+e1y/pmzq2TpnJw8JVrFvhfutE
   qk7TClM+AkznWtECfeGcXqPg/w66VT2xR8Nubjqj+Ogg0/s4QkdRmdKOd
   g==;
X-CSE-ConnectionGUID: X5My4Pt6T/i5qQoQwvZWpQ==
X-CSE-MsgGUID: 2/dgSAiYTJGpIYEqB8lHYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498748"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498748"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: 9P4rXukxT6y321Vihd7j8g==
X-CSE-MsgGUID: QfdpXnzOQl2mArX1/R8CpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14968457"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yf-14td;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [khilman-omap:omap-testing 9/22]
 arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0:
 failed to match any schema with compatible: ['ti,omap4-hsmmc']
Message-ID: <20261206011317.WwjYXZnh-lkp@intel.com>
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
:::::: branch date: 30 hours ago
:::::: commit date: 4 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261206/20261206011317.WwjYXZnh-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206011317.WwjYXZnh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206011317.WwjYXZnh-lkp@intel.com/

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
