Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552985;
	b=jeHUmyPwhIgzUg/j9qvJDFLFtL8IhbKlMatkTQv4KxHTJVja7yI4PoBKOoxxGJU94AMn
	 Db71q8TROJnCzo8F8DCTd2YGCPVaVrSkMmp/ZI3hgQ6xw8yasHh9ciddKWFU8dtUPrm72
	 CNI30MUDIxq/CrdMkqwVISrJEv5+pHTaazPkP8XDPsvPhObF0vHXivNCgg7BbQZUdz5oT
	 /tB5FzEvGzYuoqxHvcA6Uhpo9IQ28Sty2ENNxpbt6FKEL0GW/aD/PPeTo5wbZSmLCkdx3
	 kDaygiPVkM3Gcawb0ixxVzUKLd9WqfOyynTT8MqUk9+pJq7nb/vorNz1udMgeSt5IZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552985;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Z15O4JtlFLQ4H/e4uBsLYSfmsyD5jJBVhlW2CC8mnMs=;
	b=25WYbzKZbCvFr3UGS6bE2D7PhXlpJgX67bdipJP9Lky91LKTNAw04JKXQrTBA74VMuEn
	 vNQ1gIYtTwLr2TfjhYF1Ok2KSLXUkNtM1sCOCP5oRD9nbkZLqEw876JvVfv41r/G29kXK
	 oDTlggx5F8umnmiIYsTxdsBKka/xSExi3ZP/fF2e5PFrYSJZ+71Yh82BVT/etrmKv94Xi
	 2ffe2SGDZPiII+iKpN3EHZY1jFNE2PvAsMpK/SRPo4Uu60zd08A5wG0tFKGn3s5u6/VBu
	 hyCZh0DLAkXn0f/2PLaNFJpm/7bpqsCqBNcxYmOh2kW2xpvbxrehoBOi00270IWM+xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NnYA4QHS;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4D6606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 14:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NnYA4QHS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798552985; x=1830088985;
  h=date:from:to:cc:subject:message-id;
  bh=Z15O4JtlFLQ4H/e4uBsLYSfmsyD5jJBVhlW2CC8mnMs=;
  b=NnYA4QHSqrQlpDThqvuSW6zt3HZC1MZrsxm/f1sT9MwWDMaV64LXZgxS
   EvTXhxpaCILoTgMh4SDvWn9WvBh/XxzyQFFG+gIFZSN+4yHBZxKT0mP4I
   PjsuYNh+lX25uiXZG8W0pKsxaxGSGSQksml37G8xhghThiEeCuN8MCMVl
   avYemmVAPWd6iyJ5SGRS6KJzHxvI+UV+pqAdg2wL/tyOT0LA7O4/4SAoL
   fqe3m47DxE85NiFhnnNSb+iBCL1NwXrpgLQihfe8CSr5Q/YVsMZ5wQyIE
   Gwc6yxJnrve7DNaIRYTtX919rhanCoGZXVP/av11EHURLZH5fqRu081gR
   A==;
X-CSE-ConnectionGUID: PE5M+63BT0uzxYqbubQ1sw==
X-CSE-MsgGUID: kmPyXM00QL+KP8LepBhIQw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7425833"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7425833"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 06:03:01 -0800
X-CSE-ConnectionGUID: 0Jf4vNfETg6j2kLZBD/YHw==
X-CSE-MsgGUID: 1e0KGVVPSc+ok5ILVNuciQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20352866"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 29 Dec 2026 06:03:00 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiXn0-000000004EL-0Qgm;
	Tue, 29 Dec 2026 14:02:58 +0000
Date: Tue, 29 Dec 2026 15:02:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/accel/ivpu/ivpu_job.c:640:1-20: ivpu_job_signal()
 asserts &vdev->submitted_jobs_lock is held but lacks
 __must_hold(&vdev->submitted_jobs_lock) or
 __must_hold_shared(&vdev->submitted_jobs_lock)
Message-ID: <20261229145713.rtbDF34K-lkp@intel.com>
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
CC: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 85c9cc2d25f80534c1623621264018a655869cb2 accel/ivpu: Use threaded IRQ for IPC callback processing
date:   7 months ago
:::::: branch date: 20 hours ago
:::::: commit date: 7 months ago
config: x86_64-randconfig-2102-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229145713.rtbDF34K-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 85c9cc2d25f8 ("accel/ivpu: Use threaded IRQ for IPC callback processing")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229145713.rtbDF34K-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/accel/ivpu/ivpu_job.c:166:1-20: ivpu_cmdq_create() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:270:1-20: ivpu_cmdq_register() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:295:1-20: ivpu_cmdq_unregister() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:328:1-20: ivpu_cmdq_destroy() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:339:1-20: ivpu_cmdq_acquire_legacy() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:360:1-20: ivpu_cmdq_acquire() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:376:1-20: ivpu_cmdq_release_all_locked() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock); check prototype
   drivers/accel/ivpu/ivpu_job.c:425:1-20: ivpu_context_abort_locked() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock); check prototype
   drivers/accel/ivpu/ivpu_job.c:586:1-20: ivpu_job_remove_from_submitted_jobs() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock)
   drivers/accel/ivpu/ivpu_job.c:599:1-20: ivpu_job_handle_engine_error() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock); check prototype
