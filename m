Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932535;
	b=Ca6xaIPv/zN7IMnKIQ2EstTyrexMLx+VQjZVb25XwHgSTT14CyzUZoiP8gSMQBEcion4
	 lgi9FYsRwJrwliYPGC9z06NQ9Cnh7xEp1DciUpXdZNlANX57khPVdBfq7fI7/BoDl5nW9
	 Fl7qjGa3EsudqJBdSHYfvWiGeyrJZPRXfUldY/bI1qieMOxczghKUt62Uud38nlPe9jSn
	 RDeJa2YCK+I2BF82haZpZl/5YzyRqPGK9UdNB/O8AUcPW2OvDuiY2h89fwH+UNA8YjwR2
	 tO+25R41yYPR0HupDfpX2PkxzfGpDjyPN9p+YregEDOrLsWY8W5+HkZvSZX+RFt2PWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932535;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rXtf+kHPatUnBQ42sJiwsGrTrU8YWV2dp6THEjaLVU4=;
	b=N+dYx3IXNy/+Dk5Y7M94jnPGUlM9pv3czGAweN3YLwk+DJAPtcbvjR5Dlaj2wrUNpXHj
	 RZxo51lMeI9qfLtXOSQ07lqVqdjhwLbmlh0BHiDClVzM58ysMZ0QkKCaLOL+f5WIKgmxf
	 6cpDclycpDyAOiTdgGtlxRYXi8JmdWkL8ltHsrAf0lX+hzsImZziconuEVKiGL7s+GkKH
	 f36Ou3pjghj+F9mTT0Yh4cen/+oAHXUHOosmtc4qtY2IRonFeUW+p0M0jGyqTWBZnuXx+
	 ENtoM28TStldWsOyMZp3nNtAllPkW2ROW04sMKPLPI+W0VIkMmj71DbYHQdhX1HmO/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nl0xXQJs;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2FE606A33A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 19:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2FE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nl0xXQJs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796932536; x=1828468536;
  h=date:from:to:cc:subject:message-id;
  bh=K5NHB3q/O39rzhODVIW86Nh4pnL4VVl3ERT4IuHCHoY=;
  b=nl0xXQJs331IIHJ+MJi/kajuvTZ+ZWvYwH4C5L34Yg3wQ0I79OB/ksKa
   G4gYVG+0GyMPcnh8wgJfhP4nVeaQOMl8fWUPQ+/Gp2jW3ZN7Hg4x/2c/g
   HyHjA0NrCEV/wo9hdezNQzR7j+TzcZ6ITStUVMMk5l45EUlgu8+AQzB3X
   HrjU75zXgFwGQRim0O/E/w6p6VoleILurBzeA7Kwrty9R07f0bAs+A0dX
   h/aUyrzVCKXoLdVVDQ4TtqFvCsAtGS1Y9Kb9KnprN66HDpgKxoQ3xemxK
   N2Dn6sHvt1Iv5Bf2GB97mwD4p0bNEANcxmGfuW/I8YNwwVQAWWf6vYIdm
   w==;
X-CSE-ConnectionGUID: v+TWJRNZTNKPBqp1TsiJlA==
X-CSE-MsgGUID: wFIy2ztsSquPryBSVfNjag==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="98324"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="98324"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 11:55:34 -0800
X-CSE-ConnectionGUID: /4TbAjlcR5e0uCudUqZdIg==
X-CSE-MsgGUID: Kb1JAocKSQOPAC9Tp6wBbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15558569"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 11:55:32 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbkEj-000000001bv-16vd;
	Thu, 10 Dec 2026 19:55:29 +0000
Date: Thu, 10 Dec 2026 20:54:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [bmc:aspeed/arm/dt 11/34]
 arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb:
 /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible:
 ['aspeed,ast2600-lhc']
Message-ID: <20261210204550.vuvdU2Nu-lkp@intel.com>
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
commit: ce5f31b375c1471070a046b8c90ed702da6aa2e0 [11/34] ARM: dts: aspeed: Add Intel JNCRP BMC
:::::: branch date: 19 hours ago
:::::: commit date: 4 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210204550.vuvdU2Nu-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210204550.vuvdU2Nu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210204550.vuvdU2Nu-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:640.36-644.7: Warning (unique_unit_address_if_enabled): /ahb/apb/lpc@1e789000/reset-controller@98: duplicate unit-address (also used in node /ahb/apb/lpc@1e789000/uart-routing@98)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/lpc@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2600-lhc']
>> arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dtb: /ahb/apb/bus@1e7a0000/syscon@0: failed to match any schema with compatible: ['aspeed,ast2600-i3c-global', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
