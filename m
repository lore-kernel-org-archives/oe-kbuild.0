Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573832;
	b=TvIwYv92/InJfcuzRw7A7c2Hkb3JTpQvBTh+yjvLvsOfAC+OOZCaZy0Scle3/NNJq1Ge
	 iIypHorXTrKAqqX1gglwEatC9xJSwMl61r8QN8Ryg53q6DyaMI7tv8DwjYkUaOVsjdqU6
	 feMVewVVYrRQItgFu6XWc9ZclDWHhXkr+uai5E/EddsOilq1aHYzL8IQDE+9obLmmuKtC
	 LoOIh7czAXg5Q4Lhpm9wQBWy2rZbEGXBBcarDw+oAny1VtfZbtEAu6qzMTlCdxvVrsc8S
	 IdhH3aEOST0TcqmO9FUH+54tz7BJj8FNYXCAsGu34thXsaDNsDvBVeUTNUW2xr5SjzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573832;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=v/dWjh9FCecCsVGWyjgzF5zBobIgGKsGizu/5OUH70g=;
	b=4hYkPsBq0G4htqtQMB7ysPv1Oe1iur4gvnre/11eOXjldY2w9w2+58YuQaelt/qZRiER
	 0Syx1bcIXkx5OgrsEOBGgJ8J8Oex5yajv/Y5EJU+a0AbaCKPH9AmIhONrt5XI1owq10e8
	 D3YfWRYwgnZwgG+344S4wdRepxakyZtlO42UuktrVMZ1E69ZGEQWBhZDSy3F7omeOrQGk
	 rd3S5YNpzxqKEopqtqpT1CkpuqGs3qFENWtXvLj00s7F5Qn6UgEve9ojHrAlZvNJcUgcA
	 D4MB4uaSARoN7SezdqouA0L0q3AWG/zA85SZodr8Bgc++cMTo6r5XDV06sxdrqSa6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oAF0CBth;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429AF606A31D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 06:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oAF0CBth
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797573832; x=1829109832;
  h=date:from:to:cc:subject:message-id;
  bh=v/dWjh9FCecCsVGWyjgzF5zBobIgGKsGizu/5OUH70g=;
  b=oAF0CBth7nV1cvOsp5KzctsvQUgUCaWmAYrmRQU0XpbtUjxt5HJPiwh8
   QNhI4tSePhLEbyUdyid3wxfVqjE4b7yEdayrdlpwRuaUZiILxGtDoAiJ8
   repaj/gwgrN8f/jiPduZcJriXSAUdZi0JKUy3CHIJ5r3UrX3LVQnT1nCV
   mQJ1jpADPXIeaVkkaCTZ1OjJk5NVl5wfUejx5UUdH4R0A/9jjj0/v5mWh
   Q9ewPJ/hTiLI6AHgYNbShg5RdwvGB1TB1dxl4UCuPtXL9Tv4aZduhXzw9
   xwQ3xi+648hOKiiTz+5Kon0vEBLfHVGf2BEUPG202MECezy7XH9PdraHk
   Q==;
X-CSE-ConnectionGUID: soxscnwcStSYWXEQnYSKtA==
X-CSE-MsgGUID: wijAiinZQAyQvind+ZX6qg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6627414"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6627414"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:03:50 -0800
X-CSE-ConnectionGUID: ry91I1CbS8SZ0jWxWdeLag==
X-CSE-MsgGUID: VYaqyILmR2SHllV1hf7ULQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18062552"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 17 Dec 2026 22:03:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeR4E-000000004Sv-1u9X;
	Fri, 18 Dec 2026 06:03:46 +0000
