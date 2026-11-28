Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795882964;
	b=y1hJ3iWFbhNGMKNYmzF0fGoZXwDQBMPgwx8hbW2rlHBT3OJcdPjJRVH6AKZZYblBi1yc
	 qSW2A7HwWd8LZsGd8L3HrLRkys9bZAe1XJbgqGDap/qZ4Ld2rswAn9303FmIVQW40BjSB
	 ZwPMAhcBbH6WbvycDNxPE063SnEmBg5BdOsRr1juNI2st42locTa6M33sAqnyZJ1IiTRK
	 tb2pTMtGtMfcTBdPEJUMWNudY7YMh5Rq1y7nsp5OUTjrHlxuQAuPkpCk8L9fKtVnNX0gM
	 d2u5xsjWkB59+ha6XMcEsoFB8/U0AQEuzLSRcnrRb1rBcnbg7vLQvL1pusti+52aRjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795882964;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=C/WJ4+haqF6iJIgi3l12f5AGhQy0U2izDYMAOZmnamU=;
	b=FLEkUGdu3kDqFp+lZKNarmiAt/WnTGyoDHLdvAZHUTP65ccgL9HL5bzntFAgI8SnMCZ1
	 PVjo126HpNwFK2IMNW7INnSMe1upozvV+dlIv+u0Q7Pvcd03RnyyEDF8p4uY84c634DtS
	 PoliRpWNO3psJawVgmBIvddasixCeUEVw6p7UGwP8U7QNg4JajrzERebgRYdv04Bf0NvK
	 UtKQcmmGXWL0MCf2fc1zXjq04GrY9IeBIm0Z23EYR7DanONF9YTnnhzuD3nZTZp20A1a/
	 5qpldqOB+lQmCuLpYZ3IwWRWMyPDmgdJib4uiNkpHZyQGbQmEvf8uJY9ypahPErFlSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YuM2Cp67;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBA4606A31C
	for <oe-kbuild@lists.linux.dev>; Sat, 28 Nov 2026 16:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBA4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YuM2Cp67
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795882962; x=1827418962;
  h=date:from:to:cc:subject:message-id;
  bh=VMJmX1tG75Zi1PUP3PA4ibZdEVN9skHseHsW7uGVt7Y=;
  b=YuM2Cp67GGoFLcIm8Q9B0w0dmPPD6so7nY6opgmWGJw/eOpCUkAlBHFG
   62J9uKATlN2KTVokIoUo1aEqM0xlz68d6nnYUmWqgMAoM0T3dJPFTHWBV
   MxjE6ag77Mp6NmSHR7raK1MW2Etx6D2/gxGrB9712CAkAEhz5ip735NG6
   PYPQu8Mhzh/YdFw1EfJB7JVl7IxktZIfiEvlgXpAMjabyMT85ii5uwj7C
   xrua62E7pdNByWdgVUM8esvlGsZ7RAeb2XC1bKY7cI31RqPJuPoVCqj0r
   LVAySse5Ti0jKEWwhXG1elX9PubDH+4GdC5g0rbw8EGoqvQ0032I9gbyq
   Q==;
X-CSE-ConnectionGUID: E84g5bFmSmmR8EtKyzb+kA==
X-CSE-MsgGUID: FfGaSMJOR/yLwnzT7j/P4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4825743"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4825743"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 08:22:41 -0800
X-CSE-ConnectionGUID: gRIN4OHwQyid0lNF1hELbQ==
X-CSE-MsgGUID: hKtkvulZSF2by2LJU3jZHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12449186"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 28 Nov 2026 08:22:40 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXLC9-000000000k2-1p1U;
	Sat, 28 Nov 2026 16:22:37 +0000
Date: Sat, 28 Nov 2026 17:21:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/sched.h:779:73: sparse: sparse: bitfield
 'value' has invalid width (0)
