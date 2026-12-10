Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884701;
	b=cJswMcvZycNbzz/6p+pxnYmj6221WVGROoldgk1n0K1JOEcEYorMCYP+Qo6RiRC16Bh+
	 dbJpZx1MhZAHWynIsRP01SdaZ6o3dyju/tZrFzi8ebWLAtjMsYfRwooge5d3kPGmyK9VY
	 FVaVjqLKvCwfUTaTYCKNSaqta1bS4bPqEV7yciF9chvkRRC8ke3ktF20OjIq3Wb1rM+D3
	 HPxnN4C4hbPigtKhuO/TFj0SpiCsxho0Pi/YZqxJIkSMR6Qvud9GP7/eSkUIWqi8srNSr
	 HMZL1IX7tgEd3R+QS/EUbn+mjZ+nLKwcWbirbo5ySAA28qirqL12nJcPnxrtpMC55EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884701;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=R3FQ0xq616eM/9zBNvm5s0AIhc3wgYwZQ7m1XGbsb1o=;
	b=IGYibcydIH+14ESBo/puNW2c0CTcnJLTT6nV4ROzGHmW2mDKaUwuEPNeyrMlIKXVhYY8
	 fFm23S8LeqeZ3vjXMUwFZzVNP1wfIeGq4/gBh1NxLBkl1c43kg4XCuJ6L+eQ77OHI4jIA
	 W9jQvrC2oGnMZ92FB90LErvRvnB7CmWbqWxXig2iE3Sjr1bHrWDIJAjlMErbgR6BcolFt
	 dUb5BgMsxNEaVAbTRJjaFx2HgWyDCB5QcED+cx3bED7tkS/K+n3Qh3clu6hZ6Mxffjdi8
	 KjZn5TY15PogVf2TdEBMIyfgaXFD4gYB9bNQ7RwH23CLqh39i/XI9RWNgNv0ScjajEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PHun0Lkp;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC70B606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 06:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC70B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PHun0Lkp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796884702; x=1828420702;
  h=date:from:to:cc:subject:message-id;
  bh=R3FQ0xq616eM/9zBNvm5s0AIhc3wgYwZQ7m1XGbsb1o=;
  b=PHun0Lkp1FLjHLDWJO8n0rZym/UkWZ2HJ8lr3wwfviMbIyzn1BGc8Z4H
   /oBWxd/gRG3q3VgIuO06+ZR5rsl4xWDjAajbgyTVC5tQn3E2ASHRxM0of
   wgxViQx4VWxNvaDC3l0ve3q1PxXP/vZEFrTrcgZw57Jpx9/BV8RNC5KEE
   qJVZn6bQBDdTP5R3tHQvjpoOsmk3BWfeJOmOZ+XIgR43WrBudCN31YWsl
   bIzPSGupjCn+Daj3dyaM4rgbDgImaDktKplUy4B/5lmSRTpMmM7XNb4es
   5q/DfV3R5CWKVXxiWv828EiymdLN3OuN3DJm8aYVcoLQGG2GCHMkS/pcc
   A==;
X-CSE-ConnectionGUID: a+Yi8JbMSpSu2/in7lFVKw==
X-CSE-MsgGUID: tQ2t4qvGTKy+KErMUL5sEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5722282"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5722282"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:38:21 -0800
X-CSE-ConnectionGUID: SD+LsMYATNybcXWlUkxJ9g==
X-CSE-MsgGUID: w3z3nuN8QHOJmovkEhsDPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15679180"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 09 Dec 2026 22:38:19 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbXnF-000000001SJ-2DFO;
	Thu, 10 Dec 2026 06:38:17 +0000
Date: Thu, 10 Dec 2026 07:37:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [bmc:aspeed/arm/dt 10/34]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261210073551.XqbrDgFk-lkp@intel.com>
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
TO: Dawid Glazik <dawid.glazik@linux.intel.com>
CC: Andrew Jeffery <andrew@codeconstruct.com.au>
CC: Andrew Lunn <andrew@lunn.ch>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git aspeed/arm/dt
head:   5b5aef54019395591f2dd98b2fd60c947b8840b1
commit: db4239447ba3e9e6a9a3adbfe88fc8dd6821d149 [10/34] ARM: dts: aspeed: Add Intel AVCRP BMC
:::::: branch date: 6 hours ago
:::::: commit date: 3 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210073551.XqbrDgFk-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210073551.XqbrDgFk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210073551.XqbrDgFk-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-avcrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
