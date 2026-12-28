Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453222;
	b=n69BzlSw/XOV52ovzgrCM/rANJy2yixJUSGBiu3nJ5eOLCYxi5HEP9ceSuXyX4aqgj/N
	 kEiwEuehq91Xu4DZPi8d2QBguQWOeX3pIrZg5LrjQvP5wSP1f4Ms3cfocR9K3Zi/J7qZ3
	 hjPcVsueSdNXNVd7QG1+PUBXmuTEjJPHxmkZ/JUVUdaWgjTgNBS4R6sggwIHODHQx5McW
	 3awZi79a09tXpX55AYbBWgzIYJaSW3PxOvrzBV0OjYJ5Trnz74+Sae76KD7O66fxoUomE
	 9n/AUyoRo+8edGXOBAZIRCED1ZdBdj7aZOcRvxW8+yO9blwQ4Ufbw+sEOR+ZJwCLMhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453222;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vJl3wGCuiTi8MCpjnzK5eaGMnkq+iYdr3s4E67+IELU=;
	b=ZQ3TiUlElTj4evieU2WqmwFhoc+WGLoDZEiyba1tYwZ73o+YNJ9sBHt+Onj/17Ts3zAF
	 uvONBgBGWeUGL0/qhXhyPGzwqrQ+7OX7pGVAIA+Ns3cC3ADqH8zpOrlb4I+4u4h2p+Exd
	 iS2hKrbD2E8Ybp13l00+Ll5tCsfec16mxzU6oBaWce6QLpaOIAgumAWrv7Von7ibbxgPU
	 8LH6vlkVRSayZ8Sh6nMJi8sBtQeEjG52yMuahqb+Xpm3onpgpIa94DbH9MAK6Hv4y4oYU
	 XzalEh6/A98DNC6zEXauOcZQFF8txfg1Dw4xBSLxwIIyL1ZpkXEmhjx6+M2B8GmPKdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fsxaAEw3;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EE7606A682
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 10:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64EE7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fsxaAEw3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798453222; x=1829989222;
  h=date:from:to:cc:subject:message-id;
  bh=vJl3wGCuiTi8MCpjnzK5eaGMnkq+iYdr3s4E67+IELU=;
  b=fsxaAEw35JBOJL+hUJgK7nEc+Q6rjoI5RxyBXob3Ud0osoBYW3871Pbg
   dUGZjp0DhSekCYGAScpk81DokR42tJzbBJb7eXXetG/0rEQsRV4wDQ7nb
   rUQWlpHVx1EzIzGEdXerXVbhQbA7hGxQMD0P3a5BQvv9TwAa2RL71E9FQ
   PxkTuy+jpphN2BWUOPq2vOH8Es6fCi7UgT4Yw6KoD5ROOckURkEUiWGSP
   1k14IB/d6VHdyCkwziOwTZ1Fvxp4Ne2XWbH6YsP96qB0DJLVsLE8gaCf3
   NsUPNGlLC7l0k/U/2L+fTr6D30WYph2+eXWByfwRLL85B7oSMxvUZVmOe
   g==;
X-CSE-ConnectionGUID: gmk0f+JpR5uFNdv1sQ47Zw==
X-CSE-MsgGUID: Ybl9i2kLSCyrvjIRH4O+iQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7256457"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7256457"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 02:20:21 -0800
X-CSE-ConnectionGUID: p9VbylLJQAW0MtUJrWBc9w==
X-CSE-MsgGUID: d8mopjzGSbWPqPqXIIVv9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20271045"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 28 Dec 2026 02:20:19 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xi7px-000000003hB-3RpA;
	Mon, 28 Dec 2026 10:20:17 +0000
Date: Mon, 28 Dec 2026 11:19:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/platform/qcom/camss/camss-vfe.c:1117:undefined
 reference to `clk_set_rate_range'
Message-ID: <20261228111112.7XKt0cen-lkp@intel.com>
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
TO: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
CC: "Bryan O'Donoghue" <bod@kernel.org>
CC: Loic Poulain <loic.poulain@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: b3c9799138d8b822b49fee12dce25a6a605ffb5c media: qcom: camss: share VFE clock sources by the highest rate
date:   4 weeks ago
:::::: branch date: 4 days ago
:::::: commit date: 4 weeks ago
config: sh-randconfig-r2305-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228111112.7XKt0cen-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228111112.7XKt0cen-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the highest rate")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261228111112.7XKt0cen-lkp@intel.com/

All errors (new ones prefixed by >>):

   sh4-linux-ld: drivers/media/platform/qcom/camss/camss-vfe.o: in function `vfe_release_clock_rates':
>> drivers/media/platform/qcom/camss/camss-vfe.c:1117:(.text+0xd4c): undefined reference to `clk_set_rate_range'
   sh4-linux-ld: drivers/media/platform/qcom/camss/camss-vfe.o: in function `vfe_get':
   drivers/media/platform/qcom/camss/camss-vfe.c:1063:(.text+0x1850): undefined reference to `clk_set_rate_range'


vim +1117 drivers/media/platform/qcom/camss/camss-vfe.c

bbde3104743467 drivers/media/platform/qcom/camss-8x16/camss-vfe.c Todor Tomov    2017-08-08  1090  
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1091  /*
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1092   * vfe_release_clock_rates - Release the minimum clock rates of VFE module
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1093   * @vfe: VFE device
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1094   *
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1095   * Drop the minimum rate requested by the VFE from each of its clocks and set
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1096   * the clock to its lowest level, or to the highest minimum rate still
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1097   * requested by the other users of the clock.
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1098   */
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1099  static void vfe_release_clock_rates(struct vfe_device *vfe)
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1100  {
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1101  	int i;
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1102  
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1103  	for (i = 0; i < vfe->nclocks; i++) {
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1104  		struct camss_clock *clock = &vfe->clock[i];
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1105  		long rate;
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1106  
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1107  		if (!vfe_match_clock_names(vfe, clock) || !vfe_check_clock_levels(clock))
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1108  			continue;
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1109  
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1110  		clk_drop_range(clock->clk);
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1111  
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1112  		/* Round first, so that the rate respects the other users' ranges */
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1113  		rate = clk_round_rate(clock->clk, clock->freq[0]);
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1114  		if (rate > 0)
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1115  			clk_set_rate(clock->clk, rate);
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1116  	}
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28 @1117  }
b3c9799138d8b8 drivers/media/platform/qcom/camss/camss-vfe.c      Atanas Filipov 2026-10-28  1118  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
