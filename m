Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356232;
	b=nCaVy5/u4B/1HMnQi8MDs3VjH/xG6/9IJk+1M+2piYDxjcIDVWc2aGLZ/MPRUEiuNP2E
	 mLQIomdaXK+l+gXarbS9yYxKRfc8mazCM3xU0RBrbIcKJd7t4mDQLf7Sz4bw6ObWtJ+SV
	 xw2vsCNli9xPV0x0g+bxq2kjlHrCHnZtZXchL852pTGhpFsOINz2t5ZwgjUanW0X9oTz8
	 PhoHbiClY4Gxp+UM4lCV6ojpOKZtY44byBJCIeIhR76TVYinghYAL8MbAryns6AyhsANz
	 /JlfXKC2h7SrH/PC1P+/w6pTy9Z7UcqK3duCRe10y//uBgJQxRn3hmO/ziSxHQbAUDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356232;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=J4jbViquVewn3TmXvWzmQg4/HSwRTv2Gh6rAbRbEp7w=;
	b=dWo0GDNnytrQ6BrO1RhaNH/hWWbyaRgqRLIir5xYiJhwoqlpkowb2IeyUIE3XRFab+Ab
	 OGv/4ku2/IWQizokam4NgdUqifq+T84q+weHUy5alrEU/wG8Y4imyx1oEZP9iWHDTvoFX
	 sTr/NHkqcFguHMsDni6hPRWsxgQfewlgdV8e9gD0gQqFGqmMQotwUodplZpVdfD/nxdEi
	 r2lMjB0EqfMbYx/LnoGQU1mxP+1QdC1ZFy1cn9eB8IozUn4J8H0nUK/Z7/b08qIcMPrr0
	 IK8b+wIXLLZHrW9cHRX08k789MlhJrR2ZXbM5ShuE1SdGzPO8R7S0fveifGzuyD6Lyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="XeJe/Nba";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5451606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 03:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5451606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XeJe/Nba
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796356232; x=1827892232;
  h=date:from:to:cc:subject:message-id;
  bh=J4jbViquVewn3TmXvWzmQg4/HSwRTv2Gh6rAbRbEp7w=;
  b=XeJe/NbaRNgVARuQ+PSvoTyCCF396rUCVpIPn51D3z9Q5Ye7mDB6zYS1
   6YM4y1Nh89tB1liYomfpObeDU2uEJ+Zlm1CphZKW1hT3tP7NrXBovm4nJ
   akvlr0B5S+5TpOkN1/Xd53TYfbWwQyQeu4VjYwTzjvL+XxLEGzOZa1prc
   ckNQUPMiJPtyKVEoOhN/9ixFUN60NqjTPmBLEmBO8lzB/lgvbDV+PkIHv
   EbiEPUFlPaQlgRlFC/WdVeR3hHpK3njyUyNGAwWlCt5NacQiQAkSugDR8
   5Q63qyO34ZZK3M3f3RVvEuZU/oIJwQrjYN/it7nBZjNbAbqNNkZ9X3FgH
   A==;
X-CSE-ConnectionGUID: uYqZdqBRRMOcyCIl7FJk+Q==
X-CSE-MsgGUID: ByouYBnKS0Celgu+fjdQVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5235926"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5235926"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 19:50:31 -0800
X-CSE-ConnectionGUID: k5enUW/5Sxy8E8NSbKwnVg==
X-CSE-MsgGUID: BVOkYTV5TbmAiWHfiGFfPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14169972"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 19:49:39 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZKIi-000000004AM-1KUu;
	Fri, 04 Dec 2026 03:49:36 +0000
Date: Fri, 04 Dec 2026 04:49:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [paulmckrcu:dev 25/45] kernel/rcu/srcutree.c:1032
 __srcu_gp_end() warn: mixing irqsave and irq
Message-ID: <20261204044744.g723gsTX-lkp@intel.com>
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
TO: Kunwu Chan <kunwu.chan@gmail.com>
CC: "Paul E. McKenney" <paulmck@kernel.org>

