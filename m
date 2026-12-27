Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335702;
	b=VuKRUKarHl9TYuryUa1fq4O+MFpyLk6rxfL8xjaPMsCVf26YHTmEGn1IWX+oPngh/uOv
	 HfA+vVMFwNYr9geo7KvQKYW2qYCuKL13FjXUE5THjXcObVCAy3zQyL9CjtRxYjquDlgwG
	 nZ9lpK1kXvdPrGA5Vghj12/uygMJXR2AM8jPsvV/TR9Kt49Q8QrDOLL0vdBU6ishk8CSk
	 8TQBLjMp8ZCkTUfNu53U2yD5mWDSgJiEmY3z+F2JQGyTgL5gXmHM5MQiF4WXQtsUi+kNt
	 iWBHemHowaBxowvP3gN1Z9ozL/ajm3IrH+hLA7rRnbB0zwGF+PSTAqKMvV/Ki5u4CWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335702;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=EmLF9Rnp4hWrxjWOiTrIQd6IRmV8S8dFIKRg+nw26a8=;
	b=A/zCb4Vj9+wDycDqxn5rCLuQV4lHZSYn4U+rxOOVvkg+OyN+yF8Iix1IuqFkLrs5ooqM
	 fh0R2c78wcsCgGiaWg8trhY+8qp+l4BIR4p5lbjWpQMAELTzxj3mnp84u2VM0cWqES7E5
	 AgDbIFRecgT3NOtD7s0eBE9k+7hUv622qGkJy7dn/xV5t5ETdGYI2VBcEZAd6xOd5KQCi
	 lOmT/1WFkvrpWRuoiE7mFSUjtu62qexC3ArWSL4v3Q5KbUkdbjfFq5QqSxu6YwBECFTm4
	 vF6dtUp3siQRRU6+hPBOKQ3/Hqc5eRvSknOgcjTUei1XtK81ojdUWIBZJt92ge3FRLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mj4wiRMS;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3780A606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 01:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3780A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mj4wiRMS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798335701; x=1829871701;
  h=date:from:to:cc:subject:message-id;
  bh=EmLF9Rnp4hWrxjWOiTrIQd6IRmV8S8dFIKRg+nw26a8=;
  b=mj4wiRMSO8pEonBi5KbdqG7JBP6zqPg+7o9Z437nH2/LNvi9w28bPTcF
   /UT494ByEb9LJrFl9yt1oZeAd17uUkbmCTAmNfCwgvH/zR7AEJJiIy4yT
   5jv1rkOoV1GIX3gBO1iKbUa59cWbhzdUNNiDPhtfWPeGU6ntwlJqpoBdl
   VQ0Ax5ZEVvlUiE/yw4sFfdgQVQayL7uRW7sAIay4rBbEqyshjY1BSQOiW
   1+B7tErXZMpOVww7qwXRQ7DP88goiAZk7TIY81Wv0CC6Ywhcsj/B7N2ma
   eexFybTZEPnPtWBpbLbTTGf9KN2ADauG55gi2+1sZpb1vHRLoOIIrY+SA
   A==;
X-CSE-ConnectionGUID: 2lvTbHdwSmStghnwQ8/IIg==
X-CSE-MsgGUID: Uc4p3WEpT+2wBnxxdhExrw==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7284819"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7284819"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 17:41:40 -0800
X-CSE-ConnectionGUID: DJ3iJf2pScmQwfYPndR9Hw==
X-CSE-MsgGUID: pW3PfphJRxS3Frmg6pwBqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="19719597"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 26 Dec 2026 17:41:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhdGT-000000003CJ-2l5b;
	Sun, 27 Dec 2026 01:41:37 +0000
Date: Sun, 27 Dec 2026 02:41:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [axboe:block-7.5 6/12] block/bfq-iosched.c:5254:1-20:
 bfq_update_dispatch_stats() asserts &bfqd->lock is held but lacks
 __must_hold(&bfqd->lock) or __must_hold_shared(&bfqd->lock)
