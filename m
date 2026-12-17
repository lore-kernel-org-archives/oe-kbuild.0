Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476983;
	b=WH7YEl55yEM9NyNBdL9ovrt0P+iMLBmq1e68fSTRz3ogtAAiC3RlMapYTFF5sDnPsWvz
	 KLvEypTTMm4pdYnpgjibDLeaEzmfankWjbhctm3D1ZfRrlSfVwUy3yJdjgHL4yS1K8NG1
	 70AAEvlh0nDju++4Dx/A3HHJvGwvimtUFWipET0SxdsO1N6QhjuQRsbizWeVPr2508nED
	 FWePg/BV3MtdkdArJIkh5Hb6SYldF7N+Q6owi74HbvSvjqM/W/ZUyYBndfSlCPduNJ6kH
	 4jmEyI2XYwSZeQ3uTiFKd1i7/CSwaLdgLgoGiVb1hFeiqnwKmDKheF4jy23cMB9cALQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476983;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A1+cmxEYg2P/7zU0PHx18AifH6jMClFWkDsthybhisI=;
	b=omP/zieiumEwsriX0SqWS1gHthbt+z1i1PskPaDZUmHIe9NLXjgC4BNwKP/YAtQDI8ba
	 ob2mVuCTo5fJFBNly7ZvebEmcRQf4VpPQx1ReqI4ZTJ7GM8pTqjkCvvRKo33fyKOzNL3Y
	 bO6QNVZUy/Vr2mtDeQPXLiOjfvYf4U6TyoxAGHu+GOXMYM3dZjvSmxaWqJo864PrqPH9a
	 hQyQUeR97pj+0QEk/QVMoHiSUGCYbkLp15c7mWo5iorGV4zJKlDcb4BhwSmm9ci66XhwF
	 qe2y0y0K49MRSh8M3H80gij5I7vO0RM/Bh7EeYWHLRKk4Mk/Yc9es1jkX4eeoe9x4Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZM+M9BbY;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5645606A327
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 03:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5645606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZM+M9BbY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797476981; x=1829012981;
  h=date:from:to:cc:subject:message-id;
  bh=A1+cmxEYg2P/7zU0PHx18AifH6jMClFWkDsthybhisI=;
  b=ZM+M9BbYESjDMz162Chyaj3tbjpG/XyIr/aUksy5ueD3BRdtu+Q4a6zU
   fqUyq8AAihPvOR2yCp1MdqszbAEeyKSpYRHH14PRoiz8+IHpot6iLmfUC
   tyHz2qdDqNLMUs9KDmw00T2Dcr6cbPvgoN+0zO+9rPSL1qmDDLWYxkGLz
   hK/1tJ34AMToJuCiMwggREz0n++TlOkdata29sX1SRi06e8CO50Xr9qMu
   o7snwV8ARaXUZGNW4JMUb/9T75Y1F7bILaIMR5QI2JKtoqjGxTv8pf1E2
   anJ9HL2P+Lolsr2wxEiN3JUrKmK1mmpwdd3HfQoI3vbFrVzHcKUYlpqmq
   A==;
X-CSE-ConnectionGUID: v6k50t+QSWaDEDMgRPk5/w==
X-CSE-MsgGUID: c3Zh8nwUTki9XEOgib8fmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6449376"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6449376"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:09:40 -0800
X-CSE-ConnectionGUID: IjdcAdD7RFqoPdTHR7y4yg==
X-CSE-MsgGUID: 81HYuGGhRyaiI9YGrVqiwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18054881"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 16 Dec 2026 19:09:38 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe1s8-0000000040l-3BaG;
	Thu, 17 Dec 2026 03:09:36 +0000
Date: Thu, 17 Dec 2026 04:09:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/spinlock.h:188:9: sparse: sparse: Trying to
 use reserved word 'do' as identifier
