Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557964;
	b=twg3G+fzec8bKGo9cDReiqMGt6SQJRXeXH/aUOdAHJrQlgeQ78DIKjFw3Ci4spRC+uol
	 JpqfD5eVTCxLKP9eMDwoZEDm2GkF0ceLubXCJ4VWuT33Nwc71AFxi1M55NjwNK5y5fh+M
	 J8nHhuIoOD/1HCvK3HVnYFrLlR4Zqsk/tGD2mPAfYVbVlioH64f9mKdFjCofQGkfxlB/L
	 Sfomp70ygO0XqAQ9VP8YxiSDB1YLj9gmV4Qqq4RW0ZYDJ7V2x16Cy9yAY/YrEtzafHgpI
	 8aFMHSeVdVLvvlzw5fBTzWPQ1nxJjU6MpeB7kTrFKyLhxG6OP5PoUHeqT8hiXEuuhOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557964;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=XGFDoMoBmMS4/yxjI4HE6DLdGcGGWYhNQ5vdeTF3zXo=;
	b=C/bletnEruSO96d/J1KKloVFY7lFc67eIubpDChkxs/DU1eTM3LVNVVgnidK5x60xZAg
	 CwmY8gO1MTjVjQAS4Hs/ixYRZzE5WY5UzwHBJD8EIZD/YA+u/kVaWfSa5Cr8fwtCUfXtD
	 G1IMVND30hQUeGmJDe3fyicw79GRhqzdAiTspKuJeG+3NLVZQlqwM6Xr7/Laq6KihE4gM
	 SFKHE37M+YBQiXfENC8mfDDhYmIg0+qz2wIMgic3zRgcNC/xAjzwLf31OvJOSO1zTKub6
	 7cKpMQha77A48Z5lo7gXQP1guoWcRIqTDflgMNtaXp8dbnV32awGW0UKpl1aAFQsT/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CuAPpJFA;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69100606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 15:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69100606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CuAPpJFA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798557964; x=1830093964;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=XGFDoMoBmMS4/yxjI4HE6DLdGcGGWYhNQ5vdeTF3zXo=;
  b=CuAPpJFAyaZTJdvZIySYk6zj8g6oDMtst70o13MuP1bz+5VMHCS2kwG0
   1bDZeEN4L5QCH9ICreClI+EEJj4LiluQcLWuqzbGGCbJfuHNnOM0a+BG5
   F6uh435lGY3di6eAKNYOi8+1GJpj0nfc+aJKIcLxwdnW73xnPwOxT5N2U
   ztU0kT4s8hRcghglYRRU4IcG7t+RbrrwP0ytNRzCuQi/Lt+xHgT/qPoNN
   Z3KrvVC46De0KreBpLojSqU/ObAus8ghFlH41lNjD1RP5MtrCbQYCd2Si
   RR6OTZjqpLB/HcmEKRJRU/h0nnqM4mM6DsR1o394FCAZ4f0Mwt/wpd+YB
   w==;
X-CSE-ConnectionGUID: 5266GAVYR7yQW+14YbVyBw==
X-CSE-MsgGUID: ZqNHEJZnR1+JWd/Jmd05QQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7449844"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7449844"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:26:03 -0800
X-CSE-ConnectionGUID: 1HeZ7e8pSESYuPSCY6f+Yw==
X-CSE-MsgGUID: 1AxjvuCPSrKIhrQqPw89Sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20779170"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 29 Dec 2026 07:26:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiZ5L-000000004Fr-1UMD;
	Tue, 29 Dec 2026 15:25:59 +0000
Date: Tue, 29 Dec 2026 16:25:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v6 03/25] clk: let notifiers match completion to their
 preparation
