Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789060;
	b=N5pggYFPdHOk4YrPH6WNlUNuYfW441ceq2n/IZWwIzyQ3AUSpOLipWVhk9Q41bS2afyM
	 RfCrmZ+6zHlIqwLkNiQETShlUsqqtbukh5SOlMCljoiM71fHJaZAl7TOpKREZgwJZOLyb
	 W+MM+cErYETR3BiK6UsJNAkVlSWRXihw5rG4R8RBBddnIwfMTqFCC7SSm+jb1MtNhMNA+
	 jhjKhasKpAMs7qVjbcusRy9SFGw9IOBg9AvOE9C7kB+i1wtG0n4DXdWhstcfqP/NNbGm3
	 ofU2c95YnGXsSdRBjbxmLK/xQDMShXmnxKxjpGhLVnM6W7LX8OgNczqrzPN6MJbmdVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=q1xq9RTwD74p7IiqPmDIOmhr9Hr1rXqxL+oMNrQfYUg=;
	b=dk/bRVXrpdW8N4ytLqk/ih/XT0l7HBCyx/UI4mC1IATt+L8E19cyRBZXuYBnKkKki6dm
	 7VsG6Ejyr79eW9Uc02nJpXy/yj/7/wvCvdasAdN6OWRFQ7jKOyvor/6fmCqu3uNtckKsy
	 KJ+2ZCr0evBpSVbTSslBWd447THZ5D7zxtdicQwU9Hxn3l+1hriPY0Qr3aC9L/iuhwso+
	 tmoHcHLEkxAYA2zkI9UvFKANRh3T5sD2vNg0Jm+nhyh4QqzHY4n0P7H2PLYuXdPkBh9+5
	 SbztTN5VpThvehi2czQPakoM+qIfA0BGsgrelwPy2aYTrqFW8N2CkIcQQNPhyNx1vNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kn8UflHm;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0E7606A686
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 07:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A0E7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kn8UflHm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798789061; x=1830325061;
  h=date:from:to:cc:subject:message-id;
  bh=q1xq9RTwD74p7IiqPmDIOmhr9Hr1rXqxL+oMNrQfYUg=;
  b=Kn8UflHmqhtgB5p9BnGkO4YkDkKHR7Riws6Re+ZaJuhFWySFmQBrQwCA
   MNesyUZXoNGJE5UgKN40FeXHOkvfVgmDF4znmnrQPw+ZVYY7EMeFJmccn
   emba7PRjJW13Vqc8vsHpobnLVAHc3GXNrV8eVE1S5icqigHhzcUOxrEqG
   d3vn0RabW4uju0FB6qWMIcvjsSrdMU/P8vMwPKSL2uB0pOR4p6v25youv
   QiOvyOzlQkcym4XATlTSlZ+X3WLOPT/8cJRbiK2oUoWlq8PMdyhQYLdKJ
   aYZhiyZR7XxLpasE4vhia/Sv0KORVBTvZiyw/gBfBtYPLQIpHhUEWO/Ou
   g==;
X-CSE-ConnectionGUID: tjWQXgNLR8uSCOOc8HVMdg==
X-CSE-MsgGUID: DzfQADSRR1qrzrijjZrKSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7569179"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7569179"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:37:38 -0800
X-CSE-ConnectionGUID: WxE0FeNASkiBiV7YaUWJcA==
X-CSE-MsgGUID: DlF74gOgQkigLLXIblZvvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21081996"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 23:37:37 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjXCg-000000000ql-34oA;
	Fri, 01 Jan 2027 07:37:34 +0000
Date: Fri, 01 Jan 2027 08:37:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [zen:7.4/prjc 681/746] kernel/sched/alt_core.c:7248:58:
 sparse: sparse: incorrect type in argument 1 (different address spaces)
Message-ID: <20270101083114.lYN4OcSV-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: steven@liquorix.net

Hi Alfred,

First bad commit (maybe != root cause):

