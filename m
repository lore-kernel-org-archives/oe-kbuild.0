Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077762;
	b=2FgRR9gkjkwSIDLibLKnyUJddUCkM1q5Ul3MbFfAK3xBpGTZVpZvMc0v7Fcv89qqD3b4
	 zWwBT0gcZPrqd4BdfDj5fnQHxLAn9JhN+YesP+oe4l9JnTVnBBg91pXbQQc19rs/ufsfI
	 HrM43w+otYE0c2EjLdwbtZAejsY721Vbn/VnGOdi+VDU20Y/2NUwcAmTeB4L6Sl/CAM6k
	 NwOEu8V8xlD167QsFdBe9ynW2hgvto76g7nZLGeQM67BJ3m5SqyBViXBbepsCIJrTQ4f1
	 XUfJoeYkvCRrj8mfE383gfzD7J70WUuk/KBjfstrgJPrASqKZIYNw2yQdnrIKmCN7JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077762;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BIRzWapMEmWmOZqq23bunJrs+k5NnAGz5aIHHox5yyU=;
	b=q5UsG+MMZCJiy5yCaGgw1yK8KKQHhxfCaxYgJwKChUjfmxym0e7YrZkBG4uU25mkm1Hq
	 HJy9NsgRAkqmbrf7UxaIYcOATsMIWgWTQQd93M756kAWbcgi8V/K4zdAKvfu9rN3Fs7uQ
	 KgdtwAVhbLdaciy6g8ktAQN9L9KWigR3rJGh5ca4uInd4I9sbkmTZRQxUhBE1X947/3r6
	 jqC9e0TO2CarNUI2aZqSL41ilJt0S7ABIddNo5U/fcPxJxPng7f8MToQc0mxQaeiQlVA5
	 8rCMk3dfa2CWG5CRKDo4XOgiCW9mu0SLy3EL+nIKqKyYxgsmYQrp4PVtgU6XSSNouYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CprZMM+r;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEE6606A327
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 22:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AEE6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CprZMM+r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796077763; x=1827613763;
  h=date:from:to:cc:subject:message-id;
  bh=BIRzWapMEmWmOZqq23bunJrs+k5NnAGz5aIHHox5yyU=;
  b=CprZMM+rBusV1KPIIDbn3/vM/CCNpZtnulf+2ROKZo9gHeDY6Gt7Lw/Y
   j9vIK35In7UaArQzXAKNkWW2Q9r+rHGyXyw3xOYsIqDd0JelHrHxqiV5p
   S0C7gK5NY7hz/8eR+cdS9bdvJ0Rj8m8sRmvBQdXr8TENhg4YqhndSvNtG
   XS+FyjjnUnEOncgBTFVjOoyXkj2oFkUGO7DgepCzQLZNgHl336+ERKJOT
   CGPUM19DN5lBJgm/R5mgcN6KOjLSeiTIzaiLuXG6MP2da+DShKaQcJxnC
   HGsdLs45Ge9ZvPPAUkmkkhiRo7pBvgug6ph/sgmgQ1fh9oELaWfNkP8kW
   A==;
X-CSE-ConnectionGUID: 5z11BtyASdGnORCo6Lpe3g==
X-CSE-MsgGUID: WQr9fLYASbWCSnW3on4r5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4814798"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4814798"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:29:22 -0800
X-CSE-ConnectionGUID: rVuoYL6aR1awbtIibZghSA==
X-CSE-MsgGUID: 3rcCbCpYTOilzxA+gOlCMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13464533"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 30 Nov 2026 14:29:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY9s6-000000001SY-1KFR;
	Mon, 30 Nov 2026 22:29:18 +0000
Date: Mon, 30 Nov 2026 23:28:35 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android14-kiwi-6.1 0/535]
 mm/swapfile.c:389:9: sparse: warning: context imbalance in 'swapcache_clear'
 - different lock contexts for basic block
