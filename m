Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561744;
	b=TulVfBi6D6i9sd63Z5MVYS/+YOPgt7nv+rdEaas9gWxbiW1Mql7Ocq1KWIyDblIi6PvM
	 alDSkPm18O1CERkJiJeoB2/vY9UW8cVKtb+wu5vLPiOVkuvmi6XNxsB9RzZRUcJlCWJ7d
	 qY+QfreUTqsZWTTVIqKKH62UDWUjytl2KycWT+toWFd08mt5bezOMd17BNBk2fv03o8Ha
	 K5LA+5jIkyLy3Y+UlFly2/ZnpGCRo++tzlVuS9w6Hxw/DGaBKkoVxYti0lhhyCatQh6uw
	 0e8FkoIkKxSuZ70QalYDYerbc4MdqoRMiBDTyMA42s/yKW8KmVZjIi9AavLS3/iyo9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561744;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=n7Gvik8YVqO3QJfKbYoJ2n5lOlPf3ubp6V+8fBnVylY=;
	b=B2UWgog/TOUId1nS2AzHJ9YJ6yjrNTdZvxYf9RSeSg2y4ForiX9EbLqR1B3CHBjub9HR
	 u+ZnwhvFpUXkpHoTD0k/tK6YvVDfiqXO1bEXDgRC5KT3QDW1Da3M7LsqCyHvftwh/ml5N
	 LCUe2swH8o/Fz1GgKfZBZdW9k3DyUpohByZBO+5u+ZMNN3UgcBq6/qS32iMVgYjnaut7A
	 m37N9KSb1rZdJcqXODwqn9XyVumiTfU6otS/LyxeSUR8Lw2Tubk8Sb2nazK4wXOESP1Cl
	 vW7pIeSkCoQDICav61o8PV9oW7K+0feRr9AMEZamgWfpH934vvkgALCH95ntRP2VQNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LugqNvgS;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD965606A335
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 16:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD965606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LugqNvgS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798561743; x=1830097743;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=n7Gvik8YVqO3QJfKbYoJ2n5lOlPf3ubp6V+8fBnVylY=;
  b=LugqNvgSfGs0G1KMjT3SsfdzKHLSPZTYVchmAPMoPsFkuxhFigKQRj8y
   d+OAKphxzasO4N9tBFLS2EfvDMUZK9YCNQl/sdQrh6EdoShmKdaqjhrOd
   p9sf9ZuB7ODVMmQnvSONZcbYI9qcYGtKTCOygKexz1X8cnGAHjIghtwzb
   D+5peKxHpr8+0hhnwoWKhPYUsZJT2QCP2O2VDiuy8x319tvci4WEMgekI
   tZn25DR/70WjPHS7v8vOGHQS0M3cOlDm1n4JzEXvdaRpWcygVA0zV34EA
   TRUrWIj4GSKmD0qqz6JmAWWdN+RI4qfOOB1KMNr/dW/jWs2+5F3XN4S6J
   w==;
X-CSE-ConnectionGUID: Os3hDr/AQhmkifX60MrA4g==
X-CSE-MsgGUID: OQRmSmskS6mBy7LS8SuukQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7556824"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7556824"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:29:03 -0800
X-CSE-ConnectionGUID: vyixWWBiTMO20VHhcNRwGg==
X-CSE-MsgGUID: HC1pny4FQLOEat/U2UKRGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20258091"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 08:29:03 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xia4K-000000004Gh-123M;
	Tue, 29 Dec 2026 16:29:00 +0000
Date: Tue, 29 Dec 2026 17:28:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v6 21/25] clk: Propagate runtime PM errors when
 predicting clock rates
Message-ID: <20261229172453.1YSWPRxq-lkp@intel.com>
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
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-21-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-21-711ca1c55cfa@gmail.com>
TO: James Hilliard <james.hilliard1@gmail.com>
TO: Stephen Boyd <sboyd@kernel.org>
TO: Brian Masney <bmasney+clk@redhat.com>
TO: Jerome Brunet <jbrunet+clk@baylibre.com>
CC: linux-clk@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: James Hilliard <james.hilliard1@gmail.com>
CC: Marek Szyprowski <m.szyprowski@samsung.com>

