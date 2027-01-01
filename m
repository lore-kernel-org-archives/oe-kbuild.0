Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815119;
	b=AySZMn/LmcaaOOtx1l00sPkjJ8+AR0Cp4Lfuh4W0EGtbJWmHVXc2W23AkIjNepekyKTc
	 tHzmHt+E1sGeJmOg1bWijTX7i3d4cW4cde3FMONBz4xilSx4GF8qW0JOTwldE2Ix5BM8i
	 KEYxApuOlrW7AM5ZutA14CKGMgHG9H5KR9B2Bb+X5XSTusItPS2hnnIEXkWQCJ0XJ+3oX
	 z6BVYF1Bpo7YNdybFhsULoQe77Q6tv9TwD6JTXy44ajr+93DwgwglRXkAPsAM+0YCf6dp
	 PtIOBvfcQexHIOEVDBgCnEdAVrjVQjP9CCTYV5li5TghJwk0TfHUJTmPRWoxWM/AEJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815119;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LyCQEYp6bcIfN465l5eWHghP6N84SxPIDZYYe5/BWQA=;
	b=g3lfcvIoRGR5q8+JQsMN8nJvni23IlCqbu1X72bro0om6sBeaQvinKhxVTy9+Xt260E5
	 UqdyyhscSd75hw6VEtFYajHiWO9aZPj37F8uP6GRpFqVxbAjqYm0WGVEr7YFAbBmsKqDt
	 Bds0nlB4CbE+FWyF1A+dQkyIIiZlwjZWCwVdkNC0e24GJW8FyNKsxXG1IkEFodKcYG/iv
	 5FzKCJS0FohGelbNIUk59jCOhNaK6bcafNwdiB2KnZlEnaDw75hbkBjbSXxhleK9wlHZ8
	 o+oR5wCi8FIW5RB//6QaqDTvmsvsO9PR8HVavHxfLgli7XOPfw3CWefOLDyU42Tiy0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aYlqE8KE;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8E3606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 14:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aYlqE8KE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798815118; x=1830351118;
  h=date:from:to:cc:subject:message-id;
  bh=LyCQEYp6bcIfN465l5eWHghP6N84SxPIDZYYe5/BWQA=;
  b=aYlqE8KEj4wXNEafEzRuHFyVkcP7VEcX2T/g6pTS/XGrtdJcTAF5OaxJ
   TdeqyU5E25EeMHYPMWggLHndPvLaa6mcoKEqPuVMjlVsPfoAnfk6pF6vJ
   pB9R9u7CUv7ArT4usF8pfpFMjQIaY4+nx+NZAt8IG8cLNh3qOT4lsO6ha
   E2u+hkXG1PqjHZQeQCWNsBuVKsILh6iP0bas70uxSQJgbP6cdvCIHrOBA
   KkSNMT2J2LHcG+9AiLjlpNAX2eam+q1zoB0Bsjgjj2zS8SZ3zQCXgCpAg
   v6cGmMWVnewktkGhOVJQ7oTvZYTHFbFd+poG8fYRKZ1BbCMjEH3NpI0eD
   w==;
X-CSE-ConnectionGUID: JUa7T0vYQ4G+xTVCl+fmIA==
X-CSE-MsgGUID: nCTWUyqdTsmRuLR/hpGhRA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7647533"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7647533"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 06:51:57 -0800
X-CSE-ConnectionGUID: My1O/jaIT42NHsnau/gPIg==
X-CSE-MsgGUID: K2UE652VQTqNKbRNNPDhTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="18927676"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 01 Jan 2027 06:51:50 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjdyt-000000000xj-2YUT;
	Fri, 01 Jan 2027 14:51:47 +0000
Date: Fri, 01 Jan 2027 15:51:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: block/blk-mq-debugfs.c:767:1-20:
 blk_mq_debugfs_register_rq_qos() asserts &q->debugfs_mutex is held but lacks
 __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex);
 check prototype
Message-ID: <20270101154344.VlCsg01a-lkp@intel.com>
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
TO: Yu Kuai <yukuai@fnnas.com>
CC: Jens Axboe <axboe@kernel.dk>
CC: Ming Lei <ming.lei@redhat.com>
CC: Nilay Shroff <nilay@linux.ibm.com>
CC: Hannes Reinecke <hare@suse.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 3f0bea9f3b9e7d9bdc3794103575168ef007d309 blk-mq-debugfs: factor out a helper to register debugfs for all rq_qos
date:   11 months ago
:::::: branch date: 15 hours ago
:::::: commit date: 11 months ago
config: arm64-randconfig-r2105-20261230 (https://download.01.org/0day-ci/archive/20270101/20270101154344.VlCsg01a-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3f0bea9f3b9e ("blk-mq-debugfs: factor out a helper to register debugfs for all rq_qos")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101154344.VlCsg01a-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   block/blk-mq-debugfs.c:699:1-20: blk_mq_debugfs_register_sched() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:718:1-20: blk_mq_debugfs_unregister_sched() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
>> block/blk-mq-debugfs.c:767:1-20: blk_mq_debugfs_register_rq_qos() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:784:1-20: blk_mq_debugfs_register_sched_hctx() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:805:1-20: blk_mq_debugfs_unregister_sched_hctx() asserts &hctx->queue->debugfs_mutex is held but lacks __must_hold(&hctx->queue->debugfs_mutex) or __must_hold_shared(&hctx->queue->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:739:1-20: blk_mq_debugfs_unregister_rqos() asserts &rqos->disk->queue->debugfs_mutex is held but lacks __must_hold(&rqos->disk->queue->debugfs_mutex) or __must_hold_shared(&rqos->disk->queue->debugfs_mutex); check prototype

vim +767 block/blk-mq-debugfs.c

cc56694f132a8f Ming Lei 2018-12-17  764  
3f0bea9f3b9e7d Yu Kuai  2026-02-02  765  void blk_mq_debugfs_register_rq_qos(struct request_queue *q)
3f0bea9f3b9e7d Yu Kuai  2026-02-02  766  {
3f0bea9f3b9e7d Yu Kuai  2026-02-02 @767  	lockdep_assert_held(&q->debugfs_mutex);
3f0bea9f3b9e7d Yu Kuai  2026-02-02  768  
3f0bea9f3b9e7d Yu Kuai  2026-02-02  769  	if (q->rq_qos) {
3f0bea9f3b9e7d Yu Kuai  2026-02-02  770  		struct rq_qos *rqos = q->rq_qos;
3f0bea9f3b9e7d Yu Kuai  2026-02-02  771  
3f0bea9f3b9e7d Yu Kuai  2026-02-02  772  		while (rqos) {
3f0bea9f3b9e7d Yu Kuai  2026-02-02  773  			blk_mq_debugfs_register_rqos(rqos);
3f0bea9f3b9e7d Yu Kuai  2026-02-02  774  			rqos = rqos->next;
3f0bea9f3b9e7d Yu Kuai  2026-02-02  775  		}
3f0bea9f3b9e7d Yu Kuai  2026-02-02  776  	}
3f0bea9f3b9e7d Yu Kuai  2026-02-02  777  }
3f0bea9f3b9e7d Yu Kuai  2026-02-02  778  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
