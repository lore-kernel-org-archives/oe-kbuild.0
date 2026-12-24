Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105261;
	b=Sp80r8NRN5li3PNQOZfAkbDaGzSWiwpqE53e6qFhWQg9yDSNi4Xk5L/cn1AojwwTa207
	 +mbOrfnt8ttk1ay9FHSE9F99Dfs4cI6aBWJhf1UJyC3+5SvHD+2vpZKmkV6TA0u+OnR0v
	 2ECHYpZAPl+Q2Z4ZbNasRxS/Wz3NnR8oTaAz0IyKyjUJVFp8Q0cTM+DeEcyWx+/m+zdKe
	 t9/ouA/kdX+sH8nmncRtmmA9nsg73uGUzxlgUJ21gQhzBuiyzDo2UKjBygNY5WbOFcmd9
	 zCGN7v9N8+IFyNuXXy2iLkUH4o4dNvoF9GvApAeQQg6/+4Ea6YVF+PteueXLjXxdMog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=O148kazXC1iSdHreR1jtuYol6wJ64EjYohbPf74haXQ=;
	b=DO0fxH6Yhb4Bktakz44D6cjEcugO6/ZS+TgPtlzOXWgLkVbiCyIlV2RHoq57f+sFxJJz
	 oMp8PCAI5RVJh6aPwrNjSJQRZo6OdoyQKhLW8BqmA59Qt9lMbymKhijWnOXrYU4Hlg3SH
	 VucWthg3IGeHZfFi/0ANa97i3biEirXi2ShdfODE4MY8lO3RZlZ8AjUyR+mrpBrAx5wg1
	 2/7IX+eOnCxOSAdKWx2GzAuNG1Ewam6aTfEPhRP9Q9T5iMkhAYuUS0Ew3C133uvgd15qB
	 TC5nmeI4LQBuQTPc35XObAi9f7haG4EKt7lNrytnKIt6CiQhvZB9NFVhOtDsRwKZ7vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oHJweZH2;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290DD606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 09:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oHJweZH2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798105260; x=1829641260;
  h=date:from:to:cc:subject:message-id;
  bh=O148kazXC1iSdHreR1jtuYol6wJ64EjYohbPf74haXQ=;
  b=oHJweZH218QyxjC8Xfx9tQtiYxOuvXIU6dMuOh/0saW05g0/k7qVxbyH
   0nt4KOHp6gORiWyM32yeLn3jt0V/8oA2qI8vgVUqgPcpAYZcADvdWDO/O
   OmE+7j7xfVZbP95BqicmqhsuEAYb08vJMnwUnumRCADx27fjW51Zs2j6R
   /Rgu8FCxrhNWvJ5itjAQIuiuz5aaDl9gTn6SvzelHgvaKkPN2+aFKLVUH
   sI8lqL7up63GEXkSk3CgQ10RhNoCDVHKn8POVMkT+QarMBAG+AFebYV2Y
   sD9GzIGG3gGPzktJoIwQDBHjCVyILTaVgWKE/xmnTUHcXn8ja1no3ocJN
   A==;
X-CSE-ConnectionGUID: aOKXR1Q3TaKawz4k/Hpscw==
X-CSE-MsgGUID: wiHkdrrbTVutKrnf06yESg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7215394"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7215394"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 01:41:00 -0800
X-CSE-ConnectionGUID: YNTvQaaLSimeMwwhfjfAvA==
X-CSE-MsgGUID: kj2VqnUpRWepsdVWDXqLHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19210486"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 24 Dec 2026 01:40:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgfJf-000000001mN-3u4x;
	Thu, 24 Dec 2026 09:40:55 +0000
Date: Thu, 24 Dec 2026 10:40:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/crypto/dwc-spacc/spacc_manager.c:257:4-10: preceding
 lock on line 302
Message-ID: <20261224103817.XyWs7PT7-lkp@intel.com>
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
TO: Pavitrakumar Managutte <pavitrakumarm@vayavyalabs.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>

Hi Pavitrakumar,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19ccdec18fd37b0d8444f1eccf231f2e344450a2
commit: d8ec34c9e3f3e0b711f8f91e7f21865395835690 crypto: spacc - Add SPAcc Kconfig and Makefile
date:   3 weeks ago
:::::: branch date: 6 hours ago
:::::: commit date: 3 weeks ago
config: um-randconfig-r2103-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224103817.XyWs7PT7-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d8ec34c9e3f3 ("crypto: spacc - Add SPAcc Kconfig and Makefile")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261224103817.XyWs7PT7-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/crypto/dwc-spacc/spacc_manager.c:257:4-10: preceding lock on line 302

