Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323642;
	b=SnAD2dyzjgLGOqjvm4Gna/He3N9DM64UxKofGSHln7pkudrku7YiVtPloakZ3FNsWH71
	 xvJVIGfAi5I1ru3aN/W/bwMxXRrSstVpD7eaoUeiIW1/OM6MPAGNX/uOfzE3SGZnIX9tD
	 KVcDoeN/rGQM1AggfMCfG4hBPH8AAmEaImNNC0ZeyBlq77AwQ67vZOHe466VP8V5it0xp
	 Zclp9AIJqezDcs70qt6Wv96n1UJ6MERRBtQmSbptdUnV5sQImgWsVGmk77A22L7nObmhj
	 Jsh163cUleigo4c74oyjfmCMdVFAbMZwRn0yyYU+8U8US0uYJhNBvfr1NcC5JNXMAkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323642;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZlKYAyAgBAGFilB8/xYjUNrBZ0YzZVCiW/idI+0yvnc=;
	b=IJFbt53SvNu1I54W8pVdHLv6NImnpaP/5AesvzhqAt+7diA81CRIKYeYl6S8dHUBJrAk
	 yKnvOCJ5txOv4aA5p4t/mOcn2Ft8bhsa1lX/1LG4bInO1UlVBC+7eIfE6kCTL33NHQ3Td
	 QeRaklZLPehS7PwqH4qN8eyu/x0fcOx2I1wW57t9AEn7tAfircyIOyeAFtJKUV4dkwSNd
	 /g7qe4Bs71prTiA9GPhXoMUowtwZPM4JgdqGC6n7fZXRritQ5hjBpaZFs4RdU9TSykijn
	 88/09Ea4YDRAR6qGAOwtppCclU4M67xHcTGDPH2ECmMGXE3R8bMv6KGIVIoLxfqK4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I7PBgprT;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17EB606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 18:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17EB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I7PBgprT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796323642; x=1827859642;
  h=date:from:to:cc:subject:message-id;
  bh=ZlKYAyAgBAGFilB8/xYjUNrBZ0YzZVCiW/idI+0yvnc=;
  b=I7PBgprTKFWgbDgIannPPoy1lcKMtbGqldcPX4UdN5s1IA0dnd5b1TQf
   ibYUp9AZZhLa+CkOMzHeLBwM0qtNbNJkAqGc7jJXyCp/sgxjP1lq1iN7a
   vJn6Ns82kWAlmLhfzQEoHfgr+k1J8h1sV3hkGqkiq0p1a5oyttN9tAMSa
   hTDXlJ+TMQlEwzaeiba21KUg5w5KOgSdc1JvPcg1WtctNLjbLD7Y7qVe8
   OEsGJcOLQj/1lJG9/qgDGXYPv/MHj1XaqviA8wSKgiAj3UWfKav0LIMpf
   5f9uuFl3nPTxRsJyna2MEt2emN5ZF8IGFiiDw6dIkW+AuMmzz/Yf9Syil
   w==;
X-CSE-ConnectionGUID: 68qSU1/+Sbqag+0ijqL+bQ==
X-CSE-MsgGUID: byiU6qmvQxWIsT9Bf9JQjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5303963"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5303963"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:47:20 -0800
X-CSE-ConnectionGUID: yX8flrNYS9+pqeSknCNKtg==
X-CSE-MsgGUID: qEbjP+2LQcqbb1yha2zd7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14264762"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 10:47:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBpt-000000003sZ-2w1u;
	Thu, 03 Dec 2026 18:47:17 +0000
Date: Thu, 03 Dec 2026 19:47:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:133:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203194603.scRQLWRv-lkp@intel.com>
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
TO: "Kory Maincent (TI.com)" <kory.maincent@bootlin.com>
CC: Luca Ceresoli <luca.ceresoli@bootlin.com>
CC: Herve Codina <herve.codina@bootlin.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 0ff223d991477fa4677dcb0f1fb00065847e2212 drm/tilcdc: Convert legacy panel binding via DT overlay at boot time
date:   10 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 10 months ago
config: arm-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203194603.scRQLWRv-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203194603.scRQLWRv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0ff223d99147 ("drm/tilcdc: Convert legacy panel binding via DT overlay at boot time")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203194603.scRQLWRv-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:108:55: sparse: sparse: incorrect type in initializer (different base types) @@     expected unsigned int [usertype] @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:108:55: sparse:     expected unsigned int [usertype]
   drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:108:55: sparse:     got restricted __be32 [usertype]
   drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:115:55: sparse: sparse: incorrect type in initializer (different base types) @@     expected unsigned int [usertype] @@     got restricted __be32 [usertype] @@
   drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:115:55: sparse:     expected unsigned int [usertype]
   drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:115:55: sparse:     got restricted __be32 [usertype]
>> drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:133:9: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:134:9: sparse:   also defined here
   drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:139:9: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c:140:9: sparse:   also defined here

vim +133 drivers/gpu/drm/tilcdc/tilcdc_panel_legacy.c

0ff223d991477f Kory Maincent (TI.com  2026-01-23  131) 
0ff223d991477f Kory Maincent (TI.com  2026-01-23  132) static const struct of_device_id tilcdc_panel_of_match[] __initconst = {
0ff223d991477f Kory Maincent (TI.com  2026-01-23 @133) 	{ .compatible = "ti,tilcdc,panel", },
0ff223d991477f Kory Maincent (TI.com  2026-01-23  134) 	{},
0ff223d991477f Kory Maincent (TI.com  2026-01-23  135) };
0ff223d991477f Kory Maincent (TI.com  2026-01-23  136) 

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
