Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798859584;
	b=nnz0kq5l1/1gUwbSB4ZeVPykPz+Z/IStMVhF2D6o6wESifEg3ZJhm9zLP6iRz0p8EDTD
	 f7IJ6tKl/UEyI8tYCIITbQvbrXzZ8OLEgUDIgv3ioeWh9exUQ3gxMVHYE1ywF0d4xo5yW
	 CGklkhpw0SVB+030AVdxIjEmA3AefMsLz7LPHipORAQKQYAMJMvD7VsCj1wjWnWcvkpoX
	 8v+YHxWENTz6OXUBEOolNXXI9+7JyuLgn7Xv2qdYIA3AVKIEIcduLRmlN/D6FNnM7aQnX
	 1zzTN/heXkkxHGN0wqMhA8aY8B9tDRZVA2wuSAMO7ZNvjRn23Odu8cKRn7K+RYfOSrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798859584;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=oWykqsm/2N2gd1r4xnsJ1FXS5uV89EITWcbVgRZoCec=;
	b=keN8r4DORHR7HcnRoaW4KrXTQsYHsnF1YVnboFpR5dsPoJSPWasym+NLxokWLFnaZ716
	 POYn9pYyTvczSxFRuf/JWxIJH6UEUPb5gOlYrsadLGWJZPW17Obw3PKqne2SnChTDh/Uq
	 65Jz8yLjCQFqWlp3zkxjghDkiG6igcBjN7Gl5Z33SBSWqkf+muXf5qlyMfwK3PaBAEGCU
	 0FvUqJZw9cNCWqjRPceXifmg5oPUtZZI+8/F2ULJtJnIoNMYIMUcM5b4gzMioLffSKvd/
	 WnKvwtCFwsNa0DCZVZrPJdwUUg7KyRYeqrN8CIeaUmuCN8BmMfo6Eq/yYFimC3pEizQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mHFPx2hE;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB0F606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 03:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mHFPx2hE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798859583; x=1830395583;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=oWykqsm/2N2gd1r4xnsJ1FXS5uV89EITWcbVgRZoCec=;
  b=mHFPx2hE8u9490i37+M17OFlHPHLATI/RhZS6k/WT25jVMi0PC7SQ8Xe
   EMAuc/m43y3yNZvFeIk31QCei4ClLxmyUZa47F0qC3xiL6HH8Td2PZOyH
   e7ct9uKAzNZ+seOIoWTBz4mCLiX+WJBhoTUAxNCBmyDfMqaAygYvoABxR
   Rn1RCbxM+Wm3/MB8GZn1XsPXs6m9ifFhaJaXwmawc/hFmLU0j7DtyACiB
   BcNIoIh5ju6bzurX+PPSxWnoyGu6QMMRHQc0561rBSXS28T2F4CB8tpeX
   RwkgiWAW/l3Fj26/Tm8MdRmcaDknD2n1VGj1kEN5WLLFnvRdfY41yzX9n
   g==;
X-CSE-ConnectionGUID: INV0+Y9mTMiWhyJTnfimfg==
X-CSE-MsgGUID: jNhYDwpdRb+f+we0FmPCCA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7608696"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7608696"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 19:13:02 -0800
X-CSE-ConnectionGUID: 6oA7ef4MQwyp4NpGX4uZzg==
X-CSE-MsgGUID: KMpy2vFTRY6PskSOxq+DmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="19026651"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 01 Jan 2027 19:13:02 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjpYB-0000000017z-1nHI;
	Sat, 02 Jan 2027 03:12:59 +0000
Date: Sat, 2 Jan 2027 04:12:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH linux 1/2] sched/cache: Fix CPU epoch drift when changing
 llc_epoch_period
Message-ID: <20270102040322.nKWSNy1f-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261222033719.3446273-2-luogengkun@huaweicloud.com>
References: <20261222033719.3446273-2-luogengkun@huaweicloud.com>
TO: Luo Gengkun <luogengkun@huaweicloud.com>
TO: Ingo Molnar <mingo@redhat.com>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Chen Yu <yu.c.chen@intel.com>
TO: Tim Chen <tim.c.chen@intel.com>
CC: Juri Lelli <juri.lelli@redhat.com>
CC: Vincent Guittot <vincent.guittot@linaro.org>
CC: Dietmar Eggemann <dietmar.eggemann@arm.com>
CC: Steven Rostedt <rostedt@goodmis.org>
CC: Ben Segall <bsegall@google.com>
CC: Mel Gorman <mgorman@suse.de>
CC: Valentin Schneider <vschneid@redhat.com>
CC: K Prateek Nayak <kprateek.nayak@amd.com>
CC: linux-kernel@vger.kernel.org
CC: Luo Gengkun <luogengkun@huaweicloud.com>

