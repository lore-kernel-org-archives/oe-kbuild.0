Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709402;
	b=AGQ5twFipD466j+6rmzyQEi7plYSJsRgiI+dURZ5ezyhiID06nTszGof91rFLTYx1PoW
	 wIl7gjtoh4w4IoxOe9vCbvKqH8E+YZB9ZCJQXvcyd5eNTyFkFmuq65ZOF98vHestpXUc5
	 LKldH2peUV6Jje2x7qnjBVMUG6tcskBZ7izsVIS/h+WqOe0Cc30lkqZGliZKqgGELWMSQ
	 dQhP4mA9T8oxRh0e7zfKEdPaoc2ixkzwU87ZICWgCDJtXcGHoxQ29LHO/ChoshZf+7QpK
	 aSAPLNnPd3eCWtByfqhSC9Z1wpIG6Zm4vzhWYraKcivov1A3x8yf6+YtxRh3Lz6VpFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709402;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8ciMvOv3jBfjo4es5CaTR0QXBpx7xuQzYmy5TGP2M6o=;
	b=VO//HdcEQhgikutoTJIGeHeDtlN2g1GqO4VTFHjnU6X+yhX3saNzDiZ5TNv8kAc7ymCl
	 8J3gE/irZN7Q0EKCX5L+UNBPfYMEZ5BRCg5pD0HE7x/w2VB9gnf7UBW9I+zMhWZUDfRqA
	 G9GOFQ+zz8W7kRqRg8E1b3gBXsLjnX1FuL+LNeG8X3jZb2AM7onCHFgMKobm/SleyDFRf
	 ZYIcIjRswao52x53aTDU2+SdFGhqeQsJ1Yh47S70CCtvj9ha3JyJ+SfVGEiLyBJNYEAVy
	 qMKSucdwn0ZcZaFH8zRakTV2bqRo4QBUk/rzLLTKC0OZxxp3KuiFC98/eWnk2hUqKGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmwQ4rJn;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E76606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 09:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmwQ4rJn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798709401; x=1830245401;
  h=date:from:to:cc:subject:message-id;
  bh=8ciMvOv3jBfjo4es5CaTR0QXBpx7xuQzYmy5TGP2M6o=;
  b=fmwQ4rJnWLf8x1NPWMtUbKr8phw3EkpPL550b/3jW0IPmjADTnRJGGSf
   xERSIJHLhS6TZ+Hvn8S5GwOwo9SSJvmI5rQUTtZUzOIX1kaMwszkZyO0A
   fexzWSOXayPsJvWQIadGQrI5A1knt3JyyWKYh9BN8OKebFH1eGUydEIgB
   wl2Tqa4upsfjHCXJjbUxYHuz7BgM2m3Sw32hcNMzdzeE2Ycv+qNVfGZL+
   UyysGkbSlBXcGY4J/0WvlA3sesMZfTPHantQIgBgFQq0tvGTYDqiXht8i
   i8kRU/hhAHBAAXTh6vGJftJzUHKti5YfcmklmIsZNCNQDzKYF+VFebKnC
   Q==;
X-CSE-ConnectionGUID: rg6acGm2TiaO4oRsR2jM/A==
X-CSE-MsgGUID: B10J9gT4Tw+IEPJ4ejsl0w==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7755595"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7755595"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 01:30:00 -0800
X-CSE-ConnectionGUID: krbmKkDoTT2lWyAV0AZkcA==
X-CSE-MsgGUID: dunpYl0WRouFI2eLQExRKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="18689910"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 31 Dec 2026 01:30:00 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjCTs-000000000NH-2U1X;
	Thu, 31 Dec 2026 09:29:56 +0000
Date: Thu, 31 Dec 2026 10:29:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: block/blk-mq-debugfs.c:767:1-20:
 blk_mq_debugfs_register_rq_qos() asserts &q->debugfs_mutex is held but lacks
 __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex);
 check prototype
Message-ID: <20261231102059.OpK02u7o-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 3f0bea9f3b9e7d9bdc3794103575168ef007d309 blk-mq-debugfs: factor out a helper to register debugfs for all rq_qos
date:   11 months ago
:::::: branch date: 32 hours ago
:::::: commit date: 11 months ago
config: arm64-randconfig-r2105-20261230 (https://download.01.org/0day-ci/archive/20261231/20261231102059.OpK02u7o-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3f0bea9f3b9e ("blk-mq-debugfs: factor out a helper to register debugfs for all rq_qos")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231102059.OpK02u7o-lkp@intel.com/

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
