Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339672;
	b=mrrCoMeuGPuObfCoxI0LUCL5vWCWeBGt2dKrdtWEZbgGCGnOhzvTi7Fur45yq0+ZSFLp
	 Ci62WBdBDG7HxgW1NknRiOH8o5R9yWMtHnfb35FKhCovgK8yD8Rt50wc2Q6ylEEdfOFic
	 TbUpM0m5b5MAH+g/psPsNYOTRh7iHM77O96KUGnl25zsEYsYz8l7cvsgjeloNX95uNBab
	 Y/Y5rTHPI8R0B8TPZWT52z03GLo5/8Ik9f68rDSdC/HlMj1oxOoEF1a1fJL0/zCSZwxcS
	 emi6mmA0vDkWe3VIUufsvNOlv+UkK24eRskcFA3FqWODPPUe9tlWwjLO7B6PVhjBrqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339672;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZSU2zMGqGNMdEN15q/e4wDppu5T1gQ7ZD575LqM5qhA=;
	b=kf5ayeCNU52ynJni84MrPBvUjzuBod6LUEpfVUqjs1A84Ca3wFK2j32kjtSHOXNRaYkH
	 oJHYh1U1qbiDrcr4dLLWk+hz/Tv0Gpv3l8uRjpEmQAG6lBBme2xEzjr9q9xQGnQ9dnWsA
	 8gIiG8sP4P+1KBgOcSDi3/rrnXWQ0akxN61BJdWJmNpQP52/Zbm4NfXEaIJd2nF8SlKCW
	 /owYgGlQBC2ogxJyqGzN4FP+bxd3Sxo6mreJyxWf/CW4sN9clmdIFEIpyI/1a98lTonNN
	 zKivCTOCwc3x1V8cdLiYMq6mc4P5hrNNfZZZlQ5qG+qyMFsHjgTFjI1gJk4fTDPz6eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZyNigduN;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73342606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73342606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZyNigduN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339673; x=1827875673;
  h=date:from:to:cc:subject:message-id;
  bh=ZSU2zMGqGNMdEN15q/e4wDppu5T1gQ7ZD575LqM5qhA=;
  b=ZyNigduNKpELyuIz7hNxSWn2Z/A/aDWSup3nOVP+dQf16X6yAJ4WwOMF
   IblRLwbZOxpDvcYyOv55Lz69FdwTg7ZhUwbvzqaiMrCc7TRkBfJXyUmGM
   d1/o3ch2gGzBFjc4izjM1FfRNQyvj3uLSfn5vjc0mUZhzBaE+AVHEF48V
   y0xD/A7SWmrmjXfdx+PJ1t3lPY5hKgBK4WmpDv62aMRxj+LhQIu0zxO0c
   PIRL7RLtnKjzfIXldz6Ujp7C38JKJCD2FJMIqMQL0IDasIYcSJjgz0NCA
   V2/5DXkRQ+9iK5oCgql0ZOarpmxA5/dxExBKzdrf638nHmwrPQaVp4hGf
   A==;
X-CSE-ConnectionGUID: EACsv7GJSBa6QU7mq7OQVA==
X-CSE-MsgGUID: Z0de+At6TO66F011k9IiWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5323827"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5323827"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:14:31 -0800
X-CSE-ConnectionGUID: MSXnKyCjR+i13p9TifXhcQ==
X-CSE-MsgGUID: SojlIRzuR9q5K9MgcV8bdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13966637"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 15:14:30 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZG0R-0000000042K-3r9T;
	Thu, 03 Dec 2026 23:14:27 +0000
Date: Fri, 04 Dec 2026 00:14:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 11881/15362]
 drivers/crypto/dwc-spacc/spacc_device.c:321:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261204001208.a5VzJCea-lkp@intel.com>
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
TO: Pavitrakumar Managutte <pavitrakumarm@vayavyalabs.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: d8ec34c9e3f3e0b711f8f91e7f21865395835690 [11881/15362] crypto: spacc - Add SPAcc Kconfig and Makefile
:::::: branch date: 4 hours ago
:::::: commit date: 4 days ago
config: riscv-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204001208.a5VzJCea-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204001208.a5VzJCea-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204001208.a5VzJCea-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/crypto/dwc-spacc/spacc_device.c:321:9: sparse: sparse: Initializer entry defined twice
   drivers/crypto/dwc-spacc/spacc_device.c:322:9: sparse:   also defined here
--
>> drivers/crypto/dwc-spacc/spacc_ahash.c:26:9: sparse: sparse: Initializer entry defined twice
   drivers/crypto/dwc-spacc/spacc_ahash.c:29:9: sparse:   also defined here

vim +321 drivers/crypto/dwc-spacc/spacc_device.c

cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  319  
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  320  static const struct of_device_id snps_spacc_id[] = {
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20 @321  	{.compatible = "snps,nsimosci-hs-spacc" },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  322  	{ /* sentinel */        }
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  323  };
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  324  

:::::: The code at line 321 was first introduced by commit
:::::: cdf4b51dd892a6cf98b64a0f00266a65d481a96f crypto: spacc - Add SPAcc ahash support

:::::: TO: Pavitrakumar Managutte <pavitrakumarm@vayavyalabs.com>
:::::: CC: Herbert Xu <herbert@gondor.apana.org.au>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
