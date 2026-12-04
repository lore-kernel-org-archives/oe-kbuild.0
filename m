Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346037;
	b=Zb+5N6v8UQIsWcK6JPDuLk7KQIkNyMaHNkBT5y9gM+ELwaTIMIZs/A/bviZIKWTSvOr2
	 XQESEK+oIc18OTNvZzBLRONdOGwre+pEmBnjdrabYR0+0dfjO5D2cx6ZFcdrzWj1ovlGr
	 +xPEH/3t6OSfzsOZ44HQQ3dZnpQeTdePQ9yDMEmpyvyD/tPjRg4MRCFlmjQ/nHuc4yQNu
	 IJ84I70ceREa4ETlwA3dY0yyips1Iyn8t78A5+2tQFHqSO7eBqGAoe8ksIeJm7JLFrejG
	 PNBCxK5yfSu4MO+qDD4tYQ4D2yO6EvnaEd+0aUZlbl9L02+e9YJMPFNog6NZaH32iNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346037;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OFSteia3WunrZusQuRU9JDnF7XVlO8e8lNDGRcltvNI=;
	b=DsK2Q6raoIXuZJ/MNp0OrCQKMA1+IBmFABMcURbPvEo4fqMVCOEdnIU0XEKpD/iHYwgj
	 vkIWV46jTHpTin5yC7sEJf1eg8adhGD0BDV3pCgU7THKU9SswoB4i7uFgfxJqGRMmxu52
	 oEMUJVLB2xPVeSQu0h2BIt8o3Ynm8jg8zJ4k515jMnQvSJlob7FhnCPTJX/R4Q9iHuHC+
	 U1pjO0lpyMUlSa5lCsNBbtLuWhVi0s4Dds/iFxAMVR+ihOA6h96avEJl2z0H0xI/Zpibf
	 eGm2IZYA4D0DE5zXEq9Fkh6E5J3IJP57Pl50mY93rwYZYYmQ6lAkVPPWj7VlH87+XLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grYWPAuj;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2759F606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 01:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2759F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=grYWPAuj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796346036; x=1827882036;
  h=date:from:to:cc:subject:message-id;
  bh=OFSteia3WunrZusQuRU9JDnF7XVlO8e8lNDGRcltvNI=;
  b=grYWPAujnUE7qBWB/SuoLX6Cz09IYTdyMSVOk729aba/WrOOwMAUzyub
   4RI5hsDsAuMbNUnqwSwX/krUZOLrGTalxAdiCZ1UgnU0aHpd/P8DYlJUA
   1YBwHhYBkxY1y0P3Nnn59YJ20AgCJFb3hWCnZpzr7OisnNz4ceUf+uDMy
   HqQ8Kyy5ArQ7eipg/5NpYvKN1RThWO6a8bboDXSQCf0coonqA03oeMVEf
   T6CL6+hsVRpwEge2smbhxyZdsmXfHne5EZW1L6hUUGqgTBd7FoIQ72GPy
   M8WlX6k56ff1OlDHJD8DiIkAZCFYJIWsmnrJC/Hv3r2EKA5kfO25b/KP9
   g==;
X-CSE-ConnectionGUID: wtCh9Ru4TjmV7UF71HeszA==
X-CSE-MsgGUID: FNjDZJ1mRiSPQNqlp96b3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5425617"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5425617"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:00:36 -0800
X-CSE-ConnectionGUID: lJju50PJTIGA1PwtnDSq1A==
X-CSE-MsgGUID: nmZZtK3RQeG2gCVvM6QePg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13984228"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 17:00:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHf6-0000000046S-2Pqy;
	Fri, 04 Dec 2026 01:00:32 +0000
Date: Fri, 04 Dec 2026 02:00:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: arch/x86/kernel/irq.c:102:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261204015021.ln0Wd15C-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Thomas Gleixner <tglx@kernel.org>
CC: Radu Rendec <radu@rendec.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 2b57c69917eeba3ee657f252257e37f31916ba2a x86/irq: Make irqstats array based
date:   6 months ago
:::::: branch date: 8 hours ago
:::::: commit date: 6 months ago
config: i386-randconfig-2301-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204015021.ln0Wd15C-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204015021.ln0Wd15C-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2b57c69917ee ("x86/irq: Make irqstats array based")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204015021.ln0Wd15C-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/x86/kernel/irq.c:102:9: sparse: sparse: Initializer entry defined twice
   arch/x86/kernel/irq.c:105:9: sparse:   also defined here

vim +102 arch/x86/kernel/irq.c

