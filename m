Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730416;
	b=FJbU7lxYkeOmwnhEZVlXb73AqAm4BlcHm905pu2PKKrB4ULLnVWgGjsSiB6pmhkeGjnA
	 AVnjlnld9TPq6mSeFzCk9F7EKTfQQvtpBKcrrUOOSQYkg3K4Zkj2qzXBkWDh3QIkPJwcC
	 kS4irxvdO+bum4WNTN0ZCmwbVlY68jxcktcaODvZsKRC2NkQcNUt/dbtCuYFmg97uNljG
	 oRpGOnw1rV8GJeY13TtPGDpj/ACIUQW7C6CbbQOcxzDqfpIgOR0aZiNJzD8U7WGU4+C6q
	 znzEweJoJm8LylVlmfis4dzIYAkhY1vm25cLPxUe6/B0PKQA4oMrRhTTssLVVi+kzCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0lNr2ZShtw4JwZE1ifI9UlUm+maXEW4X3uEUgJC5m20=;
	b=i+xe8pRXgonQ+ttxV8KZbnWnkPlbNgF170ZtDSwjlzd+dDicmk+4P1Fpod4ilji22KAJ
	 MFSrQcjCXsO/U7xaEDJvUxdJyUTUqN41jDstgOWhNjs2X1HImfeqX5fOo4MOL6B/f/oNm
	 FLtTm2Vc1QfRxn6FSPw1PNm2Jw3Nd04kFVO/veuTizVTBwDeVCseHRm7ZeCXj/3WglfO+
	 lkjyOQ89dDy01Cpb3LdSE6jIyQlOa+UnGlrHevwJ21iRyqa83h2gNN0947HG9/H/NWjAL
	 11JLAlUCoLm0OjmKbpR3rm1Zf/3YOkzCfsgzMH0j/jpc8cTwx9N8SDPuIkV/rm4SOnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AIHezg8H;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E39B606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 15:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E39B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AIHezg8H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798730415; x=1830266415;
  h=date:from:to:cc:subject:message-id;
  bh=0lNr2ZShtw4JwZE1ifI9UlUm+maXEW4X3uEUgJC5m20=;
  b=AIHezg8H47urV5KaljMfttLN9+2cBWuFPap4Q6ljvm2PCIYuS126cb6T
   Wj5uT6vQLFPj6tbaJLLWoXayUC8p9uRMBmWwPU5w2+trA7j1HhlxCQ4Bj
   MN/sYqC6PRWUJLKcNh57O1LpvOdFA7SkJ052IxDrM6knEbajfYPlGfJch
   36GPtkyJe1fPBZcyvni6/Ofw0pxnlLKeiGkmHB9KsdMlNgz5qY3TioZzY
   6oAB90ZSGb6/2EkQW7eGu37daeN0GD5rUVrN+Uh7epp/M31fYx3Hul84g
   IMOINeKCvt/nmVvZEFNWhoEysDRDS+Vd500uq6mpoAx2BH4ecyPaNjOCZ
   w==;
X-CSE-ConnectionGUID: zIFds6AMTeG7CL7/MZpxSw==
X-CSE-MsgGUID: mPgQiUGYQaKFLP7dEbmO9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7535661"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7535661"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 07:20:15 -0800
X-CSE-ConnectionGUID: T8LFUgR4QUCzsqQVFHRgyQ==
X-CSE-MsgGUID: mHWq35kyRySLD5zQ+G0hFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20575944"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 07:20:13 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjHwp-000000000UP-1G43;
	Thu, 31 Dec 2026 15:20:11 +0000
Date: Thu, 31 Dec 2026 16:19:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3042:73: sparse:
 sparse: incorrect type in argument 2 (different address spaces)
