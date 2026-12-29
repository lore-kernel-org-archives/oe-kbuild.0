Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530895;
	b=niYmKJOUJp6xCSEoW9nzqTfbo1i9uTgKLqELc8AsWl8xqRpHH+AqQRp7W/AZmt9g5MCE
	 psP/cqcXkYQ/u3MSyU6Psglk/WJXUTJiY4XpQPTKg0pw4IO5fjTXt0wr8xzKPrU7Nm5ro
	 lhq0wt1cPxXeOL8DzuyZTmNPdKOdRjrh2MDi9UWaS/6m2lEBqRL4WO1F+y6JWjGZhJIKX
	 7nFOiJOUmv3KkwH0b/q11XzuSjZrfX/Js7HqZg2d6ONom8Ikug41fGSjzi2HpyqS951zj
	 ZzxXWPvtULdbLwRns8DKERdumX9bXp5Pcw9OuziJ9O7XBWvlLxfAKmz/Y9RHO68CSEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530895;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=knY3XANJlN3cPYzy9XX5UUjGq18Y6AHorMQUgI05DXA=;
	b=pmLbn6J/9r2ChhYXsPX2nM+ghkopSsTZ3cRYFenvlD1NwN/OJKYgC1PEFaKdkt/9777p
	 40wR8mYGmtHavGLtk6wAx1x0tgw1ppCTIrnKd5ZaSM8JS1VSPiTec8bCxBczDcieAD5+X
	 Xwk423aFr9k1nuS3rDolO9PIv22hzhIYcbe4RN7aHT5zBfeiLmT6+W9R83E6jddBAhFqP
	 t3k21JcmdHatwX2/RYWIyP8Yt2/If/9bCyi6+8eAf3su6689SB3Qa1er7iFf2yP7K+I84
	 UK1A8hUXhianDUNIfrdEOxGIxVHw/sITAWDZu+FjpmwmJ/ODs2EEzr1k6HC6n1iwOHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NtHMYla+;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08813606A330
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 07:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08813606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NtHMYla+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798530894; x=1830066894;
  h=date:from:to:cc:subject:message-id;
  bh=knY3XANJlN3cPYzy9XX5UUjGq18Y6AHorMQUgI05DXA=;
  b=NtHMYla+XbaonIjYX54zwnD6nLvPy7bvfCQ9bMVLIvaoiF3HrI5GWxr3
   PlqxpkJTR0Fg8sfkjIf55XiO+YRGPXrq/XQc7ZlckqnUfhfWHVHkDdMA3
   A+AaLdqLY3YX3iEQeubkoiE8znTOx77mfxbKRtRI8EWlzO03NaGbazVmQ
   Jn6WH/b80kvLpFk+sQ+Ml9aWAoggawThEAtiYcsH38S/ICUoE20qnW/5M
   cSOAEw2iKAjAcN+A15KuhXGwN9aO4wqz6rMrE4Zp0AEWthnZtym+ed4mv
   HJnVss6HXBU2a5FTikT6jkSTAl0mqSR5o5CezkqcYrEJvasGpS/Qb1FCU
   w==;
X-CSE-ConnectionGUID: cWhfVqKyQR6E+/iZ5sRJ5A==
X-CSE-MsgGUID: 0ze78A3uSD2pG7zn7X4asw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7499322"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7499322"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 23:54:53 -0800
X-CSE-ConnectionGUID: o/96LWrLRxGDzOgfLhrl8Q==
X-CSE-MsgGUID: fQUqccViQj+6Ax0Mkc0yRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22353885"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 28 Dec 2026 23:54:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiS2k-0000000048X-0Voz;
	Tue, 29 Dec 2026 07:54:50 +0000
Date: Tue, 29 Dec 2026 08:54:11 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: net/wireless/reg.c:3674:1-20: regulatory_hint_disconnect()
 asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or
 __must_hold_shared(&cfg80211_mutex); check prototype
