Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328295;
	b=rZBpKufmwmah+rM4xyFMm8n0XO6rzf/uvJOX9rca0QndHlL/LlW/0KpXdTiTp79MX0ut
	 89I923wUOB/rVUGZLkSlbslNtYbRmp5Jo0UZzlI/mSJdOBfpC5SxQH4ndIW8AFA/0eBH2
	 KUskbSsy1rdbKuOOj9E3V4hjjFpI+DVZm38n7U29QPYRURApW+YFIYuu7vJzGy0tNURhN
	 fBH/Q+ZY8HsMAbdtye5oBllET/6JuFfk2iNPOFQylc4i/lYEsjOa5UqLVgvyz/vrJrVK1
	 Wrx8LS57gBbmwMgSLFLMyQYQj4VacqCDqLPYiwh/EscCIWFTDbZ8s/K8FOvocpsbxyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328295;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SO9uhdb7HAi1MsbFR2Jsuu11uiiDmBXYAcow0WiPdng=;
	b=UXsyz3Rt448eCjDGRNIw2xVWUMamzl+sUoF9Orx/sDSmAiHfKLfVlT2XKiy1oyh/RSAl
	 UdH0dygHofmRwTs8Mtowx4OQM8kRHXpK6h2OZ2zwGUP5M7ikpfWIagNjUUH2uWdCeq+UT
	 T5U+6bB4ezdq0q4gDy+WcdyY3DFPlxfzL35HZofjIv24KUQnxDVJZlNOEAXnbGbiWPf36
	 RjRUjTzzikIHllcGzy7LbKFU3iQ+nJhhdqfbGCiJhyW8Te3Wop4vyLd0O2cDDxu0ZYn/J
	 MXCNxAWudplWwLYIQ2Uqg3Oj38yAalDGusd0IDQAZomOEypCCafyXvi/GXpJRrmiHAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m9Ks5ypK;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B402606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B402606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m9Ks5ypK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796328295; x=1827864295;
  h=date:from:to:cc:subject:message-id;
  bh=SO9uhdb7HAi1MsbFR2Jsuu11uiiDmBXYAcow0WiPdng=;
  b=m9Ks5ypKNgdFrIIvAZjEMVcerF/y+AESJZlx7KywxMIK3byYnFYfEwjt
   XT/YPFuaq/D2SE6fLvmdHO456T2aPhjdP0xTgkh6Hh78YF/RPLkcpc1kf
   ilR1k4TFY6aL+A6wX2hIcZBQEe4/2/iUjHeqU3P/PZS6BBy8JAvhtBW52
   424R6NgmeWqOKECgqWCiIUF2YRauwbxeSZUEcMjzDJsmNjA2MXSFmTxs0
   U/hHkO1e4wTR1rtM6baTRgjjHGgPgcotFmyE83yewaJqbBwgiraC0Y+K0
   5a2b35u8BWjY4BjTgPpeCqACUA+HTCSTy2Ze7aTtaDJDUCk5Y5kcLSrYw
   g==;
X-CSE-ConnectionGUID: qNDYOncXTj6Uia7wmkNW1w==
X-CSE-MsgGUID: 0nyWyLOJSxKKMOVHgfJExQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5274062"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5274062"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:01:24 -0800
X-CSE-ConnectionGUID: Y1vYmRRHRvCrN+TwLC5NDA==
X-CSE-MsgGUID: Vpgd2U3VQmuNwFU36hWNBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13936509"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 12:01:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCzY-000000003v4-13SR;
	Thu, 03 Dec 2026 20:01:20 +0000
Date: Thu, 03 Dec 2026 21:01:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: 
 drivers/video/fbdev/omap2/omapfb/displays/panel-sharp-ls037v7dw01.c:310:9:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203205743.Gp739FpU-lkp@intel.com>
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
TO: Chintan Patel <chintanlike@gmail.com>
CC: Helge Deller <deller@gmx.de>
CC: Thomas Zimmermann <tzimmermann@suse.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: bf9ec461a7d1b82bbc3fe110fba9e9533879849d fbdev: omapfb: Make FB_DEVICE dependency optional
date:   10 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 10 months ago
config: arm-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203205743.Gp739FpU-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203205743.Gp739FpU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: bf9ec461a7d1 ("fbdev: omapfb: Make FB_DEVICE dependency optional")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203205743.Gp739FpU-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/video/fbdev/omap2/omapfb/displays/panel-sharp-ls037v7dw01.c:310:9: sparse: sparse: Initializer entry defined twice
   drivers/video/fbdev/omap2/omapfb/displays/panel-sharp-ls037v7dw01.c:311:9: sparse:   also defined here

vim +310 drivers/video/fbdev/omap2/omapfb/displays/panel-sharp-ls037v7dw01.c

f76ee892a99e68 Tomi Valkeinen 2015-12-09  308  
f76ee892a99e68 Tomi Valkeinen 2015-12-09  309  static const struct of_device_id sharp_ls_of_match[] = {
f76ee892a99e68 Tomi Valkeinen 2015-12-09 @310  	{ .compatible = "omapdss,sharp,ls037v7dw01", },
f76ee892a99e68 Tomi Valkeinen 2015-12-09  311  	{},
f76ee892a99e68 Tomi Valkeinen 2015-12-09  312  };
f76ee892a99e68 Tomi Valkeinen 2015-12-09  313  

:::::: The code at line 310 was first introduced by commit
:::::: f76ee892a99e68b55402b8d4b8aeffcae2aff34d omapfb: copy omapdss & displays for omapfb

:::::: TO: Tomi Valkeinen <tomi.valkeinen@ti.com>
:::::: CC: Tomi Valkeinen <tomi.valkeinen@ti.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
