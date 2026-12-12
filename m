Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098635;
	b=lVYpDcpmiTAc4llikPxxYQoEyB9NZgtK/ySCZoFH9GJoIsSCq8IXUKv5ObWBuW2Ut7hm
	 HMeq9LRSnesZ7r3m6cQH09wupZtt5RdBTZs36sd074kYMGnE+2GHscwRhEBhTRY1ckHQI
	 SBsGwBMKeQPa0SvRnjr2xF0n70Py+EK2qTLP1MsA8YZZ+w0p8DpVKvim+MZTGRkcezuxK
	 MCpypYKhzvAhpg4UNUcqSn4ZGxt93YBy4hSZ+uyt93ranDxt2wfs+f/Q1ZlF8Kr8N4cQM
	 pbqSN/rghzcYGBNDIuQ3Saw0CUcjWd8eXEnaVd8yeNPo2ZWa0PZSM4L6ls36RYbtwYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098635;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BTkkl3NtpgVy2f5DXfHW4etIcr3t7l/2fdQeOIfDQ48=;
	b=wRsTLhDjZ0pTIpUJP0zUi83sUWDcTa7AcHY7WJYRGIcuwjHSXEnPXi92O358JZWkeLh1
	 Tk41K1VHPKtvNERtQ5F6QbYspXmSr9Yj1qzpXs97oyObcz3En4WJX3oifYyiuUuZlOkF+
	 gspLHUk9IXtn0plBubqy7aJkzd4UnL6BKH76tcXw+6lLDt34iqpxBNtdL/QvA6C6U5L/d
	 MnT3Pr5/gXczMweJti72qNF7me6pMCwp1W4/NSeoM5lggSDKx8BWYzbB8VjMgrRUEFBMf
	 ZCBdR5+ox4LvhQ1wLd0U2CcI8WwrfmzMRUFhGPMPXMS10a7FRSdbog3+PCXfXCzdyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=afgqKceO;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29240606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 18:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29240606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=afgqKceO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797098634; x=1828634634;
  h=date:from:to:cc:subject:message-id;
  bh=BTkkl3NtpgVy2f5DXfHW4etIcr3t7l/2fdQeOIfDQ48=;
  b=afgqKceOhilcSk+fclH43QzcwzvOVgrer2MKC2tN9kXrqRSUHRrxZDhI
   Om2X5FKBSZ2tUs8PgKLsA97jjDwchJuPhOa+LcWQQVu2JAmDhpld0PUy9
   adp0j/jnYKRkmJCGQuXm05d4Tz6msxBHQ8qNbdCV7gXo4m96Tt994NTmW
   Qaftn84iN650SwdrSca5+licKQ5C1mWHzLSdfKe8NvXvtla4sF7jjdRWM
   Ig9f1gml9OV4t/VXbF+NHNbWwg+58gyKeR0Uakswkbh1BdeuCB7FJzlQJ
   o5W7FXOvwjD5V3hPHJyTxcIMMzGFMmvoZ54XEBINz9QI9Kpmzj+kbu1qE
   g==;
X-CSE-ConnectionGUID: gab+iM8VSpSYyqlM8+n6TQ==
X-CSE-MsgGUID: 7phEhzmYSKewQxBzNnKkaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6060529"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6060529"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:03:53 -0800
X-CSE-ConnectionGUID: KkgTE4E4TyelbzwCzTkY2A==
X-CSE-MsgGUID: Za1BSkMVTCSXErDEmAnrFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16176219"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 12 Dec 2026 10:03:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcRRm-000000002D5-1JNN;
	Sat, 12 Dec 2026 18:03:50 +0000
Date: Sat, 12 Dec 2026 19:03:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: kernel/sched/ext/ext.c:2762:21: sparse: sparse: dereference
 of noderef expression