Message-ID: <20261229161536.vHZDUnEV-lkp@intel.com>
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
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-3-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-3-711ca1c55cfa@gmail.com>
TO: James Hilliard <james.hilliard1@gmail.com>
TO: Stephen Boyd <sboyd@kernel.org>
TO: Brian Masney <bmasney+clk@redhat.com>
TO: Jerome Brunet <jbrunet+clk@baylibre.com>
CC: linux-clk@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: James Hilliard <james.hilliard1@gmail.com>
CC: Russell King <linux@armlinux.org.uk>

Hi James,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b8fd42bc9aa0277d658e13ec485df7eabf04772e]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Hilliard/clk-tegra-do-not-stop-clock-change-completion-notifications/20261228-180108
base:   b8fd42bc9aa0277d658e13ec485df7eabf04772e
patch link:    https://lore.kernel.org/r/20261228-submit-clk-parent-abort-v1-v6-3-711ca1c55cfa%40gmail.com
patch subject: [PATCH v6 03/25] clk: let notifiers match completion to their preparation
:::::: branch date: 14 hours ago
:::::: commit date: 14 hours ago
config: m68k-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229161536.vHZDUnEV-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229161536.vHZDUnEV-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/clk/clk.c:1253:1-20: clk_core_disable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:1312:1-20: clk_core_enable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:839:1-20: clk_core_get_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:873:1-20: clk_core_check_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:959:1-20: clk_core_rate_unprotect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:978:1-20: clk_core_rate_nuke_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1034:1-20: clk_core_rate_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1047:1-20: clk_core_rate_restore_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1112:1-20: clk_core_unprepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1174:1-20: clk_core_prepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1519:1-20: clk_unprepare_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1545:1-20: clk_disable_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1633:1-20: clk_core_determine_round_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1754:1-20: clk_core_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
>> drivers/clk/clk.c:1892:1-20: clk_notifier_begin_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
>> drivers/clk/clk.c:1910:1-20: clk_notifier_is_prepared() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
>> drivers/clk/clk.c:1935:1-20: clk_notifier_complete() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:1996:1-20: __clk_recalc_accuracies() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2075:1-20: __clk_recalc_rates() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2348:1-20: __clk_speculate_rates() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2615:1-20: clk_core_req_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2791:1-20: clk_set_rate_range_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3036:1-20: clk_core_set_parent_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3147:1-20: clk_core_set_phase_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3220:1-20: clk_core_get_phase() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3311:1-20: clk_core_set_duty_cycle_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4281:1-20: clk_core_unlink_consumer() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4712:1-20: clk_core_evict_parent_cache() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)

vim +1892 drivers/clk/clk.c

