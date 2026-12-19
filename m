Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709003;
	b=iJQS3WpRzGavF0UlmiwhpsfFGzOBpzAWHGgrr31kj6OlJpuVQgisBQ6MtMJR/KuQ2xLG
	 VOMj4zI7z2QAqOt23aCDVNlVj94Xk0VX7AQlTNo2U0aI+NgfqqVpja0xlKAt3FNZmbl/g
	 5omGVCFrwxdXqTfL5dJOMNL1yNl6q73BGqMB/JpWmwQbENogzMan6EzhhQlWOtFCkhNmI
	 69i+vSlyx9ks2XmdVLB68EA63rEozasw++n5K9bVp9TZackZ2go3D/YZ0Z8e0e0pYbuz2
	 cgvtAMUAEx5xAbhbiYwIpHHVCzpqQt776M/XjXYaln0paxEVSIMFm5hFKv/Vux9SDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709003;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=AyXrx5XmnsCAYYjSOpTnb/zXDLq9V0WkP3tS3ClKrTU=;
	b=cqVfYXV/paMgK3QSTfVJR6h1XHLD6gf5HgAX+g6U5eUw7xJRMd/sfiwLYaTRsfkNdDOr
	 Q08WpSKIMQJL111TihmvAFnlfTAGW9lmMdF7Dets1ele6aF+ZViu1wD6EENG68XBQHRQ2
	 3jQULKWjKvkjDYyfAZM9aJqlHnrSDMtjAj/Eiqu4OP5v3BJabGtCFBh3z5Re1FX/InApO
	 RgNyTGZUjR55IzxJ6tTq5se2T2ij5l78JE8SPpWBySmzMgZUzTIfHliKcVk9r0zlnuMLq
	 9WIAuQYBq1BxW4w/Agl0T42LCX1rIuP4onLjrAPvnVjNGpkpQwyveTKBRR58m7h9vLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VtMNx+AO;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C582B606A32F
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 19:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C582B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VtMNx+AO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797709001; x=1829245001;
  h=date:from:to:cc:subject:message-id;
  bh=AyXrx5XmnsCAYYjSOpTnb/zXDLq9V0WkP3tS3ClKrTU=;
  b=VtMNx+AOI7rXwnnOjDHSHYwDyNnV6ZtXL8Uy9v5GqeqjfDP0WlP4Pfba
   FrHyq9a06bo1AGGYcDJcbkYuwMGN0/P2I0Y/wuGaSu+5XYYdd2SqFMMXQ
   Yx6gi1IK+iW6bPgpUrXnId8BEnJltiY4c52NLfvFk9YPvxjWqdFyND9V5
   yTEaOaCLNL0S+xBbj5c/FTYjMo2vJtQqGXE0kMq9RQD4m49eSz9GGijU+
   xl/AGQCbY8sImuFSjrMI9Crx0SZMfOG0+YyuNuOtwvs7R49HgCwM5KMhs
   6RgsBUgp4ssqvdxTUbnTZnMmS28XvS934ibfRej5sbbCRvX0AVjVmwB7c
   w==;
X-CSE-ConnectionGUID: EcZAVkQtT4q2lx140knh/Q==
X-CSE-MsgGUID: bhBKcdgaSOSWjlZPes0KWA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6911294"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6911294"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 11:36:40 -0800
X-CSE-ConnectionGUID: uh2g6fuoSMiByooiVYupIw==
X-CSE-MsgGUID: dtOaMllJTByI+g4ZKg1Exw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18206320"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 19 Dec 2026 11:36:38 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf0EO-0000000053t-1ESX;
	Sat, 19 Dec 2026 19:36:36 +0000
Date: Sat, 19 Dec 2026 20:36:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/asm-generic/bitops/generic-non-atomic.h:140:23:
 sparse: sparse: Trying to use reserved word 'typeof' as identifier
