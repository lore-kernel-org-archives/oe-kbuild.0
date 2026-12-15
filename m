Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336156;
	b=09+Kn7zVvSMx6lxWb2TKU14ZtPyyID/4msP7d7buIB6Nmn68lGjbRjFFtASbJwteViS8
	 Gs0ovoD2Q4cjP912XQntYvJ+bE/fO1PwXNDRX7F+EztInyXnxw3K3BMSyLUiqdu+12NRL
	 74+GD8EzAvdZdV3CgvcVHHa2o33Lh8s6aD4LUHbDUDLHoKE1DeaPegSjXblGZMiz2Qkeb
	 Mm2Tx3hi2ePCxAYVu4y7zNWKxHoWeNlsVXZ7ymMOSPArCYuxiY1jdYK+dFVbdrrow6oXf
	 L6H6WYgO0WIpFDT5dYgkV1iN8GUIPjyAZCjXlJ8oy5cM4hAy8adJgMB+3zzIxC0WBuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336156;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5XTRkBDgbkgjLQ84O9Y42jvUu0cDOtXuezw9/xTUVtE=;
	b=Kh0EulGbNEhNA46UXnCyu39utaqkKSJnFbRZ1/+QFdOqAlFbkoiASEjza0VieXI4Lp8x
	 6r859k8QPVyqrnp5WKzBT4NRDE6WlyEURAAgCd6lt+fqtMVmxM83J1ojC68WUtA2MIT94
	 Kb6GoEVHdlE150ZSsu2mohmzngfbr6ZPXqTI6+iNal2043RVWf0AbjPWvQhjGn9j6Bc/E
	 ow5pXsqso+RK18scgrCcNx94jmVD0Sw8sXFWWWqtSY4r0oY5q21x1V0X4MnK/byWFve37
	 7VkcSEnUICYZhglIVTp4QcXkQlDvIUFOXb1IXdWYDRs7OCvGe4LJAmEkM8tF3ix4jjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hnNaq5eX;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BE0606A329
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 12:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BE0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hnNaq5eX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797336156; x=1828872156;
  h=date:from:to:cc:subject:message-id;
  bh=5XTRkBDgbkgjLQ84O9Y42jvUu0cDOtXuezw9/xTUVtE=;
  b=hnNaq5eX/XcIHpW0HT6NIm2UE0vLqnzy0X/QeBz0BQc9/VWXwePz/HTU
   YxydCoVmTL11EZM47CNASXSVqBrC1ejCvlSfCCoCeSqbk/XvebtfPDZXD
   XsB/OnINFFlvjC5oUsQDu+JMaubo26vrw+Y/MFlsfiGjy+rjkeKRUVW9n
   588zB1Hmefr2vlmATxflZxl3XmAqw61mc9xnYngIsuCbwsXHV8eqSXA7C
   XvTHXcvUhcbW2wUViju9/6tF4fz60Ao1/y2WbxiNsiF8MSuPlu+6O9Qsz
   gPE4c8ASqgbSUjbvg8ficeRSwfOEfSLdxhqg+N21SM0CSZyHb3tMwMeMU
   g==;
X-CSE-ConnectionGUID: u5YnD3BpR/mpPfojuGmX9A==
X-CSE-MsgGUID: vO5zcPbZTJOGn89f2QeNdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6384069"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6384069"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:01:53 -0800
X-CSE-ConnectionGUID: xnvlrjYaSG+ahvjvwKKYcw==
X-CSE-MsgGUID: TamnmlhVSyK5q8ut1C5tYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16765950"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 15 Dec 2026 04:01:52 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdRE5-000000003J3-1KnZ;
	Tue, 15 Dec 2026 12:01:49 +0000
Date: Tue, 15 Dec 2026 13:01:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 35/39]
 kernel/cpu.c:3882 ctrlprep_target() error: we previously assumed 's->owned'
 could be null (see line 3857)
Message-ID: <20261215125041.zCqzvlVe-lkp@intel.com>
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
head:   83f98b953b03f1ea5a06ef1feca52db72fa3a87b
commit: 9c62fdf72f0a02b923cb94e92d245646e7b9abf6 [35/39] cpu/hotplug: record target wait causes and provide an optional NUMA seed control
:::::: branch date: 4 hours ago
:::::: commit date: 19 hours ago
config: x86_64-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215125041.zCqzvlVe-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261215125041.zCqzvlVe-lkp@intel.com/

smatch warnings:
kernel/cpu.c:3882 ctrlprep_target() error: we previously assumed 's->owned' could be null (see line 3857)
kernel/cpu.c:5379 owner_stage_init() error: we previously assumed 'b->ahead' could be null (see line 5374)

