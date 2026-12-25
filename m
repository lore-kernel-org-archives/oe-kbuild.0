Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191462;
	b=oP/usaf7loz7R34TUQHY3/ZrzpwA+VNuVEJf/N4A1TvSMJCSBoCiRaVHQieC50GCE2rz
	 2Z0x7jFPC5CVbcgLPUzgGfS+w7Y3owx9foiI2QmTiFPj7B32SsjQVInvOhZTHMy8ym02b
	 LdrcQkBZSVmbo4sOHpByWxDyEji0cZUNSqXd2bGpNUPgB1BqHT2Va8DHgCKPlJCD9ZviS
	 1tvWLF0qttEV7S9QdortqxA93RxgWLY4kK0jGt12jMMMCdiNO5nr/P9FIiL4PgBFpdLMf
	 37MRkiWSc/TA/pasksNlyLsrmOEGRHP4+V8286Fxw9J4k7NOA2B3VAcUhDZLQImdIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191462;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=aZvCXpsnOKy7/anwaRE+8U/KlSV99BtZd5CLXLPfqJc=;
	b=aGRcpIgeunjVD8cBvTmAOHob1NMk+ZT0nR8nLdqeZlCMAPkLBx+nA6cLaS1jdv17Gdbh
	 gLvul9I75W/oSo5Uxwj5uFddOb9b2hJXkYRJkw++KwhM1SOA3KId6YGOX5VUQQuts6mqq
	 Jh3He4gXoBrBae5pDSyx/e8IVcgUBb6StwqtWO5PH9v4vgXyETrZfYDyznwsdrr1vyhns
	 bN6vzL+2kWMIsTuUd1dkSIG3YYETv7tuEIGNqNLbjBgbwVKVWaihYT3rUCr0nnV2o+y6z
	 zJyKMQL2bZDt3WA/Ruu9VS/8Ac1wthOD7kpQUpBRSIcjQ/poCgkC3ocNszFwm3pj1Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KUjsAn9t;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E4A606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 09:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KUjsAn9t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798191462; x=1829727462;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=aZvCXpsnOKy7/anwaRE+8U/KlSV99BtZd5CLXLPfqJc=;
  b=KUjsAn9tuwE6B4s62zNGpudIi5xAZYeribahJoK07L49vKAJRK6Yeskb
   oJbRpif31nqq4TSXfTdqQ1IQ7w1aL0Bax3jX+3igl8M/v7TdfyncSiX7n
   P+7HT4xzQM0stIZXfahtWXbRViYkSw1Wmg+E2dfimL7xGQA6YeVKtJmOE
   8G1/9jDm4+VsGQ6sxU3+FeccLAtE1S21/WoNaExe1QF9amt5TIwk04vC7
   LTsEs91Dv9GXc25MmOnvsRWZHDDN6JZ9bxGFxS/mnJmqhfjFt/JdU9IxO
   9zrqwpe+4a0twYLn0P+L9LaVqCs2jg8HoyRpi4VqMQMcQEZWlHQ5HHbu9
   w==;
X-CSE-ConnectionGUID: zDaMEQgdTG+knSjhnGKBJw==
X-CSE-MsgGUID: sXpnR3d4SAW5IgVDRCHlEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7135811"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7135811"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 01:37:41 -0800
X-CSE-ConnectionGUID: YvX8DJ3iQHO+zqqqL09TfQ==
X-CSE-MsgGUID: JvoUY5QmTuSlm7AqDtQ7pg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="11280358"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 25 Dec 2026 01:37:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh1k0-000000002Id-3wYn;
	Fri, 25 Dec 2026 09:37:36 +0000
Date: Fri, 25 Dec 2026 10:37:35 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH 2/2] perf: Fix use-after-free of ctx->task in
 perf_event_addr_filters_apply()
Message-ID: <20261225102649.CaTWQeSV-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261224142827.762700-3-tristmd@gmail.com>
References: <20261224142827.762700-3-tristmd@gmail.com>
TO: Tristan Madani <tristmd@gmail.com>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Ingo Molnar <mingo@redhat.com>
TO: Arnaldo Carvalho de Melo <acme@kernel.org>
TO: Namhyung Kim <namhyung@kernel.org>
CC: Mark Rutland <mark.rutland@arm.com>
CC: Alexander Shishkin <alexander.shishkin@linux.intel.com>
CC: Jiri Olsa <jolsa@kernel.org>
CC: Ian Rogers <irogers@google.com>
CC: Adrian Hunter <adrian.hunter@intel.com>
CC: James Clark <james.clark@linaro.org>
CC: Mathieu Poirier <mathieu.poirier@linaro.org>
CC: linux-perf-users@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: stable@vger.kernel.org
CC: Tristan Madani <tristan@talencesecurity.com>

Hi Tristan,

kernel test robot noticed the following build warnings:

