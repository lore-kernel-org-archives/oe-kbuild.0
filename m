Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557364;
	b=Oe1Av5x6o9qhyj12Ss74WUJ/wMbmtnQDLI9y2YGzm/6axjcdnBRba2M5NQnVGbsw3Be4
	 yJ26DbsaomESidLGsA29z08EXqpeJguHCX4A9Muiu2PxS2JSqxYnkfQBDdpLMxXXIofdD
	 gproyfowouxuB+JYL0z58f5bwM0+1i8tfn+oeYMjFQjLyXuXZIV/8VPBYVVJfQDyqVZ1O
	 joG2ggaZykoaxzioVTcwRxPTa4kpDZqgISIvQG5DDphL03H1GbgKenFAAoAQY1epdsxw1
	 YGh4aG6bb9AAYgq1/jXWEM7TA6cVQXh90ex2JJaFpSM2dMOYXoNfv3EqpuPYx+7EEyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557364;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PhLWNsDimqGsiPP3bYHrwtTJnggb+86wF3vucpkFcjM=;
	b=mfea2pwnKKM58+porAawlcYcaY06jVA3Z/h0sNDa7jjQgCmYaj6ZBnrwzpts2PSntyqR
	 HDqbPby5L2cPGFxLmpmJd1zn+g746zuC6t+WGhsG/E2vZ5we111YCO1qSgeiGSx7E6giI
	 grZCGdJj5MC4JXESfUZttvjpu9ShkcYIyxeHJZKwPXPTRPC/pExvoYmGtAIDupb/BQtSP
	 B/2C5YngKHrx8aKoF2N5unhh+Hoy1djEI05vrTGZbrq48V+h0CY2+7eT2ddaMtbNFQKVT
	 hvDd4a0iLFtEuL67qmRAa4eXqfRVCDu4icbHq4sROjlIHl0AMhRZ7LO1dIbCZNoxwPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j7+stIIw;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799DD606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 15:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j7+stIIw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798557364; x=1830093364;
  h=date:from:to:cc:subject:message-id;
  bh=PhLWNsDimqGsiPP3bYHrwtTJnggb+86wF3vucpkFcjM=;
  b=j7+stIIwvUx1EBdBKMAAv75TcaGfoSjcm5GmVOCWpqqnFGb3bBNWny/C
   HOL2ztYw0KCbW7mQ83WSZQXnWXxxYASocATYi6d7ybMwkf2Kmek4VroW2
   YHBW87MZrNbiZ0eatABbXmpahRr5AhWWi34/bezxQoUEw0JK1Rc960Aih
   Fn2mhl4cz9ITQFoKWADoTsEbXWr4sEPTQV94Bn4yT4t0KoHsUn4fA1Kpx
   xUct/J1G/q9cDqpYq6JE0fxWJzPu4l4ux4qzbyVTwOYBxS09rGvuzJ11n
   VVK0Jo/2pKWA+b36f0pg1A8jBsEAkPkIGTJ79vKsRHtb1fEu4rN5yNDIV
   Q==;
X-CSE-ConnectionGUID: CxKu/TNiSlm4Gv23o7COZg==
X-CSE-MsgGUID: eJPRWxVuQ3ytzlupcUC6Qw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7427032"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7427032"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:16:03 -0800
X-CSE-ConnectionGUID: CBnyOS+iQ1e43Tz3g/BapQ==
X-CSE-MsgGUID: ykamCKiLSx27CcWcUzFvmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="17664226"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 29 Dec 2026 07:16:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiYvf-000000004FN-0Bbe;
	Tue, 29 Dec 2026 15:15:59 +0000
Date: Tue, 29 Dec 2026 16:15:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:232:1-20:
 xe_ttm_vram_retry_queued_pages() asserts &mgr->lock is held but lacks
 __must_hold(&mgr->lock) or __must_hold_shared(&mgr->lock)
Message-ID: <20261229160656.plK5xWXo-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: Matthew Brost <matthew.brost@intel.com>
CC: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 7737f819e9f1a0cbd653e1a58bda4be18e0306b8 drm/xe/vram: Add VRAM page offline fault handler
date:   4 months ago
:::::: branch date: 21 hours ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229160656.plK5xWXo-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7737f819e9f1 ("drm/xe/vram: Add VRAM page offline fault handler")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229160656.plK5xWXo-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:232:1-20: xe_ttm_vram_retry_queued_pages() asserts &mgr->lock is held but lacks __must_hold(&mgr->lock) or __must_hold_shared(&mgr->lock)
>> drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:682:1-20: xe_ttm_vram_page_already_processed() asserts &mgr->lock is held but lacks __must_hold(&mgr->lock) or __must_hold_shared(&mgr->lock)

vim +232 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

afc588a89015f55 Tejas Upadhyay 2026-09-03  216  
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  217  /*
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  218   * Retry pending page-offline reservations.
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  219   *
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  220   * A reservation can fail because the blocks backing the bad page are still
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  221   * allocated: either the owning BO could not be purged, or the purge was
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  222   * pipelined and TTM handed the resource to a ghost object which frees it
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  223   * only once the move fences signal. Rather than giving up, entries stay on
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  224   * @queued_pages and are retried here every time VRAM blocks come back.
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  225   *
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  226   * Called with @mgr->lock held.
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  227   */
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  228  static void xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr *mgr)
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  229  {
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  230  	struct xe_ttm_vram_offline_resource *pos, *n;
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  231  
7737f819e9f1a0c Tejas Upadhyay 2026-09-03 @232  	lockdep_assert_held(&mgr->lock);
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  233  
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  234  	list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link) {
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  235  		if (xe_ttm_vram_buddy_alloc(mgr, pos->addr, pos->addr + PAGE_SIZE,
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  236  					    PAGE_SIZE, PAGE_SIZE, &pos->blocks,
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  237  					    GPU_BUDDY_RANGE_ALLOCATION, NULL,
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  238  					    &pos->used_visible_size)) {
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  239  			pos->status = XE_PAGE_RESERVE_FAIL;
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  240  			continue;
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  241  		}
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  242  		--mgr->n_queued_pages;
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  243  		list_del_rcu(&pos->queued_link);
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  244  		++mgr->n_offlined_pages;
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  245  		list_add_rcu(&pos->offlined_link, &mgr->offlined_pages);
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  246  	}
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  247  }
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  248  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
