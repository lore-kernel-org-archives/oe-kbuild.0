Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323641;
	b=S6rw/xqi32iUq9lu/w/Gw02xJUzRtDfL5cbqR6YFvjnszjn24K1gZtTd/fqJsNE9Xnvc
	 Zii+pwQs4Ls63Cx6bLUy8x9oj3RqaTSauRuc0UOjJm9hmsYDPvyQTlRRMDpSHyTI1OYrN
	 d9htV38JWDAt8EWf2/sofhxZildMRF1WXgLg8UNn6uE2res9Xc/AhZAg6kJrVbk2vcgxi
	 WgG//A2E137Fzib0VpL5aN2uiYtWnz/x3BEryhUwntFC4ogI+/KRS6y5QNj9ahb7lKEnA
	 TrufvN1J4fUG0takhDsFv1/P2yyarxCSKMEf+nCqnl/OIpRwOwt2RN7KeJuabc2B8dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323641;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LARD20AQ2eYxf2vobs7sPxOoh5Irtp0r9hYr5hZ0gc4=;
	b=2aC43k3zu4Uk9eA17hqgznHUX42RSRTBY+FkyaVbuouMcPFrMTpLvwRIVMVgNRy+0Nja
	 xWpFkxpadAJvlzhIPwFwuRyst2pHGR5fQwA6MTkLQ7FOVNJZual4ZTlNOqNRPeaTuV4dr
	 Cl0L52hU8/jq+kvSyeVmK8nYlpfwRSECxYrirPxC5QBZ3DbeuZnHi1mkB5RynhSZu0iq0
	 G8Mp7XT5gt7iDsqd++7uyVElTQaWNbyicxJsAbMwNpoD01V5Q2LwB0jdvifEX10YWvPnl
	 sYTv1M9MUrUr9aZ4kbt8xbBJ6RF3B/x8nYnZNOsxpt8H3xHw9J4n2/wt8Lppn+6Lw4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zhz0TcyS;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A51606A336
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 18:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A51606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zhz0TcyS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796323641; x=1827859641;
  h=date:from:to:cc:subject:message-id;
  bh=LARD20AQ2eYxf2vobs7sPxOoh5Irtp0r9hYr5hZ0gc4=;
  b=Zhz0TcySeyLlej/2T4YXWqTW9LICQOET9EY8mPCd+IP8Oy3driTCf+z3
   lS3MD2PPVSLTvWb/A6XEiGBk/PVULa8NeIRG6qZ55VhjStonz6zY9RRsu
   s0JgvsOXfTVCcwpUtMq8cKuTsUKvTKTk/BB1YWkFksvO0Sg68KSII0Ylb
   eCGPU8poU/FV1pJLJHIH2z724qKKf//fSfuaCSJN4wP4UC9lqm/62nzEe
   WpF4ilwsYcDMQC4diesyQR06g3K5ytJ0Bgn3biEPK+e25P4df4r7D5Quo
   4LrUBDBNBhoa9yKBuFIKa8gYru86ZCtJy9o9tMp7X1FB15+8xaMCAtweH
   g==;
X-CSE-ConnectionGUID: b/sfk9l2TDON+qqTjR6hjQ==
X-CSE-MsgGUID: /JWcLF9eRJmOd3S3mD3N4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5303962"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5303962"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:47:20 -0800
X-CSE-ConnectionGUID: +ap13sUPT8+TZbs2LNI7tA==
X-CSE-MsgGUID: 9RUZXO+pRcqde3lril+gFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14264759"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 10:47:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBpt-000000003sW-2kJh;
	Thu, 03 Dec 2026 18:47:17 +0000
Date: Thu, 03 Dec 2026 19:47:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 1093/14229]
 drivers/iio/accel/adis16209.c:302:9: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203193727.lnvzbtjB-lkp@intel.com>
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
TO: Shehryar Ahmad <shehryar.amd@gmail.com>
CC: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
CC: Andy Shevchenko <andriy.shevchenko@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: fb8d0596350597eb492bc39cdbde4fe2df2a67c5 [1093/14229] iio: accel: adis16209: Add OF device ID table
:::::: branch date: 28 hours ago
:::::: commit date: 5 weeks ago
config: csky-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203193727.lnvzbtjB-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203193727.lnvzbtjB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203193727.lnvzbtjB-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/accel/adis16209.c:302:9: sparse: sparse: Initializer entry defined twice
   drivers/iio/accel/adis16209.c:303:9: sparse:   also defined here

vim +302 drivers/iio/accel/adis16209.c

671ece14bc58a8 drivers/staging/iio/accel/adis16209_core.c Barry Song     2010-05-07  300  
fb8d0596350597 drivers/iio/accel/adis16209.c              Shehryar Ahmad 2026-10-16  301  static const struct of_device_id adis16209_of_match[] = {
fb8d0596350597 drivers/iio/accel/adis16209.c              Shehryar Ahmad 2026-10-16 @302  	{ .compatible  = "adi,adis16209" },
fb8d0596350597 drivers/iio/accel/adis16209.c              Shehryar Ahmad 2026-10-16  303  	{ }
fb8d0596350597 drivers/iio/accel/adis16209.c              Shehryar Ahmad 2026-10-16  304  };
fb8d0596350597 drivers/iio/accel/adis16209.c              Shehryar Ahmad 2026-10-16  305  MODULE_DEVICE_TABLE(of, adis16209_of_match);
fb8d0596350597 drivers/iio/accel/adis16209.c              Shehryar Ahmad 2026-10-16  306  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