Message-ID: <20261128171244.pjE1RH0l-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: Manual check reason: "low confidence static check first_new_problem: include/linux/sched.h:779:73: sparse: sparse: bitfield 'value' has invalid width (0)"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Christoph Hellwig <hch@lst.de>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
commit: 769d603fc44f896e7f61de7f0cdb8b78d46bc8c8 raid6: hide internals
date:   6 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 6 months ago
config: powerpc64-randconfig-r2302-20261128 (https://download.01.org/0day-ci/archive/20261128/20261128171244.pjE1RH0l-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261128/20261128171244.pjE1RH0l-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 769d603fc44f ("raid6: hide internals")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261128171244.pjE1RH0l-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   include/linux/cpumask.h:924:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:924:1: sparse: sparse: got }
   include/linux/cpumask.h:935:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:935:1: sparse: sparse: got }
   include/linux/cpumask.h:972:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:972:1: sparse: sparse: got }
   include/linux/cpumask.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:987:1: sparse: sparse: got }
   include/linux/cpumask.h:999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:999:1: sparse: sparse: got }
   include/linux/cpumask.h:1011:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1011:1: sparse: sparse: got }
   include/linux/cpumask.h:1021:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1021:1: sparse: sparse: got }
   include/linux/cpumask.h:1079:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1079:1: sparse: sparse: got }
   include/linux/cpumask.h:1085:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1085:1: sparse: sparse: got }
   include/linux/cpumask.h:1090:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1090:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1090:16: sparse: sparse: got true
   include/linux/cpumask.h:1091:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1091:1: sparse: sparse: got }
   include/linux/cpumask.h:1097:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1097:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1097:16: sparse: sparse: got true
   include/linux/cpumask.h:1098:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1098:1: sparse: sparse: got }
   include/linux/cpumask.h:1115:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1115:1: sparse: sparse: got }
   include/linux/cpumask.h:1118:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got free_cpumask_var
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got }
   include/linux/cpumask.h:1165:44: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1165:44: sparse: sparse: got online
   include/linux/cpumask.h:1166:46: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1166:46: sparse: sparse: got possible
   include/linux/cpumask.h:1229:29: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1229:29: sparse: sparse: got cpu_online
   include/linux/cpumask.h:1232:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1232:1: sparse: sparse: got }
   include/linux/cpumask.h:1237:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1237:1: sparse: sparse: got }
   include/linux/cpumask.h:1242:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1242:1: sparse: sparse: got }
   include/linux/cpumask.h:1247:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1247:1: sparse: sparse: got }
   include/linux/cpumask.h:1252:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1252:1: sparse: sparse: got }
   include/linux/cpumask.h:1257:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1257:1: sparse: sparse: got }
   include/linux/cpumask.h:1331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1331:1: sparse: sparse: got }
   include/linux/cpumask.h:1355:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1355:1: sparse: sparse: got }
   include/linux/cpumask.h:1377:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1377:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/smp.h:18:15: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:18:15: sparse: sparse: got *
   include/linux/smp.h:25:25: sparse: sparse: expected ; at end of declaration
   include/linux/smp.h:25:25: sparse: sparse: Expected } at end of specifier
   include/linux/smp.h:25:25: sparse: sparse: got func
   include/linux/smp.h:27:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:27:1: sparse: sparse: got }
   include/linux/smp.h:50:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:50:57: sparse: sparse: got func
   include/linux/smp.h:53:44: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:53:44: sparse: sparse: got cond_func
   include/linux/smp.h:70:48: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:70:48: sparse: sparse: got func
   include/linux/smp.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:73:1: sparse: sparse: got }
   include/linux/smp.h:95:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:163:40: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:163:40: sparse: sparse: got func
   include/linux/smp.h:165:45: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:165:45: sparse: sparse: got func
   include/linux/smp.h:168:43: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:168:43: sparse: sparse: got func
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:17:23: sparse: sparse: expected ; at end of declaration
   include/linux/workqueue_types.h:17:23: sparse: sparse: Expected } at end of specifier
   include/linux/workqueue_types.h:17:23: sparse: sparse: got data
   include/linux/workqueue_types.h:23:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/workqueue_types.h:23:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: expected ; at end of declaration
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: Expected } at end of specifier
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: got unwind_mask
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:779:43: sparse: sparse: undefined identifier '__bits_per'
   include/linux/sched.h:779:43: sparse: sparse: bad constant expression type
>> include/linux/sched.h:779:73: sparse: sparse: bitfield 'value' has invalid width (0)
   include/linux/sched.h:780:43: sparse: sparse: undefined identifier '__bits_per'
   include/linux/sched.h:780:43: sparse: sparse: bad constant expression type