Message-ID: <20261219203001.aRpTEFlC-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'typeof' as identifier"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Christoph Hellwig <hch@lst.de>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   e457975f8ddb92f7d22a13d6539e5eb6400216d9
commit: 769d603fc44f896e7f61de7f0cdb8b78d46bc8c8 raid6: hide internals
date:   7 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 7 months ago
config: powerpc64-randconfig-r2303-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219203001.aRpTEFlC-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219203001.aRpTEFlC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 769d603fc44f ("raid6: hide internals")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261219203001.aRpTEFlC-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   include/linux/printk.h:208:13: sparse: sparse: got nbcon_device_try_acquire
   include/linux/printk.h:211:6: sparse: sparse: Expected ; at end of declaration
   include/linux/printk.h:211:6: sparse: sparse: got pr_flush
   include/linux/printk.h:767:36: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:767:36: sparse: sparse: got ascii
   include/linux/printk.h:771:62: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:771:62: sparse: sparse: got ascii
   include/linux/printk.h:799:75: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:799:75: sparse: sparse: got ascii
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/bug.h, include/linux/fortify-string.h, include/linux/string.h, arch/powerpc/include/asm/paca.h, ...):
   arch/powerpc/include/asm/bug.h:128:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bug.h:128:13: sparse: sparse: got die_will_crash
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/fortify-string.h, include/linux/string.h, arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, ...):
   include/linux/bug.h:94:33: sparse: sparse: Expected ; at end of declaration
   include/linux/bug.h:94:33: sparse: sparse: got check_data_corruption
   include/linux/bug.h:94:75: sparse: sparse: Expected ; at the end of type declaration
   include/linux/bug.h:94:75: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/string.h, arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, include/linux/sched.h, ...):
   include/linux/fortify-string.h:460:23: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:460:23: sparse: sparse: got fortify_memset_chk
   include/linux/fortify-string.h:477:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:477:21: sparse: sparse: got (
   include/linux/fortify-string.h:477:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:479:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:479:9: sparse: sparse: got }
   include/linux/fortify-string.h:496:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/fortify-string.h:496:16: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:496:16: sparse: sparse: got false
   include/linux/fortify-string.h:497:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:497:1: sparse: sparse: got }
   include/linux/fortify-string.h:563:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:563:21: sparse: sparse: got (
   include/linux/fortify-string.h:563:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:568:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:568:21: sparse: sparse: got (
   include/linux/fortify-string.h:568:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:575:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:575:21: sparse: sparse: got (
   include/linux/fortify-string.h:575:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:579:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:579:9: sparse: sparse: got }
   include/linux/fortify-string.h:596:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   include/linux/fortify-string.h:596:14: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:596:14: sparse: sparse: got if
   include/linux/fortify-string.h:610:26: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:610:26: sparse: sparse: got !=
   include/linux/fortify-string.h:610:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:614:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/fortify-string.h:614:16: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:614:16: sparse: sparse: got false
   include/linux/fortify-string.h:615:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:615:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, include/linux/sched.h, ...):
   include/linux/string.h:567:20: sparse: sparse: Expected ; at end of declaration
   include/linux/string.h:567:20: sparse: sparse: got strstarts
   include/linux/string.h:570:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/string.h:570:1: sparse: sparse: got }
   include/linux/string.h:585:21: sparse: sparse: Expected ) in function declarator
   include/linux/string.h:585:21: sparse: sparse: got <
   include/linux/string.h:585:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/string.h:588:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/string.h:588:16: sparse: sparse: Expected ; at end of declaration
   include/linux/string.h:588:16: sparse: sparse: got !
   include/linux/string.h:589:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/string.h:589:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   include/asm-generic/bitops/generic-non-atomic.h:73:1: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:73:1: sparse: sparse: got generic___test_and_set_bit
   include/asm-generic/bitops/generic-non-atomic.h:80:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:80:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:80:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:81:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:81:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:100:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:100:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:100:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:101:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:101:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:112:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:112:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:112:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:113:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:113:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:129:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:129:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:16: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:16: sparse: sparse: got 1UL
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got !
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in nested declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got volatile
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got *
>> include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:141:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:141:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:172:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:172:16: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:172:16: sparse: sparse: got !
   include/asm-generic/bitops/generic-non-atomic.h:173:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:173:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/synch.h, arch/powerpc/include/asm/bitops.h, include/linux/bitops.h, include/linux/kernel.h, ...):
   arch/powerpc/include/asm/feature-fixups.h:294:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/feature-fixups.h:294:13: sparse: sparse: got static_key_feature_checks_initialized
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:85:29: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:85:29: sparse: sparse: got is_rlwinm_mask_valid
   arch/powerpc/include/asm/bitops.h:89:15: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:89:15: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:89:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:91:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:91:11: sparse: sparse: got +=
   arch/powerpc/include/asm/bitops.h:93:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:93:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:93:16: sparse: sparse: got !
   arch/powerpc/include/asm/bitops.h:94:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:94:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:132:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:132:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:137:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:137:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:142:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:142:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:147:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:147:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:183:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:183:13: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:183:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:195:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:195:9: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:206:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:206:9: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:209:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:209:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:215:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:215:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:222:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:222:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:228:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:228:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:251:21: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:251:21: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:251:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:252:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:252:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:260:9: sparse: sparse: Expected ) in nested declarator
   arch/powerpc/include/asm/bitops.h:260:9: sparse: sparse: got &&
   arch/powerpc/include/asm/bitops.h:261:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:261:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/bitops.h, include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, ...):
   include/asm-generic/bitops/builtin-__ffs.h:14:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/builtin-__ffs.h:14:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:283:33: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:283:33: sparse: sparse: got (
   arch/powerpc/include/asm/bitops.h:283:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:286:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:286:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:286:16: sparse: sparse: got 32
   arch/powerpc/include/asm/bitops.h:287:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:287:1: sparse: sparse: got }
--
   include/linux/list.h:276:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:276:12: sparse: sparse: got ->
   include/linux/list.h:277:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:277:12: sparse: sparse: got ->
   include/linux/list.h:278:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:278:12: sparse: sparse: got ->
   include/linux/list.h:279:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:279:1: sparse: sparse: got }
   include/linux/list.h:293:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:293:1: sparse: sparse: got }
   include/linux/list.h:307:17: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:307:17: sparse: sparse: got ==
   include/linux/list.h:307:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:310:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:310:1: sparse: sparse: got }
   include/linux/list.h:320:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:320:1: sparse: sparse: got }
   include/linux/list.h:331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:331:1: sparse: sparse: got }
   include/linux/list.h:343:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:343:1: sparse: sparse: got }
   include/linux/list.h:359:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:359:13: sparse: sparse: got ->
   include/linux/list.h:361:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:361:13: sparse: sparse: got ->
   include/linux/list.h:362:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:362:14: sparse: sparse: got ->
   include/linux/list.h:364:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:364:13: sparse: sparse: got ->
   include/linux/list.h:365:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:365:13: sparse: sparse: got ->
   include/linux/list.h:366:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:366:1: sparse: sparse: got }
   include/linux/list.h:376:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:376:1: sparse: sparse: got }
   include/linux/list.h:386:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:386:1: sparse: sparse: got }
   include/linux/list.h:396:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:396:1: sparse: sparse: got }
   include/linux/list.h:404:16: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:404:16: sparse: sparse: got !
   include/linux/list.h:404:16: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:404:16: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:404:16: sparse: sparse: got }
   include/linux/list.h:404:16: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:404:16: sparse: sparse: got volatile
   include/linux/list.h:404:16: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:404:16: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:404:16: sparse: sparse: got }
   include/linux/list.h:405:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:405:1: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:421:9: sparse: sparse: got {
   include/linux/list.h:421:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:421:9: sparse: sparse: got !
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:421:9: sparse: sparse: got {
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:422:9: sparse: sparse: got !
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:423:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:423:1: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:440:34: sparse: sparse: got !
   include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:440:34: sparse: sparse: got volatile
   include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:440:34: sparse: sparse: got *
>> include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:441:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:441:16: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:441:16: sparse: sparse: got list_is_head
   include/linux/list.h:441:53: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:441:53: sparse: sparse: got !
   include/linux/list.h:441:53: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:441:53: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:441:53: sparse: sparse: got }
   include/linux/list.h:441:53: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:441:53: sparse: sparse: got volatile
   include/linux/list.h:441:53: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:441:53: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:441:53: sparse: sparse: got }
   include/linux/list.h:442:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:442:1: sparse: sparse: got }
   include/linux/list.h:452:13: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:452:13: sparse: sparse: got !
   include/linux/list.h:452:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:455:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:455:9: sparse: sparse: got }
   include/linux/list.h:474:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:474:1: sparse: sparse: got }
   include/linux/list.h:483:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:483:1: sparse: sparse: got }
   include/linux/list.h:489:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:489:13: sparse: sparse: got ->
   include/linux/list.h:490:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:490:13: sparse: sparse: got ->
   include/linux/list.h:491:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:491:13: sparse: sparse: got ->
   include/linux/list.h:492:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:492:14: sparse: sparse: got ->
   include/linux/list.h:493:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:493:13: sparse: sparse: got ->
   include/linux/list.h:494:18: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:494:18: sparse: sparse: got ->
   include/linux/list.h:495:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:495:1: sparse: sparse: got }
   include/linux/list.h:516:29: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:516:29: sparse: sparse: got (
   include/linux/list.h:516:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:518:25: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:518:25: sparse: sparse: got (
   include/linux/list.h:518:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:520:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   include/linux/list.h:521:17: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:521:17: sparse: sparse: got __list_cut_position
   include/linux/list.h:522:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:522:1: sparse: sparse: got }
   include/linux/list.h:544:17: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:545:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:545:9: sparse: sparse: got }
   include/linux/list.h:547:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:547:13: sparse: sparse: got ->
   include/linux/list.h:548:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:548:13: sparse: sparse: got ->
   include/linux/list.h:549:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:549:13: sparse: sparse: got ->
   include/linux/list.h:550:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:550:13: sparse: sparse: got ->
   include/linux/list.h:551:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:551:14: sparse: sparse: got ->
   include/linux/list.h:552:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:552:1: sparse: sparse: got }
   include/linux/list.h:561:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:561:14: sparse: sparse: got ->
   include/linux/list.h:562:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:562:13: sparse: sparse: got ->
   include/linux/list.h:564:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:564:13: sparse: sparse: got ->
   include/linux/list.h:565:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:565:13: sparse: sparse: got ->
   include/linux/list.h:566:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:566:1: sparse: sparse: got }
   include/linux/list.h:578:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:578:1: sparse: sparse: got }
   include/linux/list.h:590:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:590:1: sparse: sparse: got }
   include/linux/list.h:605:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:605:9: sparse: sparse: got }
   include/linux/list.h:622:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:622:9: sparse: sparse: got }
   include/linux/list.h:797:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:797:9: sparse: sparse: got =
   include/linux/list.h:797:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   include/linux/list.h:797:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:797:9: sparse: sparse: got !
   include/linux/list.h:797:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:797:9: sparse: sparse: got )
   include/linux/list.h:800:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:800:16: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:800:16: sparse: sparse: got count
   include/linux/list.h:801:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:801:1: sparse: sparse: got }
   include/linux/list.h:986:10: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:986:10: sparse: sparse: got ->
   include/linux/list.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:987:1: sparse: sparse: got }
