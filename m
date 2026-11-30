Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074042;
	b=cf1opz7NhWjFM/d9jnGMZKqzymUygltbwrPjwEqTF1NKTgE+wrPloFDe2lz86LL6fAaU
	 O5Rj/LQmgHjUPbY3yvbFsW0CxlDaFAPoFOkCsdzPpC7KJMLOztmu2l90WcK27vRG3yhFb
	 FGxZkAyYjzN0dHa9A7tb2/KkulVcSKyhxn+JAABH/8pOxGL6NvEiaiiUatBgIMCU7R2Lx
	 uEaIqUcnY/srqlUu2mVoevML6P5Mj561hA5NQ+ss03M/VsSZf9Vy6L3LM3HnENo3xyEOT
	 lBMqpd+RppKWhhWNnHFWAzNtQcg4h9ec53VYzm9r0mPGbDjp+7co2j6V4bLgFxqDecw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UF6GGJdVal6kkC2D0e1MdD/8Hpe4lPgoeZqtWpZ2X2E=;
	b=w4fx8cdHueVi5YT9Iqc1EQEE8enV2Lil+RAqObcCsu/HUc4scLD3EPTaQf7QCJF+2JNu
	 F6g3d14o87uTiWMgvk456Qk4roRzAas1xit3herbnEaFzku3y2CtZNr0ILZt/Iv59n4tz
	 HruGpaJochsgM/3INqihIPpZW5h8RM1OOVuqFgRQuKbTK1nJvarTvTJ8y3pMP48m9jJiB
	 eAwRhSzQ27+ir4/F1wgOxEjMwX42/0imtrHR6OCoKvYZV3WrYiXwdnvIlLQi3FEgFnIIP
	 JBqnijjzq8TOOGUqMifUU9eiH6mdSDsFuVsfTdVZDppLD8ILw6AeqhVPI9fH/TzCrdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1nNGQo1;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F2E606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 21:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1nNGQo1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796074043; x=1827610043;
  h=date:from:to:cc:subject:message-id;
  bh=UF6GGJdVal6kkC2D0e1MdD/8Hpe4lPgoeZqtWpZ2X2E=;
  b=c1nNGQo1xoawPD7fhBTBuq1XFQ/bxELJ3Qs9fnLoSic6ks1jO5oAyVgx
   VznfGrZKh/IoCvsZhH2XKX4+h2sBKKyHAuOaiEx9oKSScL2NhQFHMX02c
   jL9z4z+jxrCLb3dXU7jN0q9SN6eLxwWBYIcexgouyOBcm9dfNWk9YCVx2
   frTMump4rrawItVeXEk4hntTtoCubiAc0Bmc10zaSJXS1LNLUcB0RGBBq
   nowLrsk4Wqfm65PiVS99yBdO0yFMmG2rQJtv+b+vOBcQgi9sS2xYfvPni
   shP1FHxQIuYm3XhaUjZ8GLQijzuAOeu10gKKPwizFeFhJ+arSFk0jZN+t
   Q==;
X-CSE-ConnectionGUID: D+R9Ha52SQKwXql71iKuEg==
X-CSE-MsgGUID: gK8Ti9BTQRKlPoLhySz+qw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4815418"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4815418"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:27:22 -0800
X-CSE-ConnectionGUID: 0RwSxIZmTaCGTxGKo7RuCQ==
X-CSE-MsgGUID: tOYhUlbGS5SjXtZ0ySGi4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="14707258"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 30 Nov 2026 13:27:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY8u6-000000001SI-00qr;
	Mon, 30 Nov 2026 21:27:18 +0000
Date: Mon, 30 Nov 2026 22:27:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/iio/imu/inv_icm45600/inv_icm45600_spi.c:86:12:
 sparse: warning: Initializer entry defined twice
