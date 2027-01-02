Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875907;
	b=JU5rzRh+GbDVst+/QEozsJJnKENwDy8FiIMQcX9dn92Bno07CXuJhqgwYpRANMvmOYfU
	 Ciu0euc53zn23HnIxZOBkrSxLUB5DCQRQAPiDoiEWF6uM5vwLJqocG9bofXI8v+W3uz7F
	 zQWOZI71EHkWS7ULrbcW0snp6yyBdfe+xuS5kJ09nnKPkcNDddclAVXCvTecpBEo981vE
	 SX/joPLjsyuTKFL74eWmIMCf/Q1K1jgbQfv9UWOu5bq8DParWb6umv7xjAesf018tQDkO
	 +s9sc/ZNSLgLtFts4pAxLhvnr5/DmIlCGiVD8m/0atxtK3y1zkYshxWkUIhFbUNnB+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875907;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XKRGqr9Jyby5vHyYa3D889GJfPqtmpU+o2Ox0rHvLzM=;
	b=CrSY/AWZAPlL3rfS8XBJmS+gtJTsCeLsfYjQGtThewDkzAnxqagyaTjwnbHK/4Yp++yc
	 3bjarWcSq7R/jFdRRgknIPNFigQ+2CjdZOJxCxYfhjLP7DZA8G4EKyDhI56wFpcmDphHu
	 o7LbaE2i1zYunaeX9h++1ZOcrmchKy0trNOkeYBW6QBbSli5HRSx6pJeu6Yo510ulPYC4
	 i9FSRqDFBchJ/pMByz+xnrIrxSRojh7QSn/mzp0FgyhK6dshIz9hNvjNLB4vsOd8dIIrL
	 flHVB1LkgTNghXtqN4sjUp7s79XiNzexd12awy2afluwIMpUeHshZzxMkUmWj/7Hizg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lM7x94bd;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8311606A685
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 07:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8311606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lM7x94bd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798875907; x=1830411907;
  h=date:from:to:cc:subject:message-id;
  bh=XKRGqr9Jyby5vHyYa3D889GJfPqtmpU+o2Ox0rHvLzM=;
  b=lM7x94bdoQjsgcRA9OdEfrocCiKFjFO3heX7h18Ipwy2VNqBY5HPpxkF
   gzajxETcdRnKUBhBt4+GA4IMvEy/uwerIZpy+8eT9vS44HEr6DBQhxhY5
   o48z4LcG/pp5D7ioqXawQSNBRslCZQdXZeJx/xG2knwDivXlENjm2L6G0
   9HIgyuFhTREGBuAw3uogle2tIMjM8vjeJHb8y0zPgQdClWZIDJFs/5GBI
   HSj5Qmq/WSQSlwAw3loYEf/WDq7i6Zc3rKUt76P+EFd2QFvC8GllRbW+4
   l0Ak9A91vk4uqrUKI7QnCVhW5nbb9LGN1cNe3XvdmYzZFLBcna2grTres
   A==;
X-CSE-ConnectionGUID: N9x5iJ4hSbOcxL0UMQRQPA==
X-CSE-MsgGUID: R4g2XSNBRKKNHb4FaeNrbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7635695"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7635695"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:45:07 -0800
X-CSE-ConnectionGUID: Jo25RcwISEWM00gqjsYLug==
X-CSE-MsgGUID: m9ShEVtLTluVSYG1yNoJXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="22935950"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 01 Jan 2027 23:45:05 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtnT-000000001Bf-2CXL;
	Sat, 02 Jan 2027 07:45:03 +0000
Date: Sat, 02 Jan 2027 08:44:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [bvanassche:thread-safety 10/612] kernel/events/core.c:5612
 attach_global_ctx_data() warn: inconsistent returns 'rcu_read'.
Message-ID: <20270102083540.gxo4wsQD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Bart Van Assche <bvanassche@acm.org>

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 5dd80f083ee37a6f7df37ceb9a13625adcf0219c [10/612] compiler-context-analysis: Define __CONTEXT_ANALYSIS_ENABLED
:::::: branch date: 14 hours ago
:::::: commit date: 14 hours ago
config: sparc-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102083540.gxo4wsQD-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270102083540.gxo4wsQD-lkp@intel.com/

smatch warnings:
kernel/events/core.c:5612 attach_global_ctx_data() warn: inconsistent returns 'rcu_read'.
kernel/events/core.c:9585 perf_event_alloc_task_data() warn: inconsistent returns 'rcu_read'.

vim +/rcu_read +5612 kernel/events/core.c