--
   include/linux/printk.h:208:13: sparse: sparse: got nbcon_device_try_acquire
   include/linux/printk.h:211:6: sparse: sparse: Expected ; at end of declaration
   include/linux/printk.h:211:6: sparse: sparse: got pr_flush
   include/linux/printk.h:767:36: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:767:36: sparse: sparse: got ascii
   include/linux/printk.h:771:62: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:771:62: sparse: sparse: got ascii
   include/linux/printk.h:799:75: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:799:75: sparse: sparse: got ascii
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/bug.h, include/linux/fortify-string.h, include/linux/string.h, arch/powerpc/include/asm/paca.h, ...):
   arch/powerpc/include/asm/bug.h:128:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bug.h:128:13: sparse: sparse: got die_will_crash
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/fortify-string.h, include/linux/string.h, arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, ...):
   include/linux/bug.h:94:33: sparse: sparse: Expected ; at end of declaration
   include/linux/bug.h:94:33: sparse: sparse: got check_data_corruption
   include/linux/bug.h:94:75: sparse: sparse: Expected ; at the end of type declaration
   include/linux/bug.h:94:75: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/string.h, arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, include/linux/sched.h, ...):
   include/linux/fortify-string.h:460:23: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:460:23: sparse: sparse: got fortify_memset_chk
   include/linux/fortify-string.h:477:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:477:21: sparse: sparse: got (
   include/linux/fortify-string.h:477:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:479:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:479:9: sparse: sparse: got }
   include/linux/fortify-string.h:496:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/fortify-string.h:496:16: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:496:16: sparse: sparse: got false
   include/linux/fortify-string.h:497:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:497:1: sparse: sparse: got }
   include/linux/fortify-string.h:563:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:563:21: sparse: sparse: got (
   include/linux/fortify-string.h:563:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:568:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:568:21: sparse: sparse: got (
   include/linux/fortify-string.h:568:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:575:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:575:21: sparse: sparse: got (
   include/linux/fortify-string.h:575:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:579:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:579:9: sparse: sparse: got }
   include/linux/fortify-string.h:596:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   include/linux/fortify-string.h:596:14: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:596:14: sparse: sparse: got if
   include/linux/fortify-string.h:610:26: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:610:26: sparse: sparse: got !=
   include/linux/fortify-string.h:610:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:614:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/fortify-string.h:614:16: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:614:16: sparse: sparse: got false
   include/linux/fortify-string.h:615:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:615:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, include/linux/sched.h, ...):
   include/linux/string.h:567:20: sparse: sparse: Expected ; at end of declaration
   include/linux/string.h:567:20: sparse: sparse: got strstarts
   include/linux/string.h:570:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/string.h:570:1: sparse: sparse: got }
   include/linux/string.h:585:21: sparse: sparse: Expected ) in function declarator
   include/linux/string.h:585:21: sparse: sparse: got <
   include/linux/string.h:585:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/string.h:588:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/string.h:588:16: sparse: sparse: Expected ; at end of declaration
   include/linux/string.h:588:16: sparse: sparse: got !
   include/linux/string.h:589:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/string.h:589:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   include/asm-generic/bitops/generic-non-atomic.h:73:1: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:73:1: sparse: sparse: got generic___test_and_set_bit
   include/asm-generic/bitops/generic-non-atomic.h:80:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:80:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:80:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:81:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:81:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:100:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:100:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:100:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:101:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:101:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:112:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:112:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:112:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:113:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:113:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:129:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:129:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:16: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:16: sparse: sparse: got 1UL
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got !
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in nested declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got volatile
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got *
>> include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:141:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:141:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:172:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:172:16: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:172:16: sparse: sparse: got !
   include/asm-generic/bitops/generic-non-atomic.h:173:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:173:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/synch.h, arch/powerpc/include/asm/bitops.h, include/linux/bitops.h, include/linux/kernel.h, ...):
   arch/powerpc/include/asm/feature-fixups.h:294:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/feature-fixups.h:294:13: sparse: sparse: got static_key_feature_checks_initialized
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:85:29: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:85:29: sparse: sparse: got is_rlwinm_mask_valid
   arch/powerpc/include/asm/bitops.h:89:15: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:89:15: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:89:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:91:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:91:11: sparse: sparse: got +=
   arch/powerpc/include/asm/bitops.h:93:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:93:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:93:16: sparse: sparse: got !
   arch/powerpc/include/asm/bitops.h:94:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:94:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:132:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:132:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:137:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:137:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:142:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:142:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:147:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:147:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:183:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:183:13: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:183:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:195:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:195:9: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:206:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:206:9: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:209:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:209:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:215:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:215:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:222:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:222:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:228:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:228:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:251:21: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:251:21: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:251:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:252:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:252:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:260:9: sparse: sparse: Expected ) in nested declarator
   arch/powerpc/include/asm/bitops.h:260:9: sparse: sparse: got &&
   arch/powerpc/include/asm/bitops.h:261:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:261:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/bitops.h, include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, ...):
   include/asm-generic/bitops/builtin-__ffs.h:14:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/builtin-__ffs.h:14:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:283:33: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:283:33: sparse: sparse: got (
   arch/powerpc/include/asm/bitops.h:283:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:286:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:286:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:286:16: sparse: sparse: got 32
   arch/powerpc/include/asm/bitops.h:287:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:287:1: sparse: sparse: got }
