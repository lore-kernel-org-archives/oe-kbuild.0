Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071641;
	b=FgGzblvKIUGrfBoNXRwz45GnPXW9JbBRSyhn0fnp09u37KfrRSzHVdqMSZDtK2PMBkIC
	 giW1NvXsFG7/lYK9a5imSc87IK1xLbNp5ZnWl1MjLkH5fwXwG6HAwUG/JCoryMI8NVH44
	 lZ+2X/njxlucthoruPnvwCazwQmaHvLslWftYLFjDciqwSHM4vUaSBVMPvKQ8xF3oraNX
	 ycw7ii9TvKEaENBQ+/m1mAaONOgwCIJAvt+RvnCYj8KAz2sC3/V5xZZ+AWz1S5tWb1DEb
	 Y4WojS0sI9Rs1V4m7KiufTVamkIwaoii+ZcEPJhVCr8nZMlHtFrDJOuMdq5u3NWNbcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071641;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8/KSYH8pgzV0dP3UlNiRpikiWHycYD0fkXHk+uvVbmM=;
	b=BCj7W+74bgCZy59uR+itlJJZEE8CPsGq53xkniJtskNHUUDF5d0iLatumVyKYn+bIddM
	 QylbXJk8RkDSoS/GuxctP9N3vW4ycQqauLLMXWTRPrj/anlUDpDGxO9YeWOSdHEB2gJBA
	 2TeQzN/mPXuzSBqNHNSWJGtdoTtAevHtGqPQYQOBEDNW7tOUYQ+k6XBEET+Mc8/Hpbv3a
	 vdoXzwJFadI5Kf1q0GvFQkurXAZyPLXdX9dlezYR22pbJDykiTyuICEZqgF5VdH1PBmpc
	 P/86B4Xv0tghgpal2mjxPEEpZDZ0b677QUcU+1u4+sGsuy0+WmsMKoPf4Td/bak2Eeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OeSR3ZXb;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165D4606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 20:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 165D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OeSR3ZXb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796071642; x=1827607642;
  h=date:from:to:cc:subject:message-id;
  bh=8/KSYH8pgzV0dP3UlNiRpikiWHycYD0fkXHk+uvVbmM=;
  b=OeSR3ZXbCA8F1f0S0HrGs2RuyfiFTUfJvnxw50CDhrxgFamsd20SxXqo
   8acNKAvbaSjXrm43ja21nicuqw/JnHnXyPS3tMiKiUB1BgqN5PEQkTRf4
   30WmO7NfayCryG01Pp4ocIKAAHsXXsTEW8enCaappn890RMtDpaaCAmMu
   GO6RPq4sYV5lUOEQQwPD2etTGO2DQ6XF8xQ2M1SC8atPIAg9dhcqzbTAk
   Ih+QDz6SxhHKeXh/8zcOQAq/my5UPvaMG8aVZ2nCYcsWBdC51MvWsTpTy
   lBQb6FdRg/u/BMVgf9KmrL+dBXR3y0KvC0qNPlHEMDZH8z2Orm7PjTzHl
   Q==;
X-CSE-ConnectionGUID: wgIPM3zSSVq/ByjV+e20Cw==
X-CSE-MsgGUID: 55z58MHbSDKt+s0UDU8fAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4827145"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4827145"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:47:21 -0800
X-CSE-ConnectionGUID: bPJQqZ5pQP+7pXQV87e0Fw==
X-CSE-MsgGUID: xe+mz0hFTe2Wc9OmCk2nhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13048173"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 12:47:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY8HN-000000001S6-2GcX;
	Mon, 30 Nov 2026 20:47:17 +0000
Date: Mon, 30 Nov 2026 21:46:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hwmon/yogafan.c:189:9: sparse: warning: Initializer
 entry defined twice
Message-ID: <20261130213835.sOJdoJAN-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/hwmon/yogafan.c:189:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Sergio Melas <sergiomelas@gmail.com>
CC: Guenter Roeck <linux@roeck-us.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
commit: c67c248ca406a86cf8b20bf1b3af5e7f3e36581f hwmon: (yogafan) Add support for Lenovo Yoga/Legion fan monitoring
date:   8 months ago
:::::: branch date: 22 hours ago
:::::: commit date: 8 months ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130213835.sOJdoJAN-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130213835.sOJdoJAN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c67c248ca406 ("hwmon: (yogafan) Add support for Lenovo Yoga/Legion fan monitoring")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130213835.sOJdoJAN-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hwmon/yogafan.c:189:9: sparse: warning: Initializer entry defined twice
   drivers/hwmon/yogafan.c:197:9: sparse:   also defined here

vim +189 drivers/hwmon/yogafan.c

c67c248ca406a86 Sergio Melas 2026-03-27  171  
c67c248ca406a86 Sergio Melas 2026-03-27  172  static const struct dmi_system_id yogafan_quirks[] = {
c67c248ca406a86 Sergio Melas 2026-03-27  173  	{
c67c248ca406a86 Sergio Melas 2026-03-27  174  		.ident = "Lenovo Yoga",
c67c248ca406a86 Sergio Melas 2026-03-27  175  		.matches = {
c67c248ca406a86 Sergio Melas 2026-03-27  176  			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
c67c248ca406a86 Sergio Melas 2026-03-27  177  			DMI_MATCH(DMI_PRODUCT_FAMILY, "Yoga"),
c67c248ca406a86 Sergio Melas 2026-03-27  178  		},
c67c248ca406a86 Sergio Melas 2026-03-27  179  		.driver_data = (void *)&yoga_8bit_fans_cfg,
c67c248ca406a86 Sergio Melas 2026-03-27  180  	},
c67c248ca406a86 Sergio Melas 2026-03-27  181  	{
c67c248ca406a86 Sergio Melas 2026-03-27  182  		.ident = "Lenovo Legion",
c67c248ca406a86 Sergio Melas 2026-03-27  183  		.matches = {
c67c248ca406a86 Sergio Melas 2026-03-27  184  			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
c67c248ca406a86 Sergio Melas 2026-03-27  185  			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion"),
c67c248ca406a86 Sergio Melas 2026-03-27  186  		},
c67c248ca406a86 Sergio Melas 2026-03-27  187  		.driver_data = (void *)&legion_16bit_dual_cfg,
c67c248ca406a86 Sergio Melas 2026-03-27  188  	},
c67c248ca406a86 Sergio Melas 2026-03-27 @189  	{
c67c248ca406a86 Sergio Melas 2026-03-27  190  		.ident = "Lenovo IdeaPad",
c67c248ca406a86 Sergio Melas 2026-03-27  191  		.matches = {
c67c248ca406a86 Sergio Melas 2026-03-27  192  			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
c67c248ca406a86 Sergio Melas 2026-03-27  193  			DMI_MATCH(DMI_PRODUCT_FAMILY, "IdeaPad"),
c67c248ca406a86 Sergio Melas 2026-03-27  194  		},
c67c248ca406a86 Sergio Melas 2026-03-27  195  		.driver_data = (void *)&ideapad_8bit_fan0_cfg,
c67c248ca406a86 Sergio Melas 2026-03-27  196  	},
c67c248ca406a86 Sergio Melas 2026-03-27  197  	{ }
c67c248ca406a86 Sergio Melas 2026-03-27  198  };
c67c248ca406a86 Sergio Melas 2026-03-27  199  MODULE_DEVICE_TABLE(dmi, yogafan_quirks);
c67c248ca406a86 Sergio Melas 2026-03-27  200  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