tree:   https://github.com/zen-kernel/zen-kernel 7.4/prjc
head:   6505a662fd774a42498cf79772805e51b3d10dba
commit: 43af57f0b72cbdb7c6b2f4bee4f2cb7b6b28b2d8 [681/746] sched/alt: [Sync] a5576ebce920 sched: Convert paravirt_steal to new static key APIs
:::::: branch date: 15 hours ago
:::::: commit date: 11 days ago
config: i386-randconfig-2300-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101083114.lYN4OcSV-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101083114.lYN4OcSV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270101083114.lYN4OcSV-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/sched/alt_core.c:114:1: sparse: sparse: symbol 'sched_cpu_topo_end_mask' was not declared. Should it be static?
   kernel/sched/alt_core.c:2539:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct const *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:2539:36: sparse:     expected struct task_struct const *p
   kernel/sched/alt_core.c:2539:36: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:5756:43: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *push_task @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:5756:43: sparse:     expected struct task_struct *push_task
   kernel/sched/alt_core.c:5756:43: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:3848:14: sparse: sparse: symbol 'nr_iowait_cpu' was not declared. Should it be static?
   kernel/sched/alt_core.c:3958:15: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:3958:15: sparse:    struct task_struct *
   kernel/sched/alt_core.c:3958:15: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:4052:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:4052:14: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:4052:14: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:4687:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *prev @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:4687:14: sparse:     expected struct task_struct *prev
   kernel/sched/alt_core.c:4687:14: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:5187:17: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:5187:17: sparse:    struct task_struct *
   kernel/sched/alt_core.c:5187:17: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:5613:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:5613:25: sparse:     expected struct task_struct *p
   kernel/sched/alt_core.c:5613:25: sparse:     got struct task_struct [noderef] __rcu *curr
>> kernel/sched/alt_core.c:7248:58: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *t @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:7248:58: sparse:     expected struct task_struct *t
   kernel/sched/alt_core.c:7248:58: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:7291:38: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:7291:38: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:7291:38: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1864:38: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1864:38: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:1864:38: sparse:    struct task_struct const *
   kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:1864:38: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1864:38: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:1864:38: sparse:    struct task_struct const *
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:3149:11: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:3150:27: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:3152:28: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:3152:28: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c: note: in included file (through kernel/sched/sched.h):
   kernel/sched/alt_sched.h:334:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct *
   kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:3971:35: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:3971:35: sparse:     expected struct task_struct *p
   kernel/sched/alt_core.c:3971:35: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:4391:42: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *skip @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:4391:42: sparse:     expected struct task_struct *skip
   kernel/sched/alt_core.c:4391:42: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:4523:34: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:4523:34: sparse:     expected struct task_struct *p
   kernel/sched/alt_core.c:4523:34: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_sched.h:334:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct *
   kernel/sched/alt_core.c:7247:31: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:7247:53: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:7252:30: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:7252:52: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:7253:46: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:7269:35: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *

vim +7248 kernel/sched/alt_core.c

