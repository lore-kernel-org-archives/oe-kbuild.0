Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559284;
	b=yTcxTgyQQR1dg8pPrp7nUEFTcQ4RJoShm1X+t7pyhlSpTf1HcuaWx6DnWZb+zaHX3BcX
	 WObt5qZillAMvZyOgEOdCuolbrK5/hKggYvs9Sp5WU4ZUr/ltyxeYyiAb5wwYxlPm5K9E
	 eBVBMVrc3oAx2FoHriifX3n86xvrInBXLNe8TW/WDKXYcJwTOQxd/9zNSR2QqZL19u2b2
	 bJ5JWHJT0k26oy3thTiI+M4fAnbXH5ZZ+65DUwioJN6x2dud59dS+4JcjnzZre5xtw4q/
	 GSyaz3Sr75+rVlN3sy2WRIreEOIX3m1GUxjuagK1iTYbvD5LYkn9j6wzxL5iNXC94bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559284;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=BK6ixbPu0a6cZM3kX7MrqDPuP2XyDweJe1RWrfi2m08=;
	b=1Nrt827FOw467WJA7SIsDPWnNSAyJ63fUCqB8LhwERq5Fq5LrbX4GsJtf5grjHqKjgTY
	 mraLs2xi6fp4LXNrfY9Ck/HQ3hWuQ8kL9coyVs2mTXhXC91ZX53s6sOjPzWCOJCBQWMC0
	 ELKD3okrDtFctYPGzsyIjXGIUB3g3FR/r8q99hHYrt07xqxo+F1wq9Gk2X2uGE9lxXHi5
	 cyHJtefhdhiCJoRvGXBmvvtHdvARXImCSNQjrfObA5dzRTwQhx2Mw3PmcramVlAqw38vv
	 vqFWH82BeRu2qk1EjE6fgYY/0yW0yv4q4U3KyfqKWnp/llcv8odbW9NZwCN/I3dpadA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mArbSwdx;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A33606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 15:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mArbSwdx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798559284; x=1830095284;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=BK6ixbPu0a6cZM3kX7MrqDPuP2XyDweJe1RWrfi2m08=;
  b=mArbSwdxvKsji57UCl42CtqGoJRkbHKw1ykDLT7aGdUGAb8EJcJ0AUAk
   xNcOIErax/aNaUljTIGdP4XRl/yXEJZ2MLNX2tzfhJyVbvxCUrr2pwNl1
   kalUp+ESUX1DYZKUX5h5mbB+HjvTxNKT10v1QnvED/UNyVN9xNaSn2WV2
   yBYDbtR7s+/pCwf7jb25HgeEsX43IQJlamx8hpyijnS0Nf+JK5GpbnY7F
   IwPrHrOjMfa1kg4l0M2OTfWIu8Bs+6E9mjdlAr9cx6K/yg/UQRQHwKvoN
   WzTrpdYn5IbUUMWCw2W+KyE4Bqs5XUK70LfbK4KDj7ShFuoikhSSHndZ0
   w==;
X-CSE-ConnectionGUID: L9K6EUTHToGOEnyrcXGLLA==
X-CSE-MsgGUID: jT9VxUguTJWCQBeaHa+tWw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7400523"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7400523"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:48:04 -0800
X-CSE-ConnectionGUID: IBPVcD/BTYe6YPfBXk2U2w==
X-CSE-MsgGUID: oKMZwZInTmmuBHFaRA6p1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20402015"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 29 Dec 2026 07:48:02 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiZQd-000000004GF-3BVJ;
	Tue, 29 Dec 2026 15:47:59 +0000
Date: Tue, 29 Dec 2026 16:46:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v6 19/25] clk: send abort notifications when a parent
 change is vetoed
