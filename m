Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329406;
	b=A9jOXaiF4LroLbUsNgD07RH8Ki5ovAvod/6AMX8/y3bp6hJfy0U2OywDXR8il6+euZ/e
	 wII8C3w2+dBubZ67A/EKXpmVXsKR61CrE21MRqjgA6D28u7ix35tmAiC+Y1es6fLPSmLl
	 MxpePBl3/C7cIxnpyncL0fiHrpm/aC6iYe0M07TrlANSL5y75CRmZRjbP8+06fVw/K6Nj
	 zbzpyivhNIsXkvsPQkXOmM9IsLTIADeeFtxxB7FmgQa+IAp14WHOsAmCgTA6U6GJ8d7wx
	 d129q0/JclPGqtZ5bcVzCPFmfb/p4RSwGrHAEhwzQ0b3LkygDsJEgI2jdmjHTnMQZCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329406;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bU+8Q1owFoRL8xhIZp1nIWquBqUJBQT+phWEdPFV2zM=;
	b=CPLGhnFFWd0y936ofSyrRVFsNFj58deXP/Nly61krFg4GMGImap15Ijph7is5rsFJdcL
	 mPo68MdqyAusa/14eVJzD7lm3MplSBQGs8jirjN0kXkRd7ZfcQMUOtAgBjloz2y/fLuz9
	 8qCimQLXW1b7Odr1dPEyYtgOJmxwO14oM2ijVVL76PFgItzQWNEofmAn7iQLC6CqER828
	 1H6seRkzHDQOIvvv3N/aPh7Bp6+Jc9GwPCmHqeYCPsfMZmXcvR9O6pMl08kbMayDPjEPu
	 pu74FlUpnl94ajw3pz+Z69BE1rPzkz/2u5s6xjdJUCq6Za5OMOCc/fMgzDNEJGUCsFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JMsd7dOL;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D30E606A32D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D30E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JMsd7dOL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329407; x=1827865407;
  h=date:from:to:cc:subject:message-id;
  bh=bU+8Q1owFoRL8xhIZp1nIWquBqUJBQT+phWEdPFV2zM=;
  b=JMsd7dOL6JfFVOj6qgWIdydXzqoHEO1A4VBElFIU3Mb2iwxfOe4ArnN1
   PBMTjusLyrmsDF5EBibf28J5yRG+BCUDlG0VKtcl3H8ulFJzS9XNzFjI+
   v2MR5AGtqOFYMvEq7LJ1lyS2f2HotMPR8y74kMA13Zo1KmYLl3BogUAVQ
   GI7iOPDOeg3bIkfH/+bUCRBOlFE5UUKV3CPsp6vrkHkqvHGwlkcE0J2Y/
   cqtpU4TjTdt8kCWue7GAyYk36azMA96MVdcgCPeaqRL08a7El9PuR7tn9
   E0z6z8lcSxaHdz/HfpLy0L+v3aq2hjbE+7y5TeSrx0oNof3qZiMgK0f34
   A==;
X-CSE-ConnectionGUID: aanDvwPUS9Govg/6CQhinw==
X-CSE-MsgGUID: R3T1Kz85SeyAbqRYS6N82Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5300661"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5300661"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:23:26 -0800
X-CSE-ConnectionGUID: vnLBP6T8TWaCSdUURVOy4g==
X-CSE-MsgGUID: e/aymOJ8QaGwxX9jf9H/FA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14182451"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 12:23:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDKr-000000003wm-3GrQ;
	Thu, 03 Dec 2026 20:23:21 +0000
Date: Thu, 03 Dec 2026 21:23:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/ethernet/freescale/enetc/ntmp.c:86:23: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203211544.gB8Iz51M-lkp@intel.com>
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
TO: Wei Fang <wei.fang@nxp.com>
CC: Paolo Abeni <pabeni@redhat.com>

Hi Wei,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: fd793705e62f055b94d540a9381740fa67089818 net: enetc: add VF support for i.MX94 and i.MX95
date:   3 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 3 months ago
config: parisc-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203211544.gB8Iz51M-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203211544.gB8Iz51M-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fd793705e62f ("net: enetc: add VF support for i.MX94 and i.MX95")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203211544.gB8Iz51M-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/ethernet/freescale/enetc/ntmp.c:86:23: sparse: sparse: Initializer entry defined twice
   drivers/net/ethernet/freescale/enetc/ntmp.c:86:23: sparse:   also defined here

vim +86 drivers/net/ethernet/freescale/enetc/ntmp.c

