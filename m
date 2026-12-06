Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556537;
	b=CMgWDDAdE1wf4/7lrX9VZQySZsFrEqcrGZb5f6Ext7RkfDEt3cSqPRzpP68S3hf6JszG
	 ivKGtsV+8HlAIz8UmHN+YYDZ2uWiXVf/KoL4WY16eqrmBB4uD5YIInJTQZmysCeJBnzrq
	 ZW6Qldj+R9XvkPIV3XMxYFWTtYJ5XE1wPBcdobdwskNxeQN1UUvhWyLwZdXSn0LspbgkZ
	 +qtiN++bfLFY8fBHT8sRPc7MKrKV2SwKqCg+cUrIIC5tkyARvo2a85cL8EW8IkTgfb/R4
	 BoOyYfDxmEtRl1XnUv/ysnAPmks3Gy+ZYA2UtB7ZGb/t6YP37B7yWpMZ6aYSzU4PBrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pb93NLYzFaOFjOZT1ZPlw1BPcELnSKYctCN1Ul9W2Nc=;
	b=r9Zw51BZ/L9fvOCFghQ68esdEAjNgPGco3JsuaYTOjTsaKyONmngZ/q0VRJz7gaRgeF2
	 /psaUikmpsYHsoViLtxA00mIyiH5PL5Zf+rNPD6VWmLHMZ4UW8QvFNPxTwwckQSl3kaNC
	 8RRC2mnQNjXexBP5OF/EAf5gLjlo5dzwBG60NKUiXKgBLzvDLEBFYL8/QvfYCgzeugyQ/
	 w1i5Rgs+RVFqPATp+TkDOJfzGEZyl/8SHE3xblZF/FVFilfQJGsGhGIGTnK6u1HYtySyA
	 DF62njNlFn6hTnAI/UGetfvJJ7zTtuZrlDQxhcLZYcgCKeafuhKK5ex3eQssXSjtdJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AkdWlUYq;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21A2606A322
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AkdWlUYq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556537; x=1828092537;
  h=date:from:to:cc:subject:message-id;
  bh=pb93NLYzFaOFjOZT1ZPlw1BPcELnSKYctCN1Ul9W2Nc=;
  b=AkdWlUYq3cskpBlSTwfekOvNxISLJtKTOoqJXXZNXXL7VuECvFwPi1P2
   Oy5Lzq71CNPkG2f6Aa760RPY0Hl/zJyD4qDwKH+QsBz1JkTpMxGMLV4HD
   8JOTWmGO15MhfuSssEuM8m4T9+/6tB9QFPuPmfP9+gkMkAZXhmxfjSioQ
   ivrwGMa8Oq8JNXSf8uz2JPe21fiXEBZ9j+4Ub0ODfgscEibfwnKXm6kL/
   QtE4Lg4nKWzbLaFv4B+XnkO9fPIvC8bqW6EFjJX3yKoJ+q1Lkr6BOBpgJ
   q2A+2oOn5LcILgqbgYblp/YiH6Su74m/nCRa97+ZyB3cFbR3Lo2SKH6EX
   Q==;
X-CSE-ConnectionGUID: sxnS1FxES8SoU7hfCVltHg==
X-CSE-MsgGUID: oJkgYpEKSRSKjxZK0NtCiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498691"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498691"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: YqEemF+nRAu1vo+NQ1825g==
X-CSE-MsgGUID: rv8sLwdvREqLV9MD/PfgcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804092"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vl-1OYw;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [khilman-omap:omap-testing 9/22]
 arch/arm/boot/dts/ti/omap/dm8168-evm.dtb: /ocp/target-module@48060000/mmc@0:
 failed to match any schema with compatible: ['ti,omap4-hsmmc']
Message-ID: <20261205013858.K3gGeXUr-lkp@intel.com>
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
:::::: branch date: 6 hours ago
:::::: commit date: 3 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205013858.K3gGeXUr-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205013858.K3gGeXUr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205013858.K3gGeXUr-lkp@intel.com/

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
