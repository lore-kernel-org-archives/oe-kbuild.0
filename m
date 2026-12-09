Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834335;
	b=fwQT57Rev7Wjs14Dei944EIXqcNMURtdoVUSqMUWAYj/oJn4aPeQ9FGUvMn35MTaW5Tm
	 YG21yq8pSxPlBrjpeyyLGHhhoRGPKgm5OKiRi4SRgEXkacQrhytMHt005tL4NF4aWm1eR
	 GtofREc2uByhKy2L5ZtpDmuR6QkOPbvnEpwsvZhqKVM7UNxDAlq5TuDAif/S5SzMfsNwn
	 RV1ynFemlFJnZppmem2cp462WgjUqRK4vvRt1bvC4RnxM/KS1/3DhvOXBG2A4Nry5wwri
	 /xTlsm5tE5480wQA6il0p6Xdd5mdwVz/aqj5kr22pJO1GPLxdKJUdoWsIzft9B8hXaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834335;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hU4A9N/s26pYCZVzlhCl7zhnOg6GMHBPueK79COiPNc=;
	b=AqTpKmqOmNKduHhT16pwuggIhG9315tN+JHtEDEBtAuuzP0GmtNcT6E/8Il73SVodTHs
	 4N6I75m+2iAYF+HqEPBw0u4YLINASGXu2ZJmgQIXcqcKvnYCYxRYJamBuoYX3luN/nhwR
	 wWohDc1Be+kD6jwlDTrFaAi7IzD5dCmteihEdBByCmVkTNQYa58fWDwZgS97rvcuM7NKB
	 ew5Z5DAS0Tj+wEDz/v001PGpKOK8H+gMpsnmO7U6pCe4xVdbPP0OpsWBbcc44MpDKYzwP
	 h7rFNWbXAb3HU8JH38VvjTSw+uSTvLPqX9FR9prdgBq+0FTxQtZs0QFnteC7O212q8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fdAO7iEW;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C742606A6BB
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 16:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C742606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fdAO7iEW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796834335; x=1828370335;
  h=date:from:to:cc:subject:message-id;
  bh=hU4A9N/s26pYCZVzlhCl7zhnOg6GMHBPueK79COiPNc=;
  b=fdAO7iEWfGmZHExm+NIXFfRLwOX1Kce6uVI7GraKi2U4hN/7cgiEET4O
   0OJWcqy5sV76810SMhx6qfWcrXhGmwtHkZj9H/3qr1RrwFcU+RpBxbqxR
   3tW+r78lFTORDDhi/SAUX3Wqgf59YIOprv52XQS0m8YLDA9m9SxTmjaGR
   Sn7Vwnpl3L5yOgwGoJfAk3lJolVlc/8ZB3YmNeJ2XtvRMla4Jy7g0UGT7
   0DCIKopVYoKD12hyKRBVITO//f1SH0s0X4Ir1E/h61zElWAiHD/SwDSjl
   tJeAXzee9DYJy5uDJetYYL3TKmufkvXWxK/qC+0XiFhQL4V3mmym3HO/h
   w==;
X-CSE-ConnectionGUID: iw1crzwwQOGGkUgZq23BIQ==
X-CSE-MsgGUID: 5HF+0lw8SfCsFWRTLr3wZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5830551"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5830551"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:38:55 -0800
X-CSE-ConnectionGUID: g6cQj3zoSCyNoIFTjKIcmA==
X-CSE-MsgGUID: 3kR3Nv5nS9GGY9Wpg6bZAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15205882"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 09 Dec 2026 08:38:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbKgt-000000001HX-0VGa;
	Wed, 09 Dec 2026 16:38:51 +0000
Date: Wed, 09 Dec 2026 17:38:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [android-common:android13-5.10 19/19]
 mm/damon/core.c:973:5-33: opportunity for str_high_low(metric > scheme ->
 wmarks . high)