tree:   https://github.com/paulmckrcu/linux dev
head:   bd3077e798e3587ef9aa91c6d8122ca2f0e08064
commit: 27d78ee5235ad852ea1dd497ba01b5884d76d405 [25/45] srcu: Move callback mutex acquisition to the GP end wrapper
:::::: branch date: 4 hours ago
:::::: commit date: 4 hours ago
config: s390-randconfig-2200-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204044744.g723gsTX-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261204044744.g723gsTX-lkp@intel.com/

smatch warnings:
kernel/rcu/srcutree.c:1032 __srcu_gp_end() warn: mixing irqsave and irq

vim +1032 kernel/rcu/srcutree.c

da915ad5cf25b5 Paul E. McKenney 2017-04-05   976  
da915ad5cf25b5 Paul E. McKenney 2017-04-05   977  /*
da915ad5cf25b5 Paul E. McKenney 2017-04-05   978   * Note the end of an SRCU grace period.  Initiates callback invocation
da915ad5cf25b5 Paul E. McKenney 2017-04-05   979   * and starts a new grace period if needed.
da915ad5cf25b5 Paul E. McKenney 2017-04-05   980   *
da915ad5cf25b5 Paul E. McKenney 2017-04-05   981   * The ->srcu_cb_mutex acquisition does not protect any data, but
da915ad5cf25b5 Paul E. McKenney 2017-04-05   982   * instead prevents more than one grace period from starting while we
da915ad5cf25b5 Paul E. McKenney 2017-04-05   983   * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
da915ad5cf25b5 Paul E. McKenney 2017-04-05   984   * array to have a finite number of elements.
da915ad5cf25b5 Paul E. McKenney 2017-04-05   985   */
27d78ee5235ad8 Kunwu Chan       2026-12-02   986  static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
da915ad5cf25b5 Paul E. McKenney 2017-04-05   987  {
4f2bfd9494a072 Neeraj Upadhyay  2022-07-01   988  	unsigned long cbdelay = 1;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   989  	bool cbs;
8ddbd8832d2546 Ildar Ismagilov  2018-01-31   990  	bool last_lvl;
c350c008297643 Paul E. McKenney 2017-05-03   991  	int cpu;
13fbbaefb0ac4e Kunwu Chan       2026-09-14   992  	unsigned long flags;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   993  	unsigned long gpseq;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   994  	int idx;
c7e88067c1ae89 Paul E. McKenney 2017-04-18   995  	unsigned long mask;
c350c008297643 Paul E. McKenney 2017-05-03   996  	struct srcu_data *sdp;
cbdc98e93efa7b Paul E. McKenney 2022-01-26   997  	unsigned long sgsne;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   998  	struct srcu_node *snp;
e2f638365dd628 Paul E. McKenney 2022-01-24   999  	int ss_state;
6c366522e10f2b Paul E. McKenney 2023-03-18  1000  	struct srcu_usage *sup = ssp->srcu_sup;
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1001  
27d78ee5235ad8 Kunwu Chan       2026-12-02  1002  	if (!is_atomic) {
27d78ee5235ad8 Kunwu Chan       2026-12-02  1003  		lockdep_assert_held(&sup->srcu_gp_mutex);
27d78ee5235ad8 Kunwu Chan       2026-12-02  1004  		lockdep_assert_held(&sup->srcu_cb_mutex);
27d78ee5235ad8 Kunwu Chan       2026-12-02  1005  	}
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1006  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1007  	/* End the current grace period. */
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1008  	raw_spin_lock_irqsave_rcu_node(sup, flags);
6c366522e10f2b Paul E. McKenney 2023-03-18  1009  	idx = rcu_seq_state(sup->srcu_gp_seq);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1010  	WARN_ON_ONCE(idx != SRCU_STATE_SCAN2);
e3d67186776286 Paul E. McKenney 2024-10-15  1011  	if (srcu_gp_is_expedited(ssp))
4f2bfd9494a072 Neeraj Upadhyay  2022-07-01  1012  		cbdelay = 0;
4f2bfd9494a072 Neeraj Upadhyay  2022-07-01  1013  
6c366522e10f2b Paul E. McKenney 2023-03-18  1014  	WRITE_ONCE(sup->srcu_last_gp_end, ktime_get_mono_fast_ns());
6c366522e10f2b Paul E. McKenney 2023-03-18  1015  	rcu_seq_end(&sup->srcu_gp_seq);
6c366522e10f2b Paul E. McKenney 2023-03-18  1016  	gpseq = rcu_seq_current(&sup->srcu_gp_seq);
6c366522e10f2b Paul E. McKenney 2023-03-18  1017  	if (ULONG_CMP_LT(sup->srcu_gp_seq_needed_exp, gpseq))
6c366522e10f2b Paul E. McKenney 2023-03-18  1018  		WRITE_ONCE(sup->srcu_gp_seq_needed_exp, gpseq);
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1019  	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
60df507b60919b Paul E. McKenney 2026-08-18  1020  	if (!is_atomic)
6c366522e10f2b Paul E. McKenney 2023-03-18  1021  		mutex_unlock(&sup->srcu_gp_mutex);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1022  	/* A new grace period can start at this point.  But only one. */
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1023  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1024  	/* Initiate callback invocation as needed. */
6c366522e10f2b Paul E. McKenney 2023-03-18  1025  	ss_state = smp_load_acquire(&sup->srcu_size_state);
41f899f18d0e1f Kunwu Chan       2026-09-07  1026  	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
7f24626d6dd844 Pingfan Liu      2022-10-31  1027  		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
7f24626d6dd844 Pingfan Liu      2022-10-31  1028  					cbdelay);
41f899f18d0e1f Kunwu Chan       2026-09-07  1029  	} else if (!is_atomic) {
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1030  		idx = rcu_seq_ctr(gpseq) % ARRAY_SIZE(snp->srcu_have_cbs);
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1031  		srcu_for_each_node_breadth_first(ssp, snp) {
175b45ed343a9c Paul E. McKenney 2026-03-14 @1032  			raw_spin_lock_irq_rcu_node(snp);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1033  			cbs = false;
6c366522e10f2b Paul E. McKenney 2023-03-18  1034  			last_lvl = snp >= sup->level[rcu_num_lvls - 1];
8ddbd8832d2546 Ildar Ismagilov  2018-01-31  1035  			if (last_lvl)
c69a00a12e26cf Paul E. McKenney 2022-01-25  1036  				cbs = ss_state < SRCU_SIZE_BIG || snp->srcu_have_cbs[idx] == gpseq;
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1037  			snp->srcu_have_cbs[idx] = gpseq;
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1038  			rcu_seq_set_state(&snp->srcu_have_cbs[idx], 1);
cbdc98e93efa7b Paul E. McKenney 2022-01-26  1039  			sgsne = snp->srcu_gp_seq_needed_exp;
cbdc98e93efa7b Paul E. McKenney 2022-01-26  1040  			if (srcu_invl_snp_seq(sgsne) || ULONG_CMP_LT(sgsne, gpseq))
7ff8b4502bc0f5 Paul E. McKenney 2019-12-22  1041  				WRITE_ONCE(snp->srcu_gp_seq_needed_exp, gpseq);
c69a00a12e26cf Paul E. McKenney 2022-01-25  1042  			if (ss_state < SRCU_SIZE_BIG)
c69a00a12e26cf Paul E. McKenney 2022-01-25  1043  				mask = ~0;
c69a00a12e26cf Paul E. McKenney 2022-01-25  1044  			else
c7e88067c1ae89 Paul E. McKenney 2017-04-18  1045  				mask = snp->srcu_data_have_cbs[idx];
c7e88067c1ae89 Paul E. McKenney 2017-04-18  1046  			snp->srcu_data_have_cbs[idx] = 0;
175b45ed343a9c Paul E. McKenney 2026-03-14  1047  			raw_spin_unlock_irq_rcu_node(snp);
a3883df3935e10 Paul E. McKenney 2017-05-09  1048  			if (cbs)
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1049  				srcu_schedule_cbs_snp(ssp, snp, mask, cbdelay);
994f706872e6ce Paul E. McKenney 2022-01-24  1050  		}
994f706872e6ce Paul E. McKenney 2022-01-24  1051  	}
c350c008297643 Paul E. McKenney 2017-05-03  1052  
c350c008297643 Paul E. McKenney 2017-05-03  1053  	/* Occasionally prevent srcu_data counter wrap. */
994f706872e6ce Paul E. McKenney 2022-01-24  1054  	if (!(gpseq & counter_wrap_check))
994f706872e6ce Paul E. McKenney 2022-01-24  1055  		for_each_possible_cpu(cpu) {
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1056  			sdp = per_cpu_ptr(ssp->sda, cpu);
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1057  			raw_spin_lock_irqsave_rcu_node(sdp, flags);
994f706872e6ce Paul E. McKenney 2022-01-24  1058  			if (ULONG_CMP_GE(gpseq, sdp->srcu_gp_seq_needed + 100))
c350c008297643 Paul E. McKenney 2017-05-03  1059  				sdp->srcu_gp_seq_needed = gpseq;
994f706872e6ce Paul E. McKenney 2022-01-24  1060  			if (ULONG_CMP_GE(gpseq, sdp->srcu_gp_seq_needed_exp + 100))
a35d13ec368661 Ildar Ismagilov  2018-01-31  1061  				sdp->srcu_gp_seq_needed_exp = gpseq;
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1062  			raw_spin_unlock_irqrestore_rcu_node(sdp, flags);
c350c008297643 Paul E. McKenney 2017-05-03  1063  		}
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1064  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1065  	/* Callback initiation done, allow grace periods after next. */
60df507b60919b Paul E. McKenney 2026-08-18  1066  	if (!is_atomic)
6c366522e10f2b Paul E. McKenney 2023-03-18  1067  		mutex_unlock(&sup->srcu_cb_mutex);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1068  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1069  	/* Start a new grace period if needed. */
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1070  	raw_spin_lock_irqsave_rcu_node(sup, flags);
6c366522e10f2b Paul E. McKenney 2023-03-18  1071  	gpseq = rcu_seq_current(&sup->srcu_gp_seq);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1072  	if (!rcu_seq_state(gpseq) &&
6c366522e10f2b Paul E. McKenney 2023-03-18  1073  	    ULONG_CMP_LT(gpseq, sup->srcu_gp_seq_needed)) {
60df507b60919b Paul E. McKenney 2026-08-18  1074  		WARN_ON_ONCE(ssp->srcu_reader_flavor & SRCU_READ_FLAVOR_ATOMIC);
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1075  		srcu_gp_start(ssp);
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1076  		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1077  		srcu_reschedule(ssp, 0);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1078  	} else {
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1079  		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1080  	}
e2f638365dd628 Paul E. McKenney 2022-01-24  1081  
378ee30c813edf Kunwu Chan       2026-09-11  1082  	/* Transition to big if needed, but never for atomic SRCU. */
378ee30c813edf Kunwu Chan       2026-09-11  1083  	if (ssp->srcu_reader_flavor == SRCU_READ_FLAVOR_ATOMIC && ss_state != SRCU_SIZE_SMALL) {
378ee30c813edf Kunwu Chan       2026-09-11  1084  		WARN_ON_ONCE(1);
378ee30c813edf Kunwu Chan       2026-09-11  1085  	} else if (ss_state != SRCU_SIZE_SMALL && ss_state != SRCU_SIZE_BIG) {
e2f638365dd628 Paul E. McKenney 2022-01-24  1086  		if (ss_state == SRCU_SIZE_ALLOC)
c69a00a12e26cf Paul E. McKenney 2022-01-25  1087  			init_srcu_struct_nodes(ssp, GFP_KERNEL);
e2f638365dd628 Paul E. McKenney 2022-01-24  1088  		else
6c366522e10f2b Paul E. McKenney 2023-03-18  1089  			smp_store_release(&sup->srcu_size_state, ss_state + 1);
e2f638365dd628 Paul E. McKenney 2022-01-24  1090  	}
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1091  }
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1092  

:::::: The code at line 1032 was first introduced by commit
:::::: 175b45ed343a9c547b5f45293d3ea08d38a7b6f4 srcu: Use raw spinlocks so call_srcu() can be used under preempt_disable()

:::::: TO: Paul E. McKenney <paulmck@kernel.org>
:::::: CC: Boqun Feng <boqun@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
