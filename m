Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863366;
	b=tQ2wCpzwLTc5bdqUDYOmFJqJg2eeeqCFSa89N+YWUSXaY/fHohmKma1a/+V6JLWlI2YZ
	 RbI3GfwDMEtLvpipCXSgAK/Up2hoLD1nKKHY1oloniIpcmLDM/6qK+TP58SvGCDW36U+v
	 kUi4nThKw90Kl36tqPt6zveLV2ZH10iha4Q8F0GppMSOHQpEz3MoxBD+FDOqcImrrFjNP
	 YQiOebk++gHTejRQnb5Y2DXv31zLCeNnc2g+RKjRTplgrhroWaTzU1r4fOUaqU0xxJz1e
	 7LC4X4STQ84L1IRkob7VrQvD8KVQvJhSJjm3xEn4sJWTPSQkaMfIhT8Om2Xn+qdibsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863366;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=9u85OSVUcJDq7VVPxAZxszM4BxKfDbgeIYZpTmbwsFc=;
	b=f2Etv4dQOOd+XINSAUSyCXQHVHgP4v6DVzZLbtgBry0XuEtubUBHvNHYLrtlvP6IPuP5
	 wKLYuRrOHmoVzNu5wkdRrKDrnxBeSve36mNAL0cuuE0Eg6P7Tcm3Hxt3lq2un7IMaHThA
	 yzALuOojYdhvCkBh5cyO8mC5SWsVAW1RA+aF384AU9xGAn8rNB7L1MHs4UXYAp69P9XnF
	 RJzYVcWenZnURS8q/HmraKDICRGHEhsRNqBwWSsIwLzvVMEAPjjTJNS8Qgowyspk0eolT
	 rnQeZTZZzSSnuNoiFWLhwsHoE59L3EuagVVhWbF8pbPlQC9Y3zAQltsCbjUBjX/Y9dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="dG4bBdH/";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1088E606A685
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 04:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1088E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dG4bBdH/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798863366; x=1830399366;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=9u85OSVUcJDq7VVPxAZxszM4BxKfDbgeIYZpTmbwsFc=;
  b=dG4bBdH/aLidh5S+Kif0eM0Swil6afQTlWeogJGknEZabu6/GysYA8Vp
   b74S7LbvR0kMpmM/4D3V0ohXBtDI+1bxqJ4OAN86BzNSoICmZwkNpRaBq
   UAIbQ65xpMzPSnJCLkShc6pjQ23kuO5QzG5MP/7Z6sAXwLZoIQAF06NuG
   SGPO76SOQzf1bGMcABMo3vjMHl77sYS/92rm+rVCw+OG4hXI/UaVj6A3l
   hDE9ElOv9NolSTIPCcseE9ndCJ5P5gvBLtLqnns5VuKUFtQJXB0IMUusf
   ppolxmexsHkPhThKdw4Fs/tuvvGc28vKXE7Rdv1qiamsKSVUr2KP/gn3J
   Q==;
X-CSE-ConnectionGUID: hak1v2UWTJ2E0HfDPVQklg==
X-CSE-MsgGUID: inJOtywyScGvZdq4oc3Pvg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7597553"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7597553"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 20:16:04 -0800
X-CSE-ConnectionGUID: TXNmwUV4RYe1UvJOYREqYg==
X-CSE-MsgGUID: keY6LVf9SdGl/XKLFgPtsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="22806950"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 01 Jan 2027 20:16:02 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjqXA-0000000018j-0JtM;
	Sat, 02 Jan 2027 04:16:00 +0000
Date: Sat, 2 Jan 2027 05:15:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v3 4/5] cgroup/rstat: Use per-CPU locks to build flush
 lists
Message-ID: <20270102050633.yQzBti1y-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261223165031.435143-5-zhouchuyi@bytedance.com>
References: <20261223165031.435143-5-zhouchuyi@bytedance.com>
TO: Chuyi Zhou <zhouchuyi@bytedance.com>
TO: tj@kernel.org
TO: hannes@cmpxchg.org
TO: mkoutny@suse.com
CC: shakeel.butt@linux.dev
CC: jp.kobryn@linux.dev
CC: yosry@kernel.org
CC: ast@kernel.org
CC: cgroups@vger.kernel.org
CC: bpf@vger.kernel.org
CC: Chuyi Zhou <zhouchuyi@bytedance.com>