Date: Fri, 18 Dec 2026 07:03:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: kernel/rcu/srcutree.c:1973:3-9: preceding lock on line 1953
Message-ID: <20261218070217.OKbeycsT-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "Paul E. McKenney" <paulmck@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
commit: 21345a8eff2bf1e12a5defdd12fcf364b29791a9 srcutree: Suppress srcu_advance_state() mutex_lock in atomic
date:   3 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 3 months ago
config: sparc64-randconfig-r2105-20261217 (https://download.01.org/0day-ci/archive/20261218/20261218070217.OKbeycsT-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 038a67bd2ec183fbab25d528267965ae7f74ce5c)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 21345a8eff2b ("srcutree: Suppress srcu_advance_state() mutex_lock in atomic")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261218070217.OKbeycsT-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/rcu/srcutree.c:1973:3-9: preceding lock on line 1953
   kernel/rcu/srcutree.c:1982:3-9: preceding lock on line 1953
   kernel/rcu/srcutree.c:1991:3-9: preceding lock on line 1953

vim +1973 kernel/rcu/srcutree.c

dad81a2026841b5 Paul E. McKenney 2017-03-25  1940  
dad81a2026841b5 Paul E. McKenney 2017-03-25  1941  /*
da915ad5cf25b5f Paul E. McKenney 2017-04-05  1942   * Core SRCU state machine.  Push state bits of ->srcu_gp_seq
da915ad5cf25b5f Paul E. McKenney 2017-04-05  1943   * to SRCU_STATE_SCAN2, and invoke srcu_gp_end() when scan has
21345a8eff2bf1e Paul E. McKenney 2026-08-18  1944   * completed in that state.  Set is_atomic to indicate that
21345a8eff2bf1e Paul E. McKenney 2026-08-18  1945   * the caller is excluding other calls so that ->srcu_gp_mutex
21345a8eff2bf1e Paul E. McKenney 2026-08-18  1946   * is not needed, and to indicate that blocking is forbidden.
dad81a2026841b5 Paul E. McKenney 2017-03-25  1947   */
21345a8eff2bf1e Paul E. McKenney 2026-08-18  1948  static void srcu_advance_state(struct srcu_struct *ssp, bool is_atomic)
dad81a2026841b5 Paul E. McKenney 2017-03-25  1949  {
dad81a2026841b5 Paul E. McKenney 2017-03-25  1950  	int idx;
dad81a2026841b5 Paul E. McKenney 2017-03-25  1951  
21345a8eff2bf1e Paul E. McKenney 2026-08-18  1952  	if (!is_atomic)
e3a6ab25cfa0fcd Paul E. McKenney 2023-03-17 @1953  		mutex_lock(&ssp->srcu_sup->srcu_gp_mutex);
da915ad5cf25b5f Paul E. McKenney 2017-04-05  1954  
dad81a2026841b5 Paul E. McKenney 2017-03-25  1955  	/*
dad81a2026841b5 Paul E. McKenney 2017-03-25  1956  	 * Because readers might be delayed for an extended period after
821ca6fa15d8649 Paul E. McKenney 2024-12-19  1957  	 * fetching ->srcu_ctrp for their index, at any point in time there
dad81a2026841b5 Paul E. McKenney 2017-03-25  1958  	 * might well be readers using both idx=0 and idx=1.  We therefore
dad81a2026841b5 Paul E. McKenney 2017-03-25  1959  	 * need to wait for readers to clear from both index values before
dad81a2026841b5 Paul E. McKenney 2017-03-25  1960  	 * invoking a callback.
dad81a2026841b5 Paul E. McKenney 2017-03-25  1961  	 *
dad81a2026841b5 Paul E. McKenney 2017-03-25  1962  	 * The load-acquire ensures that we see the accesses performed
dad81a2026841b5 Paul E. McKenney 2017-03-25  1963  	 * by the prior grace period.
dad81a2026841b5 Paul E. McKenney 2017-03-25  1964  	 */
03200b5ca3b4d4e Paul E. McKenney 2023-03-17  1965  	idx = rcu_seq_state(smp_load_acquire(&ssp->srcu_sup->srcu_gp_seq)); /* ^^^ */
dad81a2026841b5 Paul E. McKenney 2017-03-25  1966  	if (idx == SRCU_STATE_IDLE) {
175b45ed343a9c5 Paul E. McKenney 2026-03-14  1967  		raw_spin_lock_irq_rcu_node(ssp->srcu_sup);
03200b5ca3b4d4e Paul E. McKenney 2023-03-17  1968  		if (ULONG_CMP_GE(ssp->srcu_sup->srcu_gp_seq, ssp->srcu_sup->srcu_gp_seq_needed)) {
03200b5ca3b4d4e Paul E. McKenney 2023-03-17  1969  			WARN_ON_ONCE(rcu_seq_state(ssp->srcu_sup->srcu_gp_seq));
175b45ed343a9c5 Paul E. McKenney 2026-03-14  1970  			raw_spin_unlock_irq_rcu_node(ssp->srcu_sup);
21345a8eff2bf1e Paul E. McKenney 2026-08-18  1971  			if (!is_atomic)
e3a6ab25cfa0fcd Paul E. McKenney 2023-03-17  1972  				mutex_unlock(&ssp->srcu_sup->srcu_gp_mutex);
dad81a2026841b5 Paul E. McKenney 2017-03-25 @1973  			return;
dad81a2026841b5 Paul E. McKenney 2017-03-25  1974  		}
03200b5ca3b4d4e Paul E. McKenney 2023-03-17  1975  		idx = rcu_seq_state(READ_ONCE(ssp->srcu_sup->srcu_gp_seq));
dad81a2026841b5 Paul E. McKenney 2017-03-25  1976  		if (idx == SRCU_STATE_IDLE)
aacb5d91ab1bfbb Paul E. McKenney 2018-10-28  1977  			srcu_gp_start(ssp);
175b45ed343a9c5 Paul E. McKenney 2026-03-14  1978  		raw_spin_unlock_irq_rcu_node(ssp->srcu_sup);
da915ad5cf25b5f Paul E. McKenney 2017-04-05  1979  		if (idx != SRCU_STATE_IDLE) {
21345a8eff2bf1e Paul E. McKenney 2026-08-18  1980  			if (!is_atomic)
e3a6ab25cfa0fcd Paul E. McKenney 2023-03-17  1981  				mutex_unlock(&ssp->srcu_sup->srcu_gp_mutex);
dad81a2026841b5 Paul E. McKenney 2017-03-25  1982  			return; /* Someone else started the grace period. */
dad81a2026841b5 Paul E. McKenney 2017-03-25  1983  		}
da915ad5cf25b5f Paul E. McKenney 2017-04-05  1984  	}
dad81a2026841b5 Paul E. McKenney 2017-03-25  1985  
03200b5ca3b4d4e Paul E. McKenney 2023-03-17  1986  	if (rcu_seq_state(READ_ONCE(ssp->srcu_sup->srcu_gp_seq)) == SRCU_STATE_SCAN1) {
821ca6fa15d8649 Paul E. McKenney 2024-12-19  1987  		idx = !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
aacb5d91ab1bfbb Paul E. McKenney 2018-10-28  1988  		if (!try_check_zero(ssp, idx, 1)) {
21345a8eff2bf1e Paul E. McKenney 2026-08-18  1989  			if (!is_atomic)
e3a6ab25cfa0fcd Paul E. McKenney 2023-03-17  1990  				mutex_unlock(&ssp->srcu_sup->srcu_gp_mutex);
dad81a2026841b5 Paul E. McKenney 2017-03-25  1991  			return; /* readers present, retry later. */
da915ad5cf25b5f Paul E. McKenney 2017-04-05  1992  		}
aacb5d91ab1bfbb Paul E. McKenney 2018-10-28  1993  		srcu_flip(ssp);
175b45ed343a9c5 Paul E. McKenney 2026-03-14  1994  		raw_spin_lock_irq_rcu_node(ssp->srcu_sup);
03200b5ca3b4d4e Paul E. McKenney 2023-03-17  1995  		rcu_seq_set_state(&ssp->srcu_sup->srcu_gp_seq, SRCU_STATE_SCAN2);
3b46679c623c276 Paul E. McKenney 2023-03-17  1996  		ssp->srcu_sup->srcu_n_exp_nodelay = 0;
175b45ed343a9c5 Paul E. McKenney 2026-03-14  1997  		raw_spin_unlock_irq_rcu_node(ssp->srcu_sup);
dad81a2026841b5 Paul E. McKenney 2017-03-25  1998  	}
dad81a2026841b5 Paul E. McKenney 2017-03-25  1999  
03200b5ca3b4d4e Paul E. McKenney 2023-03-17  2000  	if (rcu_seq_state(READ_ONCE(ssp->srcu_sup->srcu_gp_seq)) == SRCU_STATE_SCAN2) {
dad81a2026841b5 Paul E. McKenney 2017-03-25  2001  
dad81a2026841b5 Paul E. McKenney 2017-03-25  2002  		/*
dad81a2026841b5 Paul E. McKenney 2017-03-25  2003  		 * SRCU read-side critical sections are normally short,
dad81a2026841b5 Paul E. McKenney 2017-03-25  2004  		 * so check at least twice in quick succession after a flip.
dad81a2026841b5 Paul E. McKenney 2017-03-25  2005  		 */
821ca6fa15d8649 Paul E. McKenney 2024-12-19  2006  		idx = !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
aacb5d91ab1bfbb Paul E. McKenney 2018-10-28  2007  		if (!try_check_zero(ssp, idx, 2)) {
21345a8eff2bf1e Paul E. McKenney 2026-08-18  2008  			if (!is_atomic)
e3a6ab25cfa0fcd Paul E. McKenney 2023-03-17  2009  				mutex_unlock(&ssp->srcu_sup->srcu_gp_mutex);
da915ad5cf25b5f Paul E. McKenney 2017-04-05  2010  			return; /* readers present, retry later. */
da915ad5cf25b5f Paul E. McKenney 2017-04-05  2011  		}
3b46679c623c276 Paul E. McKenney 2023-03-17  2012  		ssp->srcu_sup->srcu_n_exp_nodelay = 0;
aacb5d91ab1bfbb Paul E. McKenney 2018-10-28  2013  		srcu_gp_end(ssp);  /* Releases ->srcu_gp_mutex. */
dad81a2026841b5 Paul E. McKenney 2017-03-25  2014  	}
dad81a2026841b5 Paul E. McKenney 2017-03-25  2015  }
dad81a2026841b5 Paul E. McKenney 2017-03-25  2016  

:::::: The code at line 1973 was first introduced by commit
:::::: dad81a2026841b5e2651aab58a7398c13cc05847 srcu: Introduce CLASSIC_SRCU Kconfig option

:::::: TO: Paul E. McKenney <paulmck@linux.vnet.ibm.com>
:::::: CC: Paul E. McKenney <paulmck@linux.vnet.ibm.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
