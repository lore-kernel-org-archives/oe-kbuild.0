Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328805;
	b=fKHV83kZjWztOO9Ic53KvnXd6Ae7sNEiCRW623qskH/ayuE8O+JAlPYSLYWXUCv69lyd
	 RT6jZwe4mLm2CrDd+EPaiRUmPK4A4mEQDsWFA2qhU+EE/a5FO4yv0ey8az7wmmNAHoRiX
	 7lrc3o2rMA31h3WepfAI3rZYbSf1gO2zUhOpRHS5l8dbSC4Ocrg9eagt5NGVpn7e4fIAK
	 dN+dA2Imw2EbSpxRtNBvknRoj6xF006stlicoO0Q0lSDE4MF+EcA77nrcBVs8Iii+WKy9
	 O5vcPDlIDHVhWcgmHR26M63HvikdHUHStG+LWzxOkEdNDc5EfSNUYKOSSwRivdW/Reg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ygSc3ZMhQHZO7Y+l5d/azQtIvT7y/Izl1yT9b45cP40=;
	b=qPk4C/bdqhjzm++gtjh1XT4G0rvbARql6u01PbItAXXj6hyI0tzmsa4EHFVJexBR/nE8
	 WT4IxIhGnO+/HSKJmzJdRVFOGPGOF9INyIGqyRA8QTeaAlPH7jegh3zFNb+YHwpI3dT1s
	 uqMpWlfZCkn1GyaNc3dOP6B3UIMLshcWGjEQPyoMF/lo49qSVJ3yduQF2YxXGWHIH3BDU
	 apk5oY2YiW68OQVke2LTmnVSiprexbHe0A+9yoS8cvr5yHwoUDk1Xu0yvnrQoG6Llx7p/
	 AFKlW2K2V980qOdCjrq9Tn0VXz1EoltMlqXouSEjke51I3bcPftlx+B7KUNFdLgpOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GOVdR4Cg;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8D2606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B8D2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GOVdR4Cg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796328805; x=1827864805;
  h=date:from:to:cc:subject:message-id;
  bh=ygSc3ZMhQHZO7Y+l5d/azQtIvT7y/Izl1yT9b45cP40=;
  b=GOVdR4CgT1h0WNobdU78v9HVliHNDYPFTcJNEJ+TxbmXsN6cNttg4Z+9
   /CuABTml2U6SxVGoC5n928r0B/+4L2loJ4ihO9p9hG3btERxlSO/iJxIk
   8rNXLKHs7jgX775x3cPTIlPk0crymFGdRDisup2jBCaZjFCbBfStXRz7q
   HL8AI9vR5aQ05iyRGmvlWe4tHistlxXEA1OOjEh94mbekBYf4FUfzuNYb
   NrXpgJK5z9a1h7muQSXwkQUaxm1LtP0Zr04/egKhlDWw49UXI/dx3lm9s
   rhwGkt4LqFjlZgqm5dryHzPFkwC/KmBe2jnlctNR/KpxfPzR1yx/3EiWI
   Q==;
X-CSE-ConnectionGUID: 1IzmLtGuRaSu5Of4mW3ItQ==
X-CSE-MsgGUID: STOklEbcSsalRrls7g+a3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5216346"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5216346"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:13:24 -0800
X-CSE-ConnectionGUID: PtBUz5Q2SeepnsVji+YIwA==
X-CSE-MsgGUID: tq3upVD7SOqYKoG0B1iRtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14404429"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 12:13:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDBB-000000003wG-12Mq;
	Thu, 03 Dec 2026 20:13:21 +0000
Date: Thu, 03 Dec 2026 21:12:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/clk/samsung/clk-exynos5515.c:1463:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203210234.unKsOa5w-lkp@intel.com>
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
TO: Aiden Isik <aidenisik@member.fsf.org>
CC: Krzysztof Kozlowski <krzk@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 0ae5dad7d9e6e4b8c8f3611f04fa929e634630e5 clk: samsung: Introduce Exynos5515 clock driver
date:   3 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 3 months ago
config: nios2-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203210234.unKsOa5w-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203210234.unKsOa5w-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0ae5dad7d9e6 ("clk: samsung: Introduce Exynos5515 clock driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203210234.unKsOa5w-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/samsung/clk-exynos5515.c:1463:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/samsung/clk-exynos5515.c:1467:9: sparse:   also defined here

vim +1463 drivers/clk/samsung/clk-exynos5515.c

0ae5dad7d9e6e4b Aiden Isik 2026-08-18  1461  
0ae5dad7d9e6e4b Aiden Isik 2026-08-18  1462  static const struct of_device_id exynos5515_cmu_of_match[] = {
0ae5dad7d9e6e4b Aiden Isik 2026-08-18 @1463  	{
0ae5dad7d9e6e4b Aiden Isik 2026-08-18  1464  		.compatible = "samsung,exynos5515-cmu-fsys",
0ae5dad7d9e6e4b Aiden Isik 2026-08-18  1465  		.data = &fsys_cmu_info,
0ae5dad7d9e6e4b Aiden Isik 2026-08-18  1466  	},
0ae5dad7d9e6e4b Aiden Isik 2026-08-18  1467  	{ },
0ae5dad7d9e6e4b Aiden Isik 2026-08-18  1468  };
0ae5dad7d9e6e4b Aiden Isik 2026-08-18  1469  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
