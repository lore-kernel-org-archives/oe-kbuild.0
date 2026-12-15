Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317023;
	b=PcSoQVQEfmqXZu3t+VOC1U58s8wOgpt9ECaAOJhMGF8Fm5hZlz0GCqFLer2AMiTr67RG
	 RoZ6uGcddkxVhcJMuuAF9iBMyTj7f77o/JPWIEm5Vr63u8d0vFAkQGwYBGSBxkvEjoJ6k
	 /n4RQm84xDmkerS5jhG2tN622Bdnm2Nwk++lbj4/nPKFLWT7toLZ00Uhficxskr39YBct
	 Mb1cV3VJTzFSIYTDT3GSolIaWeqhc1j5pow4XaRgqfwqsOFQH9RO7/6Rx5hD/bpXpzLqc
	 CgqOyA9IgCXZvcndPdJgsMcrRYEjFOycJMq53gBDcHNxWSxknIsT7giz0Gbulq+fDMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317023;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+jDpxfKxOOa/PzrsoRPL7AbI1zgkLHuWOOPzqL7m6cI=;
	b=rjWA5EiZkVtyeSMC7hxNtabDl1K69+s0WJ3XUKB0nhrZjs6vUVm8ClmiWXwOeApO5V3R
	 ecrcA0M+He6tF6Yne4D3ip9dpmQ629BrzYIBnQHeZkS4O7uEPw+Img3JUkgXLReK/rcTF
	 b1fdh77jGZdpZe9Abrf+LRIEF6vpeaFfaTXvoKx47CYeG5gBoC0Od9TczTmTahhrkXlU8
	 2O/qU3pvWfgBRjyo6/OLYKDiXkYt1YVCK5cieJoKAWDHg9UhCli9kkx5p54CqW7f15FY4
	 lu4A6rwOKUe2n7Wm5LSDWGLBST8m2ogQOaqvV8OPely+dbZKOxKGePpHu5QBJZ3iO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NJkXmxkN;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3546606A338
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 06:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3546606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NJkXmxkN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797317018; x=1828853018;
  h=date:from:to:cc:subject:message-id;
  bh=+jDpxfKxOOa/PzrsoRPL7AbI1zgkLHuWOOPzqL7m6cI=;
  b=NJkXmxkNOmERt7GZJDUKqfIm3gguL2yWkg0XKweD0scqFjh2oZE/tkmJ
   Cea3iJAShAIH0jxii56+dE2jP67N/MPPlvH5iTWXug/tIuGD8aBPD3avp
   ri/yuF9AGx5n1V4xZbkFEch2BXyc8vwsSNMmIy1LdylzRycq9+DuqHOT0
   Wptcsnt2tEcE+Ey1BsyF6XUtEcPpCQJbAhiV+IzP40DZfEJZpGyaCcdrY
   USfUEvMWQGDRmBrsvuyiZyYHMUF2vvySQIh8FAeLGp8mSF1elJMcFGrQE
   mbLbU/vk8hhpEE0u21dBFydA7p/R0YbIQsmbFspic8NW62hl0T4ud4aB0
   w==;
X-CSE-ConnectionGUID: 7h3+z3Q3SSO1dGHrdQh2eQ==
X-CSE-MsgGUID: Or19calwSY6oJFLnpwL3fA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6480389"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6480389"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 22:43:37 -0800
X-CSE-ConnectionGUID: aBa1pO56R92My6rT5yG3AA==
X-CSE-MsgGUID: vnXdPZaRTjiM0LCRzDhCkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="18616903"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 14 Dec 2026 22:43:36 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdMG5-0000000039T-3Z6a;
	Tue, 15 Dec 2026 06:43:33 +0000
Date: Tue, 15 Dec 2026 07:43:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 34/39]
 kernel/workqueue.c:7089 wq_attach_first_workers() error: Calling
 ida_alloc_max() with a 'max' argument which is a power of 2. -1 missing?
Message-ID: <20261215073951.U7VZvBax-lkp@intel.com>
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
TO: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   58d6318dc97dabfb10e17eb77e04462e6dd2ff1e
commit: 24a48cca5c3bd0a0695f4ae7205485776db2faa2 [34/39] cpu/hotplug: batch boot task storage and publish target-local roles
:::::: branch date: 14 hours ago
:::::: commit date: 14 hours ago
config: hexagon-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215073951.U7VZvBax-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261215073951.U7VZvBax-lkp@intel.com/

smatch warnings:
kernel/workqueue.c:7089 wq_attach_first_workers() error: Calling ida_alloc_max() with a 'max' argument which is a power of 2. -1 missing?

vim +/max +7089 kernel/workqueue.c

24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7078) 
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7079) static bool wq_attach_first_workers(unsigned int cpu, struct boot_prep_assets *a)
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7080) {
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7081) 	struct worker *first[NR_STD_WORKER_POOLS];
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7082) 	struct worker_pool *pool;
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7083) 	unsigned int nr = 0, i;
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7084) 
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7085) 	for_each_cpu_worker_pool(pool, cpu) {
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7086) 		struct worker *worker = wq_find_prefetched_worker(a, pool);
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7087) 
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7088) 		if (pool->nr_workers || !worker ||
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13 @7089) 		    ida_alloc_max(&pool->worker_ida, 0, GFP_KERNEL) < 0)
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7090) 			goto release_ids;
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7091) 		first[nr++] = worker;
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7092) 	}
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7093) 	for (i = 0; i < nr; i++) {
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7094) 		struct worker *worker = first[i];
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7095) 		struct boot_kthread_key key = wq_boot_key(worker->pool);
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7096) 
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7097) 		wq_take_prefetched_worker(a, worker, &key);
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7098) 		prepare_pool_worker(worker->pool, worker, &key);
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7099) 	}
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7100) 	/* No fork, affinity change or wakeup inside the shared attachment lock. */
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7101) 	scoped_guard(mutex, &wq_pool_attach_mutex) {
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7102) 		for (i = 0; i < nr; i++)
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7103) 			worker_attach_to_pool_locked(first[i], first[i]->pool);
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7104) 	}
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7105) 	a->attach_groups++;
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7106) 	a->attached_workers += nr;
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7107) 	for (i = 0; i < nr; i++)
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7108) 		start_pool_worker(first[i]->pool, first[i]);
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7109) 	return true;
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7110) 
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7111) release_ids:
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7112) 	while (nr)
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7113) 		ida_free(&first[--nr]->pool->worker_ida, 0);
24a48cca5c3bd0 Srivatsa S. Bhat (Microsoft  2026-12-13  7114) 	a->scalar_groups++;
9ca8e957e2b1e2 Srivatsa S. Bhat (Microsoft  2026-11-29  7115) 	return false;
9ca8e957e2b1e2 Srivatsa S. Bhat (Microsoft  2026-11-29  7116) }
9ca8e957e2b1e2 Srivatsa S. Bhat (Microsoft  2026-11-29  7117) 

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