--
   include/linux/list.h:276:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:276:12: sparse: sparse: got ->
   include/linux/list.h:277:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:277:12: sparse: sparse: got ->
   include/linux/list.h:278:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:278:12: sparse: sparse: got ->
   include/linux/list.h:279:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:279:1: sparse: sparse: got }
   include/linux/list.h:293:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:293:1: sparse: sparse: got }
   include/linux/list.h:307:17: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:307:17: sparse: sparse: got ==
   include/linux/list.h:307:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:310:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:310:1: sparse: sparse: got }
   include/linux/list.h:320:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:320:1: sparse: sparse: got }
   include/linux/list.h:331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:331:1: sparse: sparse: got }
   include/linux/list.h:343:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:343:1: sparse: sparse: got }
   include/linux/list.h:359:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:359:13: sparse: sparse: got ->
   include/linux/list.h:361:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:361:13: sparse: sparse: got ->
   include/linux/list.h:362:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:362:14: sparse: sparse: got ->
   include/linux/list.h:364:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:364:13: sparse: sparse: got ->
   include/linux/list.h:365:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:365:13: sparse: sparse: got ->
   include/linux/list.h:366:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:366:1: sparse: sparse: got }
   include/linux/list.h:376:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:376:1: sparse: sparse: got }
   include/linux/list.h:386:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:386:1: sparse: sparse: got }
   include/linux/list.h:396:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:396:1: sparse: sparse: got }
   include/linux/list.h:404:16: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:404:16: sparse: sparse: got !
   include/linux/list.h:404:16: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:404:16: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:404:16: sparse: sparse: got }
   include/linux/list.h:404:16: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:404:16: sparse: sparse: got volatile
   include/linux/list.h:404:16: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:404:16: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:404:16: sparse: sparse: got }
   include/linux/list.h:405:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:405:1: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:421:9: sparse: sparse: got {
   include/linux/list.h:421:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:421:9: sparse: sparse: got !
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:421:9: sparse: sparse: got {
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:422:9: sparse: sparse: got !
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:423:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:423:1: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:440:34: sparse: sparse: got !
   include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:440:34: sparse: sparse: got volatile
   include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:440:34: sparse: sparse: got *
>> include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:441:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:441:16: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:441:16: sparse: sparse: got list_is_head
   include/linux/list.h:441:53: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:441:53: sparse: sparse: got !
   include/linux/list.h:441:53: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:441:53: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:441:53: sparse: sparse: got }
   include/linux/list.h:441:53: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:441:53: sparse: sparse: got volatile
   include/linux/list.h:441:53: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:441:53: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:441:53: sparse: sparse: got }
   include/linux/list.h:442:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:442:1: sparse: sparse: got }
   include/linux/list.h:452:13: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:452:13: sparse: sparse: got !
   include/linux/list.h:452:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:455:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:455:9: sparse: sparse: got }
   include/linux/list.h:474:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:474:1: sparse: sparse: got }
   include/linux/list.h:483:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:483:1: sparse: sparse: got }
   include/linux/list.h:489:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:489:13: sparse: sparse: got ->
   include/linux/list.h:490:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:490:13: sparse: sparse: got ->
   include/linux/list.h:491:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:491:13: sparse: sparse: got ->
   include/linux/list.h:492:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:492:14: sparse: sparse: got ->
   include/linux/list.h:493:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:493:13: sparse: sparse: got ->
   include/linux/list.h:494:18: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:494:18: sparse: sparse: got ->
   include/linux/list.h:495:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:495:1: sparse: sparse: got }
   include/linux/list.h:516:29: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:516:29: sparse: sparse: got (
   include/linux/list.h:516:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:518:25: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:518:25: sparse: sparse: got (
   include/linux/list.h:518:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:520:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   include/linux/list.h:521:17: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:521:17: sparse: sparse: got __list_cut_position
   include/linux/list.h:522:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:522:1: sparse: sparse: got }
   include/linux/list.h:544:17: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:545:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:545:9: sparse: sparse: got }
   include/linux/list.h:547:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:547:13: sparse: sparse: got ->
   include/linux/list.h:548:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:548:13: sparse: sparse: got ->
   include/linux/list.h:549:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:549:13: sparse: sparse: got ->
   include/linux/list.h:550:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:550:13: sparse: sparse: got ->
   include/linux/list.h:551:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:551:14: sparse: sparse: got ->
   include/linux/list.h:552:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:552:1: sparse: sparse: got }
   include/linux/list.h:561:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:561:14: sparse: sparse: got ->
   include/linux/list.h:562:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:562:13: sparse: sparse: got ->
   include/linux/list.h:564:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:564:13: sparse: sparse: got ->
   include/linux/list.h:565:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:565:13: sparse: sparse: got ->
   include/linux/list.h:566:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:566:1: sparse: sparse: got }
   include/linux/list.h:578:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:578:1: sparse: sparse: got }
   include/linux/list.h:590:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:590:1: sparse: sparse: got }
   include/linux/list.h:605:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:605:9: sparse: sparse: got }
   include/linux/list.h:622:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:622:9: sparse: sparse: got }
   include/linux/list.h:797:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:797:9: sparse: sparse: got =
   include/linux/list.h:797:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   include/linux/list.h:797:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:797:9: sparse: sparse: got !
   include/linux/list.h:797:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:797:9: sparse: sparse: got )
   include/linux/list.h:800:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:800:16: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:800:16: sparse: sparse: got count
   include/linux/list.h:801:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:801:1: sparse: sparse: got }
   include/linux/list.h:986:10: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:986:10: sparse: sparse: got ->
   include/linux/list.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:987:1: sparse: sparse: got }