Message-ID: <20261130232321.VEGZ3gsM-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: mm/swapfile.c:389:9: sparse: warning: context imbalance in 'swapcache_clear' - different lock contexts for basic block"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   c752a6903b384cdcc345f49858b5fcc1ff9f8f2b
commit: 2dedda77d4493f3e92e414b272bfa60f1f51ed95 [0/535] mm/swap: fix race when skipping swapcache
:::::: branch date: 2 hours ago
:::::: commit date: 2 years, 9 months ago
config: x86_64-randconfig-2301-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130232321.VEGZ3gsM-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130232321.VEGZ3gsM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130232321.VEGZ3gsM-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   mm/swapfile.c:494:17: sparse: warning: context imbalance in 'swap_do_scheduled_discard' - unexpected unlock
   mm/swapfile.c:668:9: sparse: warning: context imbalance in 'scan_swap_map_try_ssd_cluster' - different lock contexts for basic block
   mm/swapfile.c:784:13: sparse: warning: context imbalance in 'swap_offset_available_and_locked' - wrong count at exit
   mm/swapfile.c:975:20: sparse: warning: context imbalance in 'scan_swap_map_slots' - unexpected unlock
   mm/swapfile.c:1044:23: sparse: warning: context imbalance in 'swap_free_cluster' - different lock contexts for basic block
   mm/swapfile.c:1177:36: sparse: warning: context imbalance in 'swap_info_get_cont' - unexpected unlock
   mm/swapfile.c:389:9: sparse: warning: context imbalance in '__swap_entry_free' - different lock contexts for basic block
   mm/swapfile.c:1315:23: sparse: warning: context imbalance in 'swap_entry_free' - different lock contexts for basic block
   mm/swapfile.c:1372:34: sparse: warning: context imbalance in 'put_swap_folio' - different lock contexts for basic block
   mm/swapfile.c:1433:28: sparse: warning: context imbalance in 'swapcache_free_entries' - unexpected unlock
   mm/swapfile.c:389:9: sparse: warning: context imbalance in 'swap_swapcount' - different lock contexts for basic block
   mm/swapfile.c:389:9: sparse: warning: context imbalance in 'swp_swapcount' - different lock contexts for basic block
   mm/swapfile.c:389:9: sparse: warning: context imbalance in 'swap_page_trans_huge_swapped' - different lock contexts for basic block
   mm/swapfile.c:389:9: sparse: warning: context imbalance in '__swap_duplicate' - different lock contexts for basic block
>> mm/swapfile.c:389:9: sparse: warning: context imbalance in 'swapcache_clear' - different lock contexts for basic block
   mm/swapfile.c:3525:23: sparse: warning: context imbalance in 'add_swap_count_continuation' - different lock contexts for basic block

vim +/swapcache_clear +389 mm/swapfile.c

235b62176712b9 Huang, Ying 2017-02-22  373  
59d98bf3c2b921 Huang Ying  2018-08-21  374  /*
59d98bf3c2b921 Huang Ying  2018-08-21  375   * Determine the locking method in use for this device.  Return
59d98bf3c2b921 Huang Ying  2018-08-21  376   * swap_cluster_info if SSD-style cluster-based locking is in place.
59d98bf3c2b921 Huang Ying  2018-08-21  377   */
235b62176712b9 Huang, Ying 2017-02-22  378  static inline struct swap_cluster_info *lock_cluster_or_swap_info(
59d98bf3c2b921 Huang Ying  2018-08-21  379  		struct swap_info_struct *si, unsigned long offset)
235b62176712b9 Huang, Ying 2017-02-22  380  {
235b62176712b9 Huang, Ying 2017-02-22  381  	struct swap_cluster_info *ci;
235b62176712b9 Huang, Ying 2017-02-22  382  
59d98bf3c2b921 Huang Ying  2018-08-21  383  	/* Try to use fine-grained SSD-style locking if available: */
235b62176712b9 Huang, Ying 2017-02-22  384  	ci = lock_cluster(si, offset);
59d98bf3c2b921 Huang Ying  2018-08-21  385  	/* Otherwise, fall back to traditional, coarse locking: */
235b62176712b9 Huang, Ying 2017-02-22  386  	if (!ci)
235b62176712b9 Huang, Ying 2017-02-22  387  		spin_lock(&si->lock);
235b62176712b9 Huang, Ying 2017-02-22  388  
235b62176712b9 Huang, Ying 2017-02-22 @389  	return ci;
235b62176712b9 Huang, Ying 2017-02-22  390  }
235b62176712b9 Huang, Ying 2017-02-22  391  

:::::: The code at line 389 was first introduced by commit
:::::: 235b62176712b970c815923e36b9a9cc05d4d901 mm/swap: add cluster lock

:::::: TO: Huang, Ying <ying.huang@intel.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