Hi James,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b8fd42bc9aa0277d658e13ec485df7eabf04772e]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Hilliard/clk-tegra-do-not-stop-clock-change-completion-notifications/20261228-180108
base:   b8fd42bc9aa0277d658e13ec485df7eabf04772e
patch link:    https://lore.kernel.org/r/20261228-submit-clk-parent-abort-v1-v6-21-711ca1c55cfa%40gmail.com
patch subject: [PATCH v6 21/25] clk: Propagate runtime PM errors when predicting clock rates
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: m68k-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229172453.1YSWPRxq-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229172453.1YSWPRxq-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/clk/clk.c:1257:1-20: clk_core_disable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:1316:1-20: clk_core_enable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:843:1-20: clk_core_get_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:877:1-20: clk_core_check_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:963:1-20: clk_core_rate_unprotect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:982:1-20: clk_core_rate_nuke_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1038:1-20: clk_core_rate_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1051:1-20: clk_core_rate_restore_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1116:1-20: clk_core_unprepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1178:1-20: clk_core_prepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1523:1-20: clk_unprepare_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1549:1-20: clk_disable_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1637:1-20: clk_core_determine_round_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1758:1-20: clk_core_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1935:1-20: clk_notifier_begin_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1953:1-20: clk_notifier_is_prepared() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:1967:1-20: clk_notifier_prepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:1979:1-20: clk_notifier_complete() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:2109:1-20: __clk_recalc_accuracies() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2195:1-20: __clk_recalc_rates() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2447:1-20: clk_notify_parent_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2910:1-20: clk_core_req_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3108:1-20: clk_set_rate_range_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3358:1-20: clk_core_set_parent_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3472:1-20: clk_core_set_phase_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3545:1-20: clk_core_get_phase() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3636:1-20: clk_core_set_duty_cycle_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4606:1-20: clk_core_unlink_consumer() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:5038:1-20: clk_core_evict_parent_cache() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
>> drivers/clk/clk.c:5055:1-20: clk_core_orphan() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)

vim +5055 drivers/clk/clk.c

bdcf1dc25324854 Stephen Boyd   2019-08-28  5045  
02ae32dd21189ad James Hilliard 2026-12-28  5046  /*
02ae32dd21189ad James Hilliard 2026-12-28  5047   * The old provider is going away even if a notifier or runtime PM vetoes
02ae32dd21189ad James Hilliard 2026-12-28  5048   * the normal reparent. No hardware parent switch is needed for an orphan.
02ae32dd21189ad James Hilliard 2026-12-28  5049   */
02ae32dd21189ad James Hilliard 2026-12-28  5050  static void clk_core_orphan(struct clk_core *core)
02ae32dd21189ad James Hilliard 2026-12-28  5051  {
02ae32dd21189ad James Hilliard 2026-12-28  5052  	struct clk_core *parent = core->parent;
02ae32dd21189ad James Hilliard 2026-12-28  5053  	unsigned long flags;
02ae32dd21189ad James Hilliard 2026-12-28  5054  
02ae32dd21189ad James Hilliard 2026-12-28 @5055  	lockdep_assert_held(&prepare_lock);
02ae32dd21189ad James Hilliard 2026-12-28  5056  
02ae32dd21189ad James Hilliard 2026-12-28  5057  	/* Migrate the enabled reference atomically with the topology change. */
02ae32dd21189ad James Hilliard 2026-12-28  5058  	flags = clk_enable_lock();
02ae32dd21189ad James Hilliard 2026-12-28  5059  	clk_reparent(core, NULL);
02ae32dd21189ad James Hilliard 2026-12-28  5060  	if (core->enable_count)
02ae32dd21189ad James Hilliard 2026-12-28  5061  		clk_core_disable(parent);
02ae32dd21189ad James Hilliard 2026-12-28  5062  	clk_enable_unlock(flags);
02ae32dd21189ad James Hilliard 2026-12-28  5063  
02ae32dd21189ad James Hilliard 2026-12-28  5064  	if (core->protect_count)
02ae32dd21189ad James Hilliard 2026-12-28  5065  		clk_core_rate_unprotect(parent);
02ae32dd21189ad James Hilliard 2026-12-28  5066  	if (core->prepare_count)
02ae32dd21189ad James Hilliard 2026-12-28  5067  		clk_core_unprepare(parent);
02ae32dd21189ad James Hilliard 2026-12-28  5068  	clk_core_recalc_reparent(core);
02ae32dd21189ad James Hilliard 2026-12-28  5069  }
02ae32dd21189ad James Hilliard 2026-12-28  5070  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
