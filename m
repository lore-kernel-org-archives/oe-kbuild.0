Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338350;
	b=xsldAZG0ulsB2Nv3lumuvvt8lO3vlVzMdqegrzMIQBqGRtSCsSgao+P9ge+FNlmPCVUQ
	 8x77RrrEru1tx9T9BSk2ewGIPORV6iO0jHgESrQdc8m0ri2Pt3jEqqXvV9WnThqDOemqB
	 2eG9R+YJjf/LaxUz5Cg8b7Xe0La6pP+jX7TdvfYz1lqW3DBPaDTzRF7ojQrnVEBK9ZwQw
	 st5BHf/3cgzIOGrX/o1OT7h9rbk36DHecPM8FNQZ+ka7etL+OgB7xcHU+su2T4fnPQ+5g
	 loV+cjnIbXUKSG2pRbLTu1+kLnwGxzmxJAZGLc9bGKMR4TExGDY17pfhVDSaREUCZKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338350;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cb8vu7Oalq6hH4zZVB33Wk6AIyBZP5pSR56Bh793vDU=;
	b=xCN1i58ONJN0kBXdH/jwvDP7tqQodMIrxZvMbnItLUHQG2FZxWmQtNLTHSjPuvoVsrf7
	 H9WMKyWvkkWV1Tp+yuX6ewkb1PY8xPMqYaXjLJoP5Lif+54/XSKODaiQz2cPV2hx08T4/
	 hu1zFXjgZ+BvbhOOjRQKc99+wcs016cHCYdfU7fsaN8Gn3hsd9h0uwPHdfpXNzBHIR1/O
	 hysEGJGTAfFotoQG2HbFSo3Fo2KmM3WJ/rg0T7GgwKAnvhw2ahbqKCSaEMQjVt7Svx7Hz
	 b7W0mKEmCG9Id2+gcnoFb/kRb8wsHCnV+gOZ/Hit3GX++KqBr+JFGfaraIi/m+tbL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kUBMR+hM;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9EE606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 22:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F9EE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kUBMR+hM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796338350; x=1827874350;
  h=date:from:to:cc:subject:message-id;
  bh=cb8vu7Oalq6hH4zZVB33Wk6AIyBZP5pSR56Bh793vDU=;
  b=kUBMR+hMdTHfwlIBgGrpzLXbOjKGn39dBfx9vC1/Yy6OmmvEtWWQl2Ka
   Z+GeLoFAoPcdRB1u5MD0EU1WelKsBYMNS427/LwRzgP9a1okzi7EISx3G
   8Nk33IaH5K96ApZrebo8TYPjOj75fF3A3LdXp3uWW9DOcgL6VxIYiSxEN
   mcTLb4bqUFLSESOv8e3LTVnY1IfIpoUdMq6L/vVz4LwUL4g0pIPFFPYtW
   viwg5+Lv9G2Rytgdw7uPIpf4XVmafQMx5RwgfFDFxDWhMbqs2veb4QJCD
   kCGSk4HZVAfniUJD/xsztxqwmbDZB3bQlpgUmnEWNvIMhXRtS3fVEmr77
   Q==;
X-CSE-ConnectionGUID: m8LEg/vUSPSerJmYAqfnKQ==
X-CSE-MsgGUID: kL5gtHVeT8yd37p4BevDBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5332384"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5332384"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:52:29 -0800
X-CSE-ConnectionGUID: JdORQ8lqSCSl9lJ0Ckx5yg==
X-CSE-MsgGUID: GIE4TAqdQSG5+kisl6GHPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15577785"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 14:52:28 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFf8-0000000040L-0VFp;
	Thu, 03 Dec 2026 22:52:26 +0000