Hi Luo,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linux/master]

url:    https://github.com/intel-lab-lkp/linux/commits/Luo-Gengkun/sched-cache-Fix-CPU-epoch-drift-when-changing-llc_epoch_period/20261222-033718
base:   linux/master
patch link:    https://lore.kernel.org/r/20261222033719.3446273-2-luogengkun%40huaweicloud.com
patch subject: [PATCH linux 1/2] sched/cache: Fix CPU epoch drift when changing llc_epoch_period
:::::: branch date: 11 days ago
:::::: commit date: 11 days ago
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102040322.nKWSNy1f-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102040322.nKWSNy1f-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   kernel/sched/fair.c:15881:1-20: __sched_group_set_shares() asserts &cpu_weight_mutex is held but lacks __must_hold(&cpu_weight_mutex) or __must_hold_shared(&cpu_weight_mutex)
   kernel/sched/fair.c:15920:1-20: sched_group_set_shares_locked() asserts &cpu_weight_mutex is held but lacks __must_hold(&cpu_weight_mutex) or __must_hold_shared(&cpu_weight_mutex); check prototype
   kernel/sched/fair.c:15975:1-20: sched_group_set_idle() asserts &cpu_weight_mutex is held but lacks __must_hold(&cpu_weight_mutex) or __must_hold_shared(&cpu_weight_mutex); check prototype
   kernel/sched/fair.c:6955:1-20: __assign_cfs_rq_runtime() asserts &cfs_b->lock is held but lacks __must_hold(&cfs_b->lock) or __must_hold_shared(&cfs_b->lock)
   kernel/sched/fair.c:7879:1-20: start_cfs_bandwidth() asserts &cfs_b->lock is held but lacks __must_hold(&cfs_b->lock) or __must_hold_shared(&cfs_b->lock); check prototype
   kernel/sched/fair.c:10072:1-20: select_task_rq_fair() asserts &p->pi_lock is held but lacks __must_hold(&p->pi_lock) or __must_hold_shared(&p->pi_lock)
>> kernel/sched/fair.c:1804:1-20: advance_cpu_epoch() asserts &rq->cpu_epoch_lock is held but lacks __must_hold(&rq->cpu_epoch_lock) or __must_hold_shared(&rq->cpu_epoch_lock)

vim +1804 kernel/sched/fair.c

df0d98475954d6 Peter Zijlstra (Intel  2026-04-01  1797) 
e59e2e2c15d0c0 Luo Gengkun            2026-12-22  1798  static inline void advance_cpu_epoch(struct rq *rq, unsigned long now,
e59e2e2c15d0c0 Luo Gengkun            2026-12-22  1799  				     unsigned int period)
df0d98475954d6 Peter Zijlstra (Intel  2026-04-01  1800) {
e59e2e2c15d0c0 Luo Gengkun            2026-12-22  1801  	long delta = now - rq->cpu_epoch_next;
e59e2e2c15d0c0 Luo Gengkun            2026-12-22  1802  	unsigned long n;
e59e2e2c15d0c0 Luo Gengkun            2026-12-22  1803  
df0d98475954d6 Peter Zijlstra (Intel  2026-04-01 @1804) 	lockdep_assert_held(&rq->cpu_epoch_lock);
df0d98475954d6 Peter Zijlstra (Intel  2026-04-01  1805) 
e59e2e2c15d0c0 Luo Gengkun            2026-12-22  1806  	if (delta <= 0 || unlikely(rq->cpu_epoch_frozen))
e59e2e2c15d0c0 Luo Gengkun            2026-12-22  1807  		return;
df0d98475954d6 Peter Zijlstra (Intel  2026-04-01  1808) 
c1e7fe5e75ed11 Chen Yu                2026-05-13  1809  	n = (delta + period - 1) / period;
df0d98475954d6 Peter Zijlstra (Intel  2026-04-01  1810) 	rq->cpu_epoch += n;
c1e7fe5e75ed11 Chen Yu                2026-05-13  1811  	rq->cpu_epoch_next += n * period;
df0d98475954d6 Peter Zijlstra (Intel  2026-04-01  1812) 	__shr_u64(&rq->cpu_runtime, n);
df0d98475954d6 Peter Zijlstra (Intel  2026-04-01  1813) }
df0d98475954d6 Peter Zijlstra (Intel  2026-04-01  1814) 

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
