Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798861444;
	b=utav8xLvgDOCUwvxfWPWh7ZNK+XUDqPNLf9O/kyZhUekifVNkfFXs9RlVwk4G8gapSCL
	 s6QpzMjVi9SKvkn8R7rzqrgCg87RsBVIUerszqEJJ4z6+QrXhrsA9h6rqwNOizSSIytds
	 IF+MgnVkQY4eyV73grw+pCvm9sRU/fYtr5Jjg0QuQ41Va7ba3aYs3d1/lauqecxdyq0VH
	 FNwuPykILewKYAcqJRHNbisT4xWvEBS3NEV8FJ4tnwEICZmCrTZ/2CGoD0yH4530HwCbV
	 g3u4EXC9F/P4Mb8FYgjkiGYLhxJLu7y3khS7Gty1NqWlt4zNhKZDg0roa9Tjcqzn0zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861444;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=n4XIXvwcprA/hShvSadUKhsPTaoOuGuTQFnSKNjG0Ck=;
	b=wD+pMZGZkF6CFPpYCCkUpR6CC+XCTfcM3leOVha644GFmWfcy/eeOE3L5/u68CEqhzP3
	 qXmANpu+H7l5vLHBB883WuuHxOL0/Fq1Fd1KT/7KXZMaUE4MopJHcTy8ExN/Tg00q4Hny
	 8vx1JY2nxyv6PwhEGyH+LsY+Ufm6GutCxd3INc77aNDPAY7q9H6RpkAkmjcWihq48mz7E
	 c+yX633g1qPo3d71yq0SZT2aGPGk/dLsOdj1dX65iOld3v3BEtO+hGyPTF339iT2mC4QV
	 +Ag0/35JefGe1HRd6cWkjlD1JKwbCBPLgLXN6OQnPQt2669uN+grLf2eBjJRLBF3lhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tl5rte87;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C948C606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 03:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C948C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tl5rte87
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798861444; x=1830397444;
  h=date:from:to:cc:subject:message-id;
  bh=n4XIXvwcprA/hShvSadUKhsPTaoOuGuTQFnSKNjG0Ck=;
  b=Tl5rte873oH+1oAvIP89lNOpP5K4ZBCqERMzIR5HXVFTI9ThulOhn8W+
   UFP0z+YjJ1FrY1h/NjdgCcMlotPA1hyy7QnSPkiKzUCGarEHX7f3d/xHf
   /2sUZM24Cmcj8pO2f8deROu8P+EfZkbkPamOrm/lzQkGJlcHCdgbHflDX
   hSHS3CNXC1t42eo5PPsbyaJ8ykhmesJ26fhEK1mJvE5u4dr+GCz8HPXVd
   hKSu9Hdyrf3g0DrN2U9jnDIZcTtzh+7hzJl+b+e0SroleWuNnqj50/OE+
   84Z0wa6YkY3VugsOZTr+NvyKG+Iu5Pj0R7+jpG13E1XWlV6kTuSF5TOE9
   w==;
X-CSE-ConnectionGUID: HgfZJgY6TnGzboIjNe9vVA==
X-CSE-MsgGUID: unHdSBFTRkapzk12OcpqQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7689152"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7689152"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 19:44:03 -0800
X-CSE-ConnectionGUID: ew+PCJwUS7q8aiNt0YJ2qg==
X-CSE-MsgGUID: KD9FybIpRqG76M8MjMZVUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="12716579"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Jan 2027 19:44:02 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjq2B-0000000018F-2uMn;
	Sat, 02 Jan 2027 03:43:59 +0000
Date: Sat, 02 Jan 2027 04:43:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: io_uring/loop.c:50:3-9: preceding lock on line 67
Message-ID: <20270102043850.eWKxNjS1-lkp@intel.com>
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
TO: Pavel Begunkov <asml.silence@gmail.com>
CC: Jens Axboe <axboe@kernel.dk>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 033af2b3eb19c5ed96825572105bca3611635ada io_uring: introduce callback driven main loop
date:   10 months ago
:::::: branch date: 28 hours ago
:::::: commit date: 10 months ago
config: arm64-randconfig-r2105-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102043850.eWKxNjS1-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 033af2b3eb19 ("io_uring: introduce callback driven main loop")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102043850.eWKxNjS1-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> io_uring/loop.c:50:3-9: preceding lock on line 67
>> io_uring/loop.c:56:3-9: preceding lock on line 67
>> io_uring/loop.c:70:3-9: preceding lock on line 67