2f16685cfdd6383 James Hilliard 2026-12-28  1889  
2f16685cfdd6383 James Hilliard 2026-12-28  1890  static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
2f16685cfdd6383 James Hilliard 2026-12-28  1891  {
2f16685cfdd6383 James Hilliard 2026-12-28 @1892  	lockdep_assert_held(&prepare_lock);
2f16685cfdd6383 James Hilliard 2026-12-28  1893  	ctx->parent = clk_active_change;
2f16685cfdd6383 James Hilliard 2026-12-28  1894  	ctx->cookie = ++clk_change_cookie;
2f16685cfdd6383 James Hilliard 2026-12-28  1895  	if (!ctx->cookie)
2f16685cfdd6383 James Hilliard 2026-12-28  1896  		ctx->cookie = ++clk_change_cookie;
2f16685cfdd6383 James Hilliard 2026-12-28  1897  	clk_active_change = ctx;
2f16685cfdd6383 James Hilliard 2026-12-28  1898  }
2f16685cfdd6383 James Hilliard 2026-12-28  1899  
2f16685cfdd6383 James Hilliard 2026-12-28  1900  static void clk_notifier_end_change(const struct clk_notifier_context *ctx)
2f16685cfdd6383 James Hilliard 2026-12-28  1901  {
2f16685cfdd6383 James Hilliard 2026-12-28  1902  	clk_active_change = ctx->parent;
2f16685cfdd6383 James Hilliard 2026-12-28  1903  }
2f16685cfdd6383 James Hilliard 2026-12-28  1904  
2f16685cfdd6383 James Hilliard 2026-12-28  1905  bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
2f16685cfdd6383 James Hilliard 2026-12-28  1906  			      const struct clk_notifier_data *data)
2f16685cfdd6383 James Hilliard 2026-12-28  1907  {
2f16685cfdd6383 James Hilliard 2026-12-28  1908  	const struct clk_notifier_context *ctx;
2f16685cfdd6383 James Hilliard 2026-12-28  1909  
2f16685cfdd6383 James Hilliard 2026-12-28 @1910  	lockdep_assert_held(&prepare_lock);
2f16685cfdd6383 James Hilliard 2026-12-28  1911  	if (guard->cookie) {
2f16685cfdd6383 James Hilliard 2026-12-28  1912  		for (ctx = data->context; ctx; ctx = ctx->parent)
2f16685cfdd6383 James Hilliard 2026-12-28  1913  			if (ctx->cookie == guard->cookie)
2f16685cfdd6383 James Hilliard 2026-12-28  1914  				return true;
2f16685cfdd6383 James Hilliard 2026-12-28  1915  	}
2f16685cfdd6383 James Hilliard 2026-12-28  1916  
2f16685cfdd6383 James Hilliard 2026-12-28  1917  	return false;
2f16685cfdd6383 James Hilliard 2026-12-28  1918  }
2f16685cfdd6383 James Hilliard 2026-12-28  1919  EXPORT_SYMBOL_GPL(clk_notifier_is_prepared);
2f16685cfdd6383 James Hilliard 2026-12-28  1920  
2f16685cfdd6383 James Hilliard 2026-12-28  1921  bool clk_notifier_prepare(struct clk_notifier_guard *guard,
2f16685cfdd6383 James Hilliard 2026-12-28  1922  			  const struct clk_notifier_data *data)
2f16685cfdd6383 James Hilliard 2026-12-28  1923  {
2f16685cfdd6383 James Hilliard 2026-12-28  1924  	if (!data->context || clk_notifier_is_prepared(guard, data))
2f16685cfdd6383 James Hilliard 2026-12-28  1925  		return false;
2f16685cfdd6383 James Hilliard 2026-12-28  1926  
2f16685cfdd6383 James Hilliard 2026-12-28  1927  	guard->cookie = data->context->cookie;
2f16685cfdd6383 James Hilliard 2026-12-28  1928  	return true;
2f16685cfdd6383 James Hilliard 2026-12-28  1929  }
2f16685cfdd6383 James Hilliard 2026-12-28  1930  EXPORT_SYMBOL_GPL(clk_notifier_prepare);
2f16685cfdd6383 James Hilliard 2026-12-28  1931  
2f16685cfdd6383 James Hilliard 2026-12-28  1932  bool clk_notifier_complete(struct clk_notifier_guard *guard,
2f16685cfdd6383 James Hilliard 2026-12-28  1933  			   const struct clk_notifier_data *data)
2f16685cfdd6383 James Hilliard 2026-12-28  1934  {
2f16685cfdd6383 James Hilliard 2026-12-28 @1935  	lockdep_assert_held(&prepare_lock);
2f16685cfdd6383 James Hilliard 2026-12-28  1936  	if (!data->context || guard->cookie != data->context->cookie)
2f16685cfdd6383 James Hilliard 2026-12-28  1937  		return false;
2f16685cfdd6383 James Hilliard 2026-12-28  1938  
2f16685cfdd6383 James Hilliard 2026-12-28  1939  	guard->cookie = 0;
2f16685cfdd6383 James Hilliard 2026-12-28  1940  	return true;
2f16685cfdd6383 James Hilliard 2026-12-28  1941  }
2f16685cfdd6383 James Hilliard 2026-12-28  1942  EXPORT_SYMBOL_GPL(clk_notifier_complete);
2f16685cfdd6383 James Hilliard 2026-12-28  1943  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