>> include/linux/sched.h:780:67: sparse: sparse: bitfield 'bucket_id' has invalid width (0)
   include/linux/sched.h:923:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:923:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:923:41: sparse: sparse: got *
   include/linux/sched.h:924:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:924:41: sparse: sparse: got *
   include/linux/sched.h:925:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:925:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:977:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:977:60: sparse: sparse: got :
   include/linux/sched.h:978:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:978:66: sparse: sparse: got :
   include/linux/sched.h:979:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:979:55: sparse: sparse: got :
   include/linux/sched.h:980:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:980:55: sparse: sparse: got :
   include/linux/sched.h:983:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:983:41: sparse: sparse: got :
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1006:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1006:54: sparse: sparse: got :
   include/linux/sched.h:1009:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1009:50: sparse: sparse: got :
   include/linux/sched.h:1010:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1010:50: sparse: sparse: got :
   include/linux/sched.h:1012:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1012:56: sparse: sparse: got :
   include/linux/sched.h:1022:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1022:55: sparse: sparse: got :
   include/linux/sched.h:1035:52: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1035:52: sparse: sparse: got :
   include/linux/sched.h:1043:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1043:51: sparse: sparse: got :
   include/linux/sched.h:1055:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1055:56: sparse: sparse: got :
   include/linux/sched.h:1655:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1655:1: sparse: sparse: got }
   include/linux/sched.h:2086:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:37:16: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:37:16: sparse: sparse: got signed
   lib/raid/raid6/powerpc/altivec4.c:46:45: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:46:45: sparse: sparse: got SHLBYTE
   lib/raid/raid6/powerpc/altivec4.c:49:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec4.c:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   lib/raid/raid6/powerpc/altivec4.c:60:27: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:60:27: sparse: sparse: got __builtin_vec_cmpgt
   lib/raid/raid6/powerpc/altivec4.c:61:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec4.c:61:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c:73:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:73:19: sparse: sparse: got wd0
   lib/raid/raid6/powerpc/altivec4.c:74:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:74:19: sparse: sparse: got wd1
   lib/raid/raid6/powerpc/altivec4.c:75:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:75:19: sparse: sparse: got wd2
   lib/raid/raid6/powerpc/altivec4.c:76:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:76:19: sparse: sparse: got wd3
   lib/raid/raid6/powerpc/altivec4.c:77:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:77:19: sparse: sparse: got x1d
   lib/raid/raid6/powerpc/altivec4.c:83:17: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec4.c:83:17: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec4.c:83:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec4.c:83:25: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:83:25: sparse: sparse: got <
   lib/raid/raid6/powerpc/altivec4.c:83:37: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:83:37: sparse: sparse: got +=
   lib/raid/raid6/powerpc/altivec4.c:85:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:86:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:87:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:88:25: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec4.c:88:25: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec4.c:88:17: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec4.c:88:36: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:88:36: sparse: sparse: got >=
   lib/raid/raid6/powerpc/altivec4.c:88:44: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec4.c:88:44: sparse: sparse: got --
   lib/raid/raid6/powerpc/altivec4.c:90:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:91:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:92:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec4.c:117:17: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec4.c:117:17: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c:119:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec4.c:119:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec4.c:120:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec4.c:120:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec4.c:121:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec4.c:121:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec4.c:122:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec4.c:122:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec4.c:123:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec4.c:123:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec4.c:124:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec4.c:124:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec4.c:125:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec4.c:125:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec4.c:126:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec4.c:126:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c:131:9: sparse: sparse: Expected ; at the end of type declaration
--
   include/linux/cpumask.h:924:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:924:1: sparse: sparse: got }
   include/linux/cpumask.h:935:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:935:1: sparse: sparse: got }
   include/linux/cpumask.h:972:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:972:1: sparse: sparse: got }
   include/linux/cpumask.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:987:1: sparse: sparse: got }
   include/linux/cpumask.h:999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:999:1: sparse: sparse: got }
   include/linux/cpumask.h:1011:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1011:1: sparse: sparse: got }
   include/linux/cpumask.h:1021:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1021:1: sparse: sparse: got }
   include/linux/cpumask.h:1079:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1079:1: sparse: sparse: got }
   include/linux/cpumask.h:1085:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1085:1: sparse: sparse: got }
   include/linux/cpumask.h:1090:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1090:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1090:16: sparse: sparse: got true
   include/linux/cpumask.h:1091:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1091:1: sparse: sparse: got }
   include/linux/cpumask.h:1097:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1097:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1097:16: sparse: sparse: got true
   include/linux/cpumask.h:1098:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1098:1: sparse: sparse: got }
   include/linux/cpumask.h:1115:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1115:1: sparse: sparse: got }
   include/linux/cpumask.h:1118:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got free_cpumask_var
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got }
   include/linux/cpumask.h:1165:44: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1165:44: sparse: sparse: got online
   include/linux/cpumask.h:1166:46: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1166:46: sparse: sparse: got possible
   include/linux/cpumask.h:1229:29: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1229:29: sparse: sparse: got cpu_online
   include/linux/cpumask.h:1232:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1232:1: sparse: sparse: got }
   include/linux/cpumask.h:1237:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1237:1: sparse: sparse: got }
   include/linux/cpumask.h:1242:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1242:1: sparse: sparse: got }
   include/linux/cpumask.h:1247:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1247:1: sparse: sparse: got }
   include/linux/cpumask.h:1252:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1252:1: sparse: sparse: got }
   include/linux/cpumask.h:1257:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1257:1: sparse: sparse: got }
   include/linux/cpumask.h:1331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1331:1: sparse: sparse: got }
   include/linux/cpumask.h:1355:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1355:1: sparse: sparse: got }
   include/linux/cpumask.h:1377:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1377:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/smp.h:18:15: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:18:15: sparse: sparse: got *
   include/linux/smp.h:25:25: sparse: sparse: expected ; at end of declaration
   include/linux/smp.h:25:25: sparse: sparse: Expected } at end of specifier
   include/linux/smp.h:25:25: sparse: sparse: got func
   include/linux/smp.h:27:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:27:1: sparse: sparse: got }
   include/linux/smp.h:50:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:50:57: sparse: sparse: got func
   include/linux/smp.h:53:44: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:53:44: sparse: sparse: got cond_func
   include/linux/smp.h:70:48: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:70:48: sparse: sparse: got func
   include/linux/smp.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:73:1: sparse: sparse: got }
   include/linux/smp.h:95:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:163:40: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:163:40: sparse: sparse: got func
   include/linux/smp.h:165:45: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:165:45: sparse: sparse: got func
   include/linux/smp.h:168:43: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:168:43: sparse: sparse: got func
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:17:23: sparse: sparse: expected ; at end of declaration
   include/linux/workqueue_types.h:17:23: sparse: sparse: Expected } at end of specifier
   include/linux/workqueue_types.h:17:23: sparse: sparse: got data
   include/linux/workqueue_types.h:23:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/workqueue_types.h:23:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: expected ; at end of declaration
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: Expected } at end of specifier
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: got unwind_mask
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:779:43: sparse: sparse: undefined identifier '__bits_per'
   include/linux/sched.h:779:43: sparse: sparse: bad constant expression type
