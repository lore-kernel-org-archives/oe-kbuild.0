Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800890;
	b=WVI+3+j0zb+JbxzLMPFc5O/7fzbYDR1BGIxsrTDQn7sBiyWVx7qFin5fkIFRs9o3rT1t
	 EmrMyVk8dcBWlIMgK629TMeIyziMzBoAOjDSPOXFOGo6+I9AOiGqOpG4v2JTblTCG/+WS
	 EjB3XIxzRlVkHIoD64+iDlHALz/r0KpE+TQcpO7FKGhmUc/i64HuOyTmJUqg/9xY9lfHB
	 Dl6wc7j9/HCfCCxq5cUf90E/vQI1/HYeR/I+BOUTSgmDWHohVsqx0h2sT0VKbvCNi4HO/
	 1zxA4HOJvPDNIWxiXSCEbuM4eElZZePKCB3R8n49QtiVvQZ/Bab1IyjCkBGguSlhJUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800890;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UshYcbS8y5vqkWh/gk8WKuQiG+DUZelwlWurL7KkbZ8=;
	b=bqbsheWL0V0OU3TYIWHlIp1sdeFczNB/YXl5Ah7rurcNWh5hABfTbHeWshvA3mCXaCKw
	 r3uFkcabbq/hFjQWxJM8CLql1UEMc18dlAyX4Xbpcz0CH8O41EJYdwVEQCDb3o/M50Vmf
	 sObR+f0lfUxi0NSu0HFqxqbQHHi21HpffVK3dYFd1iv/XPkXR4ZLQn3sO05KlxHwIp7ZI
	 gMto3h0IlR+68n3pnlfV4VXBZMwf2vSLN1wXHzRhw7Af+rxwXETsR0qUnA19vMTnAuCw8
	 QFay7dutMssn9vqIdqczX8+TKQ3wNRdp4ez4SLuLJhpLqwq/dVzDGRAuD+JY/oBKDIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nFu7Kxs4;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DDD606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7DDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nFu7Kxs4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798800888; x=1830336888;
  h=date:from:to:cc:subject:message-id;
  bh=UshYcbS8y5vqkWh/gk8WKuQiG+DUZelwlWurL7KkbZ8=;
  b=nFu7Kxs4Ijyi1CIeppr907hywg1R9Li3KMcpwHL7TtOe5DLQo+fPQHFM
   lD4lPAXBjTt6imSUr0j0C8QzPrmRT5zTqTIzbhNgOnJz22fFLYg5TIqcl
   a/sDuIeoXgDAwJaA1aXS9hBDxEPxcpAuoYypFa9mMWp1OcyEvoXjyhP1/
   v9d9oXjnFIQWM/0tmPaHJb1ww4O5YQAd9MiPCxJshFnmjuT2147be3Mtn
   G0IWjt+7LJ5exta3r9NJUbJ1Kp5P4xkP8qJ8fHNbt+fqnXnViUBCsSS5J
   mFjiXbZrWkhq+W2sWn7UOP7PYEOwM73PzJip17k3odU+VbGjpce/W/GIP
   Q==;
X-CSE-ConnectionGUID: hne0iyU/T9iF71VoDxp1og==
X-CSE-MsgGUID: r+JfAYKKSsaOwENHlsWoXA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7685938"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7685938"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 02:54:48 -0800
X-CSE-ConnectionGUID: 9aZ+nYqDToGx/paGzFWuSA==
X-CSE-MsgGUID: tssFlX0pRqWHuqtKWNUBWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="12611572"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Jan 2027 02:54:47 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjaHU-000000000v5-3cW0;
	Fri, 01 Jan 2027 10:54:44 +0000
Date: Fri, 01 Jan 2027 11:54:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [sj:damon-hack 230/249] mm/damon/sysfs.c:3262
 damon_report_disable_cpu_cycle_sampling() warn: inconsistent returns 'global
 &damon_report_cpu_cycle_lock'.
Message-ID: <20270101114737.mePkopcS-lkp@intel.com>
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
TO: SJ Park <sj@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
head:   8f058a6810c28c0cfc08054f93ce4ba8691e60ba
commit: 75fb6ebcfb39a7c1f21b7e7cb3b542c201ffc500 [230/249] mm/damon: move perf event handling from core to sysfs
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: hexagon-randconfig-2200-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101114737.mePkopcS-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270101114737.mePkopcS-lkp@intel.com/

smatch warnings:
mm/damon/sysfs.c:3262 damon_report_disable_cpu_cycle_sampling() warn: inconsistent returns 'global &damon_report_cpu_cycle_lock'.

vim +3262 mm/damon/sysfs.c

75fb6ebcfb39a7c SJ Park 2026-12-27  3245  
75fb6ebcfb39a7c SJ Park 2026-12-27  3246  static __maybe_unused void damon_report_disable_cpu_cycle_sampling(void)
75fb6ebcfb39a7c SJ Park 2026-12-27  3247  {
75fb6ebcfb39a7c SJ Park 2026-12-27  3248  	struct perf_event *event;
75fb6ebcfb39a7c SJ Park 2026-12-27  3249  	unsigned int i;
75fb6ebcfb39a7c SJ Park 2026-12-27  3250  
75fb6ebcfb39a7c SJ Park 2026-12-27  3251  	mutex_lock(&damon_report_cpu_cycle_lock);
75fb6ebcfb39a7c SJ Park 2026-12-27  3252  	if (!damon_report_nr_cpu_cycle_perf_events)
75fb6ebcfb39a7c SJ Park 2026-12-27  3253  		return;
75fb6ebcfb39a7c SJ Park 2026-12-27  3254  	for (i = 0; i < damon_report_nr_cpu_cycle_perf_events; i++) {
75fb6ebcfb39a7c SJ Park 2026-12-27  3255  		event = damon_report_cpu_cycle_perf_events[i];
75fb6ebcfb39a7c SJ Park 2026-12-27  3256  		perf_event_disable(event);
75fb6ebcfb39a7c SJ Park 2026-12-27  3257  		perf_event_release_kernel(event);
75fb6ebcfb39a7c SJ Park 2026-12-27  3258  	}
75fb6ebcfb39a7c SJ Park 2026-12-27  3259  	kfree(damon_report_cpu_cycle_perf_events);
75fb6ebcfb39a7c SJ Park 2026-12-27  3260  	damon_report_cpu_cycle_perf_events = NULL;
75fb6ebcfb39a7c SJ Park 2026-12-27  3261  	damon_report_nr_cpu_cycle_perf_events = 0;
75fb6ebcfb39a7c SJ Park 2026-12-27 @3262  	mutex_unlock(&damon_report_cpu_cycle_lock);
75fb6ebcfb39a7c SJ Park 2026-12-27  3263  }
75fb6ebcfb39a7c SJ Park 2026-12-27  3264  #endif	/* CONFIG_PERF_EVENTS */
75fb6ebcfb39a7c SJ Park 2026-12-27  3265  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
