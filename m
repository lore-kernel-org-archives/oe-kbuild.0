Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325563;
	b=yIIqKoB9h/Qz+J8PXJ+knMibY8ih6YcU7f2eRxJP1mgIWXaRImKgr1xYmoW7Yhdxw52z
	 XaEASBUR1/DP+RzYM5WLTHXf65UQ950EXhZnlapRqvZkV9lIXlHJ3pEA38joYNwadOFsw
	 NRTtXaaKOaOO/8lHQRkWrxqEkweP52as7NuE5MESogswZA+avtvmmPnAgzfugXoBY6a4z
	 /PLwNevotyclbO6/nZbdts20SZPFqOhWFHrD+Jona/azBUlv8cbCeROTTbWwG0uA4nfHH
	 jxx+32KNpShUO/07+l1wwHq4rVN54Gtdib88OtxJmXygQG127lxt/dYTMbU5hm/6ROQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CejGMZzrJ7t0xrckNcCYT2nqjohqWwSuzE/Wrkyr8YY=;
	b=lR8yzEh0dO+jv3ZU59yhFPZRtI9/BxN6jCo87UZXM3PxcNlibomL+IOtLU1etgp9aLes
	 Ae1DlDnYoFDt1IuV+dgjY9YWtuxCKxHSAZn+05H5Z+WhzPCxeWNhvWVdIC55CneCHQAaM
	 q0WGbTRqBUDVXN26qmhX8TOYvlOtGxJbAWh2mxfmvjxbZ6MvMupqBEBp2hS+pQPIDAgto
	 2LuP7RXUWNXSi+phoEkYbc4vQ9IVBQTfmAV7jXEGBas3EqLPgRzbVYo7jbP1rcYr7sIEh
	 LOQRTXfFUZxzE+CSlRtYNfkFcAXG4/1YI/cC/2m0mApVJhBVax4zTuSGejDwWScgTkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CU1KqomO;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C756660A260A
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 19:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C756660A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CU1KqomO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796325562; x=1827861562;
  h=date:from:to:cc:subject:message-id;
  bh=CejGMZzrJ7t0xrckNcCYT2nqjohqWwSuzE/Wrkyr8YY=;
  b=CU1KqomOjW4FnNjN6rBwNpb2hMVlTfx/ikkcx44LK0JtTRfBci9O4UqN
   d7fz0QfnVrxMWW4sjxbA7fy1E50BUo9l4MAAvIWn+PR52qBQQxGUblmzh
   twl+LwEIEpZwnPHlGWRGdppIRcElYCRgaN4TjQpxlRVI8wEEANRPDn+SQ
   OZ0jmREe+UpHTYneoT6QZ5WU98tQC+LiKvNLMZmXxO/b5VXdFcMHKbAPv
   vGbb9wv5y/JNlue0N03m8nA/ooKWCmJ2Nm2t3zhSirdAKwr0XDdqJkvac
   Ta9j1rIo15O2kFxGDKwTDM2g3AxMlBbpyzZ2JkAGoLjvegzSqFz/41dWo
   g==;
X-CSE-ConnectionGUID: 0PmEvK0cS0mqUAB19xSpqQ==
X-CSE-MsgGUID: QF4ZZCO4RE+yLovwB5YLvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5154746"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5154746"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:19:22 -0800
X-CSE-ConnectionGUID: l9W52qgSSPCaQlcVP+ChgQ==
X-CSE-MsgGUID: +WftbFJjQiKde8HsdMaJIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13723925"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 03 Dec 2026 11:19:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCKs-000000003tA-1kwZ;
	Thu, 03 Dec 2026 19:19:18 +0000
Date: Thu, 03 Dec 2026 20:18:36 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [sunxi:sunxi/clk-for-7.5 9/22]
 drivers/clk/sunxi-ng/ccu-sun60i-a733-r.c:260:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203200959.tD7g2UW8-lkp@intel.com>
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
TO: Junhui Liu <junhui.liu@pigmoral.tech>
CC: "Chen-Yu Tsai" <wens@kernel.org>
CC: Enzo Adriano <enzo.adriano.code@gmail.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git sunxi/clk-for-7.5
head:   b5bf2acdefc53631921a0877243bc2c9bf18143e
commit: 2a5ae6df088bad4bc72e997ee81376747c85969b [9/22] clk: sunxi-ng: a733: Add PRCM CCU
:::::: branch date: 6 hours ago
:::::: commit date: 3 weeks ago
config: riscv-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203200959.tD7g2UW8-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203200959.tD7g2UW8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203200959.tD7g2UW8-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/sunxi-ng/ccu-sun60i-a733-r.c:260:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/sunxi-ng/ccu-sun60i-a733-r.c:261:9: sparse:   also defined here

vim +260 drivers/clk/sunxi-ng/ccu-sun60i-a733-r.c

2a5ae6df088bad Junhui Liu 2026-11-12  258  
2a5ae6df088bad Junhui Liu 2026-11-12  259  static const struct of_device_id sun60i_a733_r_ccu_ids[] = {
2a5ae6df088bad Junhui Liu 2026-11-12 @260  	{ .compatible = "allwinner,sun60i-a733-r-ccu" },
2a5ae6df088bad Junhui Liu 2026-11-12  261  	{ /* sentinel */ }
2a5ae6df088bad Junhui Liu 2026-11-12  262  };
2a5ae6df088bad Junhui Liu 2026-11-12  263  MODULE_DEVICE_TABLE(of, sun60i_a733_r_ccu_ids);
2a5ae6df088bad Junhui Liu 2026-11-12  264  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