>> include/linux/sched.h:779:73: sparse: sparse: bitfield 'value' has invalid width (0)
   include/linux/sched.h:780:43: sparse: sparse: undefined identifier '__bits_per'
   include/linux/sched.h:780:43: sparse: sparse: bad constant expression type
>> include/linux/sched.h:780:67: sparse: sparse: bitfield 'bucket_id' has invalid width (0)
   include/linux/sched.h:923:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:923:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:923:41: sparse: sparse: got *
   include/linux/sched.h:924:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:924:41: sparse: sparse: got *
   include/linux/sched.h:925:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:925:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:977:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:977:60: sparse: sparse: got :
   include/linux/sched.h:978:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:978:66: sparse: sparse: got :
   include/linux/sched.h:979:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:979:55: sparse: sparse: got :
   include/linux/sched.h:980:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:980:55: sparse: sparse: got :
   include/linux/sched.h:983:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:983:41: sparse: sparse: got :
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1006:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1006:54: sparse: sparse: got :
   include/linux/sched.h:1009:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1009:50: sparse: sparse: got :
   include/linux/sched.h:1010:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1010:50: sparse: sparse: got :
   include/linux/sched.h:1012:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1012:56: sparse: sparse: got :
   include/linux/sched.h:1022:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1022:55: sparse: sparse: got :
   include/linux/sched.h:1035:52: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1035:52: sparse: sparse: got :
   include/linux/sched.h:1043:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1043:51: sparse: sparse: got :
   include/linux/sched.h:1055:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1055:56: sparse: sparse: got :
   include/linux/sched.h:1655:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1655:1: sparse: sparse: got }
   include/linux/sched.h:2086:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec1.c:37:16: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:37:16: sparse: sparse: got signed
   lib/raid/raid6/powerpc/altivec1.c:46:45: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:46:45: sparse: sparse: got SHLBYTE
   lib/raid/raid6/powerpc/altivec1.c:49:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   lib/raid/raid6/powerpc/altivec1.c:60:27: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:60:27: sparse: sparse: got __builtin_vec_cmpgt
   lib/raid/raid6/powerpc/altivec1.c:61:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:61:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:73:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:73:19: sparse: sparse: got wd0
   lib/raid/raid6/powerpc/altivec1.c:74:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:74:19: sparse: sparse: got x1d
   lib/raid/raid6/powerpc/altivec1.c:80:17: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec1.c:80:17: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec1.c:80:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec1.c:80:25: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:80:25: sparse: sparse: got <
   lib/raid/raid6/powerpc/altivec1.c:80:37: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:80:37: sparse: sparse: got +=
   lib/raid/raid6/powerpc/altivec1.c:82:25: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec1.c:82:25: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec1.c:82:17: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec1.c:82:36: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:82:36: sparse: sparse: got >=
   lib/raid/raid6/powerpc/altivec1.c:82:44: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:82:44: sparse: sparse: got --
   lib/raid/raid6/powerpc/altivec1.c:90:17: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:90:17: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:92:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec1.c:92:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec1.c:93:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:93:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:98:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:98:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: got {
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: got (
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: got 0
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:104:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c:105:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec1.c:105:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/dynamic_debug.h, include/linux/printk.h, include/asm-generic/bug.h, arch/powerpc/include/asm/bug.h, ...):
   include/linux/jump_label.h:337:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/jump_label.h:337:1: sparse:    int static const [toplevel] [unused] __bool
   include/linux/jump_label.h:199:24: sparse: note: previously declared as:
   include/linux/jump_label.h:199:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   include/asm-generic/bitops/generic-non-atomic.h:76:46: sparse: sparse: undefined identifier 'addr'
   include/asm-generic/bitops/generic-non-atomic.h:76:54: sparse: sparse: undefined identifier 'nr'
   include/asm-generic/bitops/generic-non-atomic.h:79:20: sparse: sparse: undefined identifier 'mask'
--
   include/linux/cpumask.h:924:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:924:1: sparse: sparse: got }
   include/linux/cpumask.h:935:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:935:1: sparse: sparse: got }
   include/linux/cpumask.h:972:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:972:1: sparse: sparse: got }
   include/linux/cpumask.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:987:1: sparse: sparse: got }
   include/linux/cpumask.h:999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:999:1: sparse: sparse: got }
   include/linux/cpumask.h:1011:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1011:1: sparse: sparse: got }
   include/linux/cpumask.h:1021:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1021:1: sparse: sparse: got }
   include/linux/cpumask.h:1079:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1079:1: sparse: sparse: got }
   include/linux/cpumask.h:1085:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1085:1: sparse: sparse: got }
   include/linux/cpumask.h:1090:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1090:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1090:16: sparse: sparse: got true
   include/linux/cpumask.h:1091:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1091:1: sparse: sparse: got }
   include/linux/cpumask.h:1097:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1097:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1097:16: sparse: sparse: got true
   include/linux/cpumask.h:1098:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1098:1: sparse: sparse: got }
   include/linux/cpumask.h:1115:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1115:1: sparse: sparse: got }
   include/linux/cpumask.h:1118:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got free_cpumask_var
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got }
   include/linux/cpumask.h:1165:44: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1165:44: sparse: sparse: got online
   include/linux/cpumask.h:1166:46: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1166:46: sparse: sparse: got possible
   include/linux/cpumask.h:1229:29: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1229:29: sparse: sparse: got cpu_online
   include/linux/cpumask.h:1232:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1232:1: sparse: sparse: got }
   include/linux/cpumask.h:1237:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1237:1: sparse: sparse: got }
   include/linux/cpumask.h:1242:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1242:1: sparse: sparse: got }
   include/linux/cpumask.h:1247:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1247:1: sparse: sparse: got }
   include/linux/cpumask.h:1252:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1252:1: sparse: sparse: got }
   include/linux/cpumask.h:1257:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1257:1: sparse: sparse: got }
   include/linux/cpumask.h:1331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1331:1: sparse: sparse: got }
   include/linux/cpumask.h:1355:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1355:1: sparse: sparse: got }
   include/linux/cpumask.h:1377:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1377:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/smp.h:18:15: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:18:15: sparse: sparse: got *
   include/linux/smp.h:25:25: sparse: sparse: expected ; at end of declaration
   include/linux/smp.h:25:25: sparse: sparse: Expected } at end of specifier
   include/linux/smp.h:25:25: sparse: sparse: got func
   include/linux/smp.h:27:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:27:1: sparse: sparse: got }
   include/linux/smp.h:50:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:50:57: sparse: sparse: got func
   include/linux/smp.h:53:44: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:53:44: sparse: sparse: got cond_func
   include/linux/smp.h:70:48: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:70:48: sparse: sparse: got func
   include/linux/smp.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:73:1: sparse: sparse: got }
   include/linux/smp.h:95:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:163:40: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:163:40: sparse: sparse: got func
   include/linux/smp.h:165:45: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:165:45: sparse: sparse: got func
   include/linux/smp.h:168:43: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:168:43: sparse: sparse: got func
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:17:23: sparse: sparse: expected ; at end of declaration
   include/linux/workqueue_types.h:17:23: sparse: sparse: Expected } at end of specifier
   include/linux/workqueue_types.h:17:23: sparse: sparse: got data
   include/linux/workqueue_types.h:23:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/workqueue_types.h:23:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: expected ; at end of declaration
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: Expected } at end of specifier
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: got unwind_mask
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:779:43: sparse: sparse: undefined identifier '__bits_per'
   include/linux/sched.h:779:43: sparse: sparse: bad constant expression type