vim +257 drivers/crypto/dwc-spacc/spacc_manager.c

cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  232  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  233  int spacc_process_jb(struct spacc_device *spacc, unsigned long *lock_flag)
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  234  {
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  235  	int tail;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  236  	int ret = 0;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  237  	struct spacc_job *job;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  238  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  239  	/* checks for jobs in the buffer */
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  240  	while (spacc->jb_head != spacc->jb_tail) {
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  241  		tail = spacc->jb_tail;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  242  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  243  		if (spacc->job_buffer[tail].active) {
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  244  			ret = spacc_packet_enqueue_ddt_ex
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  245  			      (spacc, 0, spacc->job_buffer[tail].job_idx,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  246  			       spacc->job_buffer[tail].src,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  247  			       spacc->job_buffer[tail].dst,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  248  			       spacc->job_buffer[tail].proc_sz,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  249  			       spacc->job_buffer[tail].aad_offset,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  250  			       spacc->job_buffer[tail].pre_aad_sz,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  251  			       spacc->job_buffer[tail].post_aad_sz,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  252  			       spacc->job_buffer[tail].iv_offset,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  253  			       spacc->job_buffer[tail].prio,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  254  			       spacc->job_buffer[tail].aad_copy, lock_flag);
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  255  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  256  			if (ret == -EBUSY)
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20 @257  				return -EBUSY;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  258  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  259  			spacc->job_buffer[tail].active = 0;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  260  			job = (ret != 0)
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  261  			      ? &spacc->job[spacc->job_buffer[tail].job_idx]
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  262  			      : NULL;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  263  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  264  			/*
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  265  			 * Consume this slot and advance jb_tail before
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  266  			 * dropping the lock for the callback, so the ring is
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  267  			 * left consistent. A concurrent spacc_process_jb()
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  268  			 * entering during job->cb() then sees this slot
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  269  			 * already claimed and starts from the next one.
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  270  			 * Advancing after re-acquiring the lock would skip
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  271  			 * past whatever the other caller processed meanwhile,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  272  			 * stranding a live job.
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  273  			 */
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  274  			tail++;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  275  			if (tail == SPACC_MAX_JOB_BUFFERS)
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  276  				tail = 0;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  277  			spacc->jb_tail = tail;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  278  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  279  			if (job) {
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  280  				job->job_err = ret;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  281  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  282  				if (spacc->autodetect) {
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  283  					/*
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  284  					 * pairs with smp_load_acquire() in
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  285  					 * spacc_check_modes().
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  286  					 */
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  287  					smp_store_release(&job->job_done, 1);
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  288  					wake_up(&job->waitq);
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  289  				} else if (job->cb) {
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  290  					spacc_callback cb = job->cb;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  291  					void *cbdata = job->cbdata;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  292  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  293  					/*
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  294  					 * jb_tail was advanced above and the
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  295  					 * lock is about to be dropped, so this
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  296  					 * job slot may be recycled while the
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  297  					 * callback runs.
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  298  					 */
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  299  					spin_unlock_irqrestore(&spacc->lock,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  300  							       *lock_flag);
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  301  					cb(spacc, cbdata);
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20 @302  					spin_lock_irqsave(&spacc->lock,
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  303  							  *lock_flag);
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  304  				} else {
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  305  					/*
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  306  					 * pairs with smp_load_acquire() in
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  307  					 * the waiters that open
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  308  					 * a job without a callback.
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  309  					 */
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  310  					smp_store_release(&job->job_done, 1);
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  311  					wake_up(&job->waitq);
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  312  				}
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  313  			}
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  314  			continue;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  315  		}
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  316  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  317  		/* inactive slot: just step over it */
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  318  		tail++;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  319  		if (tail == SPACC_MAX_JOB_BUFFERS)
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  320  			tail = 0;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  321  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  322  		spacc->jb_tail = tail;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  323  	}
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  324  
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  325  	return 0;
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  326  }
cdf4b51dd892a6c Pavitrakumar Managutte 2026-11-20  327  

:::::: The code at line 257 was first introduced by commit
:::::: cdf4b51dd892a6cf98b64a0f00266a65d481a96f crypto: spacc - Add SPAcc ahash support

:::::: TO: Pavitrakumar Managutte <pavitrakumarm@vayavyalabs.com>
:::::: CC: Herbert Xu <herbert@gondor.apana.org.au>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