Message-ID: <20261130221856.ECKZsKCo-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/iio/imu/inv_icm45600/inv_icm45600_spi.c:86:12: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Remi Buisson <remi.buisson@tdk.com>
CC: Jonathan Cameron <Jonathan.Cameron@huawei.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
commit: b27492d50d2c75ca48c893fd65e49f855300f0ac iio: imu: inv_icm45600: add SPI driver for inv_icm45600 driver
date:   1 year, 1 month ago
:::::: branch date: 23 hours ago
:::::: commit date: 1 year, 1 month ago
config: sh-randconfig-r2309-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130221856.ECKZsKCo-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130221856.ECKZsKCo-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b27492d50d2c ("iio: imu: inv_icm45600: add SPI driver for inv_icm45600 driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130221856.ECKZsKCo-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/imu/inv_icm45600/inv_icm45600_spi.c:86:12: sparse: warning: Initializer entry defined twice
   drivers/iio/imu/inv_icm45600/inv_icm45600_spi.c:90:9: sparse:   also defined here

vim +86 drivers/iio/imu/inv_icm45600/inv_icm45600_spi.c

b27492d50d2c75c Remi Buisson 2025-10-07  63  
b27492d50d2c75c Remi Buisson 2025-10-07  64  static const struct of_device_id inv_icm45600_of_matches[] = {
b27492d50d2c75c Remi Buisson 2025-10-07  65  	{
b27492d50d2c75c Remi Buisson 2025-10-07  66  		.compatible = "invensense,icm45605",
b27492d50d2c75c Remi Buisson 2025-10-07  67  		.data = &inv_icm45605_chip_info,
b27492d50d2c75c Remi Buisson 2025-10-07  68  	}, {
b27492d50d2c75c Remi Buisson 2025-10-07  69  		.compatible = "invensense,icm45606",
b27492d50d2c75c Remi Buisson 2025-10-07  70  		.data = &inv_icm45606_chip_info,
b27492d50d2c75c Remi Buisson 2025-10-07  71  	}, {
b27492d50d2c75c Remi Buisson 2025-10-07  72  		.compatible = "invensense,icm45608",
b27492d50d2c75c Remi Buisson 2025-10-07  73  		.data = &inv_icm45608_chip_info,
b27492d50d2c75c Remi Buisson 2025-10-07  74  	}, {
b27492d50d2c75c Remi Buisson 2025-10-07  75  		.compatible = "invensense,icm45634",
b27492d50d2c75c Remi Buisson 2025-10-07  76  		.data = &inv_icm45634_chip_info,
b27492d50d2c75c Remi Buisson 2025-10-07  77  	}, {
b27492d50d2c75c Remi Buisson 2025-10-07  78  		.compatible = "invensense,icm45686",
b27492d50d2c75c Remi Buisson 2025-10-07  79  		.data = &inv_icm45686_chip_info,
b27492d50d2c75c Remi Buisson 2025-10-07  80  	}, {
b27492d50d2c75c Remi Buisson 2025-10-07  81  		.compatible = "invensense,icm45687",
b27492d50d2c75c Remi Buisson 2025-10-07  82  		.data = &inv_icm45687_chip_info,
b27492d50d2c75c Remi Buisson 2025-10-07  83  	}, {
b27492d50d2c75c Remi Buisson 2025-10-07  84  		.compatible = "invensense,icm45688p",
b27492d50d2c75c Remi Buisson 2025-10-07  85  		.data = &inv_icm45688p_chip_info,
b27492d50d2c75c Remi Buisson 2025-10-07 @86  	}, {
b27492d50d2c75c Remi Buisson 2025-10-07  87  		.compatible = "invensense,icm45689",
b27492d50d2c75c Remi Buisson 2025-10-07  88  		.data = &inv_icm45689_chip_info,
b27492d50d2c75c Remi Buisson 2025-10-07  89  	},
b27492d50d2c75c Remi Buisson 2025-10-07  90  	{ }
b27492d50d2c75c Remi Buisson 2025-10-07  91  };
b27492d50d2c75c Remi Buisson 2025-10-07  92  MODULE_DEVICE_TABLE(of, inv_icm45600_of_matches);
b27492d50d2c75c Remi Buisson 2025-10-07  93  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