Hi Chuyi,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9fabb76e333cde72b4b6de9ec15369399e1e3b1f]

url:    https://github.com/intel-lab-lkp/linux/commits/Chuyi-Zhou/cgroup-rstat-Factor-out-__css_rstat_flush/20261224-005027
base:   9fabb76e333cde72b4b6de9ec15369399e1e3b1f
patch link:    https://lore.kernel.org/r/20261223165031.435143-5-zhouchuyi%40bytedance.com
patch subject: [PATCH v3 4/5] cgroup/rstat: Use per-CPU locks to build flush lists
:::::: branch date: 9 days ago
:::::: commit date: 9 days ago
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102050633.yQzBti1y-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102050633.yQzBti1y-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/cgroup/rstat.c:422:1-20: css_rstat_flush_list() asserts ss_rstat_lock(head->ss) is held but lacks __must_hold(ss_rstat_lock(head->ss)) or __must_hold_shared(ss_rstat_lock(head->ss))
>> kernel/cgroup/rstat.c:421:1-20: css_rstat_flush_list() asserts &ss_backlog_cpu(head->ss,cpu)->lock is held but lacks __must_hold(&ss_backlog_cpu(head->ss,cpu)->lock) or __must_hold_shared(&ss_backlog_cpu(head->ss,cpu)->lock)
>> kernel/cgroup/rstat.c:308:1-20: css_rstat_updated_list() asserts &ss_backlog_cpu(root->ss,cpu)->lock is held but lacks __must_hold(&ss_backlog_cpu(root->ss,cpu)->lock) or __must_hold_shared(&ss_backlog_cpu(root->ss,cpu)->lock)

vim +422 kernel/cgroup/rstat.c

