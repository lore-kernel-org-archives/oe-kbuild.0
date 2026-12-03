Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326823;
	b=v4b5vp41cMBJzYeMvKP3zlHIQqZpitUV1yzV3iMixg7OuRsSCzd8DormuSHVjDVq2QeK
	 lPLjeuEEvaIZ+HJioRaYsCBYdDPRGm9WpHFMPLUs4P52BO8HlNCFNNEvSWPOa281g891q
	 YAN0YrCGj99X8jNtwi9p39GUFpNYFgRTAgXKgZYB47F1ymXJfMJ+/p/6AyU3H4d5/gzmm
	 1a9K9ovuVCTLTWy0hKNkOzK/tURGpEPpEP1O/tHhToEoN+9e7t03ULu2OBKvb0dX+sSsn
	 i7tXqbfi5JTmKrvDOAC34t0cxo4Zsd5vncBV5vFpZ8VOtsJZiPEsSuyh6ELJ47u17+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326823;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ijzz+MB4JGi1jeSUUSsK2wKeHLZ1nsewhZfj8bVeYgY=;
	b=bNjmcD+kphfw3LNQuj5pMOLwWUAhc1+2fe+c6VRI+nnNJVdcWMaf2a8zyMjCmLvIDRAU
	 Wrar8v8xz1mOkYaBqPKdOrFtiDXesZdkDnM8lkygslyl3JkklHIctb6BFRwTbBhY2rziO
	 2lpKP/zZsHRDNvmcm+NLUBSMQNZcZK1zAWYWBae/lVPCMG6zI+DT3yyi8VGhC387BGCX7
	 W8kFd0qg0BeQkJz+p5hQIh9gEzWfDFPy8gG+nD1htOadfcjMljqkcRlCzt6A+naqwPfO1
	 RZKDfC/xC5UfgpJDa7wMeeuHHSwCYKSV8IEx4Ra+0/jMmTQBT+JoOmOQUhv0CFVcorg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I5h9qIjv;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF4C60A3808
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 19:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF4C60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I5h9qIjv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796326823; x=1827862823;
  h=date:from:to:cc:subject:message-id;
  bh=Ijzz+MB4JGi1jeSUUSsK2wKeHLZ1nsewhZfj8bVeYgY=;
  b=I5h9qIjvO6JBbeV+zALjOAdM+2WGFyEL4QPTloOA8gzAAnj9cJppuBlc
   tVaj0osLT7Z8yydgU1N95K5+nc9thyexpfiPwDoqurP9UZUVNGJ8+no3T
   kbQKKVnc3SEIKJDguGHuuvtxWlZo2LmtJ+vSEZEhipqfG9EgbDpJUPTBH
   Yq5PCp2rTORl5nz9nZp6ZJN26pJEDigO9WBXMvZ5HdK/om6h15HVbszyM
   yH6GRZpbxB3zQnu0LdlFmC9d2DVW+6Nyqh1uxzmLICBhlDQsYfYzAp/4a
   L7PIVXtiVsODZCeF+BCbDeIZdKPMWjYE9Hiu+Z6yJPPhifqMAXWe9PHbM
   g==;
X-CSE-ConnectionGUID: Ky7O0UVBSCWLlL6a+QGjkg==
X-CSE-MsgGUID: RiMbcGD2RsWZfUceTsH3wg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5220603"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5220603"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:40:22 -0800
X-CSE-ConnectionGUID: 8HPp8JymQOSKIXk2IUxGww==
X-CSE-MsgGUID: hFv1WyoXTceaelx7IpZICA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14206828"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 11:40:21 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCfD-000000003tj-13v1;
	Thu, 03 Dec 2026 19:40:19 +0000
Date: Thu, 03 Dec 2026 20:40:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/power/supply/rt9756.c:938:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203203243.VEjHT6S7-lkp@intel.com>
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
TO: ChiYuan Huang <cy_huang@richtek.com>
CC: Sebastian Reichel <sebastian.reichel@collabora.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: b6f0796d4398beba49c548e07a3d13656acb8fb1 power: supply: rt9756: Add Richtek RT9756 smart cap divider charger
date:   1 year, 1 month ago
:::::: branch date: 2 hours ago
:::::: commit date: 1 year, 1 month ago
config: microblaze-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203203243.VEjHT6S7-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203203243.VEjHT6S7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b6f0796d4398 ("power: supply: rt9756: Add Richtek RT9756 smart cap divider charger")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203203243.VEjHT6S7-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/power/supply/rt9756.c:938:9: sparse: sparse: Initializer entry defined twice
   drivers/power/supply/rt9756.c:939:9: sparse:   also defined here

vim +938 drivers/power/supply/rt9756.c

b6f0796d4398be ChiYuan Huang 2025-10-31  935  
b6f0796d4398be ChiYuan Huang 2025-10-31  936  static const struct of_device_id rt9756_device_match_table[] = {
b6f0796d4398be ChiYuan Huang 2025-10-31  937  	{ .compatible = "richtek,rt9756", .data = &rt9756_dev_data },
b6f0796d4398be ChiYuan Huang 2025-10-31 @938  	{ .compatible = "richtek,rt9770", .data = &rt9770_dev_data },
b6f0796d4398be ChiYuan Huang 2025-10-31  939  	{}
b6f0796d4398be ChiYuan Huang 2025-10-31  940  };
b6f0796d4398be ChiYuan Huang 2025-10-31  941  MODULE_DEVICE_TABLE(of, rt9756_device_match_table);
b6f0796d4398be ChiYuan Huang 2025-10-31  942  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
