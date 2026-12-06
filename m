Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556478;
	b=GPZPt4PGqe7pIDG446RmAK8COik0lAttRAbI3dvOCJjKNOl2i7oBbilkfqBnzbX+QI7K
	 Z+k330c0RMlTWT7WXBoJK0Yxrk6ChKMoFAi14hnCR4+yAr5B1HiwzkpHnaQpvLjWsHpwt
	 6bDJ0WTrdQDFXdXsMWCwjPVKPXjfLzb9U5oez2FF9Q/NjqHo99mKL2VIvdCWaN7siFxx7
	 Kc5BgYjGcLZRvwrS8SSIzJ1eEtrZ3ipPC33zRCtlHM08fxKIjyaDj4L8Zl1/aeMxzoptW
	 9RPNOF2D1c4K5/BZiHYj/QFWdWWm60VpyfCc2AwJ+hZXcJ9pXlvWFEQAYCaLBs6P1Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3JNkjcsLGBinmScTHjt3LuK8MJFvXIPgWiIJ0Chi70A=;
	b=xeN6nzF7mKUtBHJmXf2QQX8NYTLfDRG17+zNcXsaNLUWnGc1CwlJatSQIdMNxOYM9Ow+
	 oI6lf6bTFwhJKjlwvtYDsrskhXrq3NQ8ZHOuRbUwuIw41lcknyH1eL8zyZCuqhIoOOqac
	 TRG5pAikW9jOEOX9AbHisUrvOnsSitZRY9w8wj7LCY0/exzxj3HEgE2YVjwm6xHmRjnSS
	 4l15QC9Hz/gw7gK8tnxGZH3OvdbSEZ2FoYMmkcHsCurVekobISl1jHhvkInPEkwAUN+sr
	 qFyMpzHnrluhhbp6SyLD9LUO4kiwLRsIC7L1g3vZiF7SQQZCOP8Jz1t/eQpwFG4GnQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JO1JGYrT;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D872606A69C
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D872606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JO1JGYrT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556477; x=1828092477;
  h=date:from:to:cc:subject:message-id;
  bh=3JNkjcsLGBinmScTHjt3LuK8MJFvXIPgWiIJ0Chi70A=;
  b=JO1JGYrTa97iTsu5c+ijxCoSj29hrqQEO9As9pKar45YT0P9VBQTdCEY
   daBjk2Vn+SDQXYkqXiz6Myj77ktG0vwUbU0ylSXhiY/LFMucD/FB93QHa
   XSx+GH0Zgk9vAKtsvJo52VU9/GfuX6GbkT1kIkSdAxiKdr598la6QE9qf
   w8OyZErNucC5sGLSJz1TLsNLX67TDifvD9+d5wwnJvyJUTh+lN6YSqpNi
   H43plAPMGDEy/bNf3HIwioQJttjslRXf5iASbzeqhqDUhIcQwtPQAK3T6
   y85RNUtBWbIjHJB2XpwpWJeFuoL8Jz2xjDwVSP6b1ROvzPN+djoWmbeKJ
   w==;
X-CSE-ConnectionGUID: p34GZ+mTR3ujgZRHJh5t+g==
X-CSE-MsgGUID: yZohLK3+TgOtnCZfOncZNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384248"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384248"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: LBnEy7z6RaSX6wdXRHyXuw==
X-CSE-MsgGUID: 5Gazr+6+QUaXe+JNefzefA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498754"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004tp-0Oc2;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:21 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: arch/riscv/kernel/vdso/vdso.so.dbg: dynamic relocations are
 not supported
Message-ID: <20261204094204.TyoTtFiv-lkp@intel.com>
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
:::::: Manual check reason: "dynamic relocations are not supported"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Ian Rogers <irogers@google.com>
CC: Thomas Gleixner <tglx@kernel.org>

Hi Ian,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: a339671db64b12bb02492557d2b0658811286277 vdso: Switch get/put_unaligned() from packed struct to memcpy()
date:   11 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 11 months ago
config: riscv-randconfig-2005-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204094204.TyoTtFiv-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204094204.TyoTtFiv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a339671db64b ("vdso: Switch get/put_unaligned() from packed struct to memcpy()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204094204.TyoTtFiv-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/riscv/kernel/vdso/vdso.so.dbg: dynamic relocations are not supported
   make[3]: *** [arch/riscv/kernel/vdso/Makefile:61: arch/riscv/kernel/vdso/vdso.so.dbg] Error 1 shuffle=4280968682
   make[3]: Target 'include/generated/vdso-offsets.h' not remade because of errors.
   make[2]: *** [arch/riscv/Makefile:160: vdso_prepare] Error 2 shuffle=4280968682
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=4280968682
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=4280968682
   make: Target 'prepare' not remade because of errors.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