>> drivers/accel/ivpu/ivpu_job.c:640:1-20: ivpu_job_signal() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock)

vim +640 drivers/accel/ivpu/ivpu_job.c

40527034d1d571 Andrzej Kacprowski 2025-10-08  635  
85c9cc2d25f805 Karol Wachowski    2026-06-11  636  static struct ivpu_job *ivpu_job_signal(struct ivpu_device *vdev, u32 job_id, u32 job_status)
40527034d1d571 Andrzej Kacprowski 2025-10-08  637  {
40527034d1d571 Andrzej Kacprowski 2025-10-08  638  	struct ivpu_job *job;
40527034d1d571 Andrzej Kacprowski 2025-10-08  639  
40527034d1d571 Andrzej Kacprowski 2025-10-08 @640  	lockdep_assert_held(&vdev->submitted_jobs_lock);
40527034d1d571 Andrzej Kacprowski 2025-10-08  641  
40527034d1d571 Andrzej Kacprowski 2025-10-08  642  	job = xa_load(&vdev->submitted_jobs_xa, job_id);
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  643  	if (!job)
85c9cc2d25f805 Karol Wachowski    2026-06-11  644  		return NULL;
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  645  
40527034d1d571 Andrzej Kacprowski 2025-10-08  646  	ivpu_job_remove_from_submitted_jobs(vdev, job_id);
40527034d1d571 Andrzej Kacprowski 2025-10-08  647  
40527034d1d571 Andrzej Kacprowski 2025-10-08  648  	if (job->job_status == VPU_JSM_STATUS_SUCCESS) {
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  649  		if (job->file_priv->has_mmu_faults)
40527034d1d571 Andrzej Kacprowski 2025-10-08  650  			job->job_status = DRM_IVPU_JOB_STATUS_ABORTED;
40527034d1d571 Andrzej Kacprowski 2025-10-08  651  		else
40527034d1d571 Andrzej Kacprowski 2025-10-08  652  			job->job_status = job_status;
40527034d1d571 Andrzej Kacprowski 2025-10-08  653  	}
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  654  
40527034d1d571 Andrzej Kacprowski 2025-10-08  655  	job->bos[CMD_BUF_IDX]->job_status = job->job_status;
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  656  	dma_fence_signal(job->done_fence);
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  657  
7cb8d38a068291 Jakub Pawlak       2024-09-30  658  	trace_job("done", job);
31660b406d872b Karol Wachowski    2025-04-01  659  	ivpu_dbg(vdev, JOB, "Job complete:  id %3u ctx %2d cmdq_id %u engine %d status 0x%x\n",
40527034d1d571 Andrzej Kacprowski 2025-10-08  660  		 job->job_id, job->file_priv->ctx.id, job->cmdq_id, job->engine_idx,
40527034d1d571 Andrzej Kacprowski 2025-10-08  661  		 job->job_status);
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  662  
58cde80f45a2b1 Stanislaw Gruszka  2023-11-13  663  	ivpu_stop_job_timeout_detection(vdev);
58cde80f45a2b1 Stanislaw Gruszka  2023-11-13  664  
5bbccadaf33eea Karol Wachowski    2025-01-07  665  	if (!xa_empty(&vdev->submitted_jobs_xa))
5bbccadaf33eea Karol Wachowski    2025-01-07  666  		ivpu_start_job_timeout_detection(vdev);
5bbccadaf33eea Karol Wachowski    2025-01-07  667  
85c9cc2d25f805 Karol Wachowski    2026-06-11  668  	return job;
85c9cc2d25f805 Karol Wachowski    2026-06-11  669  }
85c9cc2d25f805 Karol Wachowski    2026-06-11  670  

:::::: The code at line 640 was first introduced by commit
:::::: 40527034d1d5719f9e87ccd4382a83c6865b3d8f accel/ivpu: Return correct job error status

:::::: TO: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
:::::: CC: Karol Wachowski <karol.wachowski@linux.intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