115bbf0c1b60cb Dmitry Ilvokhin        2026-05-17   72  
2b57c69917eeba Thomas Gleixner        2026-05-17   73  #define ITS(idx, sym, txt) [IRQ_COUNT_##idx] =				\
2b57c69917eeba Thomas Gleixner        2026-05-17   74  	{ .skip_vector = idx## _VECTOR, .symbol = sym, .text = txt }
6b39ba771e3c78 Thomas Gleixner        2008-10-16   75  
2b57c69917eeba Thomas Gleixner        2026-05-17   76  static struct irq_stat_info irq_stat_info[IRQ_COUNT_MAX] __ro_after_init = {
2b57c69917eeba Thomas Gleixner        2026-05-17   77  	ISS(NMI,			"NMI",	"  Non-maskable interrupts\n"),
6b39ba771e3c78 Thomas Gleixner        2008-10-16   78  #ifdef CONFIG_X86_LOCAL_APIC
2b57c69917eeba Thomas Gleixner        2026-05-17   79  	ISS(APIC_TIMER,			"LOC",	"  Local timer interrupts\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17   80  	ISS(SPURIOUS,			"SPU",	"  Spurious interrupts\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17   81  	ISS(APIC_PERF,			"PMI",	"  Performance monitoring interrupts\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17   82  	ISS(IRQ_WORK,			"IWI",	"  IRQ work interrupts\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17   83  	ISS(ICR_READ_RETRY,		"RTR",	"  APIC ICR read retries\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17   84  	ISS(X86_PLATFORM_IPI,		"PLT",	"  Platform interrupts\n"),
0428e01a2f13a6 Thomas Gleixner        2017-08-28   85  #endif
6b39ba771e3c78 Thomas Gleixner        2008-10-16   86  #ifdef CONFIG_SMP
2b57c69917eeba Thomas Gleixner        2026-05-17   87  	ISS(RESCHEDULE,			"RES",	"  Rescheduling interrupts\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17   88  	ISS(CALL_FUNCTION,		"CAL",	"  Function call interrupts\n"),
6b39ba771e3c78 Thomas Gleixner        2008-10-16   89  #endif
2b57c69917eeba Thomas Gleixner        2026-05-17   90  	ISS(TLB,			"TLB",	"  TLB shootdowns\n"),
0444c9bd0cf4e0 Jan Beulich            2009-11-20   91  #ifdef CONFIG_X86_THERMAL_VECTOR
2b57c69917eeba Thomas Gleixner        2026-05-17   92  	ISS(THERMAL_APIC,		"TRM",	"  Thermal event interrupt\n"),
0444c9bd0cf4e0 Jan Beulich            2009-11-20   93  #endif
4efc0670baf4b1 Andi Kleen             2009-04-28   94  #ifdef CONFIG_X86_MCE_THRESHOLD
2b57c69917eeba Thomas Gleixner        2026-05-17   95  	ISS(THRESHOLD_APIC,		"THR",	"  Threshold APIC interrupts\n"),
6b39ba771e3c78 Thomas Gleixner        2008-10-16   96  #endif
24fd78a81f6d3f Aravind Gopalakrishnan 2015-05-06   97  #ifdef CONFIG_X86_MCE_AMD
2b57c69917eeba Thomas Gleixner        2026-05-17   98  	ISS(DEFERRED_ERROR,		"DFR",	"  Deferred Error APIC interrupts\n"),
24fd78a81f6d3f Aravind Gopalakrishnan 2015-05-06   99  #endif
c1ebf835617035 Andi Kleen             2009-07-09  100  #ifdef CONFIG_X86_MCE
2b57c69917eeba Thomas Gleixner        2026-05-17  101  	ISS(MCE_EXCEPTION,		"MCE",	"  Machine check exceptions\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17 @102  	ISS(MCE_POLL,			"MCP",	"  Machine check polls\n"),
6b39ba771e3c78 Thomas Gleixner        2008-10-16  103  #endif
ecca25029473be Zhao Yakui             2019-04-30  104  #ifdef CONFIG_X86_HV_CALLBACK_VECTOR
2b57c69917eeba Thomas Gleixner        2026-05-17  105  	ITS(HYPERVISOR_CALLBACK,	"HYP",	"  Hypervisor callback interrupts\n"),
51d4e5daa32808 Vitaly Kuznetsov       2018-01-24  106  #endif
51d4e5daa32808 Vitaly Kuznetsov       2018-01-24  107  #if IS_ENABLED(CONFIG_HYPERV)
2b57c69917eeba Thomas Gleixner        2026-05-17  108  	ITS(HYPERV_REENLIGHTENMENT,	"HRE",	"  Hyper-V reenlightenment interrupts\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17  109  	ITS(HYPERV_STIMER0,		"HVS",	"  Hyper-V stimer0 interrupts\n"),
501b32653ebf49 Feng Wu                2015-05-19  110  #endif
dcf0926e9b899e Paolo Bonzini          2024-01-04  111  #if IS_ENABLED(CONFIG_KVM)
2b57c69917eeba Thomas Gleixner        2026-05-17  112  	ITS(POSTED_INTR,		"PIN",	"  Posted-interrupt notification event\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17  113  	ITS(POSTED_INTR_NESTED,		"NPI",	"  Nested posted-interrupt event\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17  114  	ITS(POSTED_INTR_WAKEUP,		"PIW",	"  Posted-interrupt wakeup event\n"),
1b03d82ba15e89 Jacob Pan              2024-04-23  115  #endif
a05385d84b2af6 Sean Christopherson    2025-12-05  116  #ifdef CONFIG_GUEST_PERF_EVENTS
2b57c69917eeba Thomas Gleixner        2026-05-17  117  	ISS(PERF_GUEST_MEDIATED_PMI,	"VPMI",	"  Perf Guest Mediated PMI\n"),
a05385d84b2af6 Sean Christopherson    2025-12-05  118  #endif
1b03d82ba15e89 Jacob Pan              2024-04-23  119  #ifdef CONFIG_X86_POSTED_MSI
2b57c69917eeba Thomas Gleixner        2026-05-17  120  	ISS(POSTED_MSI_NOTIFICATION,	"PMN",	"  Posted MSI notification event\n"),
2b57c69917eeba Thomas Gleixner        2026-05-17  121  #endif
2b57c69917eeba Thomas Gleixner        2026-05-17  122  };
2b57c69917eeba Thomas Gleixner        2026-05-17  123  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
