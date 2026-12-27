Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370891;
	b=Mq+Yr4K7KEYQXUjuq0d35foL5elnGH9EY3CjhMLIstfR9DYaeGHQd3VNIdUmanygzHdV
	 Lw0yRYIzm02RY3PQgnYnWx/D98o8IhkJOurOSqBqUQsOreZ0Tv1h/xGv2fF7FXsyRNQJc
	 fUq2/rVcicQANUZGkadgRtFgkezbLXFwH4rwXnB1Ypry2+HFniXecPwJU7YyGZiIwcZij
	 +2xgz1YsEQZ+7OXfxAqT2ttdtMhnEqVP/pam03UwdJuhlPW+AiPmFh68T9SMKJi+FSKdw
	 0ha6NPesvmEOjpPQ3IlsLj4TIVtNSS2edTwnZ+MgfTzLqDuIPDWe1RbO83hMD8VkU6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370891;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5jZ9BQ7blBWAxkqycr4YO4ecV2z/7q9JOC7SsXHTuIc=;
	b=yvSBgJHs2hpTIHdIIToG83IPNcPpg8+OaZRTHyx86lb3VntJImaPR8+uMQHDJRjo0ZAP
	 QNr08w3VtOKFsT166UAgYf1GcPxoGY+Kg8fsqr9bn8dxwXhrHyTM54C0A2gC8dyJM1xhw
	 Wmx53z8YkcGXR3ba0fHP/rZkcxjzPL/Pn64LcvtbIuuqi7ikqUXOgQxoG5J4MLq5X97Uo
	 js94XxKkEw7oGzzq85nn8hk8URzeaD6Fu9F+SwhqtHeq0CYRxfI8L6GZU5KKGkGEWQVWp
	 SR0x4Q0gdfv2J7sPCr/sHJVWt/Qa4a35pUbF4ql7bXDADHeSXJqzbbTaGixPAPo59tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jt2LvAq7;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592CB606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 11:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 592CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jt2LvAq7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798370890; x=1829906890;
  h=date:from:to:cc:subject:message-id;
  bh=5jZ9BQ7blBWAxkqycr4YO4ecV2z/7q9JOC7SsXHTuIc=;
  b=Jt2LvAq7PgRKM53jOh8pFJuuC13E7cv0Krv3uvltkgzN1jPV2u/Hv3uc
   45yfC65zj1tiODobGDncBQWaGNLXPrr0f9LYGcXqsLImF2R3augtCgj0Q
   OYix1N54ft6hnbg4a9u+48iYWecS6yctl2DVptFvYuzCyvaoVtDYnYNpj
   7MIsStUKVn50kU6AYQCfS/4uReBFXZz2VseTRv2rY3snyOpFa2RrrehEW
   DpQxGDCEGRDAK4PSG4m5sDexEqw3pI5rDI3tiU9Rib2updaBS3jbgzKMF
   Q3APsmm9KWZBqAp+xz/3hashq8uS1zqt+L5llhES19XwcVPFkmABsUNzY
   A==;
X-CSE-ConnectionGUID: bYN2CuSGTs6NnzBMJd7zEw==
X-CSE-MsgGUID: rU8EvQKzQj2W0yT/Ci72Ow==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7364864"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7364864"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 03:21:51 -0800
X-CSE-ConnectionGUID: YkBqUSSoS8yeT3xFPEoEkQ==
X-CSE-MsgGUID: xUfTGS0XTay96ceLJDsamg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="19896747"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 27 Dec 2026 03:21:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhmJv-000000003M7-0hhE;
	Sun, 27 Dec 2026 11:21:47 +0000
Date: Sun, 27 Dec 2026 12:21:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [sj:damon-hack 189/241] mm/damon/core.c:2865
 damon_report_disable_cpu_cycle_sampling() warn: inconsistent returns 'global
 &damon_report_cpu_cycle_lock'.
Message-ID: <20261227121953.qdeFN83h-lkp@intel.com>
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
head:   3d77c109a9a184c4e0a94c8407243eccf2a391e0
commit: 0fa2941c323dac14086e19aa30cfe0f1190898d8 [189/241] mm/damon/core: implement damon_report_disable_cpu_cycle_sampling()
:::::: branch date: 11 hours ago
:::::: commit date: 11 hours ago
config: parisc-randconfig-2200-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227121953.qdeFN83h-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261227121953.qdeFN83h-lkp@intel.com/

New smatch warnings:
mm/damon/core.c:2865 damon_report_disable_cpu_cycle_sampling() warn: inconsistent returns 'global &damon_report_cpu_cycle_lock'.

Old smatch warnings:
include/linux/damon.h:1160 damon_rand() warn: always true condition '(span <= (~0)) => (0-u32max <= u32max)'

vim +2865 mm/damon/core.c

c6fb02a29030cc SJ Park 2026-12-26  2848  
c6fb02a29030cc SJ Park 2026-12-26  2849  void damon_report_disable_cpu_cycle_sampling(void)
c6fb02a29030cc SJ Park 2026-12-26  2850  {
0fa2941c323dac SJ Park 2026-12-26  2851  	struct perf_event *event;
0fa2941c323dac SJ Park 2026-12-26  2852  	unsigned int i;
0fa2941c323dac SJ Park 2026-12-26  2853  
0fa2941c323dac SJ Park 2026-12-26  2854  	mutex_lock(&damon_report_cpu_cycle_lock);
0fa2941c323dac SJ Park 2026-12-26  2855  	if (!damon_report_nr_cpu_cycle_perf_events)
0fa2941c323dac SJ Park 2026-12-26  2856  		return;
0fa2941c323dac SJ Park 2026-12-26  2857  	for (i = 0; i < damon_report_nr_cpu_cycle_perf_events; i++) {
0fa2941c323dac SJ Park 2026-12-26  2858  		event = damon_report_cpu_cycle_perf_events[i];
0fa2941c323dac SJ Park 2026-12-26  2859  		perf_event_disable(event);
0fa2941c323dac SJ Park 2026-12-26  2860  		perf_event_release_kernel(event);
0fa2941c323dac SJ Park 2026-12-26  2861  	}
0fa2941c323dac SJ Park 2026-12-26  2862  	kfree(damon_report_cpu_cycle_perf_events);
0fa2941c323dac SJ Park 2026-12-26  2863  	damon_report_cpu_cycle_perf_events = NULL;
0fa2941c323dac SJ Park 2026-12-26  2864  	damon_report_nr_cpu_cycle_perf_events = 0;
0fa2941c323dac SJ Park 2026-12-26 @2865  	mutex_unlock(&damon_report_cpu_cycle_lock);
c6fb02a29030cc SJ Park 2026-12-26  2866  }
c6fb02a29030cc SJ Park 2026-12-26  2867  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
