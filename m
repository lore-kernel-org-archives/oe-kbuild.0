Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241047;
	b=zgXCo2cvgW1G9iF0ra0/WpLzzhvl1Z7FdW5NcW3gSy3ZS70iIoDhBv/snAzQBcL7gPO3
	 DnmYkqqHZ0VL8CEAmSSRgySUyFpGvFGnWAFGq3G5UytcFmKqbjTPWamkixqgRDsFhi4bH
	 gPt2plF+5wTAAqHthqUbPHTp73pEWo/r1ZjoXpW4EyvYVEB3u0z0hPyXsFW59HGSY7cd7
	 dcCEOsGF53JcJJfPwsLyjTCPedVz1stOxlqquZFqHatdfixHXA4vDeiyeMLBGOshIkoo3
	 9UaKK2Uz0DsYun2HFssCZeecA/wtQlaCLb+cAPcLeOJqegsqrEO184SD5sJ9mYX/a7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241047;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SdOIfypwpuTnmFET6KWciF5Oadqfw/hpTLQhFJCk6yw=;
	b=vVXI3bhuvmGYLazKDx9fM9vqY19vdAAlRzLBEHxq5y1N2TnCR8fKHNWjqq75OyX20ng4
	 j67r6QqFyIavJQTYVb8o9l4k9LyrqUhB01kz9UZ07uwPsqDJPqFcwrLrWXTEsXZYzwrC8
	 xzuQcd2hE7L1XupkqEzqJSjHzfHiBSuyPpgqAtAf/bTq2cyjDWS3YAO1SvMrtaifF3sM8
	 SfpZHdOCuUsRelvDeH+Rjm19/cTD/nTavpLx9FY5jQUUzliGoenZJlUsx05735FrBy/cZ
	 of0+1n4qUIlMmOZH8U3JROuoTSUag5BSn1c4SLKGymLyiaZd6o6T+dmuVNxfRc6UG6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mzCYoFzZ;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E998606A32F
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 19:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E998606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mzCYoFzZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796241048; x=1827777048;
  h=date:from:to:cc:subject:message-id;
  bh=SdOIfypwpuTnmFET6KWciF5Oadqfw/hpTLQhFJCk6yw=;
  b=mzCYoFzZSbqWnzGgGdcMMtenVN8aIFg5Jrc4PS7ucE7scXyby59cpudC
   JyU5TLhpNuA06M6ODeu7Y3cpgQA8F1igkjg44bGDQ51yaSU0qHTFm50MC
   dsU4fvviCZl5vZ2pRWq81B0xbnA9Ygba3VRomTpwTvPMlEBdpWoBlEpR6
   kfodpbeyxveWktE0utT+jz8hKYqVMy93qtLwFQ8zml9gGfJlL6HehGz8W
   19pPJyGratir7vxgfnNxUelS7ITVEAZ2tdCuazF/u+rNPoTCoxlseTtWe
   V8Qj/9rfwBvBFEQOwCzjteoUFWewbpy0hxg35v7lOJotsQWIAuPbd/+5b
   g==;
X-CSE-ConnectionGUID: kSTZkYbURmqiCCMNjjxLTg==
X-CSE-MsgGUID: GH1FXK7vQzmUgloGPRERhw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5112199"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5112199"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:13:23 -0800
X-CSE-ConnectionGUID: 5x1Uk/QaRI2vkSoTO72crQ==
X-CSE-MsgGUID: 3+ha+aTmQvuimgab+JZHHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13427946"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 02 Dec 2026 11:13:22 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYplY-0000000039q-20Iz;
	Wed, 02 Dec 2026 19:13:20 +0000
Date: Wed, 02 Dec 2026 20:12:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 7285/14229]
 drivers/phy/cix/phy-cix-dp.c:976:9: sparse: warning: Initializer entry
 defined twice
Message-ID: <20261202201056.zdb7ZwBn-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/phy/cix/phy-cix-dp.c:976:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Luo Liu <Luo.Liu@cixtech.com>
CC: Vinod Koul <vkoul@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: 1ad6145fb8536810c25f8d9ee539a83b01296635 [7285/14229] phy: cix: Add Sky1 DP PHY driver
:::::: branch date: 4 hours ago
:::::: commit date: 13 days ago
config: csky-randconfig-r2302-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202201056.zdb7ZwBn-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202201056.zdb7ZwBn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202201056.zdb7ZwBn-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/phy/cix/phy-cix-dp.c:976:9: sparse: warning: Initializer entry defined twice
   drivers/phy/cix/phy-cix-dp.c:977:9: sparse:   also defined here

vim +976 drivers/phy/cix/phy-cix-dp.c

1ad6145fb85368 Luo Liu 2026-11-16  974  
1ad6145fb85368 Luo Liu 2026-11-16  975  static const struct of_device_id cix_dp_of_match[] = {
1ad6145fb85368 Luo Liu 2026-11-16 @976  	{ .compatible = "cix,sky1-dp-phy" },
1ad6145fb85368 Luo Liu 2026-11-16  977  	{ /* sentinel */ }
1ad6145fb85368 Luo Liu 2026-11-16  978  };
1ad6145fb85368 Luo Liu 2026-11-16  979  MODULE_DEVICE_TABLE(of, cix_dp_of_match);
1ad6145fb85368 Luo Liu 2026-11-16  980  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