>> include/linux/sched.h:779:73: sparse: sparse: bitfield 'value' has invalid width (0)
   include/linux/sched.h:780:43: sparse: sparse: undefined identifier '__bits_per'
   include/linux/sched.h:780:43: sparse: sparse: bad constant expression type
>> include/linux/sched.h:780:67: sparse: sparse: bitfield 'bucket_id' has invalid width (0)
   include/linux/sched.h:923:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:923:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:923:41: sparse: sparse: got *
   include/linux/sched.h:924:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:924:41: sparse: sparse: got *
   include/linux/sched.h:925:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:925:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:977:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:977:60: sparse: sparse: got :
   include/linux/sched.h:978:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:978:66: sparse: sparse: got :
   include/linux/sched.h:979:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:979:55: sparse: sparse: got :
   include/linux/sched.h:980:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:980:55: sparse: sparse: got :
   include/linux/sched.h:983:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:983:41: sparse: sparse: got :
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1006:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1006:54: sparse: sparse: got :
   include/linux/sched.h:1009:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1009:50: sparse: sparse: got :
   include/linux/sched.h:1010:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1010:50: sparse: sparse: got :
   include/linux/sched.h:1012:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1012:56: sparse: sparse: got :
   include/linux/sched.h:1022:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1022:55: sparse: sparse: got :
   include/linux/sched.h:1035:52: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1035:52: sparse: sparse: got :
   include/linux/sched.h:1043:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1043:51: sparse: sparse: got :
   include/linux/sched.h:1055:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1055:56: sparse: sparse: got :
   include/linux/sched.h:1655:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1655:1: sparse: sparse: got }
   include/linux/sched.h:2086:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:37:16: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:37:16: sparse: sparse: got signed
   lib/raid/raid6/powerpc/altivec8.c:46:45: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:46:45: sparse: sparse: got SHLBYTE
   lib/raid/raid6/powerpc/altivec8.c:49:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec8.c:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   lib/raid/raid6/powerpc/altivec8.c:60:27: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:60:27: sparse: sparse: got __builtin_vec_cmpgt
   lib/raid/raid6/powerpc/altivec8.c:61:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec8.c:61:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c:73:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:73:19: sparse: sparse: got wd0
   lib/raid/raid6/powerpc/altivec8.c:74:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:74:19: sparse: sparse: got wd1
   lib/raid/raid6/powerpc/altivec8.c:75:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:75:19: sparse: sparse: got wd2
   lib/raid/raid6/powerpc/altivec8.c:76:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:76:19: sparse: sparse: got wd3
   lib/raid/raid6/powerpc/altivec8.c:77:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:77:19: sparse: sparse: got wd4
   lib/raid/raid6/powerpc/altivec8.c:78:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:78:19: sparse: sparse: got wd5
   lib/raid/raid6/powerpc/altivec8.c:79:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:79:19: sparse: sparse: got wd6
   lib/raid/raid6/powerpc/altivec8.c:80:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:80:19: sparse: sparse: got wd7
   lib/raid/raid6/powerpc/altivec8.c:81:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:81:19: sparse: sparse: got x1d
   lib/raid/raid6/powerpc/altivec8.c:87:17: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec8.c:87:17: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec8.c:87:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec8.c:87:25: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:87:25: sparse: sparse: got <
   lib/raid/raid6/powerpc/altivec8.c:87:37: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:87:37: sparse: sparse: got +=
   lib/raid/raid6/powerpc/altivec8.c:89:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:90:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:91:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:92:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:93:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:94:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:95:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:96:25: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec8.c:96:25: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec8.c:96:17: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec8.c:96:36: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:96:36: sparse: sparse: got >=
   lib/raid/raid6/powerpc/altivec8.c:96:44: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec8.c:96:44: sparse: sparse: got --
   lib/raid/raid6/powerpc/altivec8.c:98:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:99:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:100:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:101:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:102:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:103:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:104:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec8.c:153:17: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec8.c:153:17: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c:155:29: sparse: sparse: Expected ) in nested declarator
