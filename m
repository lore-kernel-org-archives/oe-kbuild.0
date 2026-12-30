Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667134;
	b=yq7J8wglUK+yXajQDOypo2I+1dexnK5cWPFn2vFOeRbzzWBokcDbyugJHoK2JHdT88eJ
	 CjbOegJLo2Y3aW3AE1pX4gLKRHEARDVQ9ZONltxCvfthafGBgNFwmg/HFeG3TqpysVW6p
	 eZTrdHKTOTxqsHaIhoemv0ByORrz+DAos+WlyreZ3NUUgKUQhhB7EvgqqV6maclBNG6Dh
	 nqxCMReu5LQ62F0ay4Ubg3cpD6WYl5V2HBk2VSwDfcEo5aR6Q1FzeoGWpXmgYzwoDizWK
	 NOHmRHI1rKcHzpzbqpqPKaXlZJeB5E1d/utkrDLqBVAZ0fa6BkRVNH354SOuflUdovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667134;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=HG7+JIFMfvPQoVhbJh4EXykstvLhnwmKFrVemAxB8KY=;
	b=ECUBgOaEhR7DAIGdaiW23gpWG4+iMdHakEeHSMvngS05YF6o5FsfdYqAavPf0CRshL0f
	 dnUxmgv+ma6bgB4VneGrb3HyFCrAPv7RtI1QIeEM82cUBYtXyjFOucqYG6wChxrtfrAT7
	 v4rWenla5SOrCTyB5JEx2+8N4yZqhbAoILFgGAQkPS7J/D6ljQQ28yZhaFdXTOo8kB9EA
	 oWUG7spvomdsWNnZOT1C/qTPHEKYxPzydonx83WPhJ5yUoHgZxOTEwrpWSKwCKlZQ+x/G
	 p4OCIajIToYwz2BrEtAqGW3DcfHQ0fQBhGFNUoOeaQahYPLa1Si9Lj4jdKxM2DZRb6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=At1vxxTN;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D67606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 21:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=At1vxxTN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798667133; x=1830203133;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=HG7+JIFMfvPQoVhbJh4EXykstvLhnwmKFrVemAxB8KY=;
  b=At1vxxTNlDDK1DQSZ+KZ4dveasHyDGqKJjH/yCmAp+Gm04rlMa+BWONQ
   LKHzbCuBAtlnhgzU28jwnhbNkslpf6NNbSmP/i5NOlZ32TydOjhRfrPQ2
   lGzOfpUDFrC1Baf4o1HbaihAMOCB0byET5Brn5HYESTD1ErfWNCUVXHCo
   CVUXQPQCqY+zXz5HNix/NmyNIXK7nw4X8hUfJxjgeqyIaQl6jrMzCXtMw
   +S5UCJKr9eyfWWlRgcgvdkELhwNmxFFYH+UpByWq0RErYfaGg98KIBbDn
   VoHPdOTRlxhwpg+QagB93VvRenvdTzv8fe3IfWZr9q8qP9dwbJR9LU0sH
   Q==;
X-CSE-ConnectionGUID: 0TySW4kITN24j0Dn0YWt0A==
X-CSE-MsgGUID: q3gJ+nSGTBm6mL97H6niUg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7633694"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7633694"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 13:45:32 -0800
X-CSE-ConnectionGUID: YZN/S1i7SVGcyttW4gjGbA==
X-CSE-MsgGUID: BPJSn503TLKTrfgCLux0FQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20620355"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 30 Dec 2026 13:45:31 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj1U8-00000000043-3egl;
	Wed, 30 Dec 2026 21:45:28 +0000
Date: Wed, 30 Dec 2026 22:44:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] mm/ksm: use u64 for CPU time accounting in
 scan_time_advisor()
Message-ID: <20261230224254.xtKGsbxc-lkp@intel.com>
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

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261230085430.101682-1-hui.zhu@linux.dev>
References: <20261230085430.101682-1-hui.zhu@linux.dev>
TO: Hui Zhu <hui.zhu@linux.dev>
TO: David Hildenbrand <david@kernel.org>
TO: Xu Xin <xu.xin@linux.dev>
TO: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
TO: Stefan Roesch <shr@devkernel.io>
CC: Hui Zhu <zhuhui@kylinos.cn>

Hi Hui,

kernel test robot noticed the following build errors:

[auto build test ERROR on akpm-mm/mm-everything]

url:    https://github.com/intel-lab-lkp/linux/commits/Hui-Zhu/mm-ksm-use-u64-for-CPU-time-accounting-in-scan_time_advisor/20261230-165430
base:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-everything
patch link:    https://lore.kernel.org/r/20261230085430.101682-1-hui.zhu%40linux.dev
patch subject: [PATCH] mm/ksm: use u64 for CPU time accounting in scan_time_advisor()
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: arc-randconfig-2200-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230224254.xtKGsbxc-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230224254.xtKGsbxc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261230224254.xtKGsbxc-lkp@intel.com/

