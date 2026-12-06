Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566924;
	b=d3oTBXGCXxya+L5aatlJu95M6dRler81rhFIwKn5b69ynrhwfTxiZ6unLmMJ7OWKCUyM
	 XvwVYkMJPVFMudosb0MWwbIA00I5rjHOdEQCImUQDQbEWtgn7aVUBoHqjZyim4pb51Xo9
	 9X8PsURpMEXe5zLkuaHMf59o+Nbz0fo4hCcvv0cRhHnGOkK2kaidZpkLDb0xP8rGSuzdU
	 ECgolKuw2Q0SLJA58olNSsEVuh+qTYLcuHjG2DaeJEuXBKwD0a3n31GychCARc4EMKgjU
	 EsdY0wVAjrAjgV6TPfrToYGz5l/XsryFTHmg6SrGb2SrxEna23b5lMNZ3SfybPkt94w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566924;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tOhYvpxW8XPo3NmWJNNP/PwBEElS9DN/EaaKkVSdZYw=;
	b=HJmQRAc5ia8TAY1qwuvLTekCR1oCZqe8PKR94/5oO1yW84m2Bz5oTNHUwTLsxyEkaJMK
	 2iqCByDMTM1RWq3slV6LIyRhb83xLrzupWgECrD+NHbEaDx373wIAml1+zbABhCUxIdOB
	 k5DpSPsoBnXlbQ9JE2fTSMyFeMRp4IHRtVr1MfmF1z79m2wHYSc1gdW1SAOyER6wgMwSA
	 4BR8tICHS72ZbkyQI8jPY9J3dA3po+lGYVJsATOUmPqlrmFjwxHtEAgV3LA/Up6EazrFQ
	 fyKRajSm6ZXlJl7pjajyAAPdhEY8k/71TrxUpnaUylyXPJYRluc727nMqwnOZFzqXag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k50MMa20;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E51A606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 14:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E51A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k50MMa20
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796566924; x=1828102924;
  h=date:from:to:cc:subject:message-id;
  bh=4S242Nf1GGDaRchkXXZtCx7CRA1ScGbYoy55uPH6FNY=;
  b=k50MMa20Y7zkhIHfiyWmNpdJkjJ7TnYjtQIkK+9x68Aq0SPJwabQ6K43
   72b648/Eiffq56V3VzyZLHrSQFDOTbcggUKgxeCQWyhUpnHlkCFgRzv/B
   g9y0Nd5++w3If7lNcqMU3p+ERdhlKgsijvDdzWQDsfAJQvqBpioCkGwdq
   OUGPE+HihnO7DDHuGxFNjIfQuhe/mlY4T/JKvjAjHLLLC2sOPNNPmm2d2
   QBgqRW+Nj36clA9mBCD2iAKd6mMkgACUGXhZDPfVRlIQwqgy6VXvXtVm0
   gMkjyWg79pLKollGwyxExGdosFqkmeG2t3xYCeOObD7LOjXH867DJpxn5
   w==;
X-CSE-ConnectionGUID: kPUg2bIMTumktkqOFSFTVg==
X-CSE-MsgGUID: kEaYkwIBRu+JHzYYaWVRiw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="38465"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="38465"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 06:22:03 -0800
X-CSE-ConnectionGUID: tMqlf69PTb2/FSkUgV8wfQ==
X-CSE-MsgGUID: AIB0dtBnRLSVyrFxZYBvTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14285338"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 06 Dec 2026 06:22:02 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaD7o-0000000053H-2H5F;
	Sun, 06 Dec 2026 14:22:00 +0000
Date: Sun, 06 Dec 2026 15:21:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/media/platform/amd/isp4/isp4_subdev.c:35:3-9:
 opportunity for str_enable_disable(enable)
Message-ID: <20261206151952.y2uvNcG1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Bin Du <Bin.Du@amd.com>
CC: Sakari Ailus <sakari.ailus@linux.intel.com>
CC: Sultan Alsawaf <sultan@kerneltoast.com>
CC: Svetoslav Stoilov <Svetoslav.Stoilov@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d14d00a5fea1ee2540be6a2238314b7ba1e41f86
commit: 4e5e7a7ddb4ab9ac35928d7dc72efc8797639dc3 media: platform: amd: isp4 subdev and firmware loading handling added
date:   7 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 7 months ago
config: loongarch-randconfig-r2100-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206151952.y2uvNcG1-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4e5e7a7ddb4a ("media: platform: amd: isp4 subdev and firmware loading handling added")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261206151952.y2uvNcG1-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/platform/amd/isp4/isp4_subdev.c:35:3-9: opportunity for str_enable_disable(enable)

vim +35 drivers/media/platform/amd/isp4/isp4_subdev.c

4e5e7a7ddb4ab9 Bin Du 2026-05-06  29  
4e5e7a7ddb4ab9 Bin Du 2026-05-06  30  static void isp4sd_module_enable(struct isp4_subdev *isp_subdev, bool enable)
4e5e7a7ddb4ab9 Bin Du 2026-05-06  31  {
4e5e7a7ddb4ab9 Bin Du 2026-05-06  32  	if (isp_subdev->enable_gpio) {
4e5e7a7ddb4ab9 Bin Du 2026-05-06  33  		gpiod_set_value(isp_subdev->enable_gpio, enable ? 1 : 0);
4e5e7a7ddb4ab9 Bin Du 2026-05-06  34  		dev_dbg(isp_subdev->dev, "%s isp_subdev module\n",
4e5e7a7ddb4ab9 Bin Du 2026-05-06 @35  			enable ? "enable" : "disable");
4e5e7a7ddb4ab9 Bin Du 2026-05-06  36  	}
4e5e7a7ddb4ab9 Bin Du 2026-05-06  37  }
4e5e7a7ddb4ab9 Bin Du 2026-05-06  38  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