vim +3882 kernel/cpu.c

e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12  3847) 
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3848) /* The boot CPU holds the writer. This helper exclusively owns one offline target. */
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3849) static void __init ctrlprep_target(struct boot_stage *s)
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3850) {
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3851) 	unsigned int cpu = s->cpu;
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3852) 	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3853) 	enum cpuhp_state goal = CPUHP_BP_KICK_AP - 1;
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3854) 	int ret;
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3855) 
e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12  3856) 	s->prep_started = true;
1cf6f2debd7de77 Srivatsa S. Bhat (Microsoft  2026-12-10 @3857) 	if (s->owned)
1cf6f2debd7de77 Srivatsa S. Bhat (Microsoft  2026-12-10  3858) 		owner_prepare_mark(s, true, 0);
1cf6f2debd7de77 Srivatsa S. Bhat (Microsoft  2026-12-10  3859) 	else
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3860) 		ctrlprep_mark(s, CTRL_BEGIN, 0);
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3861) 	if (WARN_ON_ONCE(!cpu_present(cpu) || cpu_online(cpu) || st->state != CPUHP_OFFLINE)) {
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3862) 		ret = -EINVAL;
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3863) 		goto done;
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3864) 	}
e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12  3865) 	if (!s->early) {
e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12  3866) 		ret = PTR_ERR_OR_ZERO(cpuhp_reset_idle_stack(cpu));
e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12  3867) 		if (ret)
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3868) 			goto done;
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3869) 	}
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3870) 	WRITE_ONCE(st->boot_assets, &s->assets);
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3871) 	WRITE_ONCE(st->cohort, true);
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3872) 	WRITE_ONCE(st->ctrlprep, true);
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3873) 	cpuhp_set_state(cpu, st, goal);
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3874) #ifdef CONFIG_PROVE_LOCKING
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3875) 	if (cpu == prep_fail_cpu)
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3876) 		st->fail = CPUHP_TIMERS_PREPARE;
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3877) #endif
e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12  3878) 	if (s->early) {
e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12  3879) 		struct boot_owner_target *t = &s->owned->targets[cpu];
e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12  3880) 
e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12  3881) 		scoped_guard(raw_spinlock_irqsave, &s->owned->shards[t->shard].lock)
e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12 @3882) 			owner_early_mark(s->owned, t, CPUHP_WAVE_PREPARE_BEGIN);
9c62fdf72f0a02b Srivatsa S. Bhat (Microsoft  2026-12-14  3883) 	} else if (s->owned && s->owned->times) {
9c62fdf72f0a02b Srivatsa S. Bhat (Microsoft  2026-12-14  3884) 		s->owned->times[cpu].formal = smp_boot_stamp();
e7b59eab2252147 Srivatsa S. Bhat (Microsoft  2026-12-12  3885) 	}
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3886) 	ret = cpuhp_invoke_callback_range(true, cpu, st, goal);
9c62fdf72f0a02b Srivatsa S. Bhat (Microsoft  2026-12-14  3887) 	if (s->owned && s->owned->times)
9c62fdf72f0a02b Srivatsa S. Bhat (Microsoft  2026-12-14  3888) 		s->owned->times[cpu].formal_end = smp_boot_stamp();
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3889) 	if (ret) {
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3890) 		cpuhp_reset_state(cpu, st, CPUHP_OFFLINE);
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3891) 		s->prep_undo = true;
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3892) 	}
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3893) 	WRITE_ONCE(st->ctrlprep, false);
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3894) 	WRITE_ONCE(st->boot_assets, NULL);
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3895) done:
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3896) 	s->prep_ret = ret;
1cf6f2debd7de77 Srivatsa S. Bhat (Microsoft  2026-12-10  3897) 	if (s->owned)
1cf6f2debd7de77 Srivatsa S. Bhat (Microsoft  2026-12-10  3898) 		owner_prepare_mark(s, false, ret);
1cf6f2debd7de77 Srivatsa S. Bhat (Microsoft  2026-12-10  3899) 	else
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3900) 		ctrlprep_mark(s, CTRL_END, ret);
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3901) }
8548b459381eae4 Srivatsa S. Bhat (Microsoft  2026-12-03  3902) 

:::::: The code at line 3882 was first introduced by commit
:::::: e7b59eab2252147ae4964987bb840a6d77099cdd cpu/hotplug: prepare and bind primaries and siblings before kick permission

:::::: TO: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
:::::: CC: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
