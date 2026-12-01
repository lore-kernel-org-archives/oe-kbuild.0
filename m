Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113557;
	b=kM0/TzYBkU8ySDHAk05APnUk+unAgXCci9pyd6bEPefFNI+jgwr4YE6hcTv9eXJ73uen
	 96SU/ba5+M3/aEYLuMxMn4V8+oI1Ooe6b//rd3OMoZOKtxshrPEMBcaJxfCDgt9Y22WiW
	 v7Cbt5DyUqrT/mUBIFvT0OfV9xjYogEIjUsn58dygC3P3NpVGTHgY+40/yyf606kv+FjX
	 e65VEG8+tJv+h18EkBO5mi1nbhIjscaxqCIZ0zX0l1AopaL10rLygaoiPi5hYxzWKESlG
	 rWEy5KOn8QesaI52u9Dzoitsukxy5zSwh9NZ8u43nU+KQUQ6/l6FZ3ebJffv5/3FjRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113557;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=u8qr9D/c0bNiBb0XsJ+4B7yEJIkcoMnrIWklojc4b9k=;
	b=BjfEWGNCHSD4zH+DFN0iaQVhpET6YvXZewyVRK7FUx6Zhz+xYP/9C/BqOE38TVQBD5UI
	 MScAoR4k+fcGnVTsljGlo3n3voiyYoxad4zpZbQfVClmFOJiPv2IT54PJeLgmQ8TZRmhk
	 os2P3CjXcUaExsN0X1x0pTayrOnq1c4ptXrUoXpjjjgxYbgUgfvmT+MflVG5EmyFOApFh
	 EeRw11aVsQdRZ8gl9a1xaWHvVt41uS2b8ky1fQh7y/g3W8ZZuXBHDZMePxdFUYFzg6iN7
	 Y/FKVOYK7R4892MytvNIFXSWlCj2ZZXZ51l0Hb+xCE+/UdSqjdMnSxqf61zzfLlBGQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bjtOKCO1;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDD0606A33A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 08:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDD0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bjtOKCO1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796113556; x=1827649556;
  h=date:from:to:cc:subject:message-id;
  bh=u8qr9D/c0bNiBb0XsJ+4B7yEJIkcoMnrIWklojc4b9k=;
  b=bjtOKCO10Sgj7UCbHsKNE+aPXP/22NbbTE5RothcOYDhIQ4lRCBdnn5I
   f6Wy8/fv18wQVfOO8MKHAa+d5i3rgzo5hJJWSdM9GaDCvUzbzdf/iTHu+
   fPYTE2bvKgbcKFCOQA+Uq+3sDDlmQwJ2ZTFknSwVHw9bLmwh0p7qJ1yWi
   DZAe0QYK1Ly3w6YWJ+O/0IhTgO7gkSbo3hNZmXYytLWrCijPKjWQCm/U7
   LFV8thZ/7hM6oDdcXtu06ShN6m7kz+0vYkzEPAukNPOVpQ2KNnMyHml0N
   zOVgPAKTWqV9kKbH7tjQhfmGToptYD3GGrMHEmchlKCkyay5RSAZYK37J
   w==;
X-CSE-ConnectionGUID: fSlKhSiMRGatqucrhA26/w==
X-CSE-MsgGUID: mziwvey6QTiUM/4+XI1ueg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4831257"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4831257"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 00:25:56 -0800
X-CSE-ConnectionGUID: 7D3NRcUsQe+bhj+51QghwA==
X-CSE-MsgGUID: Rh5+gvrfQsiL+hjEa5I8GA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13475815"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Dec 2026 00:25:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYJBQ-000000001bW-1NwE;
	Tue, 01 Dec 2026 08:25:52 +0000
Date: Tue, 01 Dec 2026 09:25:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/soc/renesas/rcar-mfis.c:326:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261201092007.5VIeARtF-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/soc/renesas/rcar-mfis.c:326:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Wolfram Sang <wsa-dev@sang-engineering.com>
CC: Geert Uytterhoeven <geert+renesas@glider.be>
CC: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: 005fa59aeb86aa70815104d3d0c65ac0ea80513b soc: renesas: Add Renesas R-Car MFIS driver
date:   7 months ago
:::::: branch date: 11 hours ago
:::::: commit date: 7 months ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201092007.5VIeARtF-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201092007.5VIeARtF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 005fa59aeb86 ("soc: renesas: Add Renesas R-Car MFIS driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201092007.5VIeARtF-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/soc/renesas/rcar-mfis.c:326:9: sparse: warning: Initializer entry defined twice
   drivers/soc/renesas/rcar-mfis.c:327:9: sparse:   also defined here

vim +326 drivers/soc/renesas/rcar-mfis.c

005fa59aeb86aa Wolfram Sang 2026-04-02  323  
005fa59aeb86aa Wolfram Sang 2026-04-02  324  static const struct of_device_id mfis_mfd_of_match[] = {
005fa59aeb86aa Wolfram Sang 2026-04-02  325  	{ .compatible = "renesas,r8a78000-mfis", .data = &mfis_info_r8a78000, },
005fa59aeb86aa Wolfram Sang 2026-04-02 @326  	{ .compatible = "renesas,r8a78000-mfis-scp", .data = &mfis_info_r8a78000_scp, },
005fa59aeb86aa Wolfram Sang 2026-04-02  327  	{}
005fa59aeb86aa Wolfram Sang 2026-04-02  328  };
005fa59aeb86aa Wolfram Sang 2026-04-02  329  MODULE_DEVICE_TABLE(of, mfis_mfd_of_match);
005fa59aeb86aa Wolfram Sang 2026-04-02  330  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
