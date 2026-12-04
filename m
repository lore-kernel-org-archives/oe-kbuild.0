Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344791;
	b=rei9SpRFcV3KMszmCW7/WgFkpzUrN4P9V0hqEM40uAgpRSgX/SzItBKWg+UZkmT587MI
	 GKx7+uzOm5ElDjhsPhVqrgmErQvGu91CxG0acUR7R8SKD7pgTrH6LQ83CZKtvY1rswOWn
	 GN6NOrSsMmLaci2hEowfmjBxHnySf4SxKq+0SWKFeQ5pPXcbL74H2NiJI27iFZ0pRS96Y
	 1VZlQB3a7eAeCBgNiHyX6ny6eQOUBLRcW4DmW9zZ0PYTKA42bD798/1pPgqX264kHyW/Y
	 L8f2MgJjrnY6oT9EFb3wuV76lnryklUBsUFR57Ric+MxZyO8UXo+hO7zMdi2lvF/hGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344791;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lSs9bNDB+YPJzYjM4yTmTeFQ1du8VMuMKmtxWIAlaDo=;
	b=MfD2L30SOHiKaXOyGZZna3VGRF84fbSds2KhzHaXflPlxz/heWPrQ72A99O8qUwtUqv2
	 VqxHrE3Cm7ZhKGmOsjgPNZD/RNBk0Ms0/pqi3ztRSlfW/4reA+M+njKGxI03XSuzAsPpi
	 Ut6k0mtIIwglTR3ruzDcOGlXSWi2bfoIkiO878kyv1bduHaI+cacRJqqc5zHWchhlmrge
	 pWhM7GzMamwMkt85xP6lvMb37P39r63gAe8bjUjiCkophUrPpJgeJswBPhOmMJv/jAwWG
	 VGbsjE4veYydjdemXluNZ+FXJaT7PNvmMPthXaf36uLOwAR5FQi5ud8qRXTzyL/zaCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RbjgnuqS;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5201A606A32C
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 00:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5201A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RbjgnuqS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796344791; x=1827880791;
  h=date:from:to:cc:subject:message-id;
  bh=lSs9bNDB+YPJzYjM4yTmTeFQ1du8VMuMKmtxWIAlaDo=;
  b=RbjgnuqS1Z4ofrtzWPt3kYKjGZo/31LGnM5cJQke5XuE2jQJ64GBWwW8
   ZbpGFj5ioDWEAb/wUNra3sy4LvPsfL2ltDurgZ9phYiA4T13WGqcDW7GO
   FtI3ZJFPMDFBLTXWhuaBeVdmlAp8JUj4ywmBA0N9fToDHt8i4AQni8x7x
   V8tyATsx6Igv+btcva/pzBr9is529BJaE3hRPFZ+8cmxJLEbWFakm+Z86
   MBQgqqsEN0itSAxQaR9R/Dvp2HYBGQsR1PxEs0cF6mHs4ZpZ36IS8Cv/8
   EYCH+m/hf4Akr0OggRfc5r043l5uqkaY9jDYf5TOrA+50nwR2CAzxKgk/
   A==;
X-CSE-ConnectionGUID: 2ai1EkIOTKq8+TUnkZcUNw==
X-CSE-MsgGUID: X+zZpN9STuSg/+1KRJBzZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5202433"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5202433"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 16:39:36 -0800
X-CSE-ConnectionGUID: PcT3shmoQ9yxMXELOfjWWQ==
X-CSE-MsgGUID: y9V0Ta2HTLmEHRymUgq+uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15593611"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 16:39:34 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHKm-0000000045c-0GLL;
	Fri, 04 Dec 2026 00:39:32 +0000
