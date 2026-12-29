Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537616;
	b=lLI/9FZgMD34YHrXtIUtYxSeMNRLeY9bZHqspBVlubhGBV1rZhOb9k0GBTBElZYN+6Om
	 VkcRH/8zLRMShjOsFR3BzCoLzS3lw2yyc6snLNINjpU0F+s4M/Y/JIC6e9s2Y90LLn5Jp
	 ySHFTH3nhR2uE7Ts6sdoEVvTIbROjMSMlRGmWhZYzaVnBKQnnVcN2zT9/15p6od9c7R9z
	 7ud6G7IoXX/8+9HMW4TqKn0OdWntJ0q7PBG0xZ1H5UL6PanZnbmzdFbroyf81l5ym5lMg
	 ZcE09p2mPul8nW8NGfBpWY8rOLfTMld64Zp+GPxB7jFawcI4XMPmlNxwJi0mKgswH3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537616;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DgNRg9FMi763In9o+WcROyiNZj44VvSSmf6KcEilXL8=;
	b=m+LqkcV5bLnAM1Tb8rVV7t61vY6e2SMPnM5bBChx7rrX9o2vVMeAZ3OAvVJjp8m9qF/P
	 r5l9ThElkfsQr+CK3kqA4UfD1VMKKJXB1/M4EzYI1si9jdgYykD1CBryXGvXsFg9XKX2M
	 WMr59Bw50d2VKd2qc1uo5sxjjlgrsLAeR6gkKWsO/a6d+Xneds2UN4B+rgz2G/PrE3e4V
	 0CmDZpLwq6J8gmpelzmYbdvWmgYRa4JsB6fhheK8eWnsiuDbH6rX4F0YDjLu3euSzodcM
	 W1UIRhWp+yocT1sLU9bWE2f9LOe0tD1J1tjlc6Rk6DM0/aYcMMyOaG2IjOmbUBXRRnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SRLYwChi;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E67E606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 09:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E67E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SRLYwChi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798537615; x=1830073615;
  h=date:from:to:cc:subject:message-id;
  bh=DgNRg9FMi763In9o+WcROyiNZj44VvSSmf6KcEilXL8=;
  b=SRLYwChiojI+s8Wn/yQOIPwTnSM0Ufstn4uPdN8aFWROMugWBFoUYZjt
   sQfkvuvyLnDkV4BXCF3blhSBi02oBjOiTnaoRaj25lXMvxmbNihtOSxc+
   +PQF41wPa/17aX/d2r5yv+7fxhiI4wY1LFZr0mzcXNUGfCciinjrVX6dg
   8boO8rdTAB6Em1qDpSQm8mUGwxPZ9pq9/b/xcDsz0nHIeLriPkaA3fGJo
   OX6mKhEqBk7hMOa/zGK0+n1pPDziCDcGtLg2/CKrUVt208YGFc22fo2Ep
   Y/0U3OWsZ0JmoLE/8KuNpFdfAI1LNjbZuPmn2+8Sfz2BJGtHiHFPT5uja
   w==;
X-CSE-ConnectionGUID: WQj24buzSieDP8fRtxOy0w==
X-CSE-MsgGUID: TO9jpRYQSLu/HzqD/ERVYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7406011"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7406011"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:46:54 -0800
X-CSE-ConnectionGUID: DIpUaK+7RlKS+MVb2CqtHA==
X-CSE-MsgGUID: tCcbq6nRSyWTlrTC9XscAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22375151"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 01:46:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiTn9-000000004A3-1hNe;
	Tue, 29 Dec 2026 09:46:51 +0000
Date: Tue, 29 Dec 2026 10:46:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/cpufreq/amd-pstate.c:1710:1-20:
 amd_pstate_change_driver_mode() asserts &amd_pstate_driver_lock is held but
 lacks __must_hold(&amd_pstate_driver_lock) or
 __must_hold_shared(&amd_pstate_driver_lock)
Message-ID: <20261229104207.4a40HmCI-lkp@intel.com>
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
TO: K Prateek Nayak <kprateek.nayak@amd.com>
CC: "Mario Limonciello (AMD)" <superm1@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 9228169d2ae055ed09a163887fc59a710a5eb73b cpufreq/amd-pstate: Grab "amd_pstate_driver_lock" when toggling dynamic_epp
date:   8 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 8 months ago
config: i386-randconfig-2104-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229104207.4a40HmCI-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9228169d2ae0 ("cpufreq/amd-pstate: Grab "amd_pstate_driver_lock" when toggling dynamic_epp")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229104207.4a40HmCI-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/cpufreq/amd-pstate.c:1710:1-20: amd_pstate_change_driver_mode() asserts &amd_pstate_driver_lock is held but lacks __must_hold(&amd_pstate_driver_lock) or __must_hold_shared(&amd_pstate_driver_lock)

vim +1710 drivers/cpufreq/amd-pstate.c

abd61c08ef349a Perry Yuan      2023-01-31  1705  
3ca7bc818d8ccf Wyes Karny      2023-03-07  1706  static int amd_pstate_change_driver_mode(int mode)
3ca7bc818d8ccf Wyes Karny      2023-03-07  1707  {
3ca7bc818d8ccf Wyes Karny      2023-03-07  1708  	int ret;
3ca7bc818d8ccf Wyes Karny      2023-03-07  1709  
9228169d2ae055 K Prateek Nayak 2026-05-08 @1710  	lockdep_assert_held(&amd_pstate_driver_lock);
9228169d2ae055 K Prateek Nayak 2026-05-08  1711  
3ca7bc818d8ccf Wyes Karny      2023-03-07  1712  	ret = amd_pstate_unregister_driver(0);
3ca7bc818d8ccf Wyes Karny      2023-03-07  1713  	if (ret)
abd61c08ef349a Perry Yuan      2023-01-31  1714  		return ret;
3ca7bc818d8ccf Wyes Karny      2023-03-07  1715  
3ca7bc818d8ccf Wyes Karny      2023-03-07  1716  	ret = amd_pstate_register_driver(mode);
3ca7bc818d8ccf Wyes Karny      2023-03-07  1717  	if (ret)
3ca7bc818d8ccf Wyes Karny      2023-03-07  1718  		return ret;
3ca7bc818d8ccf Wyes Karny      2023-03-07  1719  
3ca7bc818d8ccf Wyes Karny      2023-03-07  1720  	return 0;
3ca7bc818d8ccf Wyes Karny      2023-03-07  1721  }
3ca7bc818d8ccf Wyes Karny      2023-03-07  1722  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
