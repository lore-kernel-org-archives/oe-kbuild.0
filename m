Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212028;
	b=z42uiE2EwNd9ssOz86KwezvWO/Fxn3fmYk36e0/pN9Zwews+JEFWWih70Dnm++lnF4KF
	 3SgkgILFDhlXsSkEUQzLWsbR8vtL60Nfs+7Nr+PFDpPmuS86nl7uOJ4qC4QO95ud37bTi
	 TIt2irgNHy9Njd1eCOKIr4HKL2NjNh2wkaIraLPJs7nPIyx3n1dkTPA09U7Ih+qZ+LYog
	 u5LzzN0iPax0hKKbvyRSTJLEX/hlHb2Rbmj1kiBnuF/KRVVD/3tMa45JdHEZ5svi5Q4H2
	 dffddYQLjvECKQVtIdxSAaZPt27XO2TAD1Tg1Ly6AYDqUJowhSZv621R7l4IQD3vV0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212028;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1PioKZTUNMTf32ohj9Y5EyVCWdcXuDzPrmT9+7XW74k=;
	b=h8+JZBeAh2Hvfu4wGn79zkuXQgrDDWxJKHhpu50eNGyrTwzD79cfLs7Hq2QfqHRFnsEY
	 H4+VVIp+9ndDfMQ6hW529gPxE3iP3dceuSg3rDV0WnOP4SWHRYidGNc8aI7Jcjcjm9aMl
	 g+ltnnIAKAJAhYL1JRBNceKEfGeX8YSBKQfM4j8hJg+9tTwMtWSfwOsEJLkU9vQTBOZZT
	 v0U0nlvAOCNlbuID5Uk/GHE0j0MfLf1+0azbC1KxQkbKD3dGxRob5Eo1MLMW8S8cEHtfm
	 LIZJCYf++wKm6zEWO+ql7U8IGkE7Oz9sAXbeneGKhF8zQBFv4D1VXvoJS/E0y5KvNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HzCf+T9t;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA59606A32E
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 11:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA59606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HzCf+T9t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796212028; x=1827748028;
  h=date:from:to:cc:subject:message-id;
  bh=1PioKZTUNMTf32ohj9Y5EyVCWdcXuDzPrmT9+7XW74k=;
  b=HzCf+T9thaZZ6BhS6oe6Lcd2lIPn1SYiDmq1VaSn3L7FrLXg8zG4DpxD
   jAXxmuz4Z5n67C2bXsH7n1OWtCM7Yr2R5kFx3XkW1iJviQGkTylwhh1uv
   1BKGj1ngNios+WWOE8gzV7YRNzBdflBP+fcEJPWU0jXiSsRPEQIMjBPi2
   Lf8QCBfWYmgzN5nP7g8sfYJu2QzFY89yhfGbDd+QrFBj62Zzpli2+m6c1
   4IHMs52VQnTsECx9PhU/TLHi2uEkvsOqRP7wMjJaptQXOXVanBfddxXyJ
   UDbHrc2b8yIaKpst68s3NiHWOMPM99hHU5R1/xWjuC6kMFfUA8Q8z42gJ
   w==;
X-CSE-ConnectionGUID: jlQHxDC0ShyIn+8ejsw6aA==
X-CSE-MsgGUID: 60R4zl6rQxWoaoMAdo8o7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5138211"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5138211"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:47:07 -0800
X-CSE-ConnectionGUID: krChpDxFRtuXL46CkV9ItQ==
X-CSE-MsgGUID: 43vrjiHNSNOSYrXY9jeIAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="14028253"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 02 Dec 2026 03:47:06 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYinf-000000002ww-49By;
	Wed, 02 Dec 2026 11:47:03 +0000
Date: Wed, 02 Dec 2026 12:47:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [gerg-m68knommu:armnommu 3/3]
 arch/arm/mm/alignment.c:799:25: sparse: warning: incorrect type in argument 1
 (different address spaces)
Message-ID: <20261202124245.X7boWPlJ-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: arch/arm/mm/alignment.c:799:25: sparse: warning: incorrect type in argument 1 (different address spaces)"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-m68k@lists.linux-m68k.org
CC: uclinux-dev@uclinux.org
TO: Greg Ungerer <gerg@uclinux.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gerg/m68knommu.git armnommu
head:   a2382762728f9ef1008839db7b5a53db985b4c80
commit: a2382762728f9ef1008839db7b5a53db985b4c80 [3/3] ARM: versatile: support configuring versatile machine for no-MMU
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm-randconfig-r2301-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202124245.X7boWPlJ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202124245.X7boWPlJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202124245.X7boWPlJ-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/arm/mm/alignment.c:799:25: sparse: warning: incorrect type in argument 1 (different address spaces)
   arch/arm/mm/alignment.c:799:25: sparse:    expected void const volatile [noderef] __user *ptr
   arch/arm/mm/alignment.c:799:25: sparse:    got unsigned int [usertype] *ip
   arch/arm/mm/alignment.c:814:25: sparse: warning: incorrect type in argument 1 (different address spaces)
   arch/arm/mm/alignment.c:814:25: sparse:    expected void const volatile [noderef] __user *ptr
   arch/arm/mm/alignment.c:814:25: sparse:    got unsigned short [usertype] *ip

vim +799 arch/arm/mm/alignment.c

c2860d43f5dfab George G. Davis   2009-06-04  792  
1bb9fb0a147f9d Russell King      2019-09-06  793  static int alignment_get_arm(struct pt_regs *regs, u32 *ip, u32 *inst)
67e15fa5b487ad Russell King      2019-08-31  794  {
67e15fa5b487ad Russell King      2019-08-31  795  	u32 instr = 0;
67e15fa5b487ad Russell King      2019-08-31  796  	int fault;
67e15fa5b487ad Russell King      2019-08-31  797  
67e15fa5b487ad Russell King      2019-08-31  798  	if (user_mode(regs))
67e15fa5b487ad Russell King      2019-08-31 @799  		fault = get_user(instr, ip);
67e15fa5b487ad Russell King      2019-08-31  800  	else
25f12ae45fc193 Christoph Hellwig 2020-06-17  801  		fault = get_kernel_nofault(instr, ip);
67e15fa5b487ad Russell King      2019-08-31  802  
67e15fa5b487ad Russell King      2019-08-31  803  	*inst = __mem_to_opcode_arm(instr);
67e15fa5b487ad Russell King      2019-08-31  804  
67e15fa5b487ad Russell King      2019-08-31  805  	return fault;
67e15fa5b487ad Russell King      2019-08-31  806  }
67e15fa5b487ad Russell King      2019-08-31  807  

:::::: The code at line 799 was first introduced by commit
:::::: 67e15fa5b487adb9b78a92789eeff2d6ec8f5cee ARM: mm: fix alignment handler faults under memory pressure

:::::: TO: Russell King <rmk+kernel@armlinux.org.uk>
:::::: CC: Russell King <rmk+kernel@armlinux.org.uk>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
