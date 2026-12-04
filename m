Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344793;
	b=3zV27FAmuWhRvJtB0RuBs6jrb+fmOWmORHPwDcKAdGQiClwenK82S2rB6STZI2OFRpm1
	 x+FyIdAIfEm97+cK/TTaGNYH1zx+EEkuuKg90i3j2GDsXLv5U0337AG7GJ/pEKd36blAh
	 mVnwz1co8wU0pvmk8O1dx25R6ojqltsnEIcuPo7owZxH946xVCX0tmnNhXHTW87P2T/6Q
	 xB/RGEG8U4vbdhBzadnnrli6u38vmnL4tKVTTJ0q1vNGbpC9wG/vqVUhE2x3Yyd37WFu/
	 U2PPVmtUE/WFIVKFh3HzuX9WHrN6XtYCGCfybE9hUFmc9u7urXFW3j6W19ggblqbu5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344793;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=C1kjY43Z0bxGMRl1fN13FkbLAhx1jWkeioGUBY89XHk=;
	b=xwnvuIV6n0+rWnvb6kAf5xQW79PtbH/FKhqlhkZz5nzQU2V77yaaN0qwU6cqZjkkBcgn
	 ZaDPMsY2B4oyJhwFdmFPRYxkgpQNkVFWB2EIW5XALP3YlxH1+DCsVIOzVmVTUl3YjcsYp
	 4wizWETLlEDcTYqWrY8mmRq5Ye1DBWym6Q7x+x4AuJGWAW4ERR9oTH7LzRcMAZB6Zw5GI
	 pa7oybkcMM19MyBS7KZKaQNcJ+dy20Deh9BcvGxda/NKZQHtB4CMW7Mlcz8maR1quaSOD
	 CWSgNosfAaab0kFRHsSe30TnCAAy3nkEumNSFWhXDV1QXFWNMig1mObFIOfogPR3sWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6gZByYK;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D970606A336
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 00:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D970606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6gZByYK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796344793; x=1827880793;
  h=date:from:to:cc:subject:message-id;
  bh=C1kjY43Z0bxGMRl1fN13FkbLAhx1jWkeioGUBY89XHk=;
  b=Q6gZByYKw1u+9C62+XeB4t7YKQN1AHC1Z063XCMho4DWylnj8jDGdqOZ
   EvhIIeApighKAj2NG18smEP6YKf+TRuung79o9pOhVhY1FaRs3GRs821r
   1XImv6x0uiTMRNeo0tj0AIWpRCHK1Sssq765f1UCqUKpXgIf/kjwW8t9T
   +WsQ8IwFEeNPOyuSUVQW8Wmbi7aKqOofEcnX9HYNMj4T5R2dLc0PH8ntk
   3YQQW8DWPCAolnNOcPMwICLMq3L4FxSLQ0YkFaO0cFoF4ABs9KfUt9Jy0
   WKEkN9RLU4qcqsQatO05sZEmwJX18nlmbJkyJ1N5Ano/eG1y5IfNZohEb
   w==;
X-CSE-ConnectionGUID: Lo/THnQzSYaRba/QM/9v0g==
X-CSE-MsgGUID: jWV9ODLTTD2XsLzGVdGbuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5202432"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5202432"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 16:39:36 -0800
X-CSE-ConnectionGUID: IXSkPaRLQu2inexkTLk8Cw==
X-CSE-MsgGUID: Z14MmNO+R0KOi/AOpWG+Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15593609"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 16:39:34 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHKl-0000000045U-3kFh;
	Fri, 04 Dec 2026 00:39:31 +0000
Date: Fri, 04 Dec 2026 01:38:36 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 7532/15362]
 drivers/ufs/host/ufs-starfive.c:264:9: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261204012813.I9WvnMHC-lkp@intel.com>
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
TO: Minda Chen <minda.chen@starfivetech.com>
CC: "Martin K. Petersen (Oracle)" <mkp@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 715aa02a2de96435dbcffc5481c5bc191c547539 [7532/15362] scsi: ufs: starfive: Add UFS support for StarFive JHB100 SoC
:::::: branch date: 5 hours ago
:::::: commit date: 2 weeks ago
config: m68k-randconfig-r2304-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204012813.I9WvnMHC-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204012813.I9WvnMHC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204012813.I9WvnMHC-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/ufs/host/ufs-starfive.c:264:9: sparse: sparse: Initializer entry defined twice
   drivers/ufs/host/ufs-starfive.c:265:9: sparse:   also defined here

vim +264 drivers/ufs/host/ufs-starfive.c

715aa02a2de9643 Minda Chen 2026-11-12  262  
715aa02a2de9643 Minda Chen 2026-11-12  263  static const struct of_device_id ufs_starfive_pltfm_match[] = {
715aa02a2de9643 Minda Chen 2026-11-12 @264  	{ .compatible = "starfive,jhb100-ufs", },
715aa02a2de9643 Minda Chen 2026-11-12  265  	{ /* sentinel */ }
715aa02a2de9643 Minda Chen 2026-11-12  266  };
715aa02a2de9643 Minda Chen 2026-11-12  267  MODULE_DEVICE_TABLE(of, ufs_starfive_pltfm_match);
715aa02a2de9643 Minda Chen 2026-11-12  268  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