--
   include/linux/printk.h:208:13: sparse: sparse: got nbcon_device_try_acquire
   include/linux/printk.h:211:6: sparse: sparse: Expected ; at end of declaration
   include/linux/printk.h:211:6: sparse: sparse: got pr_flush
   include/linux/printk.h:767:36: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:767:36: sparse: sparse: got ascii
   include/linux/printk.h:771:62: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:771:62: sparse: sparse: got ascii
   include/linux/printk.h:799:75: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:799:75: sparse: sparse: got ascii
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/bug.h, include/linux/fortify-string.h, include/linux/string.h, arch/powerpc/include/asm/paca.h, ...):
   arch/powerpc/include/asm/bug.h:128:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bug.h:128:13: sparse: sparse: got die_will_crash
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/fortify-string.h, include/linux/string.h, arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, ...):
   include/linux/bug.h:94:33: sparse: sparse: Expected ; at end of declaration
   include/linux/bug.h:94:33: sparse: sparse: got check_data_corruption
   include/linux/bug.h:94:75: sparse: sparse: Expected ; at the end of type declaration
   include/linux/bug.h:94:75: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/string.h, arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, include/linux/sched.h, ...):
   include/linux/fortify-string.h:460:23: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:460:23: sparse: sparse: got fortify_memset_chk
   include/linux/fortify-string.h:477:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:477:21: sparse: sparse: got (
   include/linux/fortify-string.h:477:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:479:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:479:9: sparse: sparse: got }
   include/linux/fortify-string.h:496:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/fortify-string.h:496:16: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:496:16: sparse: sparse: got false
   include/linux/fortify-string.h:497:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:497:1: sparse: sparse: got }
   include/linux/fortify-string.h:563:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:563:21: sparse: sparse: got (
   include/linux/fortify-string.h:563:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:568:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:568:21: sparse: sparse: got (
   include/linux/fortify-string.h:568:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:575:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:575:21: sparse: sparse: got (
   include/linux/fortify-string.h:575:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:579:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:579:9: sparse: sparse: got }
   include/linux/fortify-string.h:596:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   include/linux/fortify-string.h:596:14: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:596:14: sparse: sparse: got if
   include/linux/fortify-string.h:610:26: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:610:26: sparse: sparse: got !=
   include/linux/fortify-string.h:610:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:614:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/fortify-string.h:614:16: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:614:16: sparse: sparse: got false
   include/linux/fortify-string.h:615:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:615:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, include/linux/sched.h, ...):
   include/linux/string.h:567:20: sparse: sparse: Expected ; at end of declaration
   include/linux/string.h:567:20: sparse: sparse: got strstarts
   include/linux/string.h:570:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/string.h:570:1: sparse: sparse: got }
   include/linux/string.h:585:21: sparse: sparse: Expected ) in function declarator
   include/linux/string.h:585:21: sparse: sparse: got <
   include/linux/string.h:585:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/string.h:588:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/string.h:588:16: sparse: sparse: Expected ; at end of declaration
   include/linux/string.h:588:16: sparse: sparse: got !
   include/linux/string.h:589:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/string.h:589:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   include/asm-generic/bitops/generic-non-atomic.h:73:1: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:73:1: sparse: sparse: got generic___test_and_set_bit
   include/asm-generic/bitops/generic-non-atomic.h:80:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:80:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:80:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:81:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:81:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:100:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:100:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:100:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:101:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:101:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:112:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:112:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:112:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:113:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:113:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:129:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:129:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:16: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:16: sparse: sparse: got 1UL
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got !
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in nested declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got volatile
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got *
>> include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:141:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:141:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:172:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:172:16: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:172:16: sparse: sparse: got !
   include/asm-generic/bitops/generic-non-atomic.h:173:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:173:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/synch.h, arch/powerpc/include/asm/bitops.h, include/linux/bitops.h, include/linux/kernel.h, ...):
   arch/powerpc/include/asm/feature-fixups.h:294:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/feature-fixups.h:294:13: sparse: sparse: got static_key_feature_checks_initialized
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:85:29: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:85:29: sparse: sparse: got is_rlwinm_mask_valid
   arch/powerpc/include/asm/bitops.h:89:15: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:89:15: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:89:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:91:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:91:11: sparse: sparse: got +=
   arch/powerpc/include/asm/bitops.h:93:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:93:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:93:16: sparse: sparse: got !
   arch/powerpc/include/asm/bitops.h:94:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:94:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:132:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:132:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:137:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:137:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:142:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:142:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:147:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:147:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:183:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:183:13: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:183:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:195:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:195:9: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:206:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:206:9: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:209:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:209:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:215:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:215:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:222:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:222:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:228:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:228:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:251:21: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:251:21: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:251:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:252:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:252:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:260:9: sparse: sparse: Expected ) in nested declarator
   arch/powerpc/include/asm/bitops.h:260:9: sparse: sparse: got &&
   arch/powerpc/include/asm/bitops.h:261:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:261:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/bitops.h, include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, ...):
   include/asm-generic/bitops/builtin-__ffs.h:14:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/builtin-__ffs.h:14:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:283:33: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:283:33: sparse: sparse: got (
   arch/powerpc/include/asm/bitops.h:283:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:286:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:286:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:286:16: sparse: sparse: got 32
   arch/powerpc/include/asm/bitops.h:287:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:287:1: sparse: sparse: got }