Message-ID: <20261229085014.61Cgn4zJ-lkp@intel.com>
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
TO: Johannes Berg <johannes.berg@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 17090b50d8e7aa3c1acac65ff42c4486bd3af350 wifi: cfg80211: drop RTNL from disconnect_work
date:   3 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 3 months ago
config: mips-randconfig-r2107-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229085014.61Cgn4zJ-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 17090b50d8e7 ("wifi: cfg80211: drop RTNL from disconnect_work")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229085014.61Cgn4zJ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   net/wireless/reg.c:318:1-20: reset_regdomains() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
   net/wireless/reg.c:460:1-20: cfg80211_save_user_regdom() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
   net/wireless/reg.c:1049:1-20: query_regdb_file() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
   net/wireless/reg.c:2585:1-20: update_all_wiphy_regulatory() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
   net/wireless/reg.c:3069:1-20: wiphy_all_share_dfs_chan_state() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
   net/wireless/reg.c:3260:1-20: reg_process_self_managed_hints() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
   net/wireless/reg.c:3556:1-20: restore_regulatory_settings() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:3674:1-20: regulatory_hint_disconnect() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex); check prototype
   net/wireless/reg.c:4196:1-20: wiphy_regulatory_deregister() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex); check prototype
   net/wireless/reg.c:4336:1-20: regulatory_propagate_dfs_state() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex); check prototype
   net/wireless/reg.c:2505:1-20: reg_leave_invalid_chans_wk() asserts &wiphy->mtx is held but lacks __must_hold(&wiphy->mtx) or __must_hold_shared(&wiphy->mtx); check prototype

vim +3674 net/wireless/reg.c

7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3671  
09d989d179d0c6 Luis R. Rodriguez           2010-01-29  3672  void regulatory_hint_disconnect(void)
09d989d179d0c6 Luis R. Rodriguez           2010-01-29  3673  {
17090b50d8e7aa Johannes Berg               2026-10-11 @3674  	lockdep_assert_held(&cfg80211_mutex);
294e01e7ac92e4 Johannes Berg               2026-10-06  3675  
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3676  	/* Restore of regulatory settings is not required when wiphy(s)
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3677  	 * ignore IE from connected access point but clearance of beacon hints
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3678  	 * is required when wiphy(s) supports beacon hints.
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3679  	 */
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3680  	if (is_wiphy_all_set_reg_flag(REGULATORY_COUNTRY_IE_IGNORE)) {
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3681  		struct reg_beacon *reg_beacon, *btmp;
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3682  
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3683  		if (is_wiphy_all_set_reg_flag(REGULATORY_DISABLE_BEACON_HINTS))
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3684  			return;
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3685  
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3686  		spin_lock_bh(&reg_pending_beacons_lock);
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3687  		list_for_each_entry_safe(reg_beacon, btmp,
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3688  					 &reg_pending_beacons, list) {
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3689  			list_del(&reg_beacon->list);
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3690  			kfree(reg_beacon);
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3691  		}
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3692  		spin_unlock_bh(&reg_pending_beacons_lock);
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3693  
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3694  		list_for_each_entry_safe(reg_beacon, btmp,
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3695  					 &reg_beacon_list, list) {
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3696  			list_del(&reg_beacon->list);
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3697  			kfree(reg_beacon);
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3698  		}
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3699  
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3700  		return;
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3701  	}
7417844b63d4b0 Rajeev Kumar Sirasanagandla 2018-07-10  3702  
c799ba6eab7a1b Johannes Berg               2015-12-11  3703  	pr_debug("All devices are disconnected, going to restore regulatory settings\n");
e646a0257b64db Johannes Berg               2019-02-05  3704  	restore_regulatory_settings(false, true);
09d989d179d0c6 Luis R. Rodriguez           2010-01-29  3705  }
09d989d179d0c6 Luis R. Rodriguez           2010-01-29  3706  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