Date: Fri, 04 Dec 2026 01:38:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/iio/imu/inv_icm45600/inv_icm45600_i2c.c:76:12:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261204012937.GisddHww-lkp@intel.com>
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
TO: Remi Buisson <remi.buisson@tdk.com>
CC: Jonathan Cameron <Jonathan.Cameron@huawei.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: d4684c4363f947d7b10ba8bcbf2c2941a616656d iio: imu: inv_icm45600: add I2C driver for inv_icm45600 driver
date:   1 year, 2 months ago
:::::: branch date: 7 hours ago
:::::: commit date: 1 year, 2 months ago
config: m68k-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204012937.GisddHww-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204012937.GisddHww-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d4684c4363f9 ("iio: imu: inv_icm45600: add I2C driver for inv_icm45600 driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204012937.GisddHww-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/imu/inv_icm45600/inv_icm45600_i2c.c:76:12: sparse: sparse: Initializer entry defined twice
   drivers/iio/imu/inv_icm45600/inv_icm45600_i2c.c:80:9: sparse:   also defined here

vim +76 drivers/iio/imu/inv_icm45600/inv_icm45600_i2c.c

d4684c4363f947 Remi Buisson 2025-10-07  53  
d4684c4363f947 Remi Buisson 2025-10-07  54  static const struct of_device_id inv_icm45600_of_matches[] = {
d4684c4363f947 Remi Buisson 2025-10-07  55  	{
d4684c4363f947 Remi Buisson 2025-10-07  56  		.compatible = "invensense,icm45605",
d4684c4363f947 Remi Buisson 2025-10-07  57  		.data = &inv_icm45605_chip_info,
d4684c4363f947 Remi Buisson 2025-10-07  58  	}, {
d4684c4363f947 Remi Buisson 2025-10-07  59  		.compatible = "invensense,icm45606",
d4684c4363f947 Remi Buisson 2025-10-07  60  		.data = &inv_icm45606_chip_info,
d4684c4363f947 Remi Buisson 2025-10-07  61  	}, {
d4684c4363f947 Remi Buisson 2025-10-07  62  		.compatible = "invensense,icm45608",
d4684c4363f947 Remi Buisson 2025-10-07  63  		.data = &inv_icm45608_chip_info,
d4684c4363f947 Remi Buisson 2025-10-07  64  	}, {
d4684c4363f947 Remi Buisson 2025-10-07  65  		.compatible = "invensense,icm45634",
d4684c4363f947 Remi Buisson 2025-10-07  66  		.data = &inv_icm45634_chip_info,
d4684c4363f947 Remi Buisson 2025-10-07  67  	}, {
d4684c4363f947 Remi Buisson 2025-10-07  68  		.compatible = "invensense,icm45686",
d4684c4363f947 Remi Buisson 2025-10-07  69  		.data = &inv_icm45686_chip_info,
d4684c4363f947 Remi Buisson 2025-10-07  70  	}, {
d4684c4363f947 Remi Buisson 2025-10-07  71  		.compatible = "invensense,icm45687",
d4684c4363f947 Remi Buisson 2025-10-07  72  		.data = &inv_icm45687_chip_info,
d4684c4363f947 Remi Buisson 2025-10-07  73  	}, {
d4684c4363f947 Remi Buisson 2025-10-07  74  		.compatible = "invensense,icm45688p",
d4684c4363f947 Remi Buisson 2025-10-07  75  		.data = &inv_icm45688p_chip_info,
d4684c4363f947 Remi Buisson 2025-10-07 @76  	}, {
d4684c4363f947 Remi Buisson 2025-10-07  77  		.compatible = "invensense,icm45689",
d4684c4363f947 Remi Buisson 2025-10-07  78  		.data = &inv_icm45689_chip_info,
d4684c4363f947 Remi Buisson 2025-10-07  79  	},
d4684c4363f947 Remi Buisson 2025-10-07  80  	{ }
d4684c4363f947 Remi Buisson 2025-10-07  81  };
d4684c4363f947 Remi Buisson 2025-10-07  82  MODULE_DEVICE_TABLE(of, inv_icm45600_of_matches);
d4684c4363f947 Remi Buisson 2025-10-07  83  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
