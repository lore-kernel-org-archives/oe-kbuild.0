Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305929;
	b=md539orHKoJMdGWsrq1Y8rrrQAP297keAIfyDK3XQDUB4+N6vDocadH82Q0PlNGskXNS
	 Zb3YtdaGu/+T6mLkXbn+V9eW9/at/sLLv7kxnMg71vsFjjEK2I2Nn9BNeW77411Htv+TC
	 sLlRNNAowtIPu1OfMnpBanBbxX2JSqowKLDDsDKJM7DX9BpKJ1QyTH5tKaryn6flvF5aF
	 WiZRg2p6eZ2jFRxcZfiyuDfoo8ox1H9aHQRVA6ipfBeOth883X4W/AA6MuupSGYOgw3kc
	 inhAds5f5rezo2BUr2biYRWfk+aMX2wV3KdRRuLXIMhkh1suhe2i5IEPHpY7wat4pFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305929;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A8vzK+HR+bvJaAfJV+I20xI0F2iPNa5D67CsCTNQJO0=;
	b=04uFpl9p7K5wKtYRkFGUY4bMu2d3QfrSC2FYk8SII2GwhWfSuY8SI00n9pLGfTU6Wq3Z
	 mz4XTJw+ztsCuKZ+3S51XLJE3JE03zDjjT4Uux01SvZlq/qed4TJOYofENTEJ+Jh9sPXU
	 +CTzsEJPTQ8tht1VFMFsiPb7Ea1VsumHBs4DLYBiShWke/9O7KqRMMWhmUXLQ0C8iuJxt
	 lV1usI47INqCpUUpGejL5rNp2pvUM/T+HRTImKQmKE6BALxX1qWwvYan8sg1+Tkb9M5aT
	 cZvT2vF0XhoeiuBXGrJl4+QWtAsWboq81VuarHIZWS7XzJUhI0Xi7aLkKIY5E4FOi/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AsRtbmUY;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9983C606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 13:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9983C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AsRtbmUY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305928; x=1827841928;
  h=date:from:to:cc:subject:message-id;
  bh=A8vzK+HR+bvJaAfJV+I20xI0F2iPNa5D67CsCTNQJO0=;
  b=AsRtbmUYTq3B1vErS2h8SKLacnWmenATJwkU2Mlr0oXM9LoigcdcqE+L
   DsSjzCnjtvL2HzSh1fXwSW6py3sKxfXbFz4AS6N5dQUyoAEL2nnpl9sek
   AvddVwDC+5AUcbgFD1T2E47TWQ4NfeiIw+Yb7itZx5LNim7YkK1p88N+/
   ZvGruHQEYXFnfsCDgBmGPh5+cNX8oJ4N+2JgDqvSjjT8J0ARKHL2587EK
   tvctYv+GR3oh2Ma4Dv0HX/WWlM+kNNnRI+5ucJHH1hyV4vzgpG4VGLHr8
   Qk63AdeYuawdrYNVhjLBhT5EFUl7CaJ5wcF02phIhl8AIW3OPX96yx6Hd
   w==;
X-CSE-ConnectionGUID: bPyV1Te7Qt6pnWtpBV5lKw==
X-CSE-MsgGUID: 9fju46j5QlisraBUBDb+fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5116078"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5116078"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:52:08 -0800
X-CSE-ConnectionGUID: xGGpG3FNSnGhL/wogGVTgg==
X-CSE-MsgGUID: IlMBUKbMRNuz0fDPwgeXyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13644981"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 03 Dec 2026 05:52:05 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7EA-000000003ly-0giK;
	Thu, 03 Dec 2026 13:52:02 +0000
Date: Thu, 03 Dec 2026 14:51:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/platform/arm/mali-c55/mali-c55-core.c:844:9:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203144801.pUCJ9Org-lkp@intel.com>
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
TO: Daniel Scally <dan.scally@ideasonboard.com>
CC: Hans Verkuil <hverkuil@kernel.org>
CC: Jacopo Mondi <jacopo.mondi@ideasonboard.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: d5f281f3dd2988998daf45f591920c6013a620d8 media: mali-c55: Add Mali-C55 ISP driver
date:   1 year, 1 month ago
:::::: branch date: 13 hours ago
:::::: commit date: 1 year, 1 month ago
config: powerpc64-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203144801.pUCJ9Org-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203144801.pUCJ9Org-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d5f281f3dd29 ("media: mali-c55: Add Mali-C55 ISP driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203144801.pUCJ9Org-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/platform/arm/mali-c55/mali-c55-core.c:844:9: sparse: sparse: Initializer entry defined twice
   drivers/media/platform/arm/mali-c55/mali-c55-core.c:845:9: sparse:   also defined here

vim +844 drivers/media/platform/arm/mali-c55/mali-c55-core.c

d5f281f3dd29889 Daniel Scally 2025-11-11  842  
d5f281f3dd29889 Daniel Scally 2025-11-11  843  static const struct of_device_id mali_c55_of_match[] = {
d5f281f3dd29889 Daniel Scally 2025-11-11 @844  	{ .compatible = "arm,mali-c55", },
d5f281f3dd29889 Daniel Scally 2025-11-11  845  	{ /* Sentinel */ },
d5f281f3dd29889 Daniel Scally 2025-11-11  846  };
d5f281f3dd29889 Daniel Scally 2025-11-11  847  MODULE_DEVICE_TABLE(of, mali_c55_of_match);
d5f281f3dd29889 Daniel Scally 2025-11-11  848  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