Message-ID: <20261217040056.8xT8nqv6-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: include/linux/spinlock.h:188:9: sparse: sparse: Trying to use reserved word 'do' as identifier"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Christoph Hellwig <hch@lst.de>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   db76e4b3b62c3466ba829ce49da26324be6ae1f2
commit: 769d603fc44f896e7f61de7f0cdb8b78d46bc8c8 raid6: hide internals
date:   7 months ago
:::::: branch date: 10 hours ago
:::::: commit date: 7 months ago
config: powerpc-randconfig-r2311-20261216 (https://download.01.org/0day-ci/archive/20261217/20261217040056.8xT8nqv6-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217040056.8xT8nqv6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 769d603fc44f ("raid6: hide internals")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217040056.8xT8nqv6-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:163:40: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:163:40: sparse: sparse: got func
   include/linux/smp.h:165:45: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:165:45: sparse: sparse: got func
   include/linux/smp.h:168:43: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:168:43: sparse: sparse: got func
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/spinlock.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   arch/powerpc/include/asm/simple_spinlock.h:35:69: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:35:69: sparse: sparse: got lock
   arch/powerpc/include/asm/simple_spinlock.h:38:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:38:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got !
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ) in nested declarator
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got volatile
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'const' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:67:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:102:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:110:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:119:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:121:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:208:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:210:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:222:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:224:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:187:24: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:187:24: sparse: sparse: got &
>> include/linux/spinlock.h:188:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:188:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:188:9: sparse: sparse: got {
   include/linux/spinlock.h:189:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:189:1: sparse: sparse: got }
>> include/linux/spinlock.h:196:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/spinlock.h:197:17: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:197:17: sparse: sparse: got do
>> include/linux/spinlock.h:199:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock.h:199:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:199:16: sparse: sparse: got ret
   include/linux/spinlock.h:200:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:200:1: sparse: sparse: got }
   include/linux/spinlock.h:205:26: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:205:26: sparse: sparse: got &
   include/linux/spinlock.h:206:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:206:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:206:9: sparse: sparse: got {
   include/linux/spinlock.h:207:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:207:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/rwlock.h:45:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:45:1: sparse: sparse: got }
   include/linux/rwlock.h:53:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:53:1: sparse: sparse: got }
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
   include/linux/sched.h:1019:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1019:53: sparse: sparse: got :
   include/linux/sched.h:1026:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1026:60: sparse: sparse: got :
   include/linux/sched.h:1028:47: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1028:47: sparse: sparse: got :
   include/linux/sched.h:1031:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1031:53: sparse: sparse: got :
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
--
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:163:40: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:163:40: sparse: sparse: got func
   include/linux/smp.h:165:45: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:165:45: sparse: sparse: got func
   include/linux/smp.h:168:43: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:168:43: sparse: sparse: got func
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/spinlock.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   arch/powerpc/include/asm/simple_spinlock.h:35:69: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:35:69: sparse: sparse: got lock
   arch/powerpc/include/asm/simple_spinlock.h:38:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:38:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got !
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ) in nested declarator
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got volatile
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'const' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:67:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:102:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:110:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:119:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:121:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:208:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:210:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:222:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:224:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:187:24: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:187:24: sparse: sparse: got &
>> include/linux/spinlock.h:188:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:188:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:188:9: sparse: sparse: got {
   include/linux/spinlock.h:189:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:189:1: sparse: sparse: got }
>> include/linux/spinlock.h:196:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/spinlock.h:197:17: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:197:17: sparse: sparse: got do
>> include/linux/spinlock.h:199:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock.h:199:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:199:16: sparse: sparse: got ret
   include/linux/spinlock.h:200:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:200:1: sparse: sparse: got }
   include/linux/spinlock.h:205:26: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:205:26: sparse: sparse: got &
   include/linux/spinlock.h:206:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:206:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:206:9: sparse: sparse: got {
   include/linux/spinlock.h:207:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:207:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/rwlock.h:45:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:45:1: sparse: sparse: got }
   include/linux/rwlock.h:53:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:53:1: sparse: sparse: got }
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
   include/linux/sched.h:1019:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1019:53: sparse: sparse: got :
   include/linux/sched.h:1026:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1026:60: sparse: sparse: got :
   include/linux/sched.h:1028:47: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1028:47: sparse: sparse: got :
   include/linux/sched.h:1031:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1031:53: sparse: sparse: got :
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
--
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:163:40: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:163:40: sparse: sparse: got func
   include/linux/smp.h:165:45: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:165:45: sparse: sparse: got func
   include/linux/smp.h:168:43: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:168:43: sparse: sparse: got func
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/spinlock.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   arch/powerpc/include/asm/simple_spinlock.h:35:69: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:35:69: sparse: sparse: got lock
   arch/powerpc/include/asm/simple_spinlock.h:38:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:38:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got !
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ) in nested declarator
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got volatile
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'const' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:67:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:102:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:110:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:119:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:121:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:208:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:210:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:222:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:224:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:187:24: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:187:24: sparse: sparse: got &
>> include/linux/spinlock.h:188:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:188:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:188:9: sparse: sparse: got {
   include/linux/spinlock.h:189:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:189:1: sparse: sparse: got }