--
   include/linux/cpumask.h:924:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:924:1: sparse: sparse: got }
   include/linux/cpumask.h:935:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:935:1: sparse: sparse: got }
   include/linux/cpumask.h:972:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:972:1: sparse: sparse: got }
   include/linux/cpumask.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:987:1: sparse: sparse: got }
   include/linux/cpumask.h:999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:999:1: sparse: sparse: got }
   include/linux/cpumask.h:1011:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1011:1: sparse: sparse: got }
   include/linux/cpumask.h:1021:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1021:1: sparse: sparse: got }
   include/linux/cpumask.h:1079:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1079:1: sparse: sparse: got }
   include/linux/cpumask.h:1085:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1085:1: sparse: sparse: got }
   include/linux/cpumask.h:1090:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1090:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1090:16: sparse: sparse: got true
   include/linux/cpumask.h:1091:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1091:1: sparse: sparse: got }
   include/linux/cpumask.h:1097:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/cpumask.h:1097:16: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1097:16: sparse: sparse: got true
   include/linux/cpumask.h:1098:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1098:1: sparse: sparse: got }
   include/linux/cpumask.h:1115:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1115:1: sparse: sparse: got }
   include/linux/cpumask.h:1118:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got free_cpumask_var
   include/linux/cpumask.h:1118:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1118:1: sparse: sparse: got }
   include/linux/cpumask.h:1165:44: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1165:44: sparse: sparse: got online
   include/linux/cpumask.h:1166:46: sparse: sparse: Expected ) in function declarator
   include/linux/cpumask.h:1166:46: sparse: sparse: got possible
   include/linux/cpumask.h:1229:29: sparse: sparse: Expected ; at end of declaration
   include/linux/cpumask.h:1229:29: sparse: sparse: got cpu_online
   include/linux/cpumask.h:1232:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1232:1: sparse: sparse: got }
   include/linux/cpumask.h:1237:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1237:1: sparse: sparse: got }
   include/linux/cpumask.h:1242:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1242:1: sparse: sparse: got }
   include/linux/cpumask.h:1247:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1247:1: sparse: sparse: got }
   include/linux/cpumask.h:1252:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1252:1: sparse: sparse: got }
   include/linux/cpumask.h:1257:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1257:1: sparse: sparse: got }
   include/linux/cpumask.h:1331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1331:1: sparse: sparse: got }
   include/linux/cpumask.h:1355:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1355:1: sparse: sparse: got }
   include/linux/cpumask.h:1377:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask.h:1377:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/smp.h:18:15: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:18:15: sparse: sparse: got *
   include/linux/smp.h:25:25: sparse: sparse: expected ; at end of declaration
   include/linux/smp.h:25:25: sparse: sparse: Expected } at end of specifier
   include/linux/smp.h:25:25: sparse: sparse: got func
   include/linux/smp.h:27:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:27:1: sparse: sparse: got }
   include/linux/smp.h:50:57: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:50:57: sparse: sparse: got func
   include/linux/smp.h:53:44: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:53:44: sparse: sparse: got cond_func
   include/linux/smp.h:70:48: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:70:48: sparse: sparse: got func
   include/linux/smp.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:73:1: sparse: sparse: got }
   include/linux/smp.h:95:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:163:40: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:163:40: sparse: sparse: got func
   include/linux/smp.h:165:45: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:165:45: sparse: sparse: got func
   include/linux/smp.h:168:43: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:168:43: sparse: sparse: got func
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:17:23: sparse: sparse: expected ; at end of declaration
   include/linux/workqueue_types.h:17:23: sparse: sparse: Expected } at end of specifier
   include/linux/workqueue_types.h:17:23: sparse: sparse: got data
   include/linux/workqueue_types.h:23:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/workqueue_types.h:23:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: expected ; at end of declaration
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: Expected } at end of specifier
   include/linux/unwind_deferred_types.h:36:33: sparse: sparse: got unwind_mask
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/unwind_deferred_types.h:40:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:779:43: sparse: sparse: undefined identifier '__bits_per'
   include/linux/sched.h:779:43: sparse: sparse: bad constant expression type