Message-ID: <20261231161043.APYFE0Aq-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Frank Min <Frank.Min@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Likun Gao <Likun.Gao@amd.com>
CC: Hawking Zhang <Hawking.Zhang@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: bffef1cc5b3d97e503c87f51759a31249d4a3d1e drm/amdgpu: Add gfx v13 ip block
date:   5 weeks ago
:::::: branch date: 2 days ago
:::::: commit date: 5 weeks ago
config: um-randconfig-r2311-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231161043.APYFE0Aq-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231161043.APYFE0Aq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: bffef1cc5b3d ("drm/amdgpu: Add gfx v13 ip block")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231161043.APYFE0Aq-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c: note: in included file:
   drivers/gpu/drm/amd/amdgpu/clearstate_gfx13.h:113:7: sparse: sparse: Using plain integer as NULL pointer
   drivers/gpu/drm/amd/amdgpu/clearstate_gfx13.h:118:7: sparse: sparse: Using plain integer as NULL pointer
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:506:28: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:506:28: sparse:     expected unsigned int [usertype]
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:506:28: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:540:13: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:573:36: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:574:41: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:575:36: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:577:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:621:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:622:33: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:708:57: sparse: sparse: incorrect type in assignment (different base types) @@     expected unsigned int [usertype] @@     got restricted __le32 [usertype] @@
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:708:57: sparse:     expected unsigned int [usertype]
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:708:57: sparse:     got restricted __le32 [usertype]
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1172:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1173:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1178:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1179:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1189:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1190:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1195:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1196:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1206:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1207:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1212:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1213:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1227:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1228:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1232:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1233:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1239:41: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1240:35: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1245:41: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1246:35: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1254:41: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1255:35: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1260:41: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1261:35: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1278:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1279:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1306:33: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1307:27: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1312:33: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:1313:27: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2014:28: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2015:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2036:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2037:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2050:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2051:19: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2080:25: sparse: sparse: cast to restricted __le16
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2423:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2424:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2427:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2428:24: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2564:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2565:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2568:17: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2569:24: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2795:33: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2796:25: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2799:33: sparse: sparse: cast to restricted __le32
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:2800:24: sparse: sparse: cast to restricted __le32
>> drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3042:73: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got struct v13_gfx_mqd *mqd @@
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3042:73: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3042:73: sparse:     got struct v13_gfx_mqd *mqd
>> drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3046:37: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *addr @@     got struct v13_gfx_mqd *mqd @@
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3046:37: sparse:     expected void volatile [noderef] __iomem *addr
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3046:37: sparse:     got struct v13_gfx_mqd *mqd
>> drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3380:74: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got struct v13_compute_mqd *mqd @@
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3380:74: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3380:74: sparse:     got struct v13_compute_mqd *mqd
>> drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3384:37: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void volatile [noderef] __iomem *addr @@     got struct v13_compute_mqd *mqd @@
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3384:37: sparse:     expected void volatile [noderef] __iomem *addr
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:3384:37: sparse:     got struct v13_compute_mqd *mqd
   drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c:4628:21: sparse: sparse: cast to restricted __le32

vim +3042 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c

bffef1cc5b3d97 Frank Min 2026-04-13  3027  
bffef1cc5b3d97 Frank Min 2026-04-13  3028  static int gfx_v13_0_kgq_init_queue(struct amdgpu_ring *ring, bool reset)
bffef1cc5b3d97 Frank Min 2026-04-13  3029  {
bffef1cc5b3d97 Frank Min 2026-04-13  3030  	struct amdgpu_device *adev = ring->adev;
bffef1cc5b3d97 Frank Min 2026-04-13  3031  	struct v13_gfx_mqd *mqd = ring->mqd_ptr;
bffef1cc5b3d97 Frank Min 2026-04-13  3032  	int mqd_idx = ring - &adev->gfx.gfx_ring[0];
bffef1cc5b3d97 Frank Min 2026-04-13  3033  
bffef1cc5b3d97 Frank Min 2026-04-13  3034  	if (!reset && !amdgpu_in_reset(adev) && !adev->in_suspend) {
bffef1cc5b3d97 Frank Min 2026-04-13  3035  		memset((void *)mqd, 0, sizeof(*mqd));
bffef1cc5b3d97 Frank Min 2026-04-13  3036  		mutex_lock(&adev->srbm_mutex);
bffef1cc5b3d97 Frank Min 2026-04-13  3037  		soc_v2_0_grbm_select(adev, ring->me, ring->pipe, ring->queue, 0);
bffef1cc5b3d97 Frank Min 2026-04-13  3038  		amdgpu_ring_init_mqd(ring);
bffef1cc5b3d97 Frank Min 2026-04-13  3039  		soc_v2_0_grbm_select(adev, 0, 0, 0, 0);
bffef1cc5b3d97 Frank Min 2026-04-13  3040  		mutex_unlock(&adev->srbm_mutex);
bffef1cc5b3d97 Frank Min 2026-04-13  3041  		if (adev->gfx.me.mqd_backup[mqd_idx])
bffef1cc5b3d97 Frank Min 2026-04-13 @3042  			memcpy_fromio(adev->gfx.me.mqd_backup[mqd_idx], mqd, sizeof(*mqd));
bffef1cc5b3d97 Frank Min 2026-04-13  3043  	} else {
bffef1cc5b3d97 Frank Min 2026-04-13  3044  		/* restore mqd with the backup copy */
bffef1cc5b3d97 Frank Min 2026-04-13  3045  		if (adev->gfx.me.mqd_backup[mqd_idx])
bffef1cc5b3d97 Frank Min 2026-04-13 @3046  			memcpy_toio(mqd, adev->gfx.me.mqd_backup[mqd_idx], sizeof(*mqd));
bffef1cc5b3d97 Frank Min 2026-04-13  3047  		/* reset the ring */
bffef1cc5b3d97 Frank Min 2026-04-13  3048  		ring->wptr = 0;
bffef1cc5b3d97 Frank Min 2026-04-13  3049  		*(u64 *)ring->wptr_cpu_addr = 0;
bffef1cc5b3d97 Frank Min 2026-04-13  3050  		amdgpu_ring_clear_ring(ring);
bffef1cc5b3d97 Frank Min 2026-04-13  3051  	}
bffef1cc5b3d97 Frank Min 2026-04-13  3052  
bffef1cc5b3d97 Frank Min 2026-04-13  3053  	return 0;
bffef1cc5b3d97 Frank Min 2026-04-13  3054  }
bffef1cc5b3d97 Frank Min 2026-04-13  3055  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