>> include/linux/spinlock.h:196:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/spinlock.h:197:17: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:197:17: sparse: sparse: got do
>> include/linux/spinlock.h:199:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock.h:199:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:199:16: sparse: sparse: got ret
   include/linux/spinlock.h:200:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:200:1: sparse: sparse: got }
   include/linux/spinlock.h:205:26: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:205:26: sparse: sparse: got &
   include/linux/spinlock.h:206:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:206:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:206:9: sparse: sparse: got {
   include/linux/spinlock.h:207:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:207:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/rwlock.h:45:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:45:1: sparse: sparse: got }
   include/linux/rwlock.h:53:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:53:1: sparse: sparse: got }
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
   include/linux/sched.h:1019:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1019:53: sparse: sparse: got :
   include/linux/sched.h:1026:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1026:60: sparse: sparse: got :
   include/linux/sched.h:1028:47: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1028:47: sparse: sparse: got :
   include/linux/sched.h:1031:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1031:53: sparse: sparse: got :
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
--
   include/linux/smp.h:95:1: sparse: sparse: got }
   include/linux/smp.h:107:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/smp.h:107:1: sparse: sparse: got }
   include/linux/smp.h:163:40: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:163:40: sparse: sparse: got func
   include/linux/smp.h:165:45: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:165:45: sparse: sparse: got func
   include/linux/smp.h:168:43: sparse: sparse: Expected ) in function declarator
   include/linux/smp.h:168:43: sparse: sparse: got func
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/spinlock.h, include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   arch/powerpc/include/asm/simple_spinlock.h:35:69: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:35:69: sparse: sparse: got lock
   arch/powerpc/include/asm/simple_spinlock.h:38:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:38:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got !
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ) in nested declarator
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got volatile
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Trying to use reserved word 'const' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:42:42: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:43:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:67:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:67:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:68:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:73:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:103:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:102:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:104:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: Expected ( after asm
   arch/powerpc/include/asm/simple_spinlock.h:111:17: sparse: sparse: got __volatile__
   arch/powerpc/include/asm/simple_spinlock.h:110:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:112:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:119:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:119:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:121:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:121:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:123:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:125:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:133:13: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:134:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:176:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:177:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:200:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:200:16: sparse: sparse: got tmp
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:201:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:208:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:208:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:210:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:210:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:212:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:214:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:222:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:222:20: sparse: sparse: got {
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/simple_spinlock.h:224:48: sparse: sparse: got (
   arch/powerpc/include/asm/simple_spinlock.h:224:25: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:226:17: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:228:9: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:239:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:255:1: sparse: sparse: got }
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/simple_spinlock.h:261:11: sparse: sparse: got ->
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/simple_spinlock.h:262:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:187:24: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:187:24: sparse: sparse: got &
>> include/linux/spinlock.h:188:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:188:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:188:9: sparse: sparse: got {
   include/linux/spinlock.h:189:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:189:1: sparse: sparse: got }
>> include/linux/spinlock.h:196:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/spinlock.h:197:17: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:197:17: sparse: sparse: got do
>> include/linux/spinlock.h:199:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/spinlock.h:199:16: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:199:16: sparse: sparse: got ret
   include/linux/spinlock.h:200:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:200:1: sparse: sparse: got }
   include/linux/spinlock.h:205:26: sparse: sparse: Expected ) in function declarator
   include/linux/spinlock.h:205:26: sparse: sparse: got &
   include/linux/spinlock.h:206:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/spinlock.h:206:9: sparse: sparse: Expected ; at end of declaration
   include/linux/spinlock.h:206:9: sparse: sparse: got {
   include/linux/spinlock.h:207:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/spinlock.h:207:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/rwlock.h:45:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:45:1: sparse: sparse: got }
   include/linux/rwlock.h:53:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/rwlock.h:53:1: sparse: sparse: got }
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
   include/linux/sched.h:1019:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1019:53: sparse: sparse: got :
   include/linux/sched.h:1026:60: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1026:60: sparse: sparse: got :
   include/linux/sched.h:1028:47: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1028:47: sparse: sparse: got :
   include/linux/sched.h:1031:53: sparse: sparse: Expected ; at end of declaration
   include/linux/sched.h:1031:53: sparse: sparse: got :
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

