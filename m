Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326823;
	b=ucV2c1uvvF7borrLJEd+nV6voRMhqudU2BfjoCNqH1V1LnvcaAp7KKp0bMNdQf9zMyr2
	 k9nHoI2O/J8OXYHP1mVO1mr5pIz1YspWdc23w4wXJulo7XS1kzfRC6uPlv25jnP9nTOa/
	 gXktLIqErUC/VR+YGlce29GKfADI+vktSQrHAEO5C4qmbfYdek1DZaLLsAQzrgQ81UI7a
	 x0P22F3fiJeM1nabkJ5ge1aC+C18dNEdp2kd8e/1oJiUz5wZ7e7ru3qOw4sxSg2MDYsB2
	 kZ7m2tWZEy1jSTkwgDd3VvdFXQmRkHL31RIztnh6X1nksAWNSER7FOXlxFLMViOaHHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326823;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6gTlhfYXLVrNLpnfyEXNlhIXokTxJQWdOFdvBEqietg=;
	b=p1N8OEmC9+mptGY7CsrFVDFhiddCfuTkuN1TnWM2AF5L6kawurs3pL4HzNMdVDTytZ1C
	 tbQWnZ8phKzP79DUSlEfrkuc8fyZZ+nlC8c0G7uwjc27vB+vor1FGo7c3Z68aiU+/sEI8
	 X+65cIjCQjS2qsJLUVGqMSAdB6ehQ1Hq18rsnUUy7XwiTadU08B+WakR6keTdCNfA6fDs
	 t+7HQYPRIyaAM3QBNKXgmTVzt93L0t9gKi69p0xdN0WxHa0BhCwDS7UOPfOdrPyWrARxR
	 cfpGinW05xLursEgmbJNaCfTO3ay8ufrK80RcolhWx4DCQiKHs1cqdvKqpWoj1mtF9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f8tOrAUG;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA5A60A3827
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 19:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA5A60A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f8tOrAUG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796326823; x=1827862823;
  h=date:from:to:cc:subject:message-id;
  bh=6gTlhfYXLVrNLpnfyEXNlhIXokTxJQWdOFdvBEqietg=;
  b=f8tOrAUGrYuBDYuVKJxUCEvqNPxBDO2I+A+BENjbelmbUfW61tW9H2eb
   GZky/BZvzoH0n+lnJwg0JbNmoIMNFLkpMqlekYYgs9y4LojvoRo2FP/BZ
   /ZGDB7abllS1nP5mHrOcCT29ToK5MkQj6Quelh+sCGXVAoXJsJ8u9qN3a
   naJJlaLKUPoPB1ISxe8+OlpOF5jJ5hV+WwiA9nXwsPDK1kxWhU2tZ3qoJ
   29pfLjiOr/BRH8fkmboup2MjiemW8mK5JWaYiJx0Km1khXNkZy9I8gQFs
   VCyxkaPc1BJvRZ1lvyIrKI3wv7w+A6vFqX4lDOJ+uqjkQywOU15vaUv6s
   Q==;
X-CSE-ConnectionGUID: BrZqKbT9Ry6mqbN9gNd23A==
X-CSE-MsgGUID: ZOJDVdorTqGDbQ53kFmvRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5220604"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5220604"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:40:22 -0800
X-CSE-ConnectionGUID: YDbWmVc0TAKdrlaJ6Jga0g==
X-CSE-MsgGUID: V2E5xv3tQJGqpUNqW4gJMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14206830"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 11:40:21 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCfD-000000003te-0ghf;
	Thu, 03 Dec 2026 19:40:19 +0000
Date: Thu, 03 Dec 2026 20:40:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hwmon/lattepanda-sigma-ec.c:292:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203203533.7CkD8310-lkp@intel.com>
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
TO: Mariano Abad <weimaraner@gmail.com>
CC: Guenter Roeck <linux@roeck-us.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: a28b088ede9df9fd9f5be6e54b4a7d9fc70d9f35 hwmon: Add LattePanda Sigma EC driver
date:   8 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 8 months ago
config: i386-randconfig-2301-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203203533.7CkD8310-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203203533.7CkD8310-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a28b088ede9d ("hwmon: Add LattePanda Sigma EC driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203203533.7CkD8310-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hwmon/lattepanda-sigma-ec.c:292:9: sparse: sparse: Initializer entry defined twice
   drivers/hwmon/lattepanda-sigma-ec.c:300:9: sparse:   also defined here
   drivers/hwmon/lattepanda-sigma-ec.c:306:9: sparse: sparse: Initializer entry defined twice
   drivers/hwmon/lattepanda-sigma-ec.c:313:9: sparse:   also defined here

vim +292 drivers/hwmon/lattepanda-sigma-ec.c

a28b088ede9df9 Mariano Abad 2026-03-02  289  
a28b088ede9df9 Mariano Abad 2026-03-02  290  /* DMI table with strict BIOS version match (override with force=1) */
a28b088ede9df9 Mariano Abad 2026-03-02  291  static const struct dmi_system_id lps_ec_dmi_table[] = {
a28b088ede9df9 Mariano Abad 2026-03-02 @292  	{
a28b088ede9df9 Mariano Abad 2026-03-02  293  		.ident = "LattePanda Sigma",
a28b088ede9df9 Mariano Abad 2026-03-02  294  		.matches = {
a28b088ede9df9 Mariano Abad 2026-03-02  295  			DMI_MATCH(DMI_SYS_VENDOR, "LattePanda"),
a28b088ede9df9 Mariano Abad 2026-03-02  296  			DMI_MATCH(DMI_PRODUCT_NAME, "LattePanda Sigma"),
a28b088ede9df9 Mariano Abad 2026-03-02  297  			DMI_MATCH(DMI_BIOS_VERSION, "5.27"),
a28b088ede9df9 Mariano Abad 2026-03-02  298  		},
a28b088ede9df9 Mariano Abad 2026-03-02  299  	},
a28b088ede9df9 Mariano Abad 2026-03-02  300  	{ }	/* terminator */
a28b088ede9df9 Mariano Abad 2026-03-02  301  };
a28b088ede9df9 Mariano Abad 2026-03-02  302  MODULE_DEVICE_TABLE(dmi, lps_ec_dmi_table);
a28b088ede9df9 Mariano Abad 2026-03-02  303  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