fe2119c4b325cda Alfred Chen 2023-06-09  7229  
e40967808589f1e Alfred Chen 2026-01-02  7230  static void mm_cid_fixup_cpus_to_tasks(struct mm_struct *mm)
fe2119c4b325cda Alfred Chen 2023-06-09  7231  {
e40967808589f1e Alfred Chen 2026-01-02  7232  	unsigned int cpu;
fe2119c4b325cda Alfred Chen 2023-06-09  7233  
e40967808589f1e Alfred Chen 2026-01-02  7234  	/* Walk the CPUs and fixup all stale CIDs */
e40967808589f1e Alfred Chen 2026-01-02  7235  	for_each_possible_cpu(cpu) {
e40967808589f1e Alfred Chen 2026-01-02  7236  		struct mm_cid_pcpu *pcp = per_cpu_ptr(mm->mm_cid.pcpu, cpu);
e40967808589f1e Alfred Chen 2026-01-02  7237  		struct rq *rq = cpu_rq(cpu);
fe2119c4b325cda Alfred Chen 2023-06-09  7238  
e40967808589f1e Alfred Chen 2026-01-02  7239  		/* Remote access to mm::mm_cid::pcpu requires rq_lock */
e40967808589f1e Alfred Chen 2026-01-02  7240  		guard(rq_lock_irq)(rq);
e40967808589f1e Alfred Chen 2026-01-02  7241  		/* Is the CID still owned by the CPU? */
e40967808589f1e Alfred Chen 2026-01-02  7242  		if (cid_on_cpu(pcp->cid)) {
fe2119c4b325cda Alfred Chen 2023-06-09  7243  			/*
e40967808589f1e Alfred Chen 2026-01-02  7244  			 * If rq->curr has @mm, transfer it with the
e40967808589f1e Alfred Chen 2026-01-02  7245  			 * transition bit set. Otherwise drop it.
fe2119c4b325cda Alfred Chen 2023-06-09  7246  			 */
e40967808589f1e Alfred Chen 2026-01-02  7247  			if (rq->curr->mm == mm && rq->curr->mm_cid.active)
e40967808589f1e Alfred Chen 2026-01-02 @7248  				mm_cid_transit_to_task(rq->curr, pcp);
e40967808589f1e Alfred Chen 2026-01-02  7249  			else
e40967808589f1e Alfred Chen 2026-01-02  7250  				mm_drop_cid_on_cpu(mm, pcp);
fe2119c4b325cda Alfred Chen 2023-06-09  7251  
e40967808589f1e Alfred Chen 2026-01-02  7252  		} else if (rq->curr->mm == mm && rq->curr->mm_cid.active) {
e40967808589f1e Alfred Chen 2026-01-02  7253  			unsigned int cid = rq->curr->mm_cid.cid;
fe2119c4b325cda Alfred Chen 2023-06-09  7254  
cfd7999105f1481 Alfred Chen 2026-07-06  7255  			/*
cfd7999105f1481 Alfred Chen 2026-07-06  7256  			 * Set the transition bit only on a genuine task-owned
cfd7999105f1481 Alfred Chen 2026-07-06  7257  			 * CID. A running active task can legitimately have
cfd7999105f1481 Alfred Chen 2026-07-06  7258  			 * MM_CID_UNSET here: in per-CPU mode CIDs are assigned
cfd7999105f1481 Alfred Chen 2026-07-06  7259  			 * lazily on schedule-in, so the fork()/execve() window
cfd7999105f1481 Alfred Chen 2026-07-06  7260  			 * leaves the task active with no owned CID. Setting the
cfd7999105f1481 Alfred Chen 2026-07-06  7261  			 * transition bit on MM_CID_UNSET would later feed
cfd7999105f1481 Alfred Chen 2026-07-06  7262  			 * clear_bit() an out-of-bounds bit number via
cfd7999105f1481 Alfred Chen 2026-07-06  7263  			 * mm_cid_schedout(), so exclude it. A CPU-owned
cfd7999105f1481 Alfred Chen 2026-07-06  7264  			 * (MM_CID_ONCPU) CID is handled by the cid_on_cpu()
cfd7999105f1481 Alfred Chen 2026-07-06  7265  			 * branch above and never reaches here.
cfd7999105f1481 Alfred Chen 2026-07-06  7266  			 */
cfd7999105f1481 Alfred Chen 2026-07-06  7267  			if (cid != MM_CID_UNSET && !cid_in_transit(cid)) {
e40967808589f1e Alfred Chen 2026-01-02  7268  				cid = cid_to_transit_cid(cid);
e40967808589f1e Alfred Chen 2026-01-02  7269  				rq->curr->mm_cid.cid = cid;
e40967808589f1e Alfred Chen 2026-01-02  7270  				pcp->cid = cid;
e40967808589f1e Alfred Chen 2026-01-02  7271  			}
e40967808589f1e Alfred Chen 2026-01-02  7272  		}
e40967808589f1e Alfred Chen 2026-01-02  7273  	}
8ef70c2da3c19ca Alfred Chen 2026-02-09  7274  	mm_cid_complete_transit(mm, 0);
fe2119c4b325cda Alfred Chen 2023-06-09  7275  }
fe2119c4b325cda Alfred Chen 2023-06-09  7276  

:::::: The code at line 7248 was first introduced by commit
:::::: e40967808589f1ecef3a60c0ed4ed9787e0f9513 sched/mmcid/alt: Sync mainline mmcid code changes

:::::: TO: Alfred Chen <cchalpha@gmail.com>
:::::: CC: Alfred Chen <cchalpha@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