vim +/do +188 include/linux/spinlock.h

ad46276952f1af3 Jiri Olsa       2009-07-08  178  
fb1c8f93d869b34 Ingo Molnar     2005-09-10  179  #ifdef CONFIG_DEBUG_SPINLOCK
b97c4bc16734a2e Luca Barbieri   2010-03-11  180   extern void do_raw_spin_lock(raw_spinlock_t *lock) __acquires(lock);
38e18d825f7281f Bart Van Assche 2026-02-25  181   extern int do_raw_spin_trylock(raw_spinlock_t *lock) __cond_acquires(true, lock);
b97c4bc16734a2e Luca Barbieri   2010-03-11  182   extern void do_raw_spin_unlock(raw_spinlock_t *lock) __releases(lock);
^1da177e4c3f415 Linus Torvalds  2005-04-16  183  #else
b97c4bc16734a2e Luca Barbieri   2010-03-11  184  static inline void do_raw_spin_lock(raw_spinlock_t *lock) __acquires(lock)
c2f21ce2e31286a Thomas Gleixner 2009-12-02  185  {
b97c4bc16734a2e Luca Barbieri   2010-03-11  186  	__acquire(lock);
c2f21ce2e31286a Thomas Gleixner 2009-12-02 @187  	arch_spin_lock(&lock->raw_lock);
60ca1e5a200cd29 Will Deacon     2019-02-22 @188  	mmiowb_spin_lock();
c2f21ce2e31286a Thomas Gleixner 2009-12-02  189  }
c2f21ce2e31286a Thomas Gleixner 2009-12-02  190  
9828ea9d75c38fe Thomas Gleixner 2009-12-03  191  static inline int do_raw_spin_trylock(raw_spinlock_t *lock)
38e18d825f7281f Bart Van Assche 2026-02-25  192  	__cond_acquires(true, lock)
c2f21ce2e31286a Thomas Gleixner 2009-12-02  193  {
60ca1e5a200cd29 Will Deacon     2019-02-22  194  	int ret = arch_spin_trylock(&(lock)->raw_lock);
60ca1e5a200cd29 Will Deacon     2019-02-22  195  
60ca1e5a200cd29 Will Deacon     2019-02-22 @196  	if (ret)
60ca1e5a200cd29 Will Deacon     2019-02-22  197  		mmiowb_spin_lock();
60ca1e5a200cd29 Will Deacon     2019-02-22  198  
60ca1e5a200cd29 Will Deacon     2019-02-22 @199  	return ret;
c2f21ce2e31286a Thomas Gleixner 2009-12-02  200  }
c2f21ce2e31286a Thomas Gleixner 2009-12-02  201  

:::::: The code at line 188 was first introduced by commit
:::::: 60ca1e5a200cd294a12907fa36dece4241db4ab8 mmiowb: Hook up mmiowb helpers to spinlocks and generic I/O accessors

:::::: TO: Will Deacon <will.deacon@arm.com>
:::::: CC: Will Deacon <will.deacon@arm.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