d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  283  
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  284  /**
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  285   * css_rstat_updated_list - build a list of updated css's to be flushed
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  286   * @root: root of the css subtree to traverse
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  287   * @cpu: target cpu
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  288   * Return: A singly linked list of css's to be flushed
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  289   *
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  290   * Walks the updated rstat_cpu tree on @cpu from @root.  During traversal,
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  291   * each returned css is unlinked from the updated tree.
041cd640b2f3c5 kernel/cgroup/stat.c  Tejun Heo              2017-09-25  292   *
041cd640b2f3c5 kernel/cgroup/stat.c  Tejun Heo              2017-09-25  293   * The only ordering guarantee is that, for a parent and a child pair
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  294   * covered by a given traversal, the child is before its parent in
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  295   * the list.
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  296   *
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  297   * Note that updated_children is self terminated and points to a list of
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  298   * child css's if not empty. Whereas updated_next is like a sibling link
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  299   * within the children list and terminated by the parent css. An exception
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  300   * here is the css root whose updated_next can be self terminated.
041cd640b2f3c5 kernel/cgroup/stat.c  Tejun Heo              2017-09-25  301   */
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  302  static struct cgroup_subsys_state *css_rstat_updated_list(
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  303  		struct cgroup_subsys_state *root, int cpu)
041cd640b2f3c5 kernel/cgroup/stat.c  Tejun Heo              2017-09-25  304  {
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  305  	struct css_rstat_cpu *rstatc = css_rstat_cpu(root, cpu);
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  306  	struct cgroup_subsys_state *head = NULL, *parent, *child;
041cd640b2f3c5 kernel/cgroup/stat.c  Tejun Heo              2017-09-25  307  
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24 @308  	lockdep_assert_held(&ss_backlog_cpu(root->ss, cpu)->lock);
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  309  
36df6e3dbd7e7b kernel/cgroup/rstat.c Shakeel Butt           2025-06-17  310  	css_process_update_tree(root->ss, cpu);
36df6e3dbd7e7b kernel/cgroup/rstat.c Shakeel Butt           2025-06-17  311  
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  312  	/* Return NULL if this subtree is not on-list */
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  313  	if (!rstatc->updated_next)
6af89c6ca71742 kernel/cgroup/rstat.c Shakeel Butt           2025-06-17  314  		return NULL;
041cd640b2f3c5 kernel/cgroup/stat.c  Tejun Heo              2017-09-25  315  
41b14b60d7ef0f kernel/cgroup/rstat.c Hari Kulendran         2026-12-21  316  	/* Unlink @root from its parent */
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  317  	parent = root->parent;
dc26532aed0ab2 kernel/cgroup/rstat.c Johannes Weiner        2021-04-29  318  	if (parent) {
41b14b60d7ef0f kernel/cgroup/rstat.c Hari Kulendran         2026-12-21  319  		struct cgroup_subsys_state **pprev = rstatc->updated_pprev;
41b14b60d7ef0f kernel/cgroup/rstat.c Hari Kulendran         2026-12-21  320  		struct cgroup_subsys_state *next = rstatc->updated_next;
041cd640b2f3c5 kernel/cgroup/stat.c  Tejun Heo              2017-09-25  321  
41b14b60d7ef0f kernel/cgroup/rstat.c Hari Kulendran         2026-12-21  322  		*pprev = next;
41b14b60d7ef0f kernel/cgroup/rstat.c Hari Kulendran         2026-12-21  323  		if (next != parent)
41b14b60d7ef0f kernel/cgroup/rstat.c Hari Kulendran         2026-12-21  324  			css_rstat_cpu(next, cpu)->updated_pprev = pprev;
dc26532aed0ab2 kernel/cgroup/rstat.c Johannes Weiner        2021-04-29  325  	}
9a9e97b2f1f27e kernel/cgroup/rstat.c Tejun Heo              2018-04-26  326  
dc26532aed0ab2 kernel/cgroup/rstat.c Johannes Weiner        2021-04-29  327  	rstatc->updated_next = NULL;
e76d28bdf9ba53 kernel/cgroup/rstat.c Waiman Long            2023-11-03  328  
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  329  	/* Push @root to the list first before pushing the children */
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  330  	head = root;
0cb2a4c62ac69b kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  331  	rstatc->flush_next = NULL;
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  332  	child = rstatc->updated_children;
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  333  	rstatc->updated_children = root;
d499fd418fa159 kernel/cgroup/rstat.c Waiman Long            2023-11-30  334  	if (child != root)
5da3bfa029d680 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  335  		head = css_rstat_push_children(head, child, cpu);
6af89c6ca71742 kernel/cgroup/rstat.c Shakeel Butt           2025-06-17  336  
e76d28bdf9ba53 kernel/cgroup/rstat.c Waiman Long            2023-11-03  337  	return head;
041cd640b2f3c5 kernel/cgroup/stat.c  Tejun Heo              2017-09-25  338  }
041cd640b2f3c5 kernel/cgroup/stat.c  Tejun Heo              2017-09-25  339  
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  340  /*
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  341   * A hook for bpf stat collectors to attach to and flush their stats.
a97915559f5c5f kernel/cgroup/rstat.c JP Kobryn              2025-04-03  342   * Together with providing bpf kfuncs for css_rstat_updated() and
a97915559f5c5f kernel/cgroup/rstat.c JP Kobryn              2025-04-03  343   * css_rstat_flush(), this enables a complete workflow where bpf progs that
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  344   * collect cgroup stats can integrate with rstat for efficient flushing.
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  345   *
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  346   * A static noinline declaration here could cause the compiler to optimize away
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  347   * the function. A global noinline declaration will keep the definition, but may
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  348   * optimize away the callsite. Therefore, __weak is needed to ensure that the
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  349   * call is still emitted, by telling the compiler that we don't know what the
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  350   * function might eventually be.
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  351   */
15fb6f2b6c4c3c kernel/cgroup/rstat.c Dave Marchevsky        2023-10-31  352  
15fb6f2b6c4c3c kernel/cgroup/rstat.c Dave Marchevsky        2023-10-31  353  __bpf_hook_start();
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  354  
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  355  __weak noinline void bpf_rstat_flush(struct cgroup *cgrp,
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  356  				     struct cgroup *parent, int cpu)
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  357  {
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  358  }
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  359  
15fb6f2b6c4c3c kernel/cgroup/rstat.c Dave Marchevsky        2023-10-31  360  __bpf_hook_end();
a319185be9f5ad kernel/cgroup/rstat.c Yosry Ahmed            2022-08-24  361  
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  362  /*
748922dcfabdd6 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  363   * Helper functions for locking.
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  364   *
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  365   * This makes it easier to diagnose locking issues and contention in
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  366   * production environments.  The parameter @cpu_in_loop indicate lock
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  367   * was released and re-taken when collection data from the CPUs. The
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  368   * value -1 is used when obtaining the main lock else this is the CPU
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  369   * number processed last.
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  370   */
a97915559f5c5f kernel/cgroup/rstat.c JP Kobryn              2025-04-03  371  static inline void __css_rstat_lock(struct cgroup_subsys_state *css,
a97915559f5c5f kernel/cgroup/rstat.c JP Kobryn              2025-04-03  372  		int cpu_in_loop)
748922dcfabdd6 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  373  	__acquires(ss_rstat_lock(css->ss))
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  374  {
a97915559f5c5f kernel/cgroup/rstat.c JP Kobryn              2025-04-03  375  	struct cgroup *cgrp = css->cgroup;
748922dcfabdd6 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  376  	spinlock_t *lock;
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  377  	bool contended;
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  378  
748922dcfabdd6 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  379  	lock = ss_rstat_lock(css->ss);
748922dcfabdd6 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  380  	contended = !spin_trylock_irq(lock);
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  381  	if (contended) {
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  382  		trace_cgroup_rstat_lock_contended(cgrp, cpu_in_loop, contended);
748922dcfabdd6 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  383  		spin_lock_irq(lock);
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  384  	}
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  385  	trace_cgroup_rstat_locked(cgrp, cpu_in_loop, contended);
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  386  }
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  387  
a97915559f5c5f kernel/cgroup/rstat.c JP Kobryn              2025-04-03  388  static inline void __css_rstat_unlock(struct cgroup_subsys_state *css,
a97915559f5c5f kernel/cgroup/rstat.c JP Kobryn              2025-04-03  389  				      int cpu_in_loop)
748922dcfabdd6 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  390  	__releases(ss_rstat_lock(css->ss))
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  391  {
a97915559f5c5f kernel/cgroup/rstat.c JP Kobryn              2025-04-03  392  	struct cgroup *cgrp = css->cgroup;
748922dcfabdd6 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  393  	spinlock_t *lock;
a97915559f5c5f kernel/cgroup/rstat.c JP Kobryn              2025-04-03  394  
748922dcfabdd6 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  395  	lock = ss_rstat_lock(css->ss);
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  396  	trace_cgroup_rstat_unlock(cgrp, cpu_in_loop, false);
748922dcfabdd6 kernel/cgroup/rstat.c JP Kobryn              2025-05-14  397  	spin_unlock_irq(lock);
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  398  }
fc29e04ae1ad4c kernel/cgroup/rstat.c Jesper Dangaard Brouer 2024-04-16  399  
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  400  /*
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  401   * Skip this CPU if it has nothing to flush. Use the sequence counter
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  402   * to detect a concurrent flush even when the backlog is empty and
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  403   * the target css is off the update tree.
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  404   */
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  405  static bool css_rstat_can_skip_cpu(struct rstat_backlog *backlog,
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  406  				   struct css_rstat_cpu *rstatc)
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  407  {
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  408  	unsigned int seq;
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  409  
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  410  	return raw_seqcount_try_begin(&backlog->seq, seq) &&
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  411  	       llist_empty(&backlog->lhead) &&
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  412  	       !READ_ONCE(rstatc->updated_next) &&
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  413  	       !read_seqcount_retry(&backlog->seq, seq);
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  414  }
6ec1d8757598fa kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  415  
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  416  static void css_rstat_flush_list(struct cgroup_subsys_state *head, int cpu)
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  417  {
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  418  	bool is_self = css_is_self(head);
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  419  	struct cgroup_subsys_state *pos;
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  420  
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24 @421  	lockdep_assert_held(&ss_backlog_cpu(head->ss, cpu)->lock);
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24 @422  	lockdep_assert_held(ss_rstat_lock(head->ss));
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  423  
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  424  	for (pos = head; pos; pos = css_rstat_cpu(pos, cpu)->flush_next) {
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  425  		if (is_self) {
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  426  			cgroup_base_stat_flush(pos->cgroup, cpu);
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  427  			bpf_rstat_flush(pos->cgroup,
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  428  					cgroup_parent(pos->cgroup), cpu);
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  429  		} else {
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  430  			pos->ss->css_rstat_flush(pos, cpu);
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  431  		}
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  432  	}
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  433  }
c86ec3a4afecba kernel/cgroup/rstat.c Chuyi Zhou             2026-12-24  434  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