Message-ID: <20261212185243.A6h6iVZh-lkp@intel.com>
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
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Tejun Heo <tj@kernel.org>
CC: Andrea Righi <arighi@nvidia.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   368c8aaaef5e76664339c54d364cd65e0a1970b0
commit: bba2c3615bd6cfee7456d1130f2e6b01b3f4e9ba sched_ext: Move sources under kernel/sched/ext/
date:   6 months ago
:::::: branch date: 59 minutes ago
:::::: commit date: 6 months ago
config: arm-randconfig-r2300-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212185243.A6h6iVZh-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212185243.A6h6iVZh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: bba2c3615bd6 ("sched_ext: Move sources under kernel/sched/ext/")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212185243.A6h6iVZh-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/syscalls.c:1418:22: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/syscalls.c:1418:22: sparse:     expected struct task_struct *curr
   kernel/sched/syscalls.c:1418:22: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/rt.c:1313:23: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/rt.c:1313:23: sparse:    struct task_struct *
   kernel/sched/rt.c:1313:23: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:2451:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct *
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/rt.c:1578:15: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:2451:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2462:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2462:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2462:26: sparse:    struct task_struct *
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/rt.c:1978:13: sparse: sparse: dereference of noderef expression
   kernel/sched/rt.c:1999:23: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:2899:35: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/sched.h:2899:35: sparse:     expected struct task_struct *p
   kernel/sched/sched.h:2899:35: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/rt.c:2336:45: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:2899:35: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/sched.h:2899:35: sparse:     expected struct task_struct *p
   kernel/sched/sched.h:2899:35: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/rt.c:2379:32: sparse: sparse: dereference of noderef expression
   kernel/sched/rt.c:2380:32: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:2451:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2462:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2462:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2462:26: sparse:    struct task_struct *
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/pelt.c:480:50: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/deadline.c:1159:19: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:1423:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:1423:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:1423:25: sparse:    struct task_struct *
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/deadline.c:2339:15: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/deadline.c:2339:15: sparse:    struct task_struct *
   kernel/sched/deadline.c:2339:15: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/deadline.c:1807:11: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:2451:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct *
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/deadline.c:2583:11: sparse: sparse: dereference of noderef expression
   kernel/sched/deadline.c:2692:15: sparse: sparse: dereference of noderef expression
   kernel/sched/deadline.c:2753:34: sparse: sparse: dereference of noderef expression
   kernel/sched/deadline.c:2791:15: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:2451:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct *
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/deadline.c:3152:54: sparse: sparse: dereference of noderef expression
   kernel/sched/deadline.c:3152:54: sparse: sparse: dereference of noderef expression
   kernel/sched/deadline.c:3153:15: sparse: sparse: dereference of noderef expression
   kernel/sched/deadline.c:3275:50: sparse: sparse: dereference of noderef expression
   kernel/sched/deadline.c:3275:50: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:2899:35: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/sched.h:2899:35: sparse:     expected struct task_struct *p
   kernel/sched/sched.h:2899:35: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/deadline.c:3315:16: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:2462:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2462:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2462:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2462:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2462:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2462:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2451:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2451:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2451:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2451:25: sparse:    struct task_struct *
   kernel/sched/build_policy.c: note: in included file:
>> kernel/sched/ext/ext.c:2762:21: sparse: sparse: dereference of noderef expression
   kernel/sched/ext/ext.c:6563:19: sparse: sparse: dereference of noderef expression
   kernel/sched/ext/ext.c:6583:37: sparse: sparse: dereference of noderef expression
   kernel/sched/ext/ext.c:6584:21: sparse: sparse: dereference of noderef expression
   kernel/sched/ext/ext.c:6625:15: sparse: sparse: dereference of noderef expression
   kernel/sched/ext/ext.c:7098:15: sparse: sparse: dereference of noderef expression
   kernel/sched/ext/ext.c:8391:23: sparse: sparse: dereference of noderef expression
   kernel/sched/ext/ext.c:8403:35: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/sched.h:1423:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:1423:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:1423:25: sparse:    struct task_struct *
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/syscalls.c:1343:11: sparse: sparse: dereference of noderef expression
   kernel/sched/build_policy.c: note: in included file:
   kernel/sched/rt.c:1676:15: sparse: sparse: dereference of noderef expression

vim +2762 kernel/sched/ext/ext.c