--
   include/linux/list.h:276:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:276:12: sparse: sparse: got ->
   include/linux/list.h:277:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:277:12: sparse: sparse: got ->
   include/linux/list.h:278:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:278:12: sparse: sparse: got ->
   include/linux/list.h:279:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:279:1: sparse: sparse: got }
   include/linux/list.h:293:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:293:1: sparse: sparse: got }
   include/linux/list.h:307:17: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:307:17: sparse: sparse: got ==
   include/linux/list.h:307:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:310:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:310:1: sparse: sparse: got }
   include/linux/list.h:320:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:320:1: sparse: sparse: got }
   include/linux/list.h:331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:331:1: sparse: sparse: got }
   include/linux/list.h:343:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:343:1: sparse: sparse: got }
   include/linux/list.h:359:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:359:13: sparse: sparse: got ->
   include/linux/list.h:361:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:361:13: sparse: sparse: got ->
   include/linux/list.h:362:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:362:14: sparse: sparse: got ->
   include/linux/list.h:364:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:364:13: sparse: sparse: got ->
   include/linux/list.h:365:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:365:13: sparse: sparse: got ->
   include/linux/list.h:366:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:366:1: sparse: sparse: got }
   include/linux/list.h:376:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:376:1: sparse: sparse: got }
   include/linux/list.h:386:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:386:1: sparse: sparse: got }
   include/linux/list.h:396:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:396:1: sparse: sparse: got }
   include/linux/list.h:404:16: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:404:16: sparse: sparse: got !
   include/linux/list.h:404:16: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:404:16: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:404:16: sparse: sparse: got }
   include/linux/list.h:404:16: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:404:16: sparse: sparse: got volatile
   include/linux/list.h:404:16: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:404:16: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:404:16: sparse: sparse: got }
   include/linux/list.h:405:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:405:1: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:421:9: sparse: sparse: got {
   include/linux/list.h:421:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:421:9: sparse: sparse: got !
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:421:9: sparse: sparse: got {
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:422:9: sparse: sparse: got !
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:423:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:423:1: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:440:34: sparse: sparse: got !
   include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:440:34: sparse: sparse: got volatile
   include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:440:34: sparse: sparse: got *
>> include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:441:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:441:16: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:441:16: sparse: sparse: got list_is_head
   include/linux/list.h:441:53: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:441:53: sparse: sparse: got !
   include/linux/list.h:441:53: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:441:53: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:441:53: sparse: sparse: got }
   include/linux/list.h:441:53: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:441:53: sparse: sparse: got volatile
   include/linux/list.h:441:53: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:441:53: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:441:53: sparse: sparse: got }
   include/linux/list.h:442:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:442:1: sparse: sparse: got }
   include/linux/list.h:452:13: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:452:13: sparse: sparse: got !
   include/linux/list.h:452:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:455:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:455:9: sparse: sparse: got }
   include/linux/list.h:474:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:474:1: sparse: sparse: got }
   include/linux/list.h:483:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:483:1: sparse: sparse: got }
   include/linux/list.h:489:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:489:13: sparse: sparse: got ->
   include/linux/list.h:490:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:490:13: sparse: sparse: got ->
   include/linux/list.h:491:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:491:13: sparse: sparse: got ->
   include/linux/list.h:492:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:492:14: sparse: sparse: got ->
   include/linux/list.h:493:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:493:13: sparse: sparse: got ->
   include/linux/list.h:494:18: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:494:18: sparse: sparse: got ->
   include/linux/list.h:495:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:495:1: sparse: sparse: got }
   include/linux/list.h:516:29: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:516:29: sparse: sparse: got (
   include/linux/list.h:516:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:518:25: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:518:25: sparse: sparse: got (
   include/linux/list.h:518:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:520:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   include/linux/list.h:521:17: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:521:17: sparse: sparse: got __list_cut_position
   include/linux/list.h:522:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:522:1: sparse: sparse: got }
   include/linux/list.h:544:17: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:545:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:545:9: sparse: sparse: got }
   include/linux/list.h:547:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:547:13: sparse: sparse: got ->
   include/linux/list.h:548:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:548:13: sparse: sparse: got ->
   include/linux/list.h:549:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:549:13: sparse: sparse: got ->
   include/linux/list.h:550:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:550:13: sparse: sparse: got ->
   include/linux/list.h:551:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:551:14: sparse: sparse: got ->
   include/linux/list.h:552:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:552:1: sparse: sparse: got }
   include/linux/list.h:561:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:561:14: sparse: sparse: got ->
   include/linux/list.h:562:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:562:13: sparse: sparse: got ->
   include/linux/list.h:564:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:564:13: sparse: sparse: got ->
   include/linux/list.h:565:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:565:13: sparse: sparse: got ->
   include/linux/list.h:566:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:566:1: sparse: sparse: got }
   include/linux/list.h:578:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:578:1: sparse: sparse: got }
   include/linux/list.h:590:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:590:1: sparse: sparse: got }
   include/linux/list.h:605:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:605:9: sparse: sparse: got }
   include/linux/list.h:622:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:622:9: sparse: sparse: got }
   include/linux/list.h:797:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:797:9: sparse: sparse: got =
   include/linux/list.h:797:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   include/linux/list.h:797:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:797:9: sparse: sparse: got !
   include/linux/list.h:797:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:797:9: sparse: sparse: got )
   include/linux/list.h:800:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:800:16: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:800:16: sparse: sparse: got count
   include/linux/list.h:801:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:801:1: sparse: sparse: got }
   include/linux/list.h:986:10: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:986:10: sparse: sparse: got ->
   include/linux/list.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:987:1: sparse: sparse: got }