Message-ID: <20261229163828.Nkdw7Pxn-lkp@intel.com>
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
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-19-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-19-711ca1c55cfa@gmail.com>
TO: James Hilliard <james.hilliard1@gmail.com>
TO: Stephen Boyd <sboyd@kernel.org>
TO: Brian Masney <bmasney+clk@redhat.com>
TO: Jerome Brunet <jbrunet+clk@baylibre.com>
CC: linux-clk@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: James Hilliard <james.hilliard1@gmail.com>
CC: Thomas Gleixner <tglx@kernel.org>
CC: Arnd Bergmann <arnd@arndb.de>
CC: Russell King <linux@armlinux.org.uk>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Hi James,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b8fd42bc9aa0277d658e13ec485df7eabf04772e]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Hilliard/clk-tegra-do-not-stop-clock-change-completion-notifications/20261228-180108
base:   b8fd42bc9aa0277d658e13ec485df7eabf04772e
patch link:    https://lore.kernel.org/r/20261228-submit-clk-parent-abort-v1-v6-19-711ca1c55cfa%40gmail.com
patch subject: [PATCH v6 19/25] clk: send abort notifications when a parent change is vetoed
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: m68k-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229163828.Nkdw7Pxn-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229163828.Nkdw7Pxn-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/clk/clk.c:1264:1-20: clk_core_disable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:1323:1-20: clk_core_enable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:850:1-20: clk_core_get_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:884:1-20: clk_core_check_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:970:1-20: clk_core_rate_unprotect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:989:1-20: clk_core_rate_nuke_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1045:1-20: clk_core_rate_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1058:1-20: clk_core_rate_restore_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1123:1-20: clk_core_unprepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1185:1-20: clk_core_prepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1530:1-20: clk_unprepare_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1556:1-20: clk_disable_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1644:1-20: clk_core_determine_round_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1765:1-20: clk_core_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1904:1-20: clk_notifier_begin_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1918:1-20: clk_notifier_is_prepared() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:1943:1-20: clk_notifier_complete() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:2071:1-20: __clk_recalc_accuracies() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2150:1-20: __clk_recalc_rates() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
>> drivers/clk/clk.c:2405:1-20: clk_notify_parent_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2667:1-20: clk_core_req_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2843:1-20: clk_set_rate_range_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3088:1-20: clk_core_set_parent_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3202:1-20: clk_core_set_phase_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3275:1-20: clk_core_get_phase() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3366:1-20: clk_core_set_duty_cycle_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4336:1-20: clk_core_unlink_consumer() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4768:1-20: clk_core_evict_parent_cache() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)

vim +2405 drivers/clk/clk.c

b2476490ef11134 Mike Turquette 2012-03-15  2398  
9113678c67916d2 James Hilliard 2026-12-28  2399  static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_rate)
b2476490ef11134 Mike Turquette 2012-03-15  2400  {
4dff95dc9477a34 Stephen Boyd   2015-04-30  2401  	struct clk_core *child;
4dff95dc9477a34 Stephen Boyd   2015-04-30  2402  	unsigned long new_rate;
9113678c67916d2 James Hilliard 2026-12-28  2403  	int ret;
b2476490ef11134 Mike Turquette 2012-03-15  2404  
4dff95dc9477a34 Stephen Boyd   2015-04-30 @2405  	lockdep_assert_held(&prepare_lock);
864e160ae510f52 Dong Aisheng   2015-04-30  2406  
4dff95dc9477a34 Stephen Boyd   2015-04-30  2407  	new_rate = clk_recalc(core, parent_rate);
4dff95dc9477a34 Stephen Boyd   2015-04-30  2408  
9113678c67916d2 James Hilliard 2026-12-28  2409  	if (core->notifier_count) {
9113678c67916d2 James Hilliard 2026-12-28  2410  		ret = clk_notify_pre(core, new_rate);
9113678c67916d2 James Hilliard 2026-12-28  2411  		if (ret)
9113678c67916d2 James Hilliard 2026-12-28  2412  			return ret;
4dff95dc9477a34 Stephen Boyd   2015-04-30  2413  	}
4dff95dc9477a34 Stephen Boyd   2015-04-30  2414  
4dff95dc9477a34 Stephen Boyd   2015-04-30  2415  	hlist_for_each_entry(child, &core->children, child_node) {
9113678c67916d2 James Hilliard 2026-12-28  2416  		ret = clk_notify_parent_change(child, new_rate);
9113678c67916d2 James Hilliard 2026-12-28  2417  		if (ret)
9113678c67916d2 James Hilliard 2026-12-28  2418  			return ret;
4dff95dc9477a34 Stephen Boyd   2015-04-30  2419  	}
b2476490ef11134 Mike Turquette 2012-03-15  2420  
9113678c67916d2 James Hilliard 2026-12-28  2421  	return 0;
b2476490ef11134 Mike Turquette 2012-03-15  2422  }
b2476490ef11134 Mike Turquette 2012-03-15  2423  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