Message-ID: <20261209173246.L3WjzyRj-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android13-5.10
head:   58f4c30edef95aad1bff97b91c8d9a1e4f6ffdfa
commit: 62bd89b42a99fc89a121d5f508b680e4b822ee5e [19/19] UPSTREAM: mm/damon/schemes: activate schemes based on a watermarks mechanism
:::::: branch date: 30 hours ago
:::::: commit date: 4 years, 8 months ago
config: arm-randconfig-r2100-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209173246.L3WjzyRj-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 3cb38473490d04b67dbc30c247b6a0836bb0682a)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261209173246.L3WjzyRj-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> mm/damon/core.c:973:5-33: opportunity for str_high_low(metric > scheme -> wmarks . high)

vim +973 mm/damon/core.c

62bd89b42a99fc89 SeongJae Park 2021-11-05  955  
62bd89b42a99fc89 SeongJae Park 2021-11-05  956  /*
62bd89b42a99fc89 SeongJae Park 2021-11-05  957   * Returns zero if the scheme is active.  Else, returns time to wait for next
62bd89b42a99fc89 SeongJae Park 2021-11-05  958   * watermark check in micro-seconds.
62bd89b42a99fc89 SeongJae Park 2021-11-05  959   */
62bd89b42a99fc89 SeongJae Park 2021-11-05  960  static unsigned long damos_wmark_wait_us(struct damos *scheme)
62bd89b42a99fc89 SeongJae Park 2021-11-05  961  {
62bd89b42a99fc89 SeongJae Park 2021-11-05  962  	unsigned long metric;
62bd89b42a99fc89 SeongJae Park 2021-11-05  963  
62bd89b42a99fc89 SeongJae Park 2021-11-05  964  	if (scheme->wmarks.metric == DAMOS_WMARK_NONE)
62bd89b42a99fc89 SeongJae Park 2021-11-05  965  		return 0;
62bd89b42a99fc89 SeongJae Park 2021-11-05  966  
62bd89b42a99fc89 SeongJae Park 2021-11-05  967  	metric = damos_wmark_metric_value(scheme->wmarks.metric);
62bd89b42a99fc89 SeongJae Park 2021-11-05  968  	/* higher than high watermark or lower than low watermark */
62bd89b42a99fc89 SeongJae Park 2021-11-05  969  	if (metric > scheme->wmarks.high || scheme->wmarks.low > metric) {
62bd89b42a99fc89 SeongJae Park 2021-11-05  970  		if (scheme->wmarks.activated)
62bd89b42a99fc89 SeongJae Park 2021-11-05  971  			pr_debug("inactivate a scheme (%d) for %s wmark\n",
62bd89b42a99fc89 SeongJae Park 2021-11-05  972  					scheme->action,
62bd89b42a99fc89 SeongJae Park 2021-11-05 @973  					metric > scheme->wmarks.high ?
62bd89b42a99fc89 SeongJae Park 2021-11-05  974  					"high" : "low");
62bd89b42a99fc89 SeongJae Park 2021-11-05  975  		scheme->wmarks.activated = false;
62bd89b42a99fc89 SeongJae Park 2021-11-05  976  		return scheme->wmarks.interval;
62bd89b42a99fc89 SeongJae Park 2021-11-05  977  	}
62bd89b42a99fc89 SeongJae Park 2021-11-05  978  
62bd89b42a99fc89 SeongJae Park 2021-11-05  979  	/* inactive and higher than middle watermark */
62bd89b42a99fc89 SeongJae Park 2021-11-05  980  	if ((scheme->wmarks.high >= metric && metric >= scheme->wmarks.mid) &&
62bd89b42a99fc89 SeongJae Park 2021-11-05  981  			!scheme->wmarks.activated)
62bd89b42a99fc89 SeongJae Park 2021-11-05  982  		return scheme->wmarks.interval;
62bd89b42a99fc89 SeongJae Park 2021-11-05  983  
62bd89b42a99fc89 SeongJae Park 2021-11-05  984  	if (!scheme->wmarks.activated)
62bd89b42a99fc89 SeongJae Park 2021-11-05  985  		pr_debug("activate a scheme (%d)\n", scheme->action);
62bd89b42a99fc89 SeongJae Park 2021-11-05  986  	scheme->wmarks.activated = true;
62bd89b42a99fc89 SeongJae Park 2021-11-05  987  	return 0;
62bd89b42a99fc89 SeongJae Park 2021-11-05  988  }
62bd89b42a99fc89 SeongJae Park 2021-11-05  989  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