--
   include/linux/printk.h:208:13: sparse: sparse: got nbcon_device_try_acquire
   include/linux/printk.h:211:6: sparse: sparse: Expected ; at end of declaration
   include/linux/printk.h:211:6: sparse: sparse: got pr_flush
   include/linux/printk.h:767:36: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:767:36: sparse: sparse: got ascii
   include/linux/printk.h:771:62: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:771:62: sparse: sparse: got ascii
   include/linux/printk.h:799:75: sparse: sparse: Expected ) in function declarator
   include/linux/printk.h:799:75: sparse: sparse: got ascii
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/bug.h, include/linux/fortify-string.h, include/linux/string.h, arch/powerpc/include/asm/paca.h, ...):
   arch/powerpc/include/asm/bug.h:128:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bug.h:128:13: sparse: sparse: got die_will_crash
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/fortify-string.h, include/linux/string.h, arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, ...):
   include/linux/bug.h:94:33: sparse: sparse: Expected ; at end of declaration
   include/linux/bug.h:94:33: sparse: sparse: got check_data_corruption
   include/linux/bug.h:94:75: sparse: sparse: Expected ; at the end of type declaration
   include/linux/bug.h:94:75: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/string.h, arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, include/linux/sched.h, ...):
   include/linux/fortify-string.h:460:23: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:460:23: sparse: sparse: got fortify_memset_chk
   include/linux/fortify-string.h:477:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:477:21: sparse: sparse: got (
   include/linux/fortify-string.h:477:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:479:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:479:9: sparse: sparse: got }
   include/linux/fortify-string.h:496:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/fortify-string.h:496:16: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:496:16: sparse: sparse: got false
   include/linux/fortify-string.h:497:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:497:1: sparse: sparse: got }
   include/linux/fortify-string.h:563:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:563:21: sparse: sparse: got (
   include/linux/fortify-string.h:563:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:568:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:568:21: sparse: sparse: got (
   include/linux/fortify-string.h:568:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:575:21: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:575:21: sparse: sparse: got (
   include/linux/fortify-string.h:575:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:579:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:579:9: sparse: sparse: got }
   include/linux/fortify-string.h:596:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   include/linux/fortify-string.h:596:14: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:596:14: sparse: sparse: got if
   include/linux/fortify-string.h:610:26: sparse: sparse: Expected ) in function declarator
   include/linux/fortify-string.h:610:26: sparse: sparse: got !=
   include/linux/fortify-string.h:610:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/fortify-string.h:614:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/fortify-string.h:614:16: sparse: sparse: Expected ; at end of declaration
   include/linux/fortify-string.h:614:16: sparse: sparse: got false
   include/linux/fortify-string.h:615:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/fortify-string.h:615:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/paca.h, arch/powerpc/include/asm/current.h, include/linux/sched.h, ...):
   include/linux/string.h:567:20: sparse: sparse: Expected ; at end of declaration
   include/linux/string.h:567:20: sparse: sparse: got strstarts
   include/linux/string.h:570:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/string.h:570:1: sparse: sparse: got }
   include/linux/string.h:585:21: sparse: sparse: Expected ) in function declarator
   include/linux/string.h:585:21: sparse: sparse: got <
   include/linux/string.h:585:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/string.h:588:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/string.h:588:16: sparse: sparse: Expected ; at end of declaration
   include/linux/string.h:588:16: sparse: sparse: got !
   include/linux/string.h:589:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/string.h:589:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   include/asm-generic/bitops/generic-non-atomic.h:73:1: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:73:1: sparse: sparse: got generic___test_and_set_bit
   include/asm-generic/bitops/generic-non-atomic.h:80:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:80:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:80:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:81:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:81:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:100:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:100:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:100:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:101:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:101:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:112:21: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:112:21: sparse: sparse: got &
   include/asm-generic/bitops/generic-non-atomic.h:112:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:113:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:113:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:129:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:129:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:16: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:16: sparse: sparse: got 1UL
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got !
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in nested declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got volatile
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ) in function declarator
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got *
>> include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:140:23: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:141:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:141:1: sparse: sparse: got }
   include/asm-generic/bitops/generic-non-atomic.h:172:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/asm-generic/bitops/generic-non-atomic.h:172:16: sparse: sparse: Expected ; at end of declaration
   include/asm-generic/bitops/generic-non-atomic.h:172:16: sparse: sparse: got !
   include/asm-generic/bitops/generic-non-atomic.h:173:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/generic-non-atomic.h:173:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/synch.h, arch/powerpc/include/asm/bitops.h, include/linux/bitops.h, include/linux/kernel.h, ...):
   arch/powerpc/include/asm/feature-fixups.h:294:13: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/feature-fixups.h:294:13: sparse: sparse: got static_key_feature_checks_initialized
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:85:29: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:85:29: sparse: sparse: got is_rlwinm_mask_valid
   arch/powerpc/include/asm/bitops.h:89:15: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:89:15: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:89:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:91:11: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:91:11: sparse: sparse: got +=
   arch/powerpc/include/asm/bitops.h:93:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:93:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:93:16: sparse: sparse: got !
   arch/powerpc/include/asm/bitops.h:94:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:94:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:126:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:127:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:132:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:132:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:137:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:137:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:142:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:142:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:147:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:147:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:171:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:173:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:175:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:183:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:183:13: sparse: sparse: got 0
   arch/powerpc/include/asm/bitops.h:183:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:195:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:195:9: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:206:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:206:9: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:209:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:209:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:215:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:215:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:222:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:222:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:228:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:228:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:234:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:234:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:251:21: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:251:21: sparse: sparse: got &
   arch/powerpc/include/asm/bitops.h:251:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:252:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:252:1: sparse: sparse: got }
   arch/powerpc/include/asm/bitops.h:260:9: sparse: sparse: Expected ) in nested declarator
   arch/powerpc/include/asm/bitops.h:260:9: sparse: sparse: got &&
   arch/powerpc/include/asm/bitops.h:261:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:261:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/bitops.h, include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, ...):
   include/asm-generic/bitops/builtin-__ffs.h:14:1: sparse: sparse: Expected ; at the end of type declaration
   include/asm-generic/bitops/builtin-__ffs.h:14:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:283:33: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/bitops.h:283:33: sparse: sparse: got (
   arch/powerpc/include/asm/bitops.h:283:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/bitops.h:286:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/bitops.h:286:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/bitops.h:286:16: sparse: sparse: got 32
   arch/powerpc/include/asm/bitops.h:287:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/bitops.h:287:1: sparse: sparse: got }
