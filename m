Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339018;
	b=wVfyEGW37SVCjc2YvD++vSoeVpw9nmjA0anqb8uEXdwH4TbOzwuOtwJR4vY49J+hLroz
	 83BC/K8ulT6V0U+y9EkDC/j1shKB+VWK/hyzxQ9I1D5W61W8oD2u5lGUoBEXBp7pd3PG4
	 vkyOed/1SmlAMD9H7Yz8HGwQvTLapu3vxeXr9B0eilGe0NAmYDWtkrHCYTMrQ+TbNUsMQ
	 WYOwd80cD5tQ+z1oskmw94i46I3PQb0HhKAc3Pcy10xEm3vi3qUJzvPc8fWr9HAvwNjwU
	 pameITk8ELPG9KwmUtVzxn7RnRDIDAJsYMb3Css0zP8NRNBHr0YeG/swe5f+jmPGXhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339018;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YRkoBYjCs2pdTjQtqxd5Gg33W8iIOVryxq2uu/06h4M=;
	b=Q5ru6Ex06vdIpf5cR0L8KSabwvT6V7fNh8kb/dk9dHjxGy1o4bgz7UGiybaDn02556N+
	 t2Qo4eyfXySHvu2vSAlODnEUrn74VfLMp+yEdTVJEJlOrydRap08P4u7+VF4zpL3L3dlo
	 djZ/jOijNUjevVCWYGMY0oT8P9X+mpOCH4WHGywy4isQJpH3dZvUyLk1qwM3K5EmrrYEQ
	 yQHSFMjyv60AWBnSSHiszsPKRh37CUTCfZ3Dg69SmEM7Ura1MgvQXDDHLGoF7oKkA+dzi
	 VETqzpZMaXEfu86+dGuSo0kxTjGj1Qh8BLprxcM6yifuAyFuW2EsS1svcTUmKp5SVCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M2kJOpgY;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10265606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10265606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M2kJOpgY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339011; x=1827875011;
  h=date:from:to:cc:subject:message-id;
  bh=YRkoBYjCs2pdTjQtqxd5Gg33W8iIOVryxq2uu/06h4M=;
  b=M2kJOpgYhed01tWYh/X2pYqAph0f03ES4pEliHdfINGtMD1bICAid2kt
   zBAiH2Xfvfk6xtoLuteAExng/EqyiJJO46jSAdgq2Er6gt7uGpi+rM9uL
   K7Z5QdwPKes6E57+RaCJ9KsdWtcNBnXg4f1gb42Ad3e7bR6rMnyeGbVqo
   Sns+6FZXunjW49mX7uHzD9fKmR8kWP1TIgg+JvEQse6RrdN2VnpUaiGoB
   DBLFzEKS+GA6VEceBoDyPukrm9X21DhbXGnvndjhw6UzE5N5AZqBUgLqk
   S2DgKAzDRCqLlRrQEq1m8Q9VS3d3hdYfYZLKg+9YOTJxomc8Ix0uNOci5
   g==;
X-CSE-ConnectionGUID: yeY209UERry+zuY1WOPVOg==
X-CSE-MsgGUID: ssbM8Pc6QRSFg2NvoQO+cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5333308"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5333308"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:03:30 -0800
X-CSE-ConnectionGUID: mgq5o6F2RnCttFLIh7Q0/Q==
X-CSE-MsgGUID: lbzkj4oiTdKaFYFO7aL2xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14117547"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 15:03:29 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFpn-0000000041M-00MZ;
	Thu, 03 Dec 2026 23:03:27 +0000
Date: Fri, 04 Dec 2026 00:03:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/mfd/pf1550.c:349:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203235749.F4uvdooJ-lkp@intel.com>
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
TO: Samuel Kayode <samuel.kayode@savoirfairelinux.com>
CC: Lee Jones <lee@kernel.org>
CC: Frank Li <Frank.Li@nxp.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: ebaec90ec0b5850ab80ca017e7b63183adcca131 mfd: pf1550: Add core driver for the PF1550 PMIC
date:   1 year, 1 month ago
:::::: branch date: 6 hours ago
:::::: commit date: 1 year, 1 month ago
config: sparc-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203235749.F4uvdooJ-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203235749.F4uvdooJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ebaec90ec0b5 ("mfd: pf1550: Add core driver for the PF1550 PMIC")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203235749.F4uvdooJ-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/mfd/pf1550.c:349:9: sparse: sparse: Initializer entry defined twice
   drivers/mfd/pf1550.c:350:9: sparse:   also defined here

vim +349 drivers/mfd/pf1550.c

ebaec90ec0b585 Samuel Kayode 2025-10-01  347  
ebaec90ec0b585 Samuel Kayode 2025-10-01  348  static const struct of_device_id pf1550_dt_match[] = {
ebaec90ec0b585 Samuel Kayode 2025-10-01 @349  	{ .compatible = "nxp,pf1550" },
ebaec90ec0b585 Samuel Kayode 2025-10-01  350  	{ /* sentinel */ }
ebaec90ec0b585 Samuel Kayode 2025-10-01  351  };
ebaec90ec0b585 Samuel Kayode 2025-10-01  352  MODULE_DEVICE_TABLE(of, pf1550_dt_match);
ebaec90ec0b585 Samuel Kayode 2025-10-01  353  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