>> include/linux/sched.h:779:73: sparse: sparse: bitfield 'value' has invalid width (0)
   include/linux/sched.h:780:43: sparse: sparse: undefined identifier '__bits_per'
   include/linux/sched.h:780:43: sparse: sparse: bad constant expression type
>> include/linux/sched.h:780:67: sparse: sparse: bitfield 'bucket_id' has invalid width (0)
   include/linux/sched.h:923:41: sparse: sparse: expected ; at end of declaration
   include/linux/sched.h:923:41: sparse: sparse: Expected } at end of specifier
   include/linux/sched.h:923:41: sparse: sparse: got *
   include/linux/sched.h:924:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:924:41: sparse: sparse: got *
   include/linux/sched.h:925:41: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:925:41: sparse: sparse: got cpus_mask
   include/linux/sched.h:977:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:977:60: sparse: sparse: got :
   include/linux/sched.h:978:66: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:978:66: sparse: sparse: got :
   include/linux/sched.h:979:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:979:55: sparse: sparse: got :
   include/linux/sched.h:980:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:980:55: sparse: sparse: got :
   include/linux/sched.h:983:41: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:983:41: sparse: sparse: got :
   include/linux/sched.h:1000:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1000:60: sparse: sparse: got :
   include/linux/sched.h:1002:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1002:55: sparse: sparse: got :
   include/linux/sched.h:1006:54: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1006:54: sparse: sparse: got :
   include/linux/sched.h:1009:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1009:50: sparse: sparse: got :
   include/linux/sched.h:1010:50: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1010:50: sparse: sparse: got :
   include/linux/sched.h:1012:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1012:56: sparse: sparse: got :
   include/linux/sched.h:1022:55: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1022:55: sparse: sparse: got :
   include/linux/sched.h:1035:52: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1035:52: sparse: sparse: got :
   include/linux/sched.h:1043:51: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1043:51: sparse: sparse: got :
   include/linux/sched.h:1055:56: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1055:56: sparse: sparse: got :
   include/linux/sched.h:1655:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/sched.h:1655:1: sparse: sparse: got }
   include/linux/sched.h:2086:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec2.c:37:16: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:37:16: sparse: sparse: got signed
   lib/raid/raid6/powerpc/altivec2.c:46:45: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:46:45: sparse: sparse: got SHLBYTE
   lib/raid/raid6/powerpc/altivec2.c:49:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:49:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c:60:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   lib/raid/raid6/powerpc/altivec2.c:60:27: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:60:27: sparse: sparse: got __builtin_vec_cmpgt
   lib/raid/raid6/powerpc/altivec2.c:61:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:61:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c:73:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:73:19: sparse: sparse: got wd0
   lib/raid/raid6/powerpc/altivec2.c:74:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:74:19: sparse: sparse: got wd1
   lib/raid/raid6/powerpc/altivec2.c:75:19: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:75:19: sparse: sparse: got x1d
   lib/raid/raid6/powerpc/altivec2.c:81:17: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec2.c:81:17: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec2.c:81:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec2.c:81:25: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:81:25: sparse: sparse: got <
   lib/raid/raid6/powerpc/altivec2.c:81:37: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:81:37: sparse: sparse: got +=
   lib/raid/raid6/powerpc/altivec2.c:83:42: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec2.c:84:25: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec2.c:84:25: sparse: sparse: got =
   lib/raid/raid6/powerpc/altivec2.c:84:17: sparse: sparse: Trying to use reserved word 'for' as identifier
   lib/raid/raid6/powerpc/altivec2.c:84:36: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:84:36: sparse: sparse: got >=
   lib/raid/raid6/powerpc/altivec2.c:84:44: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:84:44: sparse: sparse: got --
   lib/raid/raid6/powerpc/altivec2.c:86:44: sparse: sparse: No right hand side of '*'-expression
   lib/raid/raid6/powerpc/altivec2.c:99:17: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:99:17: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c:101:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec2.c:101:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec2.c:102:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec2.c:102:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec2.c:103:29: sparse: sparse: Expected ) in nested declarator
   lib/raid/raid6/powerpc/altivec2.c:103:29: sparse: sparse: got *
   lib/raid/raid6/powerpc/altivec2.c:104:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:104:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c:109:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:109:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: Expected ; at end of declaration
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: got {
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: got (
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: Expected ) in function declarator
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: got 0
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:115:9: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c:116:1: sparse: sparse: Expected ; at the end of type declaration
   lib/raid/raid6/powerpc/altivec2.c:116:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/dynamic_debug.h, include/linux/printk.h, include/asm-generic/bug.h, arch/powerpc/include/asm/bug.h, ...):