506e64e710ff957 Kan Liang    2025-03-14  5563  
506e64e710ff957 Kan Liang    2025-03-14  5564  static int
506e64e710ff957 Kan Liang    2025-03-14  5565  attach_global_ctx_data(struct kmem_cache *ctx_cache)
506e64e710ff957 Kan Liang    2025-03-14  5566  {
506e64e710ff957 Kan Liang    2025-03-14  5567  	struct task_struct *g, *p;
506e64e710ff957 Kan Liang    2025-03-14  5568  	struct perf_ctx_data *cd;
506e64e710ff957 Kan Liang    2025-03-14  5569  	int ret;
506e64e710ff957 Kan Liang    2025-03-14  5570  
506e64e710ff957 Kan Liang    2025-03-14  5571  	if (refcount_inc_not_zero(&global_ctx_data_ref))
506e64e710ff957 Kan Liang    2025-03-14  5572  		return 0;
506e64e710ff957 Kan Liang    2025-03-14  5573  
506e64e710ff957 Kan Liang    2025-03-14  5574  	guard(percpu_write)(&global_ctx_data_rwsem);
506e64e710ff957 Kan Liang    2025-03-14  5575  	if (refcount_inc_not_zero(&global_ctx_data_ref))
506e64e710ff957 Kan Liang    2025-03-14  5576  		return 0;
506e64e710ff957 Kan Liang    2025-03-14  5577  again:
506e64e710ff957 Kan Liang    2025-03-14  5578  	/* Allocate everything */
506e64e710ff957 Kan Liang    2025-03-14  5579  	scoped_guard (rcu) {
506e64e710ff957 Kan Liang    2025-03-14  5580  		for_each_process_thread(g, p) {
4960626f956d63d Namhyung Kim 2026-01-12  5581  			if (p->flags & PF_EXITING)
4960626f956d63d Namhyung Kim 2026-01-12  5582  				continue;
506e64e710ff957 Kan Liang    2025-03-14  5583  			cd = rcu_dereference(p->perf_ctx_data);
506e64e710ff957 Kan Liang    2025-03-14  5584  			if (cd && !cd->global) {
506e64e710ff957 Kan Liang    2025-03-14  5585  				cd->global = 1;
506e64e710ff957 Kan Liang    2025-03-14  5586  				if (!refcount_inc_not_zero(&cd->refcount))
506e64e710ff957 Kan Liang    2025-03-14  5587  					cd = NULL;
506e64e710ff957 Kan Liang    2025-03-14  5588  			}
506e64e710ff957 Kan Liang    2025-03-14  5589  			if (!cd) {
bec2ee2390c95ed Namhyung Kim 2026-02-11  5590  				/*
bec2ee2390c95ed Namhyung Kim 2026-02-11  5591  				 * Try to allocate context quickly before
bec2ee2390c95ed Namhyung Kim 2026-02-11  5592  				 * traversing the whole thread list again.
bec2ee2390c95ed Namhyung Kim 2026-02-11  5593  				 */
bec2ee2390c95ed Namhyung Kim 2026-02-11  5594  				if (!attach_task_ctx_data(p, ctx_cache, true, GFP_NOWAIT))
bec2ee2390c95ed Namhyung Kim 2026-02-11  5595  					continue;
506e64e710ff957 Kan Liang    2025-03-14  5596  				get_task_struct(p);
506e64e710ff957 Kan Liang    2025-03-14  5597  				goto alloc;
506e64e710ff957 Kan Liang    2025-03-14  5598  			}
506e64e710ff957 Kan Liang    2025-03-14  5599  		}
506e64e710ff957 Kan Liang    2025-03-14  5600  	}
506e64e710ff957 Kan Liang    2025-03-14  5601  
506e64e710ff957 Kan Liang    2025-03-14  5602  	refcount_set(&global_ctx_data_ref, 1);
506e64e710ff957 Kan Liang    2025-03-14  5603  
506e64e710ff957 Kan Liang    2025-03-14  5604  	return 0;
506e64e710ff957 Kan Liang    2025-03-14  5605  alloc:
28c75fbfec8f024 Namhyung Kim 2026-02-11  5606  	ret = attach_task_ctx_data(p, ctx_cache, true, GFP_KERNEL);
506e64e710ff957 Kan Liang    2025-03-14  5607  	put_task_struct(p);
506e64e710ff957 Kan Liang    2025-03-14  5608  	if (ret) {
506e64e710ff957 Kan Liang    2025-03-14  5609  		__detach_global_ctx_data();
506e64e710ff957 Kan Liang    2025-03-14  5610  		return ret;
506e64e710ff957 Kan Liang    2025-03-14  5611  	}
506e64e710ff957 Kan Liang    2025-03-14 @5612  	goto again;
506e64e710ff957 Kan Liang    2025-03-14  5613  }
506e64e710ff957 Kan Liang    2025-03-14  5614  

:::::: The code at line 5612 was first introduced by commit
:::::: 506e64e710ff9573fd2b86686528762b7901b5e4 perf: attach/detach PMU specific data

:::::: TO: Kan Liang <kan.liang@linux.intel.com>
:::::: CC: Peter Zijlstra <peterz@infradead.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
