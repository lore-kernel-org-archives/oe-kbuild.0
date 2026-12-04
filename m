Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361101;
	b=aXq8Wf4TL1i+UFPmoBoPRlYfarCZQRICS03kXePCz1atl0StoNERxZ0EHtl8fkymtTyd
	 /adpq9pPlJ+f4gHJfX6Cqo5n295vTxeKRC11/GUZ+Dlw+jBEL1s4Ydqvs5kJ0iwW12rNZ
	 aLhbQf4q/cy1c0OiZbFv9py7Rofo3cOBTI/mfIZNrFeqENOT73rKkyofi4ANtrmkIroI9
	 NQb6zsJWcpQXmH4/AIL/h0VcC+0aeHqI3BT9e4gRNuYqlWbPYgoLwBpQOBMACbXbPEpHu
	 dq/wQP68/J5HPYqTf4+rwxOB4fDU35e4JqP/d4BMXU44XjO5Zd3n4r7Xb/1HPV9NcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361101;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kZSzIVWliReWy1G4rNZwLwF5IWrQR91EvDpfMMjaT1U=;
	b=M1sRr1Vap7nsmwpOm2hJtYk7QECVOnWsSOTjs29iAcYDK6QALaOBg4R3yErS0/VwMXQg
	 TcxvYR54Hr0z8hpsSxSW4yp47RUL/PERgLcSqA4+VV+i9sMYd+I0Mhu4yOFbNu11g/V0q
	 SgR3GL9YLl7Xm5/AOEPHUQnWwGwlwh9ZFVKSqC6KqmlC/0eZTNulqyBN+XqetlDvQHBbi
	 CojXxROEuZAFV9MZetVDPjaKrsALU0E6Of9BJXYYRhyUknGMU7D+r/J76nOd8YC78vt7/
	 LndhteNGevRtvIEn0u0lLeYLzSmv2OKJ9OI0pTxg0F7Zessjhm8/aLx80ZCd8nwOHrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JDlCBRTt;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F48606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 05:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F48606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JDlCBRTt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796361101; x=1827897101;
  h=date:from:to:cc:subject:message-id;
  bh=kZSzIVWliReWy1G4rNZwLwF5IWrQR91EvDpfMMjaT1U=;
  b=JDlCBRTtexG2uJV++fPvn4NWFS4hDeOGGK6S7/CfwUPlr5wQ8ZIR0TKi
   1Y5KLSA+t0CxUy9v5ORW8xbkWHfOm0NVs2A+aHilO2PUZu4BBonlbSG+c
   jdgiegszRlBMAcjEX7GDQyK/ujkzHOGpEp7+BwZfP8A8qFLFt2P7OiPcO
   CGoe06xb84aXfFg8oQhpxgMCk9qK9ArYTMusxTkJtnpNXp3JvKZ1or6UU
   tW3y90HHm1MjqF8XNhsR+iXOSdy3SaY6XGDbCmuoKru/tAFrr7POEBWP6
   nGIeL3FvziBxSonNe059cssIa2bg7h2cV5dN4QpwrjmtZt32/N2r1dNwg
   A==;
X-CSE-ConnectionGUID: VDIUXnC6QDqxigJ2HRY9OQ==
X-CSE-MsgGUID: 2hrx8X9oSoSDgDSt3YzuLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5314735"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5314735"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:11:40 -0800
X-CSE-ConnectionGUID: p9G8SZCARU2Np4pSNzHpZw==
X-CSE-MsgGUID: UnI38MtRS+qINUGjFFOarw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14297147"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 21:11:39 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLa5-000000004B8-0McM;
	Fri, 04 Dec 2026 05:11:37 +0000
Date: Fri, 04 Dec 2026 06:11:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [paulmckrcu:dev 27/45] kernel/rcu/srcutree.c:1802
 srcu_expedited_fastpath() warn: inconsistent returns '&sup->srcu_cb_mutex'.