[auto build test WARNING on perf-tools-next/perf-tools-next]
[also build test WARNING on tip/perf/core perf-tools/perf-tools linus/master acme/perf/core v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Tristan-Madani/perf-Fix-use-after-free-of-ctx-task-in-perf_install_in_context/20261224-142826
base:   https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.git perf-tools-next
patch link:    https://lore.kernel.org/r/20261224142827.762700-3-tristmd%40gmail.com
patch subject: [PATCH 2/2] perf: Fix use-after-free of ctx->task in perf_event_addr_filters_apply()
:::::: branch date: 19 hours ago
:::::: commit date: 19 hours ago
config: riscv-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225102649.CaTWQeSV-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261225102649.CaTWQeSV-lkp@intel.com/

New smatch warnings:
kernel/events/core.c:12085 perf_event_addr_filters_apply() warn: mixing irq and irqsave

Old smatch warnings:
arch/riscv/include/asm/atomic.h:218 arch_atomic_fetch_add_unless() warn: inconsistent indenting

vim +12085 kernel/events/core.c

375637bc524952f Alexander Shishkin 2016-04-27  12046  
375637bc524952f Alexander Shishkin 2016-04-27  12047  /*
375637bc524952f Alexander Shishkin 2016-04-27  12048   * Update event's address range filters based on the
375637bc524952f Alexander Shishkin 2016-04-27  12049   * task's existing mappings, if any.
375637bc524952f Alexander Shishkin 2016-04-27  12050   */
375637bc524952f Alexander Shishkin 2016-04-27  12051  static void perf_event_addr_filters_apply(struct perf_event *event)
375637bc524952f Alexander Shishkin 2016-04-27  12052  {
375637bc524952f Alexander Shishkin 2016-04-27  12053  	struct perf_addr_filters_head *ifh = perf_event_addr_filters(event);
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12054  	struct perf_event_context *ctx = event->ctx;
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12055  	struct task_struct *task;
375637bc524952f Alexander Shishkin 2016-04-27  12056  	struct perf_addr_filter *filter;
375637bc524952f Alexander Shishkin 2016-04-27  12057  	struct mm_struct *mm = NULL;
375637bc524952f Alexander Shishkin 2016-04-27  12058  	unsigned int count = 0;
375637bc524952f Alexander Shishkin 2016-04-27  12059  	unsigned long flags;
375637bc524952f Alexander Shishkin 2016-04-27  12060  
375637bc524952f Alexander Shishkin 2016-04-27  12061  	/*
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12062  	 * Reload ctx->task under ctx::lock and take a reference.
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12063  	 * perf_event_context_sched_out() can swap ctx->task without
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12064  	 * ctx::mutex when contexts are clones, and the original task
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12065  	 * can exit and be freed.  get_task_mm() below would then read
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12066  	 * freed memory.
375637bc524952f Alexander Shishkin 2016-04-27  12067  	 */
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12068  	raw_spin_lock_irq(&ctx->lock);
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12069  	task = ctx->task;
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12070  	if (task == TASK_TOMBSTONE) {
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12071  		raw_spin_unlock_irq(&ctx->lock);
375637bc524952f Alexander Shishkin 2016-04-27  12072  		return;
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12073  	}
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12074  	get_task_struct(task);
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12075  	raw_spin_unlock_irq(&ctx->lock);
375637bc524952f Alexander Shishkin 2016-04-27  12076  
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12077  	if (ifh->nr_file_filters) {
b89a05b21f46150 Baptiste Lepers    2021-09-06  12078  		mm = get_task_mm(task);
375637bc524952f Alexander Shishkin 2016-04-27  12079  		if (!mm)
375637bc524952f Alexander Shishkin 2016-04-27  12080  			goto restart;
375637bc524952f Alexander Shishkin 2016-04-27  12081  
d8ed45c5dcd455f Michel Lespinasse  2020-06-08  12082  		mmap_read_lock(mm);
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12083  	}
375637bc524952f Alexander Shishkin 2016-04-27  12084  
375637bc524952f Alexander Shishkin 2016-04-27 @12085  	raw_spin_lock_irqsave(&ifh->lock, flags);
375637bc524952f Alexander Shishkin 2016-04-27  12086  	list_for_each_entry(filter, &ifh->list, entry) {
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12087  		if (filter->path.dentry) {
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12088  			/*
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12089  			 * Adjust base offset if the filter is associated to a
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12090  			 * binary that needs to be mapped:
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12091  			 */
c60f83b813e5b25 Alexander Shishkin 2019-02-15  12092  			event->addr_filter_ranges[count].start = 0;
c60f83b813e5b25 Alexander Shishkin 2019-02-15  12093  			event->addr_filter_ranges[count].size = 0;
375637bc524952f Alexander Shishkin 2016-04-27  12094  
c60f83b813e5b25 Alexander Shishkin 2019-02-15  12095  			perf_addr_filter_apply(filter, mm, &event->addr_filter_ranges[count]);
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12096  		} else {
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12097  			event->addr_filter_ranges[count].start = filter->offset;
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12098  			event->addr_filter_ranges[count].size  = filter->size;
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12099  		}
375637bc524952f Alexander Shishkin 2016-04-27  12100  
375637bc524952f Alexander Shishkin 2016-04-27  12101  		count++;
375637bc524952f Alexander Shishkin 2016-04-27  12102  	}
375637bc524952f Alexander Shishkin 2016-04-27  12103  
375637bc524952f Alexander Shishkin 2016-04-27  12104  	event->addr_filters_gen++;
375637bc524952f Alexander Shishkin 2016-04-27  12105  	raw_spin_unlock_irqrestore(&ifh->lock, flags);
375637bc524952f Alexander Shishkin 2016-04-27  12106  
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12107  	if (ifh->nr_file_filters) {
d8ed45c5dcd455f Michel Lespinasse  2020-06-08  12108  		mmap_read_unlock(mm);
375637bc524952f Alexander Shishkin 2016-04-27  12109  
375637bc524952f Alexander Shishkin 2016-04-27  12110  		mmput(mm);
52a44f83fc2d64a Alexander Shishkin 2019-03-29  12111  	}
375637bc524952f Alexander Shishkin 2016-04-27  12112  
375637bc524952f Alexander Shishkin 2016-04-27  12113  restart:
23be0a2f6b7bc33 Tristan Madani     2026-12-24  12114  	put_task_struct(task);
767ae08678c2c79 Alexander Shishkin 2016-09-06  12115  	perf_event_stop(event, 1);
375637bc524952f Alexander Shishkin 2016-04-27  12116  }
375637bc524952f Alexander Shishkin 2016-04-27  12117  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