vim +/value +779 include/linux/sched.h

69842cba9ace848 Patrick Bellasi 2019-06-21  754  
69842cba9ace848 Patrick Bellasi 2019-06-21  755  /*
69842cba9ace848 Patrick Bellasi 2019-06-21  756   * Utilization clamp for a scheduling entity
69842cba9ace848 Patrick Bellasi 2019-06-21  757   * @value:		clamp value "assigned" to a se
69842cba9ace848 Patrick Bellasi 2019-06-21  758   * @bucket_id:		bucket index corresponding to the "assigned" value
e8f14172c6b11e9 Patrick Bellasi 2019-06-21  759   * @active:		the se is currently refcounted in a rq's bucket
a509a7cd7974707 Patrick Bellasi 2019-06-21  760   * @user_defined:	the requested clamp value comes from user-space
69842cba9ace848 Patrick Bellasi 2019-06-21  761   *
69842cba9ace848 Patrick Bellasi 2019-06-21  762   * The bucket_id is the index of the clamp bucket matching the clamp value
69842cba9ace848 Patrick Bellasi 2019-06-21  763   * which is pre-computed and stored to avoid expensive integer divisions from
69842cba9ace848 Patrick Bellasi 2019-06-21  764   * the fast path.
e8f14172c6b11e9 Patrick Bellasi 2019-06-21  765   *
e8f14172c6b11e9 Patrick Bellasi 2019-06-21  766   * The active bit is set whenever a task has got an "effective" value assigned,
e8f14172c6b11e9 Patrick Bellasi 2019-06-21  767   * which can be different from the clamp value "requested" from user-space.
e8f14172c6b11e9 Patrick Bellasi 2019-06-21  768   * This allows to know a task is refcounted in the rq's bucket corresponding
e8f14172c6b11e9 Patrick Bellasi 2019-06-21  769   * to the "effective" bucket_id.
a509a7cd7974707 Patrick Bellasi 2019-06-21  770   *
a509a7cd7974707 Patrick Bellasi 2019-06-21  771   * The user_defined bit is set whenever a task has got a task-specific clamp
a509a7cd7974707 Patrick Bellasi 2019-06-21  772   * value requested from userspace, i.e. the system defaults apply to this task
a509a7cd7974707 Patrick Bellasi 2019-06-21  773   * just as a restriction. This allows to relax default clamps when a less
a509a7cd7974707 Patrick Bellasi 2019-06-21  774   * restrictive task-specific value has been requested, thus allowing to
a509a7cd7974707 Patrick Bellasi 2019-06-21  775   * implement a "nice" semantic. For example, a task running with a 20%
a509a7cd7974707 Patrick Bellasi 2019-06-21  776   * default boost can still drop its own boosting to 0%.
69842cba9ace848 Patrick Bellasi 2019-06-21  777   */
69842cba9ace848 Patrick Bellasi 2019-06-21  778  struct uclamp_se {
69842cba9ace848 Patrick Bellasi 2019-06-21 @779  	unsigned int value		: bits_per(SCHED_CAPACITY_SCALE);
69842cba9ace848 Patrick Bellasi 2019-06-21 @780  	unsigned int bucket_id		: bits_per(UCLAMP_BUCKETS);
e8f14172c6b11e9 Patrick Bellasi 2019-06-21  781  	unsigned int active		: 1;
a509a7cd7974707 Patrick Bellasi 2019-06-21  782  	unsigned int user_defined	: 1;
69842cba9ace848 Patrick Bellasi 2019-06-21  783  };
69842cba9ace848 Patrick Bellasi 2019-06-21  784  #endif /* CONFIG_UCLAMP_TASK */
69842cba9ace848 Patrick Bellasi 2019-06-21  785  

:::::: The code at line 779 was first introduced by commit
:::::: 69842cba9ace84849bb9b8edcdf2cefccd97901c sched/uclamp: Add CPU's clamp buckets refcounting

:::::: TO: Patrick Bellasi <patrick.bellasi@arm.com>
:::::: CC: Ingo Molnar <mingo@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
