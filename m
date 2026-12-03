Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305926;
	b=ODlDC52A1BWUJdA752ppOvi4vvA83VTk5WjUkJLoMp4dVo6O4xzzU8e0zqnO55XhdXib
	 Yw7aSIYworA4w70raRmujE05ki1k4Q2Jg4pbR+05gVdrgJtyg8KFAiT8agvJksyh2l58x
	 xEwTWT/hFJdQDFmYbke2102+1GAiPOpYSH7guH+jpDUZ8VI4QYn4EOLzm9GJ5XHLgA2In
	 iOCl6lDyuCRQRSylS3AfO9z6xVtFU/6TZQqATNZgnIiRn1hDxBqOkPWDiPn161cKYZq5T
	 HvuTlB1+UMMdgtZNW69tz5aOzXEga+DrfRfB41xReSNPezUx3l+sH5DN7D0evKF1ZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305926;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=aUNm0A+PnJvufaGW/gEkeqamH7fi4lXRp8rpjyCSK3c=;
	b=H1y+14Bh3zW+thhknzoK5HKW7ldFQXxL0gizhQdXn1oYnFefVkOBDINJcLcjCrwAb59L
	 clasJHq/Cyxlbh7MUcESpr0r3SzCrrT1L0mAQIwV0EJ+JC2Hj3lV/y1sbRaLuBdZ02waL
	 nWROAtYM7ApmiC6yG3E47PKVqZvI0zkbsd10YdQ8A026CpefwrBblVn6N3Ynfm3ExS9jV
	 PRlZHLf9Mo6Sf2YJXxtpLVDkcKHwy9x3fwvz+hPxoASEMG9GGHN01paqyVTT0AyGs46pH
	 5iE8tjjD4XIbywmU8R7jYF+Y0EFpQlVZOCED+e67eJP7PXesI5gjsDXONQcVuVH+Slw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aPikrGLN;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF47606A33B
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 13:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF47606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aPikrGLN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305926; x=1827841926;
  h=date:from:to:cc:subject:message-id;
  bh=aUNm0A+PnJvufaGW/gEkeqamH7fi4lXRp8rpjyCSK3c=;
  b=aPikrGLNIqzRxxL4vfqlSXO+bupTxRUZaBsbPZi4et3pjxlguL4Z+PMJ
   GXkoFOjwgK63nJ1kwQFTatJX5XKWTYjd9/U3dGDLgQQlCEMyCnLYVSdCm
   vkyOmc1FI5I1OU2GXcfMDiX3n2bstHBM8XNy644SytC4ThHjewtmBsFrr
   118bejk4wktnhSYjFvJMpgL+EitYVohlxUUabGc/1DHszJrPIrIkelE5K
   pTyP2rRYIRVdwdSH1ZwLkbN1cdquL6HPObo+w2BlYUJqccItSDyMuTcVi
   6a5fuT+jAFtwaOp7yeW8vb3HrCsIRzj69P3i+BaCfm/leU+w5EjqQcLtF
   g==;
X-CSE-ConnectionGUID: MjLYNg8XQa+H6MNDxT09HQ==
X-CSE-MsgGUID: 3j2uR5NkSLm4w/UsReaQcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5172180"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5172180"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:52:05 -0800
X-CSE-ConnectionGUID: N5J1slhgTpOSJ1MCAMhPrQ==
X-CSE-MsgGUID: gIZQF7T5ReywX0G7yRjxMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14202110"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 05:52:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7EA-000000003lw-0Xcb;
	Thu, 03 Dec 2026 13:52:02 +0000
Date: Thu, 03 Dec 2026 14:51:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 7716/14229]
 drivers/media/i2c/sony-starvis2.c:1454:9: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203144211.t6fFiRbY-lkp@intel.com>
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
TO: Dave Stevenson <dave.stevenson@raspberrypi.com>
CC: Sakari Ailus <sakari.ailus@linux.intel.com>

Hi Dave,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: 371d2cfa9188074e26a1a03c06007c10d414039c [7716/14229] media: imx678: Rework into a common Starvis 2 sensor driver.
:::::: branch date: 23 hours ago
:::::: commit date: 13 days ago
config: hexagon-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203144211.t6fFiRbY-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203144211.t6fFiRbY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203144211.t6fFiRbY-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/i2c/sony-starvis2.c:1454:9: sparse: sparse: Initializer entry defined twice
   drivers/media/i2c/sony-starvis2.c:1455:9: sparse:   also defined here

vim +1454 drivers/media/i2c/sony-starvis2.c

bf40cc53b1e00c drivers/media/i2c/imx678.c        Jai Luthra     2026-07-03  1449  
371d2cfa918807 drivers/media/i2c/sony-starvis2.c Dave Stevenson 2026-10-29  1450  static const struct of_device_id starvis2_of_match[] = {
bf40cc53b1e00c drivers/media/i2c/imx678.c        Jai Luthra     2026-07-03  1451  	{ .compatible = "sony,imx678-aamr", .data = &imx678_aamr_info },
bf40cc53b1e00c drivers/media/i2c/imx678.c        Jai Luthra     2026-07-03  1452  	{ .compatible = "sony,imx678-aaqr", .data = &imx678_aaqr_info },
bf40cc53b1e00c drivers/media/i2c/imx678.c        Jai Luthra     2026-07-03  1453  	/* for non-conforming DTs that rely on runtime check */
bf40cc53b1e00c drivers/media/i2c/imx678.c        Jai Luthra     2026-07-03 @1454  	{ .compatible = "sony,imx678" },
bf40cc53b1e00c drivers/media/i2c/imx678.c        Jai Luthra     2026-07-03  1455  	{ /* sentinel */ }
bf40cc53b1e00c drivers/media/i2c/imx678.c        Jai Luthra     2026-07-03  1456  };
bf40cc53b1e00c drivers/media/i2c/imx678.c        Jai Luthra     2026-07-03  1457  

:::::: The code at line 1454 was first introduced by commit
:::::: bf40cc53b1e00c312046f6dd88e9054bc91865af media: i2c: imx678: Add driver for Sony IMX678

:::::: TO: Jai Luthra <jai.luthra@ideasonboard.com>
:::::: CC: Sakari Ailus <sakari.ailus@linux.intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