Message-ID: <20261204060905.yQweoe6H-lkp@intel.com>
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
commit: 4d6bfbe56520fd9a7cfef0441160265fe52bf8ce [27/45] srcu: Try idle expedited GPs in the caller
:::::: branch date: 5 hours ago
:::::: commit date: 5 hours ago
config: s390-randconfig-2200-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204060905.yQweoe6H-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261204060905.yQweoe6H-lkp@intel.com/

smatch warnings:
kernel/rcu/srcutree.c:1802 srcu_expedited_fastpath() warn: inconsistent returns '&sup->srcu_cb_mutex'.
kernel/rcu/srcutree.c:1802 srcu_expedited_fastpath() warn: inconsistent returns '&sup->srcu_gp_mutex'.

vim +1802 kernel/rcu/srcutree.c

dad81a2026841b Paul E. McKenney 2017-03-25  1713  
dad81a2026841b Paul E. McKenney 2017-03-25  1714  /*
4d6bfbe56520fd Kunwu Chan       2026-12-02  1715   * Try one reader-free GP without waiting for mutexes or readers.
4d6bfbe56520fd Kunwu Chan       2026-12-02  1716   * Take both mutexes before GP start to exclude an older callback tail.
4d6bfbe56520fd Kunwu Chan       2026-12-02  1717   * Disable preemption across both mutexes to keep the GP moving.
4d6bfbe56520fd Kunwu Chan       2026-12-02  1718   */
4d6bfbe56520fd Kunwu Chan       2026-12-02  1719  static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
4d6bfbe56520fd Kunwu Chan       2026-12-02  1720  {
4d6bfbe56520fd Kunwu Chan       2026-12-02  1721  	unsigned long cookie, flags;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1722  	int cpu;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1723  	int ss_state;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1724  	struct srcu_usage *sup = ssp->srcu_sup;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1725  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1726  	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
4d6bfbe56520fd Kunwu Chan       2026-12-02  1727  	    (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
4d6bfbe56520fd Kunwu Chan       2026-12-02  1728  		return false;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1729  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1730  	/* Pending callbacks are a hint to use the worker. */
4d6bfbe56520fd Kunwu Chan       2026-12-02  1731  	for_each_possible_cpu(cpu)
4d6bfbe56520fd Kunwu Chan       2026-12-02  1732  		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
4d6bfbe56520fd Kunwu Chan       2026-12-02  1733  			return false;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1734  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1735  	/* Reader hint. Ordered scans follow GP start. */
4d6bfbe56520fd Kunwu Chan       2026-12-02  1736  	if (srcu_readers_active(ssp))
4d6bfbe56520fd Kunwu Chan       2026-12-02  1737  		return false;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1738  	cookie = get_state_synchronize_srcu(ssp);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1739  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1740  	preempt_disable();
4d6bfbe56520fd Kunwu Chan       2026-12-02  1741  	if (!mutex_trylock(&sup->srcu_gp_mutex))
4d6bfbe56520fd Kunwu Chan       2026-12-02  1742  		goto out_preempt;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1743  	if (!mutex_trylock(&sup->srcu_cb_mutex))
4d6bfbe56520fd Kunwu Chan       2026-12-02  1744  		goto out_gp;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1745  	raw_spin_lock_irqsave_rcu_node(sup, flags);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1746  	if (poll_state_synchronize_srcu(ssp, cookie)) {
4d6bfbe56520fd Kunwu Chan       2026-12-02  1747  		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1748  		mutex_unlock(&sup->srcu_cb_mutex);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1749  		mutex_unlock(&sup->srcu_gp_mutex);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1750  		preempt_enable();
4d6bfbe56520fd Kunwu Chan       2026-12-02  1751  		return true;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1752  	}
4d6bfbe56520fd Kunwu Chan       2026-12-02  1753  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1754  	ss_state = smp_load_acquire(&sup->srcu_size_state); /* See init_srcu_struct_nodes(). */
4d6bfbe56520fd Kunwu Chan       2026-12-02  1755  	/* Keep per-CPU sequence maintenance in the normal driver. */
4d6bfbe56520fd Kunwu Chan       2026-12-02  1756  	if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) != SRCU_STATE_IDLE ||
4d6bfbe56520fd Kunwu Chan       2026-12-02  1757  	    ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
4d6bfbe56520fd Kunwu Chan       2026-12-02  1758  	    !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
4d6bfbe56520fd Kunwu Chan       2026-12-02  1759  	    (ss_state != SRCU_SIZE_SMALL && ss_state != SRCU_SIZE_BIG)) {
4d6bfbe56520fd Kunwu Chan       2026-12-02  1760  		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1761  		goto out_cb;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1762  	}
4d6bfbe56520fd Kunwu Chan       2026-12-02  1763  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1764  	smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_funnel_gp_start(). */
4d6bfbe56520fd Kunwu Chan       2026-12-02  1765  	WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1766  	srcu_gp_start(ssp);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1767  	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1768  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1769  	/* Match the scan and flip order in srcu_advance_state(). */
4d6bfbe56520fd Kunwu Chan       2026-12-02  1770  	if (!srcu_readers_inactive_check(ssp))
4d6bfbe56520fd Kunwu Chan       2026-12-02  1771  		goto out_reschedule;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1772  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1773  	srcu_flip(ssp);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1774  	raw_spin_lock_irqsave_rcu_node(sup, flags);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1775  	rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1776  	sup->srcu_n_exp_nodelay = 0;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1777  	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1778  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1779  	if (!srcu_readers_inactive_check(ssp))
4d6bfbe56520fd Kunwu Chan       2026-12-02  1780  		goto out_reschedule;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1781  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1782  	/*
4d6bfbe56520fd Kunwu Chan       2026-12-02  1783  	 * Contention can set ALLOC during a SMALL GP. Both states queue
4d6bfbe56520fd Kunwu Chan       2026-12-02  1784  	 * callbacks on the boot CPU. Leave allocation to the worker.
4d6bfbe56520fd Kunwu Chan       2026-12-02  1785  	 */
4d6bfbe56520fd Kunwu Chan       2026-12-02  1786  	__srcu_gp_end(ssp, false, ss_state);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1787  	preempt_enable();
4d6bfbe56520fd Kunwu Chan       2026-12-02  1788  	return poll_state_synchronize_srcu(ssp, cookie);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1789  
4d6bfbe56520fd Kunwu Chan       2026-12-02  1790  out_reschedule:
4d6bfbe56520fd Kunwu Chan       2026-12-02  1791  	/*
4d6bfbe56520fd Kunwu Chan       2026-12-02  1792  	 * Hand off this GP before unlocking. The caller's callback
4d6bfbe56520fd Kunwu Chan       2026-12-02  1793  	 * may need another GP.
dad81a2026841b Paul E. McKenney 2017-03-25  1794  	 */
4d6bfbe56520fd Kunwu Chan       2026-12-02  1795  	irq_work_queue(&sup->irq_work);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1796  out_cb:
4d6bfbe56520fd Kunwu Chan       2026-12-02  1797  	mutex_unlock(&sup->srcu_cb_mutex);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1798  out_gp:
4d6bfbe56520fd Kunwu Chan       2026-12-02  1799  	mutex_unlock(&sup->srcu_gp_mutex);
4d6bfbe56520fd Kunwu Chan       2026-12-02  1800  out_preempt:
4d6bfbe56520fd Kunwu Chan       2026-12-02  1801  	preempt_enable();
4d6bfbe56520fd Kunwu Chan       2026-12-02 @1802  	return false;
4d6bfbe56520fd Kunwu Chan       2026-12-02  1803  }
4d6bfbe56520fd Kunwu Chan       2026-12-02  1804  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