All errors (new ones prefixed by >>):

   arc-linux-ld: mm/ksm.o: in function `scan_time_advisor':
>> mm/ksm.c:430:(.text+0xd80): undefined reference to `__udivdi3'
>> arc-linux-ld: mm/ksm.c:430:(.text+0xd80): undefined reference to `__udivdi3'
>> arc-linux-ld: mm/ksm.c:432:(.text+0xdb0): undefined reference to `__udivdi3'
>> arc-linux-ld: mm/ksm.c:432:(.text+0xdb0): undefined reference to `__udivdi3'


vim +430 mm/ksm.c

4e5fa4f5eff66ac Stefan Roesch 2023-12-18  387  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  388  /*
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  389   * The scan time advisor is based on the current scan rate and the target
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  390   * scan rate.
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  391   *
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  392   *      new_pages_to_scan = pages_to_scan * (scan_time / target_scan_time)
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  393   *
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  394   * To avoid perturbations it calculates a change factor of previous changes.
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  395   * A new change factor is calculated for each iteration and it uses an
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  396   * exponentially weighted moving average. The new pages_to_scan value is
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  397   * multiplied with that change factor:
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  398   *
b6c46600bfb28b4 jianyun.gao   2025-09-29  399   *      new_pages_to_scan *= change factor
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  400   *
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  401   * The new_pages_to_scan value is limited by the cpu min and max values. It
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  402   * calculates the cpu percent for the last scan and calculates the new
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  403   * estimated cpu percent cost for the next scan. That value is capped by the
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  404   * cpu min and max setting.
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  405   *
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  406   * In addition the new pages_to_scan value is capped by the max and min
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  407   * limits.
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  408   */
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  409  static void scan_time_advisor(void)
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  410  {
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  411  	unsigned int cpu_percent;
b8ba104a59d80aa Hui Zhu       2026-12-30  412  	u64 cpu_time;
b8ba104a59d80aa Hui Zhu       2026-12-30  413  	u64 cpu_time_diff;
b8ba104a59d80aa Hui Zhu       2026-12-30  414  	u64 cpu_time_diff_ms;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  415  	unsigned long pages;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  416  	unsigned long per_page_cost;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  417  	unsigned long factor;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  418  	unsigned long change;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  419  	unsigned long last_scan_time;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  420  	unsigned long scan_time;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  421  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  422  	/* Convert scan time to seconds */
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  423  	scan_time = div_s64(ktime_ms_delta(ktime_get(), advisor_ctx.start_scan),
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  424  			    MSEC_PER_SEC);
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  425  	scan_time = scan_time ? scan_time : 1;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  426  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  427  	/* Calculate CPU consumption of ksmd background thread */
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  428  	cpu_time = task_sched_runtime(current);
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  429  	cpu_time_diff = cpu_time - advisor_ctx.cpu_time;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18 @430  	cpu_time_diff_ms = cpu_time_diff / 1000 / 1000;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  431  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  432  	cpu_percent = (cpu_time_diff_ms * 100) / (scan_time * 1000);
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  433  	cpu_percent = cpu_percent ? cpu_percent : 1;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  434  	last_scan_time = prev_scan_time(&advisor_ctx, scan_time);
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  435  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  436  	/* Calculate scan time as percentage of target scan time */
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  437  	factor = ksm_advisor_target_scan_time * 100 / scan_time;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  438  	factor = factor ? factor : 1;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  439  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  440  	/*
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  441  	 * Calculate scan time as percentage of last scan time and use
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  442  	 * exponentially weighted average to smooth it
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  443  	 */
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  444  	change = scan_time * 100 / last_scan_time;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  445  	change = change ? change : 1;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  446  	change = ewma(advisor_ctx.change, change);
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  447  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  448  	/* Calculate new scan rate based on target scan rate. */
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  449  	pages = ksm_thread_pages_to_scan * 100 / factor;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  450  	/* Update pages_to_scan by weighted change percentage. */
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  451  	pages = pages * change / 100;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  452  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  453  	/* Cap new pages_to_scan value */
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  454  	per_page_cost = ksm_thread_pages_to_scan / cpu_percent;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  455  	per_page_cost = per_page_cost ? per_page_cost : 1;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  456  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  457  	pages = min(pages, per_page_cost * ksm_advisor_max_cpu);
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  458  	pages = max(pages, per_page_cost * KSM_ADVISOR_MIN_CPU);
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  459  	pages = min(pages, ksm_advisor_max_pages_to_scan);
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  460  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  461  	/* Update advisor context */
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  462  	advisor_ctx.change = change;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  463  	advisor_ctx.scan_time = scan_time;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  464  	advisor_ctx.cpu_time = cpu_time;
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  465  
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  466  	ksm_thread_pages_to_scan = pages;
5088b49730afaaf Stefan Roesch 2023-12-18  467  	trace_ksm_advisor(scan_time, pages, cpu_percent);
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  468  }
4e5fa4f5eff66ac Stefan Roesch 2023-12-18  469  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
