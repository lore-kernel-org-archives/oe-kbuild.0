Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546200;
	b=AYwEIfL9ipEH9wgfmmmb4e0LKMr8ri7Pypma9Y0JEW4DLNsAgIs0oR9Fj3U1dWOGSmra
	 cdvUGoaYpX9EFBk043pkLl37r9iNBTHN5PO9OSQ/Aw2MgFUI3RAYdYLa5wn8uITmNOSIi
	 xMTB0uAP1LG7rd4coY+UiRk2aqWdZH+C6pdMP+L6UwD1LP7fTUMaeIg/4wOX8nJqI1biu
	 E//6zL3iOhjB/OXjF2caT5DieCL+22iiNeiLMAi8jrUJCncVg+jH++w/jP5MIa6VfZ89D
	 XjfLkfw4IHGdE1hTb7q55Q4H43bhjb8P28Bicp2B1uDPAdx0gztCMRenAxz4FGY8ygA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546200;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0ca7hb156qO6521o9GKmlm2qWn+5mf5WTdq2cLJHHkM=;
	b=YhRlEYzfowt5t4oZhwX7TGNDYlfdFm4VeIvSgG15WkTT1lgztMZJ2NuSkm+nnX9EQi+X
	 6sxeeDc3ia5CN6j7DuDGxAni9sFfCTxLSYxX2jwvx9KPaZXnrYQRHnOlAWC3OZY9IeDVj
	 8Y87bvpWwNgWLxJTbZpV4CQCXwUSAB1Pzo114O1bInr52n9/lOyZTK2sc6dWisPE3xDZg
	 xlEPCNRspih++/jkt3WxCrv5vZJ33R+rJHiDyc3KF+//phXeCm9cwgYKLwjorEPorEnXl
	 XxBYPlFuXGi1Uiu4pQ4rfyPwHa7mErReAKW/r1n1icAG5xx9Qqx/RRSWm/sxY3pxyow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O0W6SU6m;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048DE606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 12:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 048DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O0W6SU6m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798546200; x=1830082200;
  h=date:from:to:cc:subject:message-id;
  bh=0ca7hb156qO6521o9GKmlm2qWn+5mf5WTdq2cLJHHkM=;
  b=O0W6SU6mTor1gSsuPlDiLixa21cNNoE4J/akEFXaglswt+6rvIOyIoMP
   6RA9vEQkU0/u9WOrUGxd72nHjMp5xkIK+/yf9a7TF1CklYPy8nplBh9QN
   FKcAHj4t2/tuBHAyC6XP51m9PI8Ns+vyM2WzMVA+IieHx0dRGsKPcA06M
   fT7yFqusU0OAG48+pkwtAR5S6NMdEQRjin2Rc7izU8nQB9kuQydoX0RZt
   NIHrubs+XSH4XLAQE2D7HKXjomWf29wzEIK59xBQd8lP28lMi9yJIMwBr
   GgqP/7OcKGsJNc+fUFIGB/5Zlu3t/RMoYFB5xzpcwfJ38LYpeovnkS81e
   A==;
X-CSE-ConnectionGUID: WG4qIG12SJmms8D59H4o3A==
X-CSE-MsgGUID: AIidng06TfeWkYu4TgcKvw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7348399"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7348399"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:10:00 -0800
X-CSE-ConnectionGUID: bN7kyfP8T6qZNKmWtLmRfw==
X-CSE-MsgGUID: 3tE534lNSCe2E6qtSO4X6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20750669"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 29 Dec 2026 04:09:59 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiW1c-000000004CR-20gM;
	Tue, 29 Dec 2026 12:09:56 +0000
Date: Tue, 29 Dec 2026 13:09:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/accel/ivpu/ivpu_job.c:328:1-20: ivpu_cmdq_destroy()
 asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or
 __must_hold_shared(&file_priv->lock)
Message-ID: <20261229130529.GBcQ4Ddz-lkp@intel.com>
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
TO: Karol Wachowski <karol.wachowski@linux.intel.com>
CC: Maciej Falkowski <maciej.falkowski@linux.intel.com>
CC: Lizhi Hou <lizhi.hou@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 86a14330bf0598ce89177cebcc19e2cf810abf44 accel/ivpu: Limit number of maximum contexts and doorbells per user
date:   10 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 10 months ago
config: x86_64-randconfig-2102-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229130529.GBcQ4Ddz-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 86a14330bf05 ("accel/ivpu: Limit number of maximum contexts and doorbells per user")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229130529.GBcQ4Ddz-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/accel/ivpu/ivpu_job.c:166:1-20: ivpu_cmdq_create() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:270:1-20: ivpu_cmdq_register() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:295:1-20: ivpu_cmdq_unregister() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
>> drivers/accel/ivpu/ivpu_job.c:328:1-20: ivpu_cmdq_destroy() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:339:1-20: ivpu_cmdq_acquire_legacy() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:360:1-20: ivpu_cmdq_acquire() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:376:1-20: ivpu_cmdq_release_all_locked() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock); check prototype
   drivers/accel/ivpu/ivpu_job.c:425:1-20: ivpu_context_abort_locked() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock); check prototype
   drivers/accel/ivpu/ivpu_job.c:572:1-20: ivpu_job_remove_from_submitted_jobs() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock)
   drivers/accel/ivpu/ivpu_job.c:585:1-20: ivpu_job_handle_engine_error() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock); check prototype
   drivers/accel/ivpu/ivpu_job.c:625:1-20: ivpu_job_signal_and_destroy() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock)

vim +328 drivers/accel/ivpu/ivpu_job.c

950942b4813f8c4 Karol Wachowski 2025-01-07  325  
465a3914b254f82 Karol Wachowski 2025-01-07  326  static void ivpu_cmdq_destroy(struct ivpu_file_priv *file_priv, struct ivpu_cmdq *cmdq)
950942b4813f8c4 Karol Wachowski 2025-01-07  327  {
86a14330bf0598c Karol Wachowski 2026-03-02 @328  	lockdep_assert_held(&file_priv->lock);
465a3914b254f82 Karol Wachowski 2025-01-07  329  	ivpu_cmdq_unregister(file_priv, cmdq);
465a3914b254f82 Karol Wachowski 2025-01-07  330  	xa_erase(&file_priv->cmdq_xa, cmdq->id);
465a3914b254f82 Karol Wachowski 2025-01-07  331  	ivpu_cmdq_free(file_priv, cmdq);
950942b4813f8c4 Karol Wachowski 2025-01-07  332  }
950942b4813f8c4 Karol Wachowski 2025-01-07  333  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
