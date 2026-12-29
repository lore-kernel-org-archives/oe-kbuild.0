Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525912;
	b=PunnXdKF7uU1hHGP3ZTgGm3z4gZCoeOass/RkjsNFBQ/cb4Kzg/6BUv7Ea2Wf0+Nl2Yg
	 n8Z9RxbUGRsNLwQgQwPPlbXCajQ/j4aC2eaw/K/gNKqd/9AP6gAJG6SQeyL1KW68Tkxcn
	 RK8kFfccEaQUWCDSjB8lEAm43E7T4cSfBzi0Ubu/HZL/ZdrU1LbviWG/auOtlEeu+DAXT
	 FHDUjs0PkhKbn+bAl7A4yHYQaIqrgDtQjz259QTBQXrB7U6XG2iQUP4ctBqLny4fweTV/
	 D63ZanlQXIy3Nmx9uhyFQFgiGwBUPpG5xg13d+O9+1hzj0BVB2HVr6u537bNmWSEhBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525912;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dObEP5UXxE1dKF/azxUYmQAZ+zmhDxTdLnj2j2H71BQ=;
	b=LBnfDQUbdyRaQrutis0V1gqXQUqILa4c8zQaeD1wU/PIQRGIUtY0s04vZduHS1tAgQzc
	 5DwGbRVJvoSC/a1K45RfiXkp+cIXI+kl9dZdl8G9pN1GoAJ+UDb8V3ur+Hl72outT/mpm
	 2cweAAsSsndIFduXixBslTX4zJ3r5ucndSXuXgfTQaN4TxhBanex8Lg6wQ+AbiI1tyimW
	 XNiNQK8z4B76NvD6dbKFBmXBxjjrzD5lrstT+WSWuLQoGfKOmUNfTGXKwMWNNpG3a2yLi
	 aw5sFbAdi4V7qgpufuMDhmo8OHRiXFi+NfvNXpxxDTxjQmj6d+3JTYNtV0XZHFlBI+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N0cFfod2;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6943F606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 06:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6943F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N0cFfod2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798525912; x=1830061912;
  h=date:from:to:cc:subject:message-id;
  bh=dObEP5UXxE1dKF/azxUYmQAZ+zmhDxTdLnj2j2H71BQ=;
  b=N0cFfod2TEEsMXzdtHTl1BBLjR09RXUCFb/PO/7n48CJ/dS1aFiPnzve
   kao8VbtN2gA+ec1pEFHamaL3KJqVL18Ksz3wwtiTxLNDZl67z1g2YoOlY
   s+15kofyG1nfB7DArfTCO88W1WUnRZZC+qCXSFI4hUn2y+q5tmZK6W8LJ
   Q7Cs7gO6LcPI7leILeFZMNyNSG3VuUFdNegygDfU+MGJ34vxO7+jBQp1F
   zGk6IYMiHtxtbQzo9K2sRnxkGJrrvG2PcHUwg7x5YKWG3+4YOFpSz5wjX
   jY4st61VQTt0hAsTSKmqTNtCfBiD6IqQD/8CjNi2kdWr5A/uHnUeFgMIl
   A==;
X-CSE-ConnectionGUID: x/8R9tfYSLaMZrLvEcY/0A==
X-CSE-MsgGUID: qBRFLwYyTAiYnB0XPZM8qg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7397224"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7397224"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:31:51 -0800
X-CSE-ConnectionGUID: aPepNsUFQIOogOhgfSyf2g==
X-CSE-MsgGUID: 85VkoGCKRfKSJBP/YQxJdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22041178"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 28 Dec 2026 22:31:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiQkN-0000000045t-0gQ4;
	Tue, 29 Dec 2026 06:31:47 +0000
Date: Tue, 29 Dec 2026 07:31:45 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: net/wireless/reg.c:321:1-20: reset_regdomains() asserts
 &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or
 __must_hold_shared(&cfg80211_mutex)
