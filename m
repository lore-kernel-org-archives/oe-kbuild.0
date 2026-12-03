Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338350;
	b=IMIRwAJnUog23/JYQIeOfmk8FNeLPX323pbIyw60TyEeWXtOzqLEBYWUIaOQTt1dicZY
	 4vwI7O6FqQLbpOtIjQ7pnilv88UgQXb4ItfW8d/yX3Tu1G5N++F5I7OwkiZSnHeiZMFLf
	 B+8mCkU5rDyMCOmKWNuqFMksyl2YyU9kMwUFT06RY1BjszB/wJTSE/ftoa7ahVWhaP2IQ
	 fc0CcdWvB1UynJKzQQT0zYzdW0jJDaW1S/zBYf4X+s5fxZVSZ+SyvfRr0tzQQ+4xIvgUT
	 2m/FWlWAmqzajGS6ctE7TT0wHIxixNCEH+BInx4xRHY3XIO5uWmpAgaccm6dynbqo7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338350;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7kVkGBPAzVKaf6nBkcyq7kLmBKIhZjxaPC8PB7FdAHA=;
	b=TB83M2NgVl8/tar5UypJ7dRc3b9xNcUaE2bCJ/2eYQBKg2mMFEWQNGVn8Oe35ReWg8YT
	 xCyFQcj94NtwtqWbyfDRhUS2VDyK6tKQLDxWo3nJkFkPY5yinIyp7LMpoi9iitbm50Ndy
	 S5gZEFLrn+l5XV4qG0dC7vOzl2x/oLYwNu8xUds+vw+E0pxQH74MnQV3cw7qyx/4YcC9Z
	 f42Z0fx+XOM9G2978C9M2grvKEsYkRRDSj3ZJnp6zugIbRjwYtqHEh2H2Ktftfps+cH3/
	 EC2s16IuppBdgQHtvg/bRSdgtD6e7dnSeH8qH1SNl2/QxcLkiI0aC474h0hWw5SiHcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YEVzHfsn;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B87606A336
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 22:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B87606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YEVzHfsn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796338350; x=1827874350;
  h=date:from:to:cc:subject:message-id;
  bh=7kVkGBPAzVKaf6nBkcyq7kLmBKIhZjxaPC8PB7FdAHA=;
  b=YEVzHfsnnRDF1Kmu1d5uzYtn4DFMnLuxQtuJLVhmw4RTHf9bvjx3mc+C
   7NIfET7Broi0iEk6SmKQcVTsWtpRo4njX5LKs0VA2IJlk+bcvsME17i7f
   Cs2n0mKselEHD4ayPSknaCkCKaItuuV2G5glgBxjdRxzMej6L6BM/ioMS
   frPFD5tJapWuiG15dicI07wB6GLEsg6yHAGAYyq+JNijIrNzdkO/g2eBv
   Lhe6e2iBA//dKd0RWzlc/Wwe858RzyZKbK9J+LyxGGQsfJwW52ve4LVMh
   +4RbZNxUZCcVGmbwPj4IpFjeDtbQwDhC5vFi55/eRMoDrsHE0cuOTDJHl
   A==;
X-CSE-ConnectionGUID: sVJ6GIhMTXqSedByZ+jQsQ==
X-CSE-MsgGUID: SDm8xwzKS+aGONbnxn6DDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5225509"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5225509"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:52:29 -0800
X-CSE-ConnectionGUID: lOG0MMSNR7Gx0mQ+7bRWaQ==
X-CSE-MsgGUID: Jf6qpvCvSpGQVRiE0ByBhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14212618"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 14:52:28 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFf8-0000000040H-0OWr;
	Thu, 03 Dec 2026 22:52:26 +0000
Date: Thu, 03 Dec 2026 23:52:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/platform/verisilicon/imx8m_vpu_hw.c:348:9:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203234433.C5AhzAVb-lkp@intel.com>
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
TO: Ming Qian <ming.qian@oss.nxp.com>
CC: Hans Verkuil <hverkuil@kernel.org>
CC: Frank Li <Frank.Li@nxp.com>
CC: Nicolas Dufresne <nicolas.dufresne@collabora.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: e0203ddf9af7c8e170e1e99ce83b4dc07f0cd765 media: verisilicon: Avoid G2 bus error while decoding H.264 and HEVC
date:   11 months ago
:::::: branch date: 6 hours ago
:::::: commit date: 11 months ago
config: arm64-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203234433.C5AhzAVb-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203234433.C5AhzAVb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e0203ddf9af7 ("media: verisilicon: Avoid G2 bus error while decoding H.264 and HEVC")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203234433.C5AhzAVb-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/platform/verisilicon/imx8m_vpu_hw.c:348:9: sparse: sparse: Initializer entry defined twice
   drivers/media/platform/verisilicon/imx8m_vpu_hw.c:349:9: sparse:   also defined here

vim +348 drivers/media/platform/verisilicon/imx8m_vpu_hw.c

45040f675041956 drivers/staging/media/hantro/imx8m_vpu_hw.c       Benjamin Gaignard 2021-06-03  345  
e0203ddf9af7c8e drivers/media/platform/verisilicon/imx8m_vpu_hw.c Ming Qian         2025-12-05  346  static const struct of_device_id imx8mq_vpu_shared_resources[] __initconst = {
e0203ddf9af7c8e drivers/media/platform/verisilicon/imx8m_vpu_hw.c Ming Qian         2025-12-05  347  	{ .compatible = "nxp,imx8mq-vpu-g1", },
e0203ddf9af7c8e drivers/media/platform/verisilicon/imx8m_vpu_hw.c Ming Qian         2025-12-05 @348  	{ .compatible = "nxp,imx8mq-vpu-g2", },
e0203ddf9af7c8e drivers/media/platform/verisilicon/imx8m_vpu_hw.c Ming Qian         2025-12-05  349  	{ /* sentinel */ }
e0203ddf9af7c8e drivers/media/platform/verisilicon/imx8m_vpu_hw.c Ming Qian         2025-12-05  350  };
e0203ddf9af7c8e drivers/media/platform/verisilicon/imx8m_vpu_hw.c Ming Qian         2025-12-05  351  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