Message-ID: <20261227023144.kogv40is-lkp@intel.com>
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
TO: Haoli Zhang <26031212468@stu.xidian.edu.cn>
CC: Jens Axboe <axboe@kernel.dk>
CC: Jinning Zhang <25031212117@stu.xidian.edu.cn>
CC: Bin Yu <byu@xidian.edu.cn>
CC: Bart Van Assche <bvanassche@acm.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git block-7.5
head:   09c6a57ac580dd4af6bcfb46911f120db68167d3
commit: d4f50f42025e42f90c30cae8bbe92d3645335807 [6/12] block, bfq: serialize debug stats with scheduler lock
:::::: branch date: 12 hours ago
:::::: commit date: 4 days ago
config: sparc64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227023144.kogv40is-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227023144.kogv40is-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   block/bfq-iosched.c:469:1-20: bfq_schedule_dispatch() asserts &bfqd->lock is held but lacks __must_hold(&bfqd->lock) or __must_hold_shared(&bfqd->lock); check prototype
>> block/bfq-iosched.c:5254:1-20: bfq_update_dispatch_stats() asserts &bfqd->lock is held but lacks __must_hold(&bfqd->lock) or __must_hold_shared(&bfqd->lock)
>> block/bfq-iosched.c:6188:1-20: bfq_update_insert_stats() asserts &bfqd->lock is held but lacks __must_hold(&bfqd->lock) or __must_hold_shared(&bfqd->lock)

vim +5254 block/bfq-iosched.c

aee69d78dec0ffd Paolo Valente     2017-04-19  5245  
8060c47ba853f14 Christoph Hellwig 2019-06-06  5246  #ifdef CONFIG_BFQ_CGROUP_DEBUG
d4f50f42025e42f Haoli Zhang       2026-12-20  5247  static void bfq_update_dispatch_stats(struct bfq_data *bfqd,
9b25bd0368d562d Paolo Valente     2017-12-04  5248  				      struct request *rq,
9b25bd0368d562d Paolo Valente     2017-12-04  5249  				      struct bfq_queue *in_serv_queue,
9b25bd0368d562d Paolo Valente     2017-12-04  5250  				      bool idle_timer_disabled)
9b25bd0368d562d Paolo Valente     2017-12-04  5251  {
9b25bd0368d562d Paolo Valente     2017-12-04  5252  	struct bfq_queue *bfqq = rq ? RQ_BFQQ(rq) : NULL;
aee69d78dec0ffd Paolo Valente     2017-04-19  5253  
d4f50f42025e42f Haoli Zhang       2026-12-20 @5254  	lockdep_assert_held(&bfqd->lock);
d4f50f42025e42f Haoli Zhang       2026-12-20  5255  
24bfd19bb789025 Paolo Valente     2017-11-13  5256  	if (!idle_timer_disabled && !bfqq)
9b25bd0368d562d Paolo Valente     2017-12-04  5257  		return;
24bfd19bb789025 Paolo Valente     2017-11-13  5258  
d4f50f42025e42f Haoli Zhang       2026-12-20  5259  	/* bfqd->lock protects the group association and timing state used here. */
24bfd19bb789025 Paolo Valente     2017-11-13  5260  	if (idle_timer_disabled)
24bfd19bb789025 Paolo Valente     2017-11-13  5261  		bfqg_stats_update_idle_time(bfqq_group(in_serv_queue));
24bfd19bb789025 Paolo Valente     2017-11-13  5262  	if (bfqq) {
24bfd19bb789025 Paolo Valente     2017-11-13  5263  		struct bfq_group *bfqg = bfqq_group(bfqq);
24bfd19bb789025 Paolo Valente     2017-11-13  5264  
24bfd19bb789025 Paolo Valente     2017-11-13  5265  		bfqg_stats_update_avg_queue_size(bfqg);
24bfd19bb789025 Paolo Valente     2017-11-13  5266  		bfqg_stats_set_start_empty_time(bfqg);
24bfd19bb789025 Paolo Valente     2017-11-13  5267  		bfqg_stats_update_io_remove(bfqg, rq->cmd_flags);
24bfd19bb789025 Paolo Valente     2017-11-13  5268  	}
9b25bd0368d562d Paolo Valente     2017-12-04  5269  }
9b25bd0368d562d Paolo Valente     2017-12-04  5270  #else
d4f50f42025e42f Haoli Zhang       2026-12-20  5271  static inline void bfq_update_dispatch_stats(struct bfq_data *bfqd,
9b25bd0368d562d Paolo Valente     2017-12-04  5272  					     struct request *rq,
9b25bd0368d562d Paolo Valente     2017-12-04  5273  					     struct bfq_queue *in_serv_queue,
9b25bd0368d562d Paolo Valente     2017-12-04  5274  					     bool idle_timer_disabled) {}
8060c47ba853f14 Christoph Hellwig 2019-06-06  5275  #endif /* CONFIG_BFQ_CGROUP_DEBUG */
24bfd19bb789025 Paolo Valente     2017-11-13  5276  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