vim +50 io_uring/loop.c

033af2b3eb19c5 Pavel Begunkov 2026-02-26  41  
033af2b3eb19c5 Pavel Begunkov 2026-02-26  42  static int __io_run_loop(struct io_ring_ctx *ctx)
033af2b3eb19c5 Pavel Begunkov 2026-02-26  43  {
033af2b3eb19c5 Pavel Begunkov 2026-02-26  44  	struct iou_loop_params lp = {};
033af2b3eb19c5 Pavel Begunkov 2026-02-26  45  
033af2b3eb19c5 Pavel Begunkov 2026-02-26  46  	while (true) {
033af2b3eb19c5 Pavel Begunkov 2026-02-26  47  		int nr_wait, step_res;
033af2b3eb19c5 Pavel Begunkov 2026-02-26  48  
033af2b3eb19c5 Pavel Begunkov 2026-02-26  49  		if (unlikely(!ctx->loop_step))
033af2b3eb19c5 Pavel Begunkov 2026-02-26 @50  			return -EFAULT;
033af2b3eb19c5 Pavel Begunkov 2026-02-26  51  
033af2b3eb19c5 Pavel Begunkov 2026-02-26  52  		step_res = ctx->loop_step(ctx, &lp);
033af2b3eb19c5 Pavel Begunkov 2026-02-26  53  		if (step_res == IOU_LOOP_STOP)
033af2b3eb19c5 Pavel Begunkov 2026-02-26  54  			break;
033af2b3eb19c5 Pavel Begunkov 2026-02-26  55  		if (step_res != IOU_LOOP_CONTINUE)
033af2b3eb19c5 Pavel Begunkov 2026-02-26  56  			return -EINVAL;
033af2b3eb19c5 Pavel Begunkov 2026-02-26  57  
033af2b3eb19c5 Pavel Begunkov 2026-02-26  58  		nr_wait = io_loop_nr_cqes(ctx, &lp);
033af2b3eb19c5 Pavel Begunkov 2026-02-26  59  		if (nr_wait > 0)
033af2b3eb19c5 Pavel Begunkov 2026-02-26  60  			io_loop_wait(ctx, &lp, nr_wait);
033af2b3eb19c5 Pavel Begunkov 2026-02-26  61  		else
033af2b3eb19c5 Pavel Begunkov 2026-02-26  62  			nr_wait = 0;
033af2b3eb19c5 Pavel Begunkov 2026-02-26  63  
033af2b3eb19c5 Pavel Begunkov 2026-02-26  64  		if (task_work_pending(current)) {
033af2b3eb19c5 Pavel Begunkov 2026-02-26  65  			mutex_unlock(&ctx->uring_lock);
033af2b3eb19c5 Pavel Begunkov 2026-02-26  66  			io_run_task_work();
033af2b3eb19c5 Pavel Begunkov 2026-02-26 @67  			mutex_lock(&ctx->uring_lock);
033af2b3eb19c5 Pavel Begunkov 2026-02-26  68  		}
033af2b3eb19c5 Pavel Begunkov 2026-02-26  69  		if (unlikely(task_sigpending(current)))
033af2b3eb19c5 Pavel Begunkov 2026-02-26  70  			return -EINTR;
033af2b3eb19c5 Pavel Begunkov 2026-02-26  71  		io_run_local_work_locked(ctx, nr_wait);
033af2b3eb19c5 Pavel Begunkov 2026-02-26  72  
033af2b3eb19c5 Pavel Begunkov 2026-02-26  73  		if (READ_ONCE(ctx->check_cq) & BIT(IO_CHECK_CQ_OVERFLOW_BIT))
033af2b3eb19c5 Pavel Begunkov 2026-02-26  74  			io_cqring_overflow_flush_locked(ctx);
033af2b3eb19c5 Pavel Begunkov 2026-02-26  75  	}
033af2b3eb19c5 Pavel Begunkov 2026-02-26  76  
033af2b3eb19c5 Pavel Begunkov 2026-02-26  77  	return 0;
033af2b3eb19c5 Pavel Begunkov 2026-02-26  78  }
033af2b3eb19c5 Pavel Begunkov 2026-02-26  79  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