8469b17310d181 Wei Fang 2026-06-11   73  
4701073c3debd1 Wei Fang 2025-05-06   74  int ntmp_init_cbdr(struct netc_cbdr *cbdr, struct device *dev,
4701073c3debd1 Wei Fang 2025-05-06   75  		   const struct netc_cbdr_regs *regs)
4701073c3debd1 Wei Fang 2025-05-06   76  {
4701073c3debd1 Wei Fang 2025-05-06   77  	int cbd_num = NETC_CBDR_BD_NUM;
4701073c3debd1 Wei Fang 2025-05-06   78  	size_t size;
4701073c3debd1 Wei Fang 2025-05-06   79  
4701073c3debd1 Wei Fang 2025-05-06   80  	size = cbd_num * sizeof(union netc_cbd) + NTMP_BASE_ADDR_ALIGN;
4701073c3debd1 Wei Fang 2025-05-06   81  	cbdr->addr_base = dma_alloc_coherent(dev, size, &cbdr->dma_base,
4701073c3debd1 Wei Fang 2025-05-06   82  					     GFP_KERNEL);
4701073c3debd1 Wei Fang 2025-05-06   83  	if (!cbdr->addr_base)
4701073c3debd1 Wei Fang 2025-05-06   84  		return -ENOMEM;
4701073c3debd1 Wei Fang 2025-05-06   85  
3cade698881eb2 Wei Fang 2026-04-15  @86  	cbdr->swcbd = vcalloc(cbd_num, sizeof(struct netc_swcbd));
3cade698881eb2 Wei Fang 2026-04-15   87  	if (!cbdr->swcbd) {
3cade698881eb2 Wei Fang 2026-04-15   88  		dma_free_coherent(dev, size, cbdr->addr_base, cbdr->dma_base);
3cade698881eb2 Wei Fang 2026-04-15   89  		return -ENOMEM;
3cade698881eb2 Wei Fang 2026-04-15   90  	}
3cade698881eb2 Wei Fang 2026-04-15   91  
4701073c3debd1 Wei Fang 2025-05-06   92  	cbdr->dma_size = size;
4701073c3debd1 Wei Fang 2025-05-06   93  	cbdr->bd_num = cbd_num;
4701073c3debd1 Wei Fang 2025-05-06   94  	cbdr->regs = *regs;
4701073c3debd1 Wei Fang 2025-05-06   95  	cbdr->dev = dev;
4701073c3debd1 Wei Fang 2025-05-06   96  
4701073c3debd1 Wei Fang 2025-05-06   97  	/* The base address of the Control BD Ring must be 128 bytes aligned */
4701073c3debd1 Wei Fang 2025-05-06   98  	cbdr->dma_base_align =  ALIGN(cbdr->dma_base,  NTMP_BASE_ADDR_ALIGN);
4701073c3debd1 Wei Fang 2025-05-06   99  	cbdr->addr_base_align = PTR_ALIGN(cbdr->addr_base,
4701073c3debd1 Wei Fang 2025-05-06  100  					  NTMP_BASE_ADDR_ALIGN);
4701073c3debd1 Wei Fang 2025-05-06  101  
3cade698881eb2 Wei Fang 2026-04-15  102  	mutex_init(&cbdr->ring_lock);
4701073c3debd1 Wei Fang 2025-05-06  103  
2aff4420efc291 Wei Fang 2025-09-26  104  	cbdr->next_to_use = netc_read(cbdr->regs.pir);
759a32900b6f3d Wei Fang 2026-04-15  105  	cbdr->next_to_clean = netc_read(cbdr->regs.cir) & NETC_CBDRCIR_INDEX;
2aff4420efc291 Wei Fang 2025-09-26  106  
4701073c3debd1 Wei Fang 2025-05-06  107  	/* Step 1: Configure the base address of the Control BD Ring */
4701073c3debd1 Wei Fang 2025-05-06  108  	netc_write(cbdr->regs.bar0, lower_32_bits(cbdr->dma_base_align));
4701073c3debd1 Wei Fang 2025-05-06  109  	netc_write(cbdr->regs.bar1, upper_32_bits(cbdr->dma_base_align));
4701073c3debd1 Wei Fang 2025-05-06  110  
2aff4420efc291 Wei Fang 2025-09-26  111  	/* Step 2: Configure the number of BDs of the Control BD Ring */
4701073c3debd1 Wei Fang 2025-05-06  112  	netc_write(cbdr->regs.lenr, cbdr->bd_num);
4701073c3debd1 Wei Fang 2025-05-06  113  
2aff4420efc291 Wei Fang 2025-09-26  114  	/* Step 3: Enable the Control BD Ring */
4701073c3debd1 Wei Fang 2025-05-06  115  	netc_write(cbdr->regs.mr, NETC_CBDR_MR_EN);
4701073c3debd1 Wei Fang 2025-05-06  116  
4701073c3debd1 Wei Fang 2025-05-06  117  	return 0;
4701073c3debd1 Wei Fang 2025-05-06  118  }
4701073c3debd1 Wei Fang 2025-05-06  119  EXPORT_SYMBOL_GPL(ntmp_init_cbdr);
4701073c3debd1 Wei Fang 2025-05-06  120  

:::::: The code at line 86 was first introduced by commit
:::::: 3cade698881eb238f88cbbfec82acc2110440a3f net: enetc: fix NTMP DMA use-after-free issue

:::::: TO: Wei Fang <wei.fang@nxp.com>
:::::: CC: Jakub Kicinski <kuba@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