Message-ID: <20261229072310.cv1XHIsn-lkp@intel.com>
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
commit: 294e01e7ac92e4d518e9aba029846412e83b63f6 wifi: cfg80211: add a mutex for regulatory/device list
date:   3 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 3 months ago
config: mips-randconfig-r2107-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229072310.cv1XHIsn-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 294e01e7ac92 ("wifi: cfg80211: add a mutex for regulatory/device list")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229072310.cv1XHIsn-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> net/wireless/reg.c:321:1-20: reset_regdomains() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:463:1-20: cfg80211_save_user_regdom() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:1060:1-20: query_regdb_file() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:2598:1-20: update_all_wiphy_regulatory() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:3081:1-20: wiphy_all_share_dfs_chan_state() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:3269:1-20: reg_process_self_managed_hints() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:3567:1-20: restore_regulatory_settings() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:4175:1-20: wiphy_regulatory_register() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex); check prototype
>> net/wireless/reg.c:4204:1-20: wiphy_regulatory_deregister() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex); check prototype
>> net/wireless/reg.c:4344:1-20: regulatory_propagate_dfs_state() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex); check prototype
   net/wireless/reg.c:2517:1-20: reg_leave_invalid_chans_wk() asserts &wiphy->mtx is held but lacks __must_hold(&wiphy->mtx) or __must_hold_shared(&wiphy->mtx); check prototype

vim +321 net/wireless/reg.c

