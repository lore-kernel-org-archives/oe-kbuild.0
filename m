Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248169;
	b=Wnhx7L1lVGGAB4AOOG37YMxyJojqWFR7nAeackI+0Bn25XQUB557g8Ab/8BiReWpBEAQ
	 p0gKvif5PzaQITEC9KGjI2KaMHGN99nKUOk9+aL8pxB+5Q4tFXPsHQTcKsQ1SnU4HnmA6
	 heQpPijxTHOt/g1cgAFH6GZY8Q/g9VMg/88jbOnS+9JsaVIG8aKqFykh3Z9yTyQ/x/TIZ
	 vNbhYEfGMLiAoXaN+QDxYhj829u35qXWFrVJFrr7dafzucy8kaqcF/YW9V7Jx6VHhrQwZ
	 fbbcxlThELgWLkt8nnx5CTef4U5R729FSanII6tNJUD+EwfXZPFUu1vMY6geBWlQZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248169;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IR1KkZu0++wk3eeBZqQynqsbzzgva3X8vj+OBopF4vE=;
	b=c/8oBeoR/HRP8e+BIsHqJZ4RwItZgLWYobS7m7puK9b+/n+Z3j1NdoRNXonl5zMISPV9
	 72FSeE477A/mvCUdy71pVUqqE3C1R8YLzlzFVnEGgCxcfWD3eDUMn8Wht88Q477J4rc07
	 k/fv4E5+1eMFNKZeAxqxFNtQJvwfxhSLI7p8BfKNCqfRCk+g4eaKyDp7/IUFyYcIEOF4i
	 QlWcCrqPxA41mYRYSWiqYIyvuOwvgHzrT29GbLOAzL0KcVP5EETtphci+l8ti8jaTtw/H
	 bJZlRa2TK7sGXC/SioTp5hsrYxts+rPIZ+eoSS5jLFf5/IGQWjBGIFMHOhooBvM2NTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NisMZswX;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9EA606A322
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 21:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NisMZswX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796248169; x=1827784169;
  h=date:from:to:cc:subject:message-id;
  bh=IR1KkZu0++wk3eeBZqQynqsbzzgva3X8vj+OBopF4vE=;
  b=NisMZswXdc4E8DS34pNLaSQUyjd/lRSafXfh3nzkAB2Cns9zt0K7lm+o
   cKYQrBF0AqJsyp5+7fb4kp8k0Vay+v+7QcOuNkrSIJCFzwDatDHUSnJJL
   3/C6LnwY8FgBumcNE3roYebTmlS/njbXcOm15Iij/wADEuRdhSYI94PiN
   /qLLhv7uLvzNUv/VrZwajPYepPXMLXU2GpZmEFdeyQU/4RReqI3RTwVsT
   QKeCHCe36XhQik3VXdC/vvR53tjR5uNorTYil+8Ul9JJJy+PA+YRC5VF9
   jmVDGOP1oU2UUbklXtB8JRum1Ad+XuZY3vVnbwCKnBYuN9VVJOjqnvVLu
   g==;
X-CSE-ConnectionGUID: AzTr9lZDTBG1ggN/13idXw==
X-CSE-MsgGUID: I+lgHWEjShS/G+qxb0pGjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5035005"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5035005"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:49:28 -0800
X-CSE-ConnectionGUID: zFCqdSkwTAeWR+eZvY6QPw==
X-CSE-MsgGUID: xD1M6w04QF6VBWHdekPgGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5111358"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 02 Dec 2026 13:49:27 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYsCb-000000003EK-0W3Y;
	Wed, 02 Dec 2026 21:49:25 +0000
Date: Wed, 02 Dec 2026 22:48:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpu/drm/rockchip/rockchip_drm_vop.c:1641:26: sparse:
 warning: Initializer entry defined twice
Message-ID: <20261202224144.HPIT2Hdw-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: drivers/gpu/drm/rockchip/rockchip_drm_vop.c:1641:26: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Chaoyi Chen <chaoyi.chen@rock-chips.com>
CC: Heiko Stuebner <heiko@sntech.de>

Hi Chaoyi,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   0df89587a56e0f0392a9d5380334fb87ec4f2690
commit: 0244539f9a4f3b564604dfe4d639f61cecec381a drm/rockchip: Drop ROCKCHIP_IOMMU depend for DRM_ROCKCHIP
date:   11 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 11 months ago
config: hexagon-randconfig-r2305-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202224144.HPIT2Hdw-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202224144.HPIT2Hdw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0244539f9a4f ("drm/rockchip: Drop ROCKCHIP_IOMMU depend for DRM_ROCKCHIP")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202224144.HPIT2Hdw-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/rockchip/rockchip_drm_vop.c:1641:26: sparse: warning: Initializer entry defined twice
   drivers/gpu/drm/rockchip/rockchip_drm_vop.c:1641:26: sparse:   also defined here
   drivers/gpu/drm/rockchip/rockchip_drm_vop.c:1662:17: sparse: warning: Initializer entry defined twice
   drivers/gpu/drm/rockchip/rockchip_drm_vop.c:1662:17: sparse:   also defined here

vim +1641 drivers/gpu/drm/rockchip/rockchip_drm_vop.c

63ebb9fa7ff06d Mark Yao      2015-11-30  1633  
4e257d9eee2358 Mark Yao      2016-04-20  1634  static struct drm_crtc_state *vop_crtc_duplicate_state(struct drm_crtc *crtc)
4e257d9eee2358 Mark Yao      2016-04-20  1635  {
4e257d9eee2358 Mark Yao      2016-04-20  1636  	struct rockchip_crtc_state *rockchip_state;
4e257d9eee2358 Mark Yao      2016-04-20  1637  
1449110b0dade8 Brian Norris  2022-06-17  1638  	if (WARN_ON(!crtc->state))
1449110b0dade8 Brian Norris  2022-06-17  1639  		return NULL;
1449110b0dade8 Brian Norris  2022-06-17  1640  
13fc28804bf10c Jonas Karlman 2023-06-21 @1641  	rockchip_state = kmemdup(to_rockchip_crtc_state(crtc->state),
13fc28804bf10c Jonas Karlman 2023-06-21  1642  				 sizeof(*rockchip_state), GFP_KERNEL);
4e257d9eee2358 Mark Yao      2016-04-20  1643  	if (!rockchip_state)
4e257d9eee2358 Mark Yao      2016-04-20  1644  		return NULL;
4e257d9eee2358 Mark Yao      2016-04-20  1645  
4e257d9eee2358 Mark Yao      2016-04-20  1646  	__drm_atomic_helper_crtc_duplicate_state(crtc, &rockchip_state->base);
4e257d9eee2358 Mark Yao      2016-04-20  1647  	return &rockchip_state->base;
4e257d9eee2358 Mark Yao      2016-04-20  1648  }
4e257d9eee2358 Mark Yao      2016-04-20  1649  

:::::: The code at line 1641 was first introduced by commit
:::::: 13fc28804bf10ca0b7bce3efbba95c534836d7ca drm/rockchip: vop: Fix reset of state in duplicate state crtc funcs

:::::: TO: Jonas Karlman <jonas@kwiboo.se>
:::::: CC: Heiko Stuebner <heiko@sntech.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