--
   include/linux/list.h:276:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:276:12: sparse: sparse: got ->
   include/linux/list.h:277:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:277:12: sparse: sparse: got ->
   include/linux/list.h:278:12: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:278:12: sparse: sparse: got ->
   include/linux/list.h:279:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:279:1: sparse: sparse: got }
   include/linux/list.h:293:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:293:1: sparse: sparse: got }
   include/linux/list.h:307:17: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:307:17: sparse: sparse: got ==
   include/linux/list.h:307:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:310:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:310:1: sparse: sparse: got }
   include/linux/list.h:320:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:320:1: sparse: sparse: got }
   include/linux/list.h:331:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:331:1: sparse: sparse: got }
   include/linux/list.h:343:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:343:1: sparse: sparse: got }
   include/linux/list.h:359:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:359:13: sparse: sparse: got ->
   include/linux/list.h:361:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:361:13: sparse: sparse: got ->
   include/linux/list.h:362:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:362:14: sparse: sparse: got ->
   include/linux/list.h:364:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:364:13: sparse: sparse: got ->
   include/linux/list.h:365:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:365:13: sparse: sparse: got ->
   include/linux/list.h:366:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:366:1: sparse: sparse: got }
   include/linux/list.h:376:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:376:1: sparse: sparse: got }
   include/linux/list.h:386:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:386:1: sparse: sparse: got }
   include/linux/list.h:396:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:396:1: sparse: sparse: got }
   include/linux/list.h:404:16: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:404:16: sparse: sparse: got !
   include/linux/list.h:404:16: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:404:16: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:404:16: sparse: sparse: got }
   include/linux/list.h:404:16: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:404:16: sparse: sparse: got volatile
   include/linux/list.h:404:16: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:404:16: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:404:16: sparse: sparse: got }
   include/linux/list.h:405:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:405:1: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:421:9: sparse: sparse: got {
   include/linux/list.h:421:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:421:9: sparse: sparse: got !
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:421:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:421:9: sparse: sparse: got {
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:421:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:421:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:422:9: sparse: sparse: got !
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/list.h:422:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:422:9: sparse: sparse: got {
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:422:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:422:9: sparse: sparse: got }
   include/linux/list.h:423:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:423:1: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:440:34: sparse: sparse: got !
   include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:440:34: sparse: sparse: got volatile
   include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:440:34: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:440:34: sparse: sparse: got *
>> include/linux/list.h:440:34: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/linux/list.h:440:34: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:440:34: sparse: sparse: got }
   include/linux/list.h:441:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:441:16: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:441:16: sparse: sparse: got list_is_head
   include/linux/list.h:441:53: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:441:53: sparse: sparse: got !
   include/linux/list.h:441:53: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:441:53: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:441:53: sparse: sparse: got }
   include/linux/list.h:441:53: sparse: sparse: Expected ) in nested declarator
   include/linux/list.h:441:53: sparse: sparse: got volatile
   include/linux/list.h:441:53: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/list.h:441:53: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:441:53: sparse: sparse: got }
   include/linux/list.h:442:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:442:1: sparse: sparse: got }
   include/linux/list.h:452:13: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:452:13: sparse: sparse: got !
   include/linux/list.h:452:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:455:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:455:9: sparse: sparse: got }
   include/linux/list.h:474:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:474:1: sparse: sparse: got }
   include/linux/list.h:483:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:483:1: sparse: sparse: got }
   include/linux/list.h:489:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:489:13: sparse: sparse: got ->
   include/linux/list.h:490:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:490:13: sparse: sparse: got ->
   include/linux/list.h:491:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:491:13: sparse: sparse: got ->
   include/linux/list.h:492:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:492:14: sparse: sparse: got ->
   include/linux/list.h:493:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:493:13: sparse: sparse: got ->
   include/linux/list.h:494:18: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:494:18: sparse: sparse: got ->
   include/linux/list.h:495:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:495:1: sparse: sparse: got }
   include/linux/list.h:516:29: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:516:29: sparse: sparse: got (
   include/linux/list.h:516:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:518:25: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:518:25: sparse: sparse: got (
   include/linux/list.h:518:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/list.h:520:9: sparse: sparse: Trying to use reserved word 'else' as identifier
   include/linux/list.h:521:17: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:521:17: sparse: sparse: got __list_cut_position
   include/linux/list.h:522:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:522:1: sparse: sparse: got }
   include/linux/list.h:544:17: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:545:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:545:9: sparse: sparse: got }
   include/linux/list.h:547:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:547:13: sparse: sparse: got ->
   include/linux/list.h:548:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:548:13: sparse: sparse: got ->
   include/linux/list.h:549:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:549:13: sparse: sparse: got ->
   include/linux/list.h:550:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:550:13: sparse: sparse: got ->
   include/linux/list.h:551:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:551:14: sparse: sparse: got ->
   include/linux/list.h:552:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:552:1: sparse: sparse: got }
   include/linux/list.h:561:14: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:561:14: sparse: sparse: got ->
   include/linux/list.h:562:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:562:13: sparse: sparse: got ->
   include/linux/list.h:564:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:564:13: sparse: sparse: got ->
   include/linux/list.h:565:13: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:565:13: sparse: sparse: got ->
   include/linux/list.h:566:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:566:1: sparse: sparse: got }
   include/linux/list.h:578:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:578:1: sparse: sparse: got }
   include/linux/list.h:590:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:590:1: sparse: sparse: got }
   include/linux/list.h:605:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:605:9: sparse: sparse: got }
   include/linux/list.h:622:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:622:9: sparse: sparse: got }
   include/linux/list.h:797:9: sparse: sparse: Expected ) in function declarator
   include/linux/list.h:797:9: sparse: sparse: got =
   include/linux/list.h:797:9: sparse: sparse: Trying to use reserved word 'for' as identifier
   include/linux/list.h:797:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:797:9: sparse: sparse: got !
   include/linux/list.h:797:9: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:797:9: sparse: sparse: got )
   include/linux/list.h:800:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/list.h:800:16: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:800:16: sparse: sparse: got count
   include/linux/list.h:801:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:801:1: sparse: sparse: got }
   include/linux/list.h:986:10: sparse: sparse: Expected ; at end of declaration
   include/linux/list.h:986:10: sparse: sparse: got ->
   include/linux/list.h:987:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/list.h:987:1: sparse: sparse: got }

vim +/typeof +140 include/asm-generic/bitops/generic-non-atomic.h

21bb8af513d35c0 Alexander Lobakin 2022-06-24  130  
8238b4579866b7c Mikulas Patocka   2022-08-26  131  /**
8238b4579866b7c Mikulas Patocka   2022-08-26  132   * generic_test_bit_acquire - Determine, with acquire semantics, whether a bit is set
8238b4579866b7c Mikulas Patocka   2022-08-26  133   * @nr: bit number to test
8238b4579866b7c Mikulas Patocka   2022-08-26  134   * @addr: Address to start counting from
8238b4579866b7c Mikulas Patocka   2022-08-26  135   */
8238b4579866b7c Mikulas Patocka   2022-08-26  136  static __always_inline bool
8238b4579866b7c Mikulas Patocka   2022-08-26  137  generic_test_bit_acquire(unsigned long nr, const volatile unsigned long *addr)
8238b4579866b7c Mikulas Patocka   2022-08-26  138  {
8238b4579866b7c Mikulas Patocka   2022-08-26  139  	unsigned long *p = ((unsigned long *)addr) + BIT_WORD(nr);
8238b4579866b7c Mikulas Patocka   2022-08-26 @140  	return 1UL & (smp_load_acquire(p) >> (nr & (BITS_PER_LONG-1)));
8238b4579866b7c Mikulas Patocka   2022-08-26  141  }
8238b4579866b7c Mikulas Patocka   2022-08-26  142  

:::::: The code at line 140 was first introduced by commit
:::::: 8238b4579866b7c1bb99883cfe102a43db5506ff wait_on_bit: add an acquire memory barrier

:::::: TO: Mikulas Patocka <mpatocka@redhat.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