05f1a3ea2dc0d5 Luis R. Rodriguez   2013-11-05  315  
379b82f4c9dc6e Johannes Berg       2012-12-06  316  static void reset_regdomains(bool full_reset,
379b82f4c9dc6e Johannes Berg       2012-12-06  317  			     const struct ieee80211_regdomain *new_regdom)
734366deaee05b Johannes Berg       2008-09-15  318  {
458f4f9e960b9a Johannes Berg       2012-12-06  319  	const struct ieee80211_regdomain *r;
458f4f9e960b9a Johannes Berg       2012-12-06  320  
294e01e7ac92e4 Johannes Berg       2026-10-06 @321  	lockdep_assert_held(&cfg80211_mutex);
e8da2bb4fe9ecb Johannes Berg       2012-12-03  322  
458f4f9e960b9a Johannes Berg       2012-12-06  323  	r = get_cfg80211_regdom();
458f4f9e960b9a Johannes Berg       2012-12-06  324  
942b25cf9028e7 Johannes Berg       2008-09-15  325  	/* avoid freeing static information or freeing something twice */
458f4f9e960b9a Johannes Berg       2012-12-06  326  	if (r == cfg80211_world_regdom)
458f4f9e960b9a Johannes Berg       2012-12-06  327  		r = NULL;
942b25cf9028e7 Johannes Berg       2008-09-15  328  	if (cfg80211_world_regdom == &world_regdom)
942b25cf9028e7 Johannes Berg       2008-09-15  329  		cfg80211_world_regdom = NULL;
458f4f9e960b9a Johannes Berg       2012-12-06  330  	if (r == &world_regdom)
458f4f9e960b9a Johannes Berg       2012-12-06  331  		r = NULL;
942b25cf9028e7 Johannes Berg       2008-09-15  332  
458f4f9e960b9a Johannes Berg       2012-12-06  333  	rcu_free_regdom(r);
458f4f9e960b9a Johannes Berg       2012-12-06  334  	rcu_free_regdom(cfg80211_world_regdom);
734366deaee05b Johannes Berg       2008-09-15  335  
a3d2eaf0dcad6d Johannes Berg       2008-09-15  336  	cfg80211_world_regdom = &world_regdom;
458f4f9e960b9a Johannes Berg       2012-12-06  337  	rcu_assign_pointer(cfg80211_regdomain, new_regdom);
a042994dd377d8 Luis R. Rodriguez   2011-11-28  338  
a042994dd377d8 Luis R. Rodriguez   2011-11-28  339  	if (!full_reset)
a042994dd377d8 Luis R. Rodriguez   2011-11-28  340  		return;
a042994dd377d8 Luis R. Rodriguez   2011-11-28  341  
05f1a3ea2dc0d5 Luis R. Rodriguez   2013-11-05  342  	reg_update_last_request(&core_request_world);
734366deaee05b Johannes Berg       2008-09-15  343  }
734366deaee05b Johannes Berg       2008-09-15  344  
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  345  /*
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  346   * Dynamic world regulatory domain requested by the wireless
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  347   * core upon initialization
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  348   */
a3d2eaf0dcad6d Johannes Berg       2008-09-15  349  static void update_world_regdomain(const struct ieee80211_regdomain *rd)
734366deaee05b Johannes Berg       2008-09-15  350  {
c492db370c17c4 Johannes Berg       2012-12-06  351  	struct regulatory_request *lr;
734366deaee05b Johannes Berg       2008-09-15  352  
c492db370c17c4 Johannes Berg       2012-12-06  353  	lr = get_last_request();
734366deaee05b Johannes Berg       2008-09-15  354  
c492db370c17c4 Johannes Berg       2012-12-06  355  	WARN_ON(!lr);
e8da2bb4fe9ecb Johannes Berg       2012-12-03  356  
379b82f4c9dc6e Johannes Berg       2012-12-06  357  	reset_regdomains(false, rd);
734366deaee05b Johannes Berg       2008-09-15  358  
734366deaee05b Johannes Berg       2008-09-15  359  	cfg80211_world_regdom = rd;
734366deaee05b Johannes Berg       2008-09-15  360  }
734366deaee05b Johannes Berg       2008-09-15  361  
a3d2eaf0dcad6d Johannes Berg       2008-09-15  362  bool is_world_regdom(const char *alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  363  {
b2e1b30290539b Luis R. Rodriguez   2008-09-09  364  	if (!alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  365  		return false;
1a9193185f462a Johannes Berg       2012-12-03  366  	return alpha2[0] == '0' && alpha2[1] == '0';
b2e1b30290539b Luis R. Rodriguez   2008-09-09  367  }
8318d78a44d49a Johannes Berg       2008-01-24  368  
a3d2eaf0dcad6d Johannes Berg       2008-09-15  369  static bool is_alpha2_set(const char *alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  370  {
b2e1b30290539b Luis R. Rodriguez   2008-09-09  371  	if (!alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  372  		return false;
1a9193185f462a Johannes Berg       2012-12-03  373  	return alpha2[0] && alpha2[1];
b2e1b30290539b Luis R. Rodriguez   2008-09-09  374  }
8318d78a44d49a Johannes Berg       2008-01-24  375  
a3d2eaf0dcad6d Johannes Berg       2008-09-15  376  static bool is_unknown_alpha2(const char *alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  377  {
b2e1b30290539b Luis R. Rodriguez   2008-09-09  378  	if (!alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  379  		return false;
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  380  	/*
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  381  	 * Special case where regulatory domain was built by driver
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  382  	 * but a specific alpha2 cannot be determined
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  383  	 */
1a9193185f462a Johannes Berg       2012-12-03  384  	return alpha2[0] == '9' && alpha2[1] == '9';
b2e1b30290539b Luis R. Rodriguez   2008-09-09  385  }
8318d78a44d49a Johannes Berg       2008-01-24  386  
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  387  static bool is_intersected_alpha2(const char *alpha2)
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  388  {
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  389  	if (!alpha2)
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  390  		return false;
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  391  	/*
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  392  	 * Special case where regulatory domain is the
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  393  	 * result of an intersection between two regulatory domain
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  394  	 * structures
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  395  	 */
1a9193185f462a Johannes Berg       2012-12-03  396  	return alpha2[0] == '9' && alpha2[1] == '8';
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  397  }
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  398  
a3d2eaf0dcad6d Johannes Berg       2008-09-15  399  static bool is_an_alpha2(const char *alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  400  {
b2e1b30290539b Luis R. Rodriguez   2008-09-09  401  	if (!alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  402  		return false;
59b348be7597c4 Nikita Zhandarovich 2025-02-28  403  	return isascii(alpha2[0]) && isalpha(alpha2[0]) &&
59b348be7597c4 Nikita Zhandarovich 2025-02-28  404  	       isascii(alpha2[1]) && isalpha(alpha2[1]);
b2e1b30290539b Luis R. Rodriguez   2008-09-09  405  }
8318d78a44d49a Johannes Berg       2008-01-24  406  
a3d2eaf0dcad6d Johannes Berg       2008-09-15  407  static bool alpha2_equal(const char *alpha2_x, const char *alpha2_y)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  408  {
b2e1b30290539b Luis R. Rodriguez   2008-09-09  409  	if (!alpha2_x || !alpha2_y)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  410  		return false;
1a9193185f462a Johannes Berg       2012-12-03  411  	return alpha2_x[0] == alpha2_y[0] && alpha2_x[1] == alpha2_y[1];
b2e1b30290539b Luis R. Rodriguez   2008-09-09  412  }
59d393ad92f719 Tony Vroon          2008-06-11  413  
69b1572bd82046 Luis R. Rodriguez   2009-02-21  414  static bool regdom_changes(const char *alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  415  {
458f4f9e960b9a Johannes Berg       2012-12-06  416  	const struct ieee80211_regdomain *r = get_cfg80211_regdom();
761cf7ecffc4bc Luis R. Rodriguez   2009-02-21  417  
458f4f9e960b9a Johannes Berg       2012-12-06  418  	if (!r)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  419  		return true;
458f4f9e960b9a Johannes Berg       2012-12-06  420  	return !alpha2_equal(r->alpha2, alpha2);
8318d78a44d49a Johannes Berg       2008-01-24  421  }
8318d78a44d49a Johannes Berg       2008-01-24  422  
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  423  /*
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  424   * The NL80211_REGDOM_SET_BY_USER regdom alpha2 is cached, this lets
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  425   * you know if a valid regulatory hint with NL80211_REGDOM_SET_BY_USER
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  426   * has ever been issued.
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  427   */
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  428  static bool is_user_regdom_saved(void)
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  429  {
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  430  	if (user_alpha2[0] == '9' && user_alpha2[1] == '7')
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  431  		return false;
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  432  
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  433  	/* This would indicate a mistake on the design */
1a9193185f462a Johannes Berg       2012-12-03  434  	if (WARN(!is_world_regdom(user_alpha2) && !is_an_alpha2(user_alpha2),
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  435  		 "Unexpected user alpha2: %c%c\n",
1a9193185f462a Johannes Berg       2012-12-03  436  		 user_alpha2[0], user_alpha2[1]))
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  437  		return false;
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  438  
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  439  	return true;
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  440  }
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  441  
e9763c3c295a8b Johannes Berg       2012-12-03  442  static const struct ieee80211_regdomain *
e9763c3c295a8b Johannes Berg       2012-12-03  443  reg_copy_regd(const struct ieee80211_regdomain *src_regd)
3b377ea9d4efc9 John W. Linville    2009-12-18  444  {
3b377ea9d4efc9 John W. Linville    2009-12-18  445  	struct ieee80211_regdomain *regd;
3b377ea9d4efc9 John W. Linville    2009-12-18  446  	unsigned int i;
3b377ea9d4efc9 John W. Linville    2009-12-18  447  
323bbfcf1ef883 Linus Torvalds      2026-02-21  448  	regd = kzalloc_flex(*regd, reg_rules, src_regd->n_reg_rules);
3b377ea9d4efc9 John W. Linville    2009-12-18  449  	if (!regd)
e9763c3c295a8b Johannes Berg       2012-12-03  450  		return ERR_PTR(-ENOMEM);
3b377ea9d4efc9 John W. Linville    2009-12-18  451  
3b377ea9d4efc9 John W. Linville    2009-12-18  452  	memcpy(regd, src_regd, sizeof(struct ieee80211_regdomain));
3b377ea9d4efc9 John W. Linville    2009-12-18  453  
38cb87ee47fb82 Stanislaw Gruszka   2018-08-22  454  	for (i = 0; i < src_regd->n_reg_rules; i++)
3b377ea9d4efc9 John W. Linville    2009-12-18  455  		memcpy(&regd->reg_rules[i], &src_regd->reg_rules[i],
3b377ea9d4efc9 John W. Linville    2009-12-18  456  		       sizeof(struct ieee80211_reg_rule));
3b377ea9d4efc9 John W. Linville    2009-12-18  457  
e9763c3c295a8b Johannes Berg       2012-12-03  458  	return regd;
3b377ea9d4efc9 John W. Linville    2009-12-18  459  }
3b377ea9d4efc9 John W. Linville    2009-12-18  460  
e646a0257b64db Johannes Berg       2019-02-05  461  static void cfg80211_save_user_regdom(const struct ieee80211_regdomain *rd)
e646a0257b64db Johannes Berg       2019-02-05  462  {
294e01e7ac92e4 Johannes Berg       2026-10-06 @463  	lockdep_assert_held(&cfg80211_mutex);
e646a0257b64db Johannes Berg       2019-02-05  464  
e646a0257b64db Johannes Berg       2019-02-05  465  	if (!IS_ERR(cfg80211_user_regdom))
e646a0257b64db Johannes Berg       2019-02-05  466  		kfree(cfg80211_user_regdom);
e646a0257b64db Johannes Berg       2019-02-05  467  	cfg80211_user_regdom = reg_copy_regd(rd);
e646a0257b64db Johannes Berg       2019-02-05  468  }
e646a0257b64db Johannes Berg       2019-02-05  469  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
