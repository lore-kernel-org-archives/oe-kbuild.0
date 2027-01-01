Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762833;
	b=JFGP1YDIE/4gbd0tCLTiiG7hm5Pwp/OGOYxoI7Jv0u45I14Y3iyCqz5cD46HHV6v8vtK
	 HWqkAtipvV0hH9/HbqMnHQlE+9ihriFIfO9D7w+X4YVCEFlQKVnwsz/OyKGaLDtWR5zkV
	 hoc8EOnhf+7wHDOR6wHR7K1l1Ky05k+M8M/pVOuCqP+pP806iR+QMNRAbxA84jX07TwTG
	 eUdTLIWkiAVcEWXuSoDj454Q15p8cUBTx2LskCEjEyVAYlMG7JNNsbPaYyFPgrFNnirF+
	 pWWSMWvnLgiUSCFfAdrse7bvPs47vFsC4eKqTcUTSH7iW4gZ6gAC5Ps/ZLT0vYgK64w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762833;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TNlzzKDvbmCgkt1G/B7cBD0dPh/Ez6N7TsfST2V8CIs=;
	b=vB6hxj2BdwCa1+k25oB3pve9nfRMky5SxkguOC2VfqJJ9F6uoq1v3Nb1K+2f9NtHWd+2
	 tp30EoouEOSjbwuKidnb+1Ys7qMl6VOTiVi82XyYVz7Rh9uZHWIe0mlQKOTHatDBbdImh
	 1NuWWepKKIWMDhCgj+PdCvH7vQQvE0Ptnx8V9f/6t/8oZX48AvQTQs+18+a78coz5DJbf
	 dtNAvB0TzDvgYIXQympAtVfPcGXkF67aSKFpiMFY6H9RMxPGU9Mu7LFo9U/XaPFsfvUeS
	 iTo8MrE7rY2OD07aSh+v0z91VKw24RCsL3Qg0il3U5l6hNOyXf5WClnSzpwgfuQSz3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="iiE1ot/Z";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A12606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 00:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iiE1ot/Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798762832; x=1830298832;
  h=date:from:to:cc:subject:message-id;
  bh=TNlzzKDvbmCgkt1G/B7cBD0dPh/Ez6N7TsfST2V8CIs=;
  b=iiE1ot/Z1DUN3te+CpCq0Jp/XC4WxdDTdGTJtpdu962GLVKk97YspTzD
   FojUsMMFoQoRKlDD6SCKfYpEg1enzenarQsXW+EkES7avUinuWN9JbOZK
   Q3G1hyG6fLQWqiuX8+bPMJB2vrC5BJIW9N9iPcA0ueMDi1zG/K1g72+C5
   THbwL7WzQhy3z0P9jHD2HYuLSnNmPG3hM8ZoIO8BSy/YZxOsqCRjX4qKL
   CmTW6gkel3Ok2bLRHwvBS06LQB0Ee/xGr2S5WbJxXpXiRzeEDVkbHo3ps
   z9UxMBxtAz3D0mupuEQaIrzVrRjgxvjdBzUjydYc2kV8mHYbfpA4+xWaZ
   w==;
X-CSE-ConnectionGUID: CXgO3EuASBiRjOUmuVt99Q==
X-CSE-MsgGUID: tKH+ogKHTmugu8i3l2xRvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7726241"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7726241"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 16:20:31 -0800
X-CSE-ConnectionGUID: U2chNlgySnWZrNgNh79RHQ==
X-CSE-MsgGUID: rgjgeUNFRYS9AngMM3A1ew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21677950"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 31 Dec 2026 16:20:30 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjQNf-000000000iz-2H0h;
	Fri, 01 Jan 2027 00:20:27 +0000
Date: Fri, 01 Jan 2027 01:19:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: io_uring/loop.c:50:3-9: preceding lock on line 67
Message-ID: <20270101011046.PGbEqm5H-lkp@intel.com>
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
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: 033af2b3eb19c5ed96825572105bca3611635ada io_uring: introduce callback driven main loop
date:   10 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 10 months ago
config: arm64-randconfig-r2105-20261230 (https://download.01.org/0day-ci/archive/20270101/20270101011046.PGbEqm5H-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 033af2b3eb19 ("io_uring: introduce callback driven main loop")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101011046.PGbEqm5H-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> io_uring/loop.c:50:3-9: preceding lock on line 67
   io_uring/loop.c:56:3-9: preceding lock on line 67
   io_uring/loop.c:70:3-9: preceding lock on line 67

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