Date: Thu, 03 Dec 2026 23:52:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/wireless/morsemicro/mm81x/rc.c:161:14: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203234215.SwdhAzfx-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Lachlan Hodges <lachlan.hodges@morsemicro.com>
CC: Andrew Pope <andrew.pope@morsemicro.com>
CC: Arien Judge <arien.judge@morsemicro.com>
CC: Ayman Grais <ayman.grais@morsemicro.com>
CC: Bassem Dawood <bassem@morsemicro.com>
CC: Chetan Mistry <chetan.mistry@morsemicro.com>
CC: Dan Callaghan <dan.callaghan@morsemicro.com>
CC: James Herbert <james.herbert@morsemicro.com>
CC: Sahand Maleki <sahand.maleki@morsemicro.com>
CC: Simon Wadsworth <simon@morsemicro.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: b1906cea00b021acea22460225401d5b27bc7c36 wifi: mm81x: add mm81x Wi-Fi HaLow driver
date:   5 months ago
:::::: branch date: 6 hours ago
:::::: commit date: 5 months ago
config: loongarch-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203234215.SwdhAzfx-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203234215.SwdhAzfx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b1906cea00b0 ("wifi: mm81x: add mm81x Wi-Fi HaLow driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203234215.SwdhAzfx-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/wireless/morsemicro/mm81x/rc.c:161:14: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/rc.c:161:14: sparse:   also defined here
--
>> drivers/net/wireless/morsemicro/mm81x/core.c:80:25: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/core.c:80:25: sparse:   also defined here
   drivers/net/wireless/morsemicro/mm81x/core.c:84:24: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/core.c:84:24: sparse:   also defined here
--
>> drivers/net/wireless/morsemicro/mm81x/yaps.c:25:33: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/yaps.c:25:33: sparse:   also defined here
   drivers/net/wireless/morsemicro/mm81x/yaps.c:31:35: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/yaps.c:31:35: sparse:   also defined here
--
>> drivers/net/wireless/morsemicro/mm81x/command.c:336:15: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/command.c:336:15: sparse:   also defined here
   drivers/net/wireless/morsemicro/mm81x/command.c:466:15: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/command.c:466:15: sparse:   also defined here
--
>> drivers/net/wireless/morsemicro/mm81x/fw.c:484:20: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/fw.c:484:20: sparse:   also defined here
--
>> drivers/net/wireless/morsemicro/mm81x/yaps_hw.c:655:26: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/yaps_hw.c:655:26: sparse:   also defined here
   drivers/net/wireless/morsemicro/mm81x/yaps_hw.c:662:17: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/yaps_hw.c:662:17: sparse:   also defined here
   drivers/net/wireless/morsemicro/mm81x/yaps_hw.c:669:17: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/yaps_hw.c:669:17: sparse:   also defined here
--
>> drivers/net/wireless/morsemicro/mm81x/mac.c:272:16: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/mac.c:272:16: sparse:   also defined here
   drivers/net/wireless/morsemicro/mm81x/mac.c:709:28: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/mac.c:709:28: sparse:   also defined here
   drivers/net/wireless/morsemicro/mm81x/mac.c:731:31: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/mac.c:731:31: sparse:   also defined here
   drivers/net/wireless/morsemicro/mm81x/mac.c:825:26: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/mac.c:825:26: sparse:   also defined here
   drivers/net/wireless/morsemicro/mm81x/mac.c:1572:18: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/mac.c:1572:18: sparse:   also defined here
--
>> drivers/net/wireless/morsemicro/mm81x/usb.c:670:17: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/usb.c:670:17: sparse:   also defined here
   drivers/net/wireless/morsemicro/mm81x/usb.c:677:17: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/morsemicro/mm81x/usb.c:677:17: sparse:   also defined here

vim +161 drivers/net/wireless/morsemicro/mm81x/rc.c

b1906cea00b021a Lachlan Hodges 2026-07-07  121  
b1906cea00b021a Lachlan Hodges 2026-07-07  122  int mm81x_rc_sta_add(struct mm81x *mors, struct ieee80211_vif *vif,
b1906cea00b021a Lachlan Hodges 2026-07-07  123  		     struct ieee80211_sta *sta)
b1906cea00b021a Lachlan Hodges 2026-07-07  124  {
b1906cea00b021a Lachlan Hodges 2026-07-07  125  	struct ieee80211_sta_s1g_cap *s1g_cap = &sta->deflink.s1g_cap;
b1906cea00b021a Lachlan Hodges 2026-07-07  126  	struct mm81x_sta *msta = (struct mm81x_sta *)sta->drv_priv;
b1906cea00b021a Lachlan Hodges 2026-07-07  127  	struct mmrc_sta_capabilities caps;
b1906cea00b021a Lachlan Hodges 2026-07-07  128  	int oper_bw_mhz = cfg80211_chandef_get_width(&mors->chandef);
b1906cea00b021a Lachlan Hodges 2026-07-07  129  	size_t table_mem_size;
b1906cea00b021a Lachlan Hodges 2026-07-07  130  	struct mmrc_table *tb;
b1906cea00b021a Lachlan Hodges 2026-07-07  131  
b1906cea00b021a Lachlan Hodges 2026-07-07  132  	memset(&caps, 0, sizeof(caps));
b1906cea00b021a Lachlan Hodges 2026-07-07  133  
b1906cea00b021a Lachlan Hodges 2026-07-07  134  	mm81x_rc_sta_add_s1g_sta_caps(mors, &caps, s1g_cap);
b1906cea00b021a Lachlan Hodges 2026-07-07  135  
b1906cea00b021a Lachlan Hodges 2026-07-07  136  	/* Configure STA for support up to 8MHZ */
b1906cea00b021a Lachlan Hodges 2026-07-07  137  	while (oper_bw_mhz > 0) {
b1906cea00b021a Lachlan Hodges 2026-07-07  138  		caps.bandwidth |= BIT(MM81X_RC_BW_TO_MMRC_BW(oper_bw_mhz));
b1906cea00b021a Lachlan Hodges 2026-07-07  139  		oper_bw_mhz >>= 1;
b1906cea00b021a Lachlan Hodges 2026-07-07  140  	}
b1906cea00b021a Lachlan Hodges 2026-07-07  141  
b1906cea00b021a Lachlan Hodges 2026-07-07  142  	/* Configure STA for short and long guard */
b1906cea00b021a Lachlan Hodges 2026-07-07  143  	mm81x_rc_sta_config_guard_per_bw(sta, &caps);
b1906cea00b021a Lachlan Hodges 2026-07-07  144  
b1906cea00b021a Lachlan Hodges 2026-07-07  145  	/* Set max rates */
b1906cea00b021a Lachlan Hodges 2026-07-07  146  	if (mors->hw->max_rates > 0 &&
b1906cea00b021a Lachlan Hodges 2026-07-07  147  	    mors->hw->max_rates < IEEE80211_TX_MAX_RATES)
b1906cea00b021a Lachlan Hodges 2026-07-07  148  		caps.max_rates = mors->hw->max_rates;
b1906cea00b021a Lachlan Hodges 2026-07-07  149  	else
b1906cea00b021a Lachlan Hodges 2026-07-07  150  		caps.max_rates = IEEE80211_TX_MAX_RATES;
b1906cea00b021a Lachlan Hodges 2026-07-07  151  
b1906cea00b021a Lachlan Hodges 2026-07-07  152  	/* Set max reties */
b1906cea00b021a Lachlan Hodges 2026-07-07  153  	if (mors->hw->max_rate_tries >= MMRC_MIN_CHAIN_ATTEMPTS &&
b1906cea00b021a Lachlan Hodges 2026-07-07  154  	    mors->hw->max_rate_tries < MMRC_MAX_CHAIN_ATTEMPTS)
b1906cea00b021a Lachlan Hodges 2026-07-07  155  		caps.max_retries = mors->hw->max_rate_tries;
b1906cea00b021a Lachlan Hodges 2026-07-07  156  	else
b1906cea00b021a Lachlan Hodges 2026-07-07  157  		caps.max_retries = MMRC_MAX_CHAIN_ATTEMPTS;
b1906cea00b021a Lachlan Hodges 2026-07-07  158  
b1906cea00b021a Lachlan Hodges 2026-07-07  159  	WARN_ON(msta->rc.tb);
b1906cea00b021a Lachlan Hodges 2026-07-07  160  	table_mem_size = mmrc_memory_required_for_caps(&caps);
b1906cea00b021a Lachlan Hodges 2026-07-07 @161  	tb = kzalloc(table_mem_size, GFP_KERNEL);
b1906cea00b021a Lachlan Hodges 2026-07-07  162  	if (!tb)
b1906cea00b021a Lachlan Hodges 2026-07-07  163  		return -ENOMEM;
b1906cea00b021a Lachlan Hodges 2026-07-07  164  
b1906cea00b021a Lachlan Hodges 2026-07-07  165  	/* Initialise the STA rate control table */
b1906cea00b021a Lachlan Hodges 2026-07-07  166  	mmrc_sta_init(tb, &caps, msta->avg_rssi);
b1906cea00b021a Lachlan Hodges 2026-07-07  167  
b1906cea00b021a Lachlan Hodges 2026-07-07  168  	spin_lock_bh(&mors->mrc.lock);
b1906cea00b021a Lachlan Hodges 2026-07-07  169  	kfree(msta->rc.tb);
b1906cea00b021a Lachlan Hodges 2026-07-07  170  	msta->rc.tb = tb;
b1906cea00b021a Lachlan Hodges 2026-07-07  171  	list_add(&msta->rc.list, &mors->mrc.stas);
b1906cea00b021a Lachlan Hodges 2026-07-07  172  	msta->rc.last_update = jiffies;
b1906cea00b021a Lachlan Hodges 2026-07-07  173  	spin_unlock_bh(&mors->mrc.lock);
b1906cea00b021a Lachlan Hodges 2026-07-07  174  
b1906cea00b021a Lachlan Hodges 2026-07-07  175  	return 0;
b1906cea00b021a Lachlan Hodges 2026-07-07  176  }
b1906cea00b021a Lachlan Hodges 2026-07-07  177  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