b7b3b2dbae73b4 kernel/sched/ext.c Tejun Heo    2024-09-26  2676  
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2677  /**
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2678   * dispatch_to_local_dsq - Dispatch a task to a local dsq
a8433f7a267f9f kernel/sched/ext.c Tejun Heo    2025-05-14  2679   * @sch: scx_sched being operated on
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2680   * @rq: current rq which is locked
e683949a4b8c95 kernel/sched/ext.c Tejun Heo    2024-09-09  2681   * @dst_dsq: destination DSQ
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2682   * @p: task to dispatch
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2683   * @enq_flags: %SCX_ENQ_*
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2684   *
e683949a4b8c95 kernel/sched/ext.c Tejun Heo    2024-09-09  2685   * We're holding @rq lock and want to dispatch @p to @dst_dsq which is a local
e683949a4b8c95 kernel/sched/ext.c Tejun Heo    2024-09-09  2686   * DSQ. This function performs all the synchronization dancing needed because
e683949a4b8c95 kernel/sched/ext.c Tejun Heo    2024-09-09  2687   * local DSQs are protected with rq locks.
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2688   *
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2689   * The caller must have exclusive ownership of @p (e.g. through
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2690   * %SCX_OPSS_DISPATCHING).
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2691   */
a8433f7a267f9f kernel/sched/ext.c Tejun Heo    2025-05-14  2692  static void dispatch_to_local_dsq(struct scx_sched *sch, struct rq *rq,
a8433f7a267f9f kernel/sched/ext.c Tejun Heo    2025-05-14  2693  				  struct scx_dispatch_q *dst_dsq,
e683949a4b8c95 kernel/sched/ext.c Tejun Heo    2024-09-09  2694  				  struct task_struct *p, u64 enq_flags)
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2695  {
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2696  	struct rq *src_rq = task_rq(p);
e683949a4b8c95 kernel/sched/ext.c Tejun Heo    2024-09-09  2697  	struct rq *dst_rq = container_of(dst_dsq, struct rq, scx.local_dsq);
1626e5ef0b0038 kernel/sched/ext.c Andrea Righi 2025-01-27  2698  	struct rq *locked_rq = rq;
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2699  
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2700  	/*
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2701  	 * We're synchronized against dequeue through DISPATCHING. As @p can't
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2702  	 * be dequeued, its task_rq and cpus_allowed are stable too.
e683949a4b8c95 kernel/sched/ext.c Tejun Heo    2024-09-09  2703  	 *
e683949a4b8c95 kernel/sched/ext.c Tejun Heo    2024-09-09  2704  	 * If dispatching to @rq that @p is already on, no lock dancing needed.
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2705  	 */
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2706  	if (rq == src_rq && rq == dst_rq) {
482bb06f83ab26 kernel/sched/ext.c Andrea Righi 2026-02-18  2707  		dispatch_enqueue(sch, rq, dst_dsq, p,
a8433f7a267f9f kernel/sched/ext.c Tejun Heo    2025-05-14  2708  				 enq_flags | SCX_ENQ_CLEAR_OPSS);
0aab26309ee9ce kernel/sched/ext.c Tejun Heo    2024-09-09  2709  		return;
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2710  	}
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2711  
32966821574cd2 kernel/sched/ext.c Tejun Heo    2025-02-07  2712  	if (src_rq != dst_rq &&
a8433f7a267f9f kernel/sched/ext.c Tejun Heo    2025-05-14  2713  	    unlikely(!task_can_run_on_remote_rq(sch, p, dst_rq, true))) {
053d27fba582b6 kernel/sched/ext.c Tejun Heo    2026-03-07  2714  		dispatch_enqueue(sch, rq, find_global_dsq(sch, task_cpu(p)), p,
98d709cba3193f kernel/sched/ext.c Tejun Heo    2026-03-13  2715  				 enq_flags | SCX_ENQ_CLEAR_OPSS | SCX_ENQ_GDSQ_FALLBACK);
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2716  		return;
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2717  	}
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2718  
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2719  	/*
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2720  	 * @p is on a possibly remote @src_rq which we need to lock to move the
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2721  	 * task. If dequeue is in progress, it'd be locking @src_rq and waiting
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2722  	 * on DISPATCHING, so we can't grab @src_rq lock while holding
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2723  	 * DISPATCHING.
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2724  	 *
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2725  	 * As DISPATCHING guarantees that @p is wholly ours, we can pretend that
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2726  	 * we're moving from a DSQ and use the same mechanism - mark the task
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2727  	 * under transfer with holding_cpu, release DISPATCHING and then follow
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2728  	 * the same protocol. See unlink_dsq_and_lock_src_rq().
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2729  	 */
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2730  	p->scx.holding_cpu = raw_smp_processor_id();
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2731  
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2732  	/* store_release ensures that dequeue sees the above */
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2733  	atomic_long_set_release(&p->scx.ops_state, SCX_OPSS_NONE);
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2734  
89909296a51e79 kernel/sched/ext.c Tejun Heo    2024-08-07  2735  	/* switch to @src_rq lock */
1626e5ef0b0038 kernel/sched/ext.c Andrea Righi 2025-01-27  2736  	if (locked_rq != src_rq) {
1626e5ef0b0038 kernel/sched/ext.c Andrea Righi 2025-01-27  2737  		raw_spin_rq_unlock(locked_rq);
1626e5ef0b0038 kernel/sched/ext.c Andrea Righi 2025-01-27  2738  		locked_rq = src_rq;
89909296a51e79 kernel/sched/ext.c Tejun Heo    2024-08-07  2739  		raw_spin_rq_lock(src_rq);
89909296a51e79 kernel/sched/ext.c Tejun Heo    2024-08-07  2740  	}
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2741  
4d3ca89bdd3193 kernel/sched/ext.c Tejun Heo    2024-09-09  2742  	/* task_rq couldn't have changed if we're still the holding cpu */
0aab26309ee9ce kernel/sched/ext.c Tejun Heo    2024-09-09  2743  	if (likely(p->scx.holding_cpu == raw_smp_processor_id()) &&
0aab26309ee9ce kernel/sched/ext.c Tejun Heo    2024-09-09  2744  	    !WARN_ON_ONCE(src_rq != task_rq(p))) {
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2745  		/*
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2746  		 * If @p is staying on the same rq, there's no need to go
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09  2747  		 * through the full deactivate/activate cycle. Optimize by
cf3e94430dd994 kernel/sched/ext.c Tejun Heo    2024-09-09  2748  		 * abbreviating move_remote_task_to_local_dsq().
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2749  		 */
4d3ca89bdd3193 kernel/sched/ext.c Tejun Heo    2024-09-09  2750  		if (src_rq == dst_rq) {
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2751  			p->scx.holding_cpu = -1;
482bb06f83ab26 kernel/sched/ext.c Andrea Righi 2026-02-18  2752  			dispatch_enqueue(sch, dst_rq, &dst_rq->scx.local_dsq, p,
a8433f7a267f9f kernel/sched/ext.c Tejun Heo    2025-05-14  2753  					 enq_flags);
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2754  		} else {
cf3e94430dd994 kernel/sched/ext.c Tejun Heo    2024-09-09  2755  			move_remote_task_to_local_dsq(p, enq_flags,
cf3e94430dd994 kernel/sched/ext.c Tejun Heo    2024-09-09  2756  						      src_rq, dst_rq);
1626e5ef0b0038 kernel/sched/ext.c Andrea Righi 2025-01-27  2757  			/* task has been moved to dst_rq, which is now locked */
1626e5ef0b0038 kernel/sched/ext.c Andrea Righi 2025-01-27  2758  			locked_rq = dst_rq;
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2759  		}
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2760  
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2761  		/* if the destination CPU is idle, wake it up */
18f856991d0596 kernel/sched/ext.c Tejun Heo    2024-09-09 @2762  		if (sched_class_above(p->sched_class, dst_rq->curr->sched_class))
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2763  			resched_curr(dst_rq);
4d3ca89bdd3193 kernel/sched/ext.c Tejun Heo    2024-09-09  2764  	}
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2765  
89909296a51e79 kernel/sched/ext.c Tejun Heo    2024-08-07  2766  	/* switch back to @rq lock */
1626e5ef0b0038 kernel/sched/ext.c Andrea Righi 2025-01-27  2767  	if (locked_rq != rq) {
1626e5ef0b0038 kernel/sched/ext.c Andrea Righi 2025-01-27  2768  		raw_spin_rq_unlock(locked_rq);
89909296a51e79 kernel/sched/ext.c Tejun Heo    2024-08-07  2769  		raw_spin_rq_lock(rq);
89909296a51e79 kernel/sched/ext.c Tejun Heo    2024-08-07  2770  	}
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2771  }
f0e1a0643a59bf kernel/sched/ext.c Tejun Heo    2024-06-18  2772  

:::::: The code at line 2762 was first introduced by commit
:::::: 18f856991d0596aa125cf63893ca08d7c74b85a2 sched_ext: Restructure dispatch_to_local_dsq()

:::::: TO: Tejun Heo <tj@kernel.org>
:::::: CC: Tejun Heo <tj@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
