Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338349;
	b=htWm8/Vf+UrRB3z7EHhgQfEqIllFcfjCUIZ9HDHmWGDhJqivy5xnFhuLXKxtzZvIGJ2j
	 ArF3+BOEOd+EAz1/QQAd2ZI1LmppMCdV2kC//3pyW9vauRfYwa3heNX+CtEHD+mveYUCX
	 fZFmAE5feP3WeZ+fDAT376xg0+Gxhz3ITE+4UT/fwjLXBe54QnPhSYjZV6vhD7wIzwBxl
	 GKL1YKP8IIFup/w4V+nIxC6REd4BNFB5f1y0z5icJlbB6jRVQ5L4DiJNC80mKnrP8j1Nb
	 hmSwpo236ljQg+gC8mbgld+iVZxC6bxR36lNOzsArFwHDGRtmbRWaD87dyscT4ttO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338349;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9/uDkVHWAaKwvgMZijvpDK15FvEQuNThmCTTfp3pbA0=;
	b=4AE10aMCwQzO1+dedx4X/7CTpxTRNwM1z0VLA/U14VXN9JLO4dvvzykdRs2Nu68z10m7
	 5ysWDNoX1B9oicxHi5sGze20tVlC3Uoj7m7/JVnFrGX9RYaBm+Qz8yy5GoduK9RQijWWx
	 luZxJbcBdbp8EtfFmhL3AgiJZihHog2yEBHRmtiKl+ixTlN5CJBmufsg+Ay8TtJ/jQ5w7
	 XNZwxRfdMMYGzEhk9Ei89pzg04Wif+qSTSAPOyawaCUsrfufIyiWdpbwYv3Au7B1MRz+y
	 DJ6Acg5KVR13p2Ubeym9/F/wuGbWKtMYX/kmUpR47Uu0TC+sJLe0RTbBoX1LVHASOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AgIGklDy;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D32606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 22:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D32606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AgIGklDy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796338350; x=1827874350;
  h=date:from:to:cc:subject:message-id;
  bh=9/uDkVHWAaKwvgMZijvpDK15FvEQuNThmCTTfp3pbA0=;
  b=AgIGklDyKqVEId9Vl55RHCbesxMvcQ/t9rTWRsPx7NnKzMgcJlIY2DxY
   QqxBMbbrcQ1BbNRynMgJ0OAsJsd68ThcQxOkXolhN1vFtKpGtdr7WYaAU
   FYSOQZWTrN5AnnLV5TnnFJNSzM8zauA2CsUhbbZDoa6Gm0ANqBbIT1Iu0
   L03SPqJgYoLzH1vUKBoZfRccy0u43oiRbP4ZyEAalvijLO+yKGB1ZAoUu
   y0RncdKxkR9SvO23WUEWIGX5P0QhuPskx7HlLM3lVC1Z/RU7BzW+rJzZ5
   vERWA+8pUb9719SoD5A8L6HAr5U43cybSCEE1YNfyCmwgXf0NWVTtlTII
   g==;
X-CSE-ConnectionGUID: ojyX86F/S1e0VWsXpc/pHA==
X-CSE-MsgGUID: PDQmOpxoSQyIKIk9nl1sPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5225508"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5225508"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:52:29 -0800
X-CSE-ConnectionGUID: 55lkLYT/ROaoDeMgpxEd+g==
X-CSE-MsgGUID: WgdR3iy+Rji+IEUHQS1csg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14212616"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 14:52:28 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFf8-0000000040C-03b2;
	Thu, 03 Dec 2026 22:52:26 +0000
Date: Thu, 03 Dec 2026 23:52:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 11930/15362]
 drivers/pinctrl/qcom/pinctrl-molokai.c:1701:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203234531.Rz9mksPX-lkp@intel.com>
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
TO: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
CC: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 9a8c5283696715329c3397cfc7902b109fa2cc26 [11930/15362] pinctrl: qcom: Add Molokai TLMM driver
:::::: branch date: 3 hours ago
:::::: commit date: 4 days ago
config: riscv-randconfig-r2304-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203234531.Rz9mksPX-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203234531.Rz9mksPX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203234531.Rz9mksPX-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pinctrl/qcom/pinctrl-molokai.c:1701:9: sparse: sparse: Initializer entry defined twice
   drivers/pinctrl/qcom/pinctrl-molokai.c:1702:9: sparse:   also defined here

vim +1701 drivers/pinctrl/qcom/pinctrl-molokai.c

9a8c5283696715 Venkat Yadlapati 2026-11-26  1699  
9a8c5283696715 Venkat Yadlapati 2026-11-26  1700  static const struct of_device_id molokai_tlmm_of_match[] = {
9a8c5283696715 Venkat Yadlapati 2026-11-26 @1701  	{ .compatible = "qcom,molokai-tlmm",},
9a8c5283696715 Venkat Yadlapati 2026-11-26  1702  	{},
9a8c5283696715 Venkat Yadlapati 2026-11-26  1703  };
9a8c5283696715 Venkat Yadlapati 2026-11-26  1704  MODULE_DEVICE_TABLE(of, molokai_tlmm_of_match);
9a8c5283696715 Venkat Yadlapati 2026-11-26  1705  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
