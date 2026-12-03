Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329406;
	b=KB4pqt8bCsUOiqKm75a3usO1zmQ8zNNLaVJcs3EHAdbGsB6UyE7rfLDz1xp2wlINi1V/
	 aCc9dl7dkUq2O0KxusXf3LNJsCMbWx/53ZIKrWbdIy5X00RMTtHCXWQmn//hqMuW1eDYw
	 ZGesCzC9uyGnz/fBO6RbqnomI9n48xsO3qy5ZddVah0Jcz6JfITtG/2wQ6qp/Z87VUYhZ
	 JEjVdVrsPJWE9/7uQVq7gZRMdMCakTkO4QX8PlCROZVvnajFLDJn5fE95ee3Y6aK5bUbw
	 UkkhillwyV6qFjyt6jWM6V86s6+HvCN1cczlCLFNGjAONC+awhNpgFsaiSqYwOvfn7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329406;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bh1jEwi/0uKP8RnfvIel++UMqPRVd19D49uijcLA4pA=;
	b=cA/uM/HNIwOWGvrvAtSbnR8YfOniriVyutZcbaiB/DZc8Gd902iF5bRvQG+ajjlIoed5
	 y1ivBFsZB8RLwgdWQ15UgPQxmP6GRX5w+/zx8k8Avwv0kHj54PEMM4qqDYza4SvvPZLoW
	 Eh7uOsn+9dndcTyI82hXHtHEGwag5N+9aFynbNfRolYkmfzbCoWiOck66J4tI95xUt4+I
	 v4bVOExOKrkrn8g2J+zSZlFAn8LxuLfvqBPsFsl5Go9a4Z35UQvOcrBdjmP8NFKy5KVae
	 xvtEop60aLqJRC6uAe0JoaWGFj1yCqDNtyzjXa/0WaTcrVOQZkOeq91ex5IZ74UlRhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9+C3P38;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727D4606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727D4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9+C3P38
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796329406; x=1827865406;
  h=date:from:to:cc:subject:message-id;
  bh=bh1jEwi/0uKP8RnfvIel++UMqPRVd19D49uijcLA4pA=;
  b=j9+C3P38aQTbWRgE/MzoCJ6lL3QBojo8yf4EdtrdFI+ODQg1O1miqYVY
   Ktv17P2G7U5OnvnbylS/eAGYPgkoe5uJwp0auqyqO1wdj5n4Bzhi2rrOw
   zIbVSF9+73PUyezhV54gbDUG64AuzeRhZEUz9tNhcFnxi+upolEohwOP/
   wvum3y5CmuxooI3WwIrTTzo2URof1SBmg0cZm1pfpX15SmdiM/68Pk3NJ
   Cin37WBUtGN/TqVWaeYt4IfxiDyCqxAyj3Mnacs9N2NB4xGyLkWqQIPkO
   9SlgoONooEICgVBsoBtGZAPX9CeU4ycplV3ylZhIJeVi2Hc7Ve++5EZR5
   A==;
X-CSE-ConnectionGUID: 5HX1mO9AQcuIA4rrcw0yxQ==
X-CSE-MsgGUID: 7IS6OpLOQay0BAxTLgJsfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5300660"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5300660"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:23:26 -0800
X-CSE-ConnectionGUID: E8g++m9kRnKAnFoHDZdEiw==
X-CSE-MsgGUID: uGq6y1msRD6zGSiLwvj/Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14182450"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 12:23:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDKr-000000003wk-31ip;
	Thu, 03 Dec 2026 20:23:21 +0000
Date: Thu, 03 Dec 2026 21:23:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hwmon/yogafan.c:189:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203212158.V6chn8EK-lkp@intel.com>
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
TO: Sergio Melas <sergiomelas@gmail.com>
CC: Guenter Roeck <linux@roeck-us.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: c67c248ca406a86cf8b20bf1b3af5e7f3e36581f hwmon: (yogafan) Add support for Lenovo Yoga/Legion fan monitoring
date:   8 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 8 months ago
config: x86_64-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203212158.V6chn8EK-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203212158.V6chn8EK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c67c248ca406 ("hwmon: (yogafan) Add support for Lenovo Yoga/Legion fan monitoring")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203212158.V6chn8EK-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hwmon/yogafan.c:189:9: sparse: sparse: Initializer entry defined twice
   drivers/hwmon/yogafan.c:197:9: sparse:   also defined here

vim +189 drivers/hwmon/yogafan.c

c67c248ca406a8 Sergio Melas 2026-03-27  171  
c67c248ca406a8 Sergio Melas 2026-03-27  172  static const struct dmi_system_id yogafan_quirks[] = {
c67c248ca406a8 Sergio Melas 2026-03-27  173  	{
c67c248ca406a8 Sergio Melas 2026-03-27  174  		.ident = "Lenovo Yoga",
c67c248ca406a8 Sergio Melas 2026-03-27  175  		.matches = {
c67c248ca406a8 Sergio Melas 2026-03-27  176  			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
c67c248ca406a8 Sergio Melas 2026-03-27  177  			DMI_MATCH(DMI_PRODUCT_FAMILY, "Yoga"),
c67c248ca406a8 Sergio Melas 2026-03-27  178  		},
c67c248ca406a8 Sergio Melas 2026-03-27  179  		.driver_data = (void *)&yoga_8bit_fans_cfg,
c67c248ca406a8 Sergio Melas 2026-03-27  180  	},
c67c248ca406a8 Sergio Melas 2026-03-27  181  	{
c67c248ca406a8 Sergio Melas 2026-03-27  182  		.ident = "Lenovo Legion",
c67c248ca406a8 Sergio Melas 2026-03-27  183  		.matches = {
c67c248ca406a8 Sergio Melas 2026-03-27  184  			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
c67c248ca406a8 Sergio Melas 2026-03-27  185  			DMI_MATCH(DMI_PRODUCT_FAMILY, "Legion"),
c67c248ca406a8 Sergio Melas 2026-03-27  186  		},
c67c248ca406a8 Sergio Melas 2026-03-27  187  		.driver_data = (void *)&legion_16bit_dual_cfg,
c67c248ca406a8 Sergio Melas 2026-03-27  188  	},
c67c248ca406a8 Sergio Melas 2026-03-27 @189  	{
c67c248ca406a8 Sergio Melas 2026-03-27  190  		.ident = "Lenovo IdeaPad",
c67c248ca406a8 Sergio Melas 2026-03-27  191  		.matches = {
c67c248ca406a8 Sergio Melas 2026-03-27  192  			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
c67c248ca406a8 Sergio Melas 2026-03-27  193  			DMI_MATCH(DMI_PRODUCT_FAMILY, "IdeaPad"),
c67c248ca406a8 Sergio Melas 2026-03-27  194  		},
c67c248ca406a8 Sergio Melas 2026-03-27  195  		.driver_data = (void *)&ideapad_8bit_fan0_cfg,
c67c248ca406a8 Sergio Melas 2026-03-27  196  	},
c67c248ca406a8 Sergio Melas 2026-03-27  197  	{ }
c67c248ca406a8 Sergio Melas 2026-03-27  198  };
c67c248ca406a8 Sergio Melas 2026-03-27  199  MODULE_DEVICE_TABLE(dmi, yogafan_quirks);
c67c248ca406a8 Sergio Melas 2026-03-27  200  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
