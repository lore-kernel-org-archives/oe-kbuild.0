Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560484;
	b=gUsioAQMdzCMiTUV0nFC4W/ktqJhp1RPQmkYhP9FPBAqgiYqYNZeN1/u7np9ox9/JQ9z
	 t20Ck5mCAEY8aF6+MX1wvk3MNSbuv3pqnfF1vm8BK8H368Gxo6LZymNHrpaNXA4AsRE65
	 O61i2Hj5/zhl80686/jkj9Xd4ZzNjbxhRQja61xQwO7ZkJCapF/Mv4AFJDfL661rpAQia
	 g0LbdXjaMDoUMAuhFvIWNYgtSo1LcqonzZgudcJUmGqa+5hOL6TSr8Sc6eH4dsEqb0PO6
	 0J2/KOK4U623RWu92bg8E1IMG5JsYtTnmvrrx+dakFW3wbWSeaMQWljoA+qh8ffFvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560484;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=ys2sYCqKwIEKHNFnpPqjH+mywoDcggu9zeAAMa+qR3A=;
	b=yZoRfEwUXQRAPI/u/A8YZ7xhzzcnU5R3gmF4otXOgQU9rmecQ7JZcQNzT6DcEvTn6Gv6
	 FAg2KUcumyoNLSDuG9QFVIjrivvwokmvH7i7fM1r0nQeSDUb5K7NBjq4qFoIxAfDXBjt6
	 cG1VqBuiNeUHLYzKDuBDau9FaNDu7RLA12PbTQs21umsNsQXw1wpTPj3WesMsT8PIlcpQ
	 F20oxWJuAuW2Ta9v0S0wWoHJw+Wb+mkhH6d65/+31Lkpr2hIt9ioMWgRNKxxz3t+V4Q8A
	 x17IxmfEZEjGQhI8UFpgibEXQ2z43afvkbscKwoXu2YIsZ/0831yPiD3CnWMBTJz9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hqQ4MW7h;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6ED9606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 16:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6ED9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hqQ4MW7h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798560484; x=1830096484;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=ys2sYCqKwIEKHNFnpPqjH+mywoDcggu9zeAAMa+qR3A=;
  b=hqQ4MW7hhJk/2tL3yu0fl9706LobYkEH7/PKd3xJrUqN1at3xQVLfurE
   yZX9vB/2AEeDN8DqFJlrrN2tqbbdvOXe82fDpkOE8aR1cbiRTulZ/mrlL
   g+3vvMgMN+n6YcQc+82P/WZDzxhzR6g5diJMsW/XksNxOnKzHw/ByMNlT
   lpV70lh/sTmLqHWiTF0EPqrlyOUPdfIMl0H3nXX6uL0WfctmMv8xVhAP8
   B4r/xGt2h7XgIrHcoMiH/2alU8IQpFace33zWiZCIL8d7HUSe13pq4ife
   JEfJxtgeiyVmSodamg906ul5xRUHTdPOt2bmHvDi1exH2PCYtUidcCef6
   Q==;
X-CSE-ConnectionGUID: fhBdZd3sS9KbVgeLWKE/gw==
X-CSE-MsgGUID: iP8DfIhqSlukbTMATPsOHA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7381571"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7381571"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:08:03 -0800
X-CSE-ConnectionGUID: 1RYKDbYeTduAwJkJSsDZNQ==
X-CSE-MsgGUID: 2OeqsujeQt20SALAjtmoZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="22146510"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 29 Dec 2026 08:08:02 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiZk0-000000004GV-00BK;
	Tue, 29 Dec 2026 16:08:00 +0000
Date: Tue, 29 Dec 2026 17:07:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v6 20/25] clk: Finish pending notifications when a rate
 change skips POST
