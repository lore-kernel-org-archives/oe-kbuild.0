Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326167;
	b=WqVk3HmbaBfRGlwKiSd4DVAPOBJvnv3+ggKmEIkLXfnSfKFy8MzVs6Lm9+Meb2598VFO
	 mz+DGGKLBW2MAykT1satpeNXhFeVy+yYDcvq4YFMydTmBmSOqoL/q5pTLFXFZxEr5nTY2
	 uzxlcX1y0TEDaIMD8+0IxNnP1w6qiB30Aw6VtdH4mYbrbp2gpHkNd0TQBhXm3sxY3Pnzx
	 NGuZyZdmxEsV/HcKH2FsoBEfcUJKNMy3rGEq+EICFAzOIcAbx2xsuZ2r4vnun4UzHTi9W
	 J1m2mQEXQUp1bndtk4ziiN4Z+/00qqQDmwIRBQyMaVfRuku4Vwh/yGI6SYFtB9N6vRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326167;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eRaQpL96M+Ou7FlODshyF+Ia36ZvA51oO+as731nb88=;
	b=tthDVf5+35Vvz81+t68uEfX/HHNXtlaDfEHGKpneA1lX87nr1sduf0l5bCTSZiME/A/n
	 ++xpyLUYNQ4v89qQRLJ2iDNn2qIHRrO0nd0FjOeFI3g0Qc176slxCE72cM4yuI+clT8sD
	 p1fqy+b0qKdcMCNo+HvbAF19YnWTDZrl+KNtCN+Bn/Te0SFXNYCkHqM3u6AjOSexKIfmb
	 XFGHRr26u2JA8Cs4wrJQuo9AshIhl/klr5UuzijBhLXBappK1cCznZZFa12xfJCmqGRNc
	 /v59hF89uNCJviOUQ/Xx9gAPtcYFvU1dFg0u+h78dydrxo2IZdrEkry+Y8/MDfV6Kmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="SnOcXi2/";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619ED606A696
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 19:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 619ED606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SnOcXi2/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796326162; x=1827862162;
  h=date:from:to:cc:subject:message-id;
  bh=eRaQpL96M+Ou7FlODshyF+Ia36ZvA51oO+as731nb88=;
  b=SnOcXi2/YLKdSsj5dvUvIfAKf+lKdn6oJr9ZaHJ/dkOWkQ0HezTibzfX
   Rdge/n/iSYeER4u36pxm4pOcsxD9iZYDNgtvK2oZ9dePOQ3wYY69llhe0
   J9XNu2yUhTAEcDxyB3VdG+gkETLyo3ziD+Jwcmu6mdxZ2ehFcU9w+t87H
   mMXL1/rjQ5z6NcvXLo2IgYagYDdRYgDDbD5eim969lf3oY/9SBDI2WWld
   QDrUD6VYOM0b2mksp64oFPyHIwFl8LfvnK/C3iiTzG5PG8PsTacmZOihV
   Ub+U6ZtL5nBm7Xp0aZ5xGF4E40cmINYBy8B0DBLtH2SEAGy64hH3MosG9
   w==;
X-CSE-ConnectionGUID: wdoGHyBaRCaeqlxMnK7X3w==
X-CSE-MsgGUID: YLzzjHw/TByX5t30xU0rAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5212509"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5212509"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:29:22 -0800
X-CSE-ConnectionGUID: l6wDelPFR723jvEYxNd6wQ==
X-CSE-MsgGUID: RxDh7raxSa6zmAlgbJ32Jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14017976"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 11:29:21 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCUY-000000003tU-3yJG;
	Thu, 03 Dec 2026 19:29:18 +0000
Date: Thu, 03 Dec 2026 20:29:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/remoteproc/da8xx_remoteproc.c:320:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203202547.9BqqJ2pW-lkp@intel.com>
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
TO: Andrew Davis <afd@ti.com>
CC: Mathieu Poirier <mathieu.poirier@linaro.org>
CC: Beleswar Padhi <b-padhi@ti.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 957cf58a19c3687b9af4f81794849e1ab5379d1b remoteproc: Add compile testing for additional TI drivers
date:   3 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 3 months ago
config: s390-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203202547.9BqqJ2pW-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 3fe59a78409f353df4e03a79095b0cd4f155135b)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203202547.9BqqJ2pW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 957cf58a19c3 ("remoteproc: Add compile testing for additional TI drivers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203202547.9BqqJ2pW-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/remoteproc/da8xx_remoteproc.c:320:9: sparse: sparse: Initializer entry defined twice
   drivers/remoteproc/da8xx_remoteproc.c:321:9: sparse:   also defined here

vim +320 drivers/remoteproc/da8xx_remoteproc.c

13be5432d8721d Robert Tivy 2013-04-09  318  
616965805f6da0 Suman Anna  2017-08-01  319  static const struct of_device_id davinci_rproc_of_match[] __maybe_unused = {
616965805f6da0 Suman Anna  2017-08-01 @320  	{ .compatible = "ti,da850-dsp", },
616965805f6da0 Suman Anna  2017-08-01  321  	{ /* sentinel */ },
616965805f6da0 Suman Anna  2017-08-01  322  };
616965805f6da0 Suman Anna  2017-08-01  323  MODULE_DEVICE_TABLE(of, davinci_rproc_of_match);
616965805f6da0 Suman Anna  2017-08-01  324  

:::::: The code at line 320 was first introduced by commit
:::::: 616965805f6da028fe164f917d6fbd81b29dc5bd remoteproc/davinci: Add device tree support for OMAP-L138 DSP

:::::: TO: Suman Anna <s-anna@ti.com>
:::::: CC: Bjorn Andersson <bjorn.andersson@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
