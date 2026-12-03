Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333246;
	b=TJwttUL/v8Shiq34rSV//ysn6zZvLWNBnqZxOT/PUIZXqq+vfpUPvuTA52g5kCAHC0mw
	 yafBF+y6OlTGUKkY+IfaYW9dkahWwv7udeFKKY/wYtazxHKxwNUGHPNcP/d/YbJEXjjY4
	 LyuZiBYv48ZOUw4xWMjF5Nv0HEpgYOWzTczufvufAdVboD1S5ZPFSoZcEMzEpip+fBomt
	 nsfBTl+n6x3CwWt+L5C9d4XkdmG3lFuKmj9snXv3hVwi6OvLVZ3PdUFSHpOCIVB07ArVZ
	 GpEeC29GXaQJwfg5l93zqeBV3hJyhv79f70fVgaQMfCISyL++Rf0h9ePwUCELDCpTKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333246;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sAqyKfLSDComo5O8jNW8ZgQ7sLe4MVDoavVb78kXq78=;
	b=n1qW6SzUGuhdYRZ4uazYE7tXigp56V9+/bNjQ8f4Y5111WsijB13cOCECisXnpflTruS
	 Ew9v3hmlc1SoLwyE3HfNF9/DtHfOINrpan+8j9O9Zazr27pdkXbjN5vBKFbLmH1alAVuf
	 qOMAri4NVeSmAC2YZkGBKyUv2mi1IfNhh0NfZyqJ5KpnUU/0phIbcrAfBMWXWqrqFMLPu
	 lPlOsv2Zn/HShXSyvR9Ox8Vevj8mjCX9WBeO5x1au4FvW6G1Xe7ql5BzY9dkOeAoulETa
	 Az7SxfR0g2YlFGuMS6SKQDxiNyBnnNoZjNbXQkO6M7BbDa7hcrDEoi3YqC5p2FDVFEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GKuLLFUG;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B077606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 21:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B077606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GKuLLFUG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796333246; x=1827869246;
  h=date:from:to:cc:subject:message-id;
  bh=sAqyKfLSDComo5O8jNW8ZgQ7sLe4MVDoavVb78kXq78=;
  b=GKuLLFUGCRP0iOyUe78515w/ZVAJVuyTeljI4VXKk3jQrMbxo/0KfOw2
   w2OFG+ot2Yg/u7qbNM8wQ/3ohDQrf0VpGermTpOsmBFHt+FTo/IP2/ro7
   faJtwbcbivALcTSzntifrtrUzGOGEUG1gvUNFli86OfuY3N1HuD4vroOh
   ppR+xUK2lUReO0NkRLfc/jLJb1x8xLOf8m8KW/bz1TEvtU9T1JuPjn3jN
   lve/cStzgJmjexi27FEYdSjQVSL2rYiCwWXAFVj6TJUSnhiu0K5jEdDgi
   7TlSuhZkxN3ePto1QkWJkFKaJBS4nN/Nku+Ov0K5CiZ0cGRqXyGVWDF0g
   A==;
X-CSE-ConnectionGUID: qCHF9XstRX2Y7X08+bW0pg==
X-CSE-MsgGUID: JYRqBN/YRtKV3v3Icc5Yhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5225198"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5225198"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:27:26 -0800
X-CSE-ConnectionGUID: u+1nkc8ZRde+CNDcR+1YvQ==
X-CSE-MsgGUID: d6g7EjtBT2mQUkOAOki6yA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14119743"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 13:27:25 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZEKp-000000003yA-04wJ;
	Thu, 03 Dec 2026 21:27:23 +0000
Date: Thu, 03 Dec 2026 22:27:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: 
 drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c:469:15: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203222537.ZnjQOx8t-lkp@intel.com>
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
TO: Alain Volmat <alain.volmat@foss.st.com>
CC: Hans Verkuil <hverkuil@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: a231ed57976e32d2f9c8d93904803023a65824e9 media: stm32: dcmipp: addition of a dcmipp-isp subdev
date:   3 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 3 months ago
config: arc-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203222537.ZnjQOx8t-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203222537.ZnjQOx8t-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a231ed57976e ("media: stm32: dcmipp: addition of a dcmipp-isp subdev")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203222537.ZnjQOx8t-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c:469:15: sparse: sparse: Initializer entry defined twice
   drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c:469:15: sparse:   also defined here

vim +469 drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c

a231ed57976e32 Alain Volmat 2026-08-21  457  
a231ed57976e32 Alain Volmat 2026-08-21  458  struct dcmipp_ent_device *dcmipp_isp_ent_init(const char *entity_name,
a231ed57976e32 Alain Volmat 2026-08-21  459  					      struct dcmipp_device *dcmipp)
a231ed57976e32 Alain Volmat 2026-08-21  460  {
a231ed57976e32 Alain Volmat 2026-08-21  461  	struct dcmipp_isp_device *isp;
a231ed57976e32 Alain Volmat 2026-08-21  462  	const unsigned long pads_flag[] = {
a231ed57976e32 Alain Volmat 2026-08-21  463  		MEDIA_PAD_FL_SINK, MEDIA_PAD_FL_SOURCE,
a231ed57976e32 Alain Volmat 2026-08-21  464  		MEDIA_PAD_FL_SOURCE,
a231ed57976e32 Alain Volmat 2026-08-21  465  	};
a231ed57976e32 Alain Volmat 2026-08-21  466  	int ret;
a231ed57976e32 Alain Volmat 2026-08-21  467  
a231ed57976e32 Alain Volmat 2026-08-21  468  	/* Allocate the isp struct */
a231ed57976e32 Alain Volmat 2026-08-21 @469  	isp = kzalloc_obj(*isp);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
