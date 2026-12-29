Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585605;
	b=uYSoIWCZl1uRSXhjSGknWA1BxRfulTGyBH2Ie/WGt4Z6OVuorl+f8UkTTp7hdBVPJ6xN
	 ajL47BhwFyDLWCbGkaS4Dq7YFDjPXG5/PhdcL9lyifASY1No21mHgiosqbZQhm3LKrPtH
	 KuFyAy2B67oZ19r2EKCpnX6DhX24PVdZfw/nPoc4u6c2r77qAmTPC+bCQB9n3TrA9Zw08
	 piCt5SX0/A9WK3aXyPYH335QnA3RkMcGqD4hATAhn36uQ4Bsr+d8TZlAx7dDlrU065CJt
	 tpmxylTeyzISwTTXej0GCNT4xcv+CmNVk2SnofCco13Hb2/NMdYZhRrgAGK5IWJFXnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585605;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CrA57DWSM0m0dqeuecP4VgLHDDh3zBnvwrHtsILAGe4=;
	b=LPg1+vyF+7St4+WR93E+kByNdzTKbzw6kZFocwf35q7IalkCrNIlA1e4qS3zhelQWxm+
	 ewn5rLuUfsrkeCJN032Z1XRB5Qtc17HTj7RopL/aaOwDbLq4Gn7qCTsXJr3Mq17C01tjF
	 Q0w+YaR7mTsAFVoUAfxBeEMtTBZ2saDsoSmCn2eFpKqvDmOO7HT4DnIhkaG8e6epsD7ua
	 Xo8X4H+i6ce6Gdx24uwg6xRTEjMP7ovH1hA43M/V1q9sAhBQ3iJmqfAtExv4dpeTe22HJ
	 62KqeJQFSHHNGhEofAzSsNarWsmxuEh1HKDwm9OqcW2Os9RS8NfIJdtJnQXHjH8rJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="gs/8yaOs";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4033A606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 23:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4033A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gs/8yaOs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798585603; x=1830121603;
  h=date:from:to:cc:subject:message-id;
  bh=bpW304FhtEsgYhzGdd3+MVmAwQXUj5Vd12WW5DRc0Wc=;
  b=gs/8yaOshbaWxPXB09zQPbbqUx8OWSMbr4yDA8LNnxNHhHxcHeyBbLf3
   dzqjQHJO5/vuCiBVLjWMv+T01xYadUJMaLaXQ16A4d3wWoMe0LZZF5hHM
   3EgaYr99521/FeI31MmgkEkGnx+SgZnuFlnM8LsOS3QTNh4GzA4nRNqGk
   2+XdswIifuYjFMqweTSALix//LjuxaVCD6d1Rlol2+eyLT+sqDaRpU3mY
   B7sdBnRlMr5DRotMaquHeZ/VN+5n5sAUaSl8sfS4TXgu2x9Y3gar5lBKK
   R7lBMbII48Ft9F++OjwFqWxoDihYOGvh/DjvT4YADE+91wG25CSTrbOxx
   w==;
X-CSE-ConnectionGUID: bOVoT9sxQeyXz0f61vZChw==
X-CSE-MsgGUID: pG4bLjueSNCFY+xQOXonrw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="2264679"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="2264679"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 15:06:34 -0800
X-CSE-ConnectionGUID: keZfl6swRG2wKK9iZiPg+w==
X-CSE-MsgGUID: rQGJCrpnRPCUQr5MZDWMUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="22509568"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 15:06:33 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xigH0-000000004P1-3zwb;
	Tue, 29 Dec 2026 23:06:30 +0000
Date: Wed, 30 Dec 2026 00:05:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_tlb_inval.c:210:1-20:
 xe_tlb_inval_reset_timeout() asserts &tlb_inval->pending_lock is held but
 lacks __must_hold(&tlb_inval->pending_lock) or
 __must_hold_shared(&tlb_inval->pending_lock)
Message-ID: <20261229235712.EL8v2mOf-lkp@intel.com>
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
TO: Matthew Brost <matthew.brost@intel.com>
CC: Brian Nguyen <brian3.nguyen@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 44ece22518594ec9ffd9ab8c4c500b522278289e drm/xe: Do not forward invalid TLB invalidation seqnos to upper layers
date:   1 year, 1 month ago
:::::: branch date: 29 hours ago
:::::: commit date: 1 year, 1 month ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229235712.EL8v2mOf-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 44ece2251859 ("drm/xe: Do not forward invalid TLB invalidation seqnos to upper layers")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229235712.EL8v2mOf-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_tlb_inval.c:210:1-20: xe_tlb_inval_reset_timeout() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
   drivers/gpu/drm/xe/xe_tlb_inval.c:220:1-20: xe_tlb_inval_seqno_past() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
   drivers/gpu/drm/xe/xe_tlb_inval.c:49:1-20: xe_tlb_inval_fence_signal() asserts &fence->tlb_inval->pending_lock is held but lacks __must_hold(&fence->tlb_inval->pending_lock) or __must_hold_shared(&fence->tlb_inval->pending_lock)

vim +210 drivers/gpu/drm/xe/xe_tlb_inval.c

fc108a8b759f52b drivers/gpu/drm/xe/xe_gt_tlb_invalidation.c Matthew Brost 2023-01-17  201  
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  202  /**
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  203   * xe_tlb_inval_reset_timeout() - Reset TLB inval fence timeout
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  204   * @tlb_inval: TLB invalidation client
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  205   *
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  206   * Reset the TLB invalidation timeout timer.
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  207   */
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  208  static void xe_tlb_inval_reset_timeout(struct xe_tlb_inval *tlb_inval)
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  209  {
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13 @210  	lockdep_assert_held(&tlb_inval->pending_lock);
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  211  
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  212  	mod_delayed_work(system_wq, &tlb_inval->fence_tdr,
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  213  			 tlb_inval->ops->timeout_delay(tlb_inval));
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  214  }
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  215  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
