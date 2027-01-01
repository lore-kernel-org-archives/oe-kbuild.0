Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792902;
	b=jdEheW9V/8NqwLGj1sF5br+bZDuHJxlTEaH7Q8ya0FDBHYdXqNjnSvNp0OSyEZXbzY3G
	 3IJVqZdJePSxePAT2LSMgdNHIklGJh9+BWd4vOjzIVVZ3eTQ57vBikDCdQa8vlkK8evSW
	 UMP/hZSIDOOWVKy9P43BueyjhzgYs6oyDE4zqENbmLTRkOnWLKLtIpLi8lM6REf5YQ1zv
	 oaTa1GUCkTveas4xnRHfBRsV6dfE134agRfK9sJRPs6eGO4UnJMlMF792YuhPLjIynep9
	 ULP78LwU7i5X1z9MFqQXp2eM/0+jURQFvAcFMi2zG+LnsJucZSP6FOtbhuNpPR9tdUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792902;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=kyn7HD2WIOjvp5OX/eNtHk2dCsGkludq+zQcwthW1Wo=;
	b=Z1GLSXGLWCPd+JrCr2bj1UfeWd7Go96CMefh5UZF7MHeLQShHN0R0bpwwa8QWVxXhr9d
	 OXks2Rn8xtkgA6B2XukO56B/UlIeFd/8gRpT3z7hGs+xgRinKE5mhBmwSJRtWVX5RCP/w
	 JIqYoUqQFL4HEZ7UQVlSs8k7HXs1a3uGGf5rtcM2nXMzI/CANikpC2YSiDwudtuAc2rf/
	 CY1yWKiikYtLuCAsCGKzFZYHDcCn+xm8rOnQYD007jabCJjL53g/8U687rwSRhRzHTB5Q
	 AMLw1trN0hVRWj3RJVU5GJhGYUb8v/bkJ8NxUiHWK55b1U/3C9au+QLslX6XaftjNhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="mtU1/rgo";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8EA606A684
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 08:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8EA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mtU1/rgo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798792900; x=1830328900;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=kyn7HD2WIOjvp5OX/eNtHk2dCsGkludq+zQcwthW1Wo=;
  b=mtU1/rgoQOdVZRDvKgBClXjRjC7mnPz1JQ4p8e1X426b8l1SgoAggcPS
   y39vzH75IIGYFUpDqYBthrkbVQ37gI7QHvd9MEOGxpQeDX3s2VLEjVxgp
   j391Fk3On8q1KEloxND9AVXTHQrY3XmTD4W2t0XwN4gLYGDYfoAzdpBWH
   NG3C1iYf7adWXid76NhrU2AHT/ds7YlbqnOrVvR3QwgnQwVV/DuC6vgj1
   M4Uxz73or5cRnsnPIGU/GJ8T+XcGqsh6fzGhn1GNF4QXFYLJmfmDerY0e
   +dYlIIZB5O/pINj6KhRcoDdbsIHKMNCfBdnTxsq2JTsi/TKqxi+imIR+S
   w==;
X-CSE-ConnectionGUID: 7yK1qA0eQX6CXaNmB0FzfQ==
X-CSE-MsgGUID: ahwUTj2fTeCrcjGv8iy09g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7693135"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7693135"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 00:41:39 -0800
X-CSE-ConnectionGUID: ytM9Q7C0Qlm3xoo/Q3sHSA==
X-CSE-MsgGUID: dS9q66m8TQ+MLgLUMAMM3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="20892446"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 01 Jan 2027 00:41:38 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjYCd-000000000s3-3EvP;
	Fri, 01 Jan 2027 08:41:35 +0000
Date: Fri, 1 Jan 2027 09:40:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH linux 1/2] sched/cache: Fix CPU epoch drift when changing
 llc_epoch_period
Message-ID: <20270101093227.9HtuEzTT-lkp@intel.com>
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
:::::: branch date: 10 days ago
:::::: commit date: 10 days ago
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101093227.9HtuEzTT-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101093227.9HtuEzTT-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   kernel/sched/fair.c:15881:1-20: __sched_group_set_shares() asserts &cpu_weight_mutex is held but lacks __must_hold(&cpu_weight_mutex) or __must_hold_shared(&cpu_weight_mutex)
   kernel/sched/fair.c:15920:1-20: sched_group_set_shares_locked() asserts &cpu_weight_mutex is held but lacks __must_hold(&cpu_weight_mutex) or __must_hold_shared(&cpu_weight_mutex); check prototype
   kernel/sched/fair.c:15975:1-20: sched_group_set_idle() asserts &cpu_weight_mutex is held but lacks __must_hold(&cpu_weight_mutex) or __must_hold_shared(&cpu_weight_mutex); check prototype
   kernel/sched/fair.c:6955:1-20: __assign_cfs_rq_runtime() asserts &cfs_b->lock is held but lacks __must_hold(&cfs_b->lock) or __must_hold_shared(&cfs_b->lock)
   kernel/sched/fair.c:7879:1-20: start_cfs_bandwidth() asserts &cfs_b->lock is held but lacks __must_hold(&cfs_b->lock) or __must_hold_shared(&cfs_b->lock); check prototype
   kernel/sched/fair.c:10072:1-20: select_task_rq_fair() asserts &p->pi_lock is held but lacks __must_hold(&p->pi_lock) or __must_hold_shared(&p->pi_lock)
>> kernel/sched/fair.c:1804:1-20: advance_cpu_epoch() asserts &rq->cpu_epoch_lock is held but lacks __must_hold(&rq->cpu_epoch_lock) or __must_hold_shared(&rq->cpu_epoch_lock)

vim +1804 kernel/sched/fair.c

df0d98475954d65 Peter Zijlstra (Intel  2026-04-01  1797) 
e59e2e2c15d0c0c Luo Gengkun            2026-12-22  1798  static inline void advance_cpu_epoch(struct rq *rq, unsigned long now,
e59e2e2c15d0c0c Luo Gengkun            2026-12-22  1799  				     unsigned int period)
df0d98475954d65 Peter Zijlstra (Intel  2026-04-01  1800) {
e59e2e2c15d0c0c Luo Gengkun            2026-12-22  1801  	long delta = now - rq->cpu_epoch_next;
e59e2e2c15d0c0c Luo Gengkun            2026-12-22  1802  	unsigned long n;
e59e2e2c15d0c0c Luo Gengkun            2026-12-22  1803  
df0d98475954d65 Peter Zijlstra (Intel  2026-04-01 @1804) 	lockdep_assert_held(&rq->cpu_epoch_lock);
df0d98475954d65 Peter Zijlstra (Intel  2026-04-01  1805) 
e59e2e2c15d0c0c Luo Gengkun            2026-12-22  1806  	if (delta <= 0 || unlikely(rq->cpu_epoch_frozen))
e59e2e2c15d0c0c Luo Gengkun            2026-12-22  1807  		return;
df0d98475954d65 Peter Zijlstra (Intel  2026-04-01  1808) 
c1e7fe5e75ed11f Chen Yu                2026-05-13  1809  	n = (delta + period - 1) / period;
df0d98475954d65 Peter Zijlstra (Intel  2026-04-01  1810) 	rq->cpu_epoch += n;
c1e7fe5e75ed11f Chen Yu                2026-05-13  1811  	rq->cpu_epoch_next += n * period;
df0d98475954d65 Peter Zijlstra (Intel  2026-04-01  1812) 	__shr_u64(&rq->cpu_runtime, n);
df0d98475954d65 Peter Zijlstra (Intel  2026-04-01  1813) }
df0d98475954d65 Peter Zijlstra (Intel  2026-04-01  1814) 

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