Message-ID: <20261229170255.gNL6Vsfz-lkp@intel.com>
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
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-20-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-20-711ca1c55cfa@gmail.com>
TO: James Hilliard <james.hilliard1@gmail.com>
TO: Stephen Boyd <sboyd@kernel.org>
TO: Brian Masney <bmasney+clk@redhat.com>
TO: Jerome Brunet <jbrunet+clk@baylibre.com>
CC: linux-clk@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: James Hilliard <james.hilliard1@gmail.com>
CC: Marek Szyprowski <m.szyprowski@samsung.com>
CC: Thomas Gleixner <tglx@kernel.org>
CC: Arnd Bergmann <arnd@arndb.de>
CC: Russell King <linux@armlinux.org.uk>

Hi James,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b8fd42bc9aa0277d658e13ec485df7eabf04772e]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Hilliard/clk-tegra-do-not-stop-clock-change-completion-notifications/20261228-180108
base:   b8fd42bc9aa0277d658e13ec485df7eabf04772e
patch link:    https://lore.kernel.org/r/20261228-submit-clk-parent-abort-v1-v6-20-711ca1c55cfa%40gmail.com
patch subject: [PATCH v6 20/25] clk: Finish pending notifications when a rate change skips POST
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: m68k-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229170255.gNL6Vsfz-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229170255.gNL6Vsfz-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/clk/clk.c:1265:1-20: clk_core_disable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:1324:1-20: clk_core_enable() asserts &enable_lock is held but lacks __must_hold(&enable_lock) or __must_hold_shared(&enable_lock)
   drivers/clk/clk.c:851:1-20: clk_core_get_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:885:1-20: clk_core_check_boundaries() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:971:1-20: clk_core_rate_unprotect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:990:1-20: clk_core_rate_nuke_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1046:1-20: clk_core_rate_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1059:1-20: clk_core_rate_restore_protect() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1124:1-20: clk_core_unprepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1186:1-20: clk_core_prepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1531:1-20: clk_unprepare_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1557:1-20: clk_disable_unused_subtree() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1645:1-20: clk_core_determine_round_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1766:1-20: clk_core_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1918:1-20: clk_notifier_begin_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:1935:1-20: clk_notifier_is_prepared() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
>> drivers/clk/clk.c:1949:1-20: clk_notifier_prepare() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:1961:1-20: clk_notifier_complete() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock); check prototype
   drivers/clk/clk.c:2091:1-20: __clk_recalc_accuracies() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2170:1-20: __clk_recalc_rates() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2425:1-20: clk_notify_parent_change() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2790:1-20: clk_core_req_round_rate_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:2973:1-20: clk_set_rate_range_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3218:1-20: clk_core_set_parent_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3332:1-20: clk_core_set_phase_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3405:1-20: clk_core_get_phase() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:3496:1-20: clk_core_set_duty_cycle_nolock() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4466:1-20: clk_core_unlink_consumer() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)
   drivers/clk/clk.c:4898:1-20: clk_core_evict_parent_cache() asserts &prepare_lock is held but lacks __must_hold(&prepare_lock) or __must_hold_shared(&prepare_lock)

vim +1949 drivers/clk/clk.c

2f16685cfdd6383 James Hilliard 2026-12-28  1945  
2f16685cfdd6383 James Hilliard 2026-12-28  1946  bool clk_notifier_prepare(struct clk_notifier_guard *guard,
2f16685cfdd6383 James Hilliard 2026-12-28  1947  			  const struct clk_notifier_data *data)
2f16685cfdd6383 James Hilliard 2026-12-28  1948  {
81dedfd782fb2fe James Hilliard 2026-12-28 @1949  	lockdep_assert_held(&prepare_lock);
81dedfd782fb2fe James Hilliard 2026-12-28  1950  	if (!data->context || guard->cookie)
2f16685cfdd6383 James Hilliard 2026-12-28  1951  		return false;
2f16685cfdd6383 James Hilliard 2026-12-28  1952  
2f16685cfdd6383 James Hilliard 2026-12-28  1953  	guard->cookie = data->context->cookie;
2f16685cfdd6383 James Hilliard 2026-12-28  1954  	return true;
2f16685cfdd6383 James Hilliard 2026-12-28  1955  }
2f16685cfdd6383 James Hilliard 2026-12-28  1956  EXPORT_SYMBOL_GPL(clk_notifier_prepare);
2f16685cfdd6383 James Hilliard 2026-12-28  1957  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
