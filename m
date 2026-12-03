Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326883;
	b=3qchj8S/gqcnh9//k4KzpTBNN5TTvxwYWvV4Np1zJ7VWNKY45kFoLYOaR+NKgke6M6Qe
	 qsPJfIfNI+bg0q8nL1hbITAwuXg9GoyElekpJrAw0Ph+pgvIx1bfQ0md5hSYaDvCnvhXG
	 my/6Kh5+vCAJuCzLVKOhOBJxkCNO6srJtvigyZIKxmC1716UR7HPa30F+6exka9g6GcEz
	 BLi2xNTK+QYCaChC+LNm55XYmrAMgdgtVTTDyfp5uM3iHDY+rKvjlWczsAp8SEwZYYu0p
	 FIyZME/164MsbPCOMNwQkLRdM5x0VmblP2dvJXrQwhVmUUZmx5Cu6BpUKnt1XfldoFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326883;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nvb6EjPnAx/o/ExcWtwo9Y/q7DWDoSBZYdu6vsoj0Hk=;
	b=nTZj4rapDqi5EBOdp9X5CxILj4tA3HeWjcYuLFQ1vRp+ZKkV8j6DIZvBguTwZthcBV8c
	 mwkCOcpZdO1GTW5oti3oVmXb77SjMoKDprc/qHuJysn2SiCwh62/1kawlHazrouqA1JeP
	 RnIMigMTT1a06C3qZhaTpDcqdIsy9V26Yde+mRjARAmbYquaoHbT4oY8yjbrtmw2s3DNU
	 x0sOgHaPi0vVhyR2jYH23efb3yNi9/35X4aivIIHJVPn/nzan6jQtH7fDm4Nj5DQaOPfh
	 xOeXKRAiD8mJmcRq5X0PZbcGT7ZTZMrC4o9FlQyWb08c0VXCv1KWwDYeGCM+LA2VW0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WHGYUS9f;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168C860A3828
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 19:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168C860A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WHGYUS9f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796326883; x=1827862883;
  h=date:from:to:cc:subject:message-id;
  bh=nvb6EjPnAx/o/ExcWtwo9Y/q7DWDoSBZYdu6vsoj0Hk=;
  b=WHGYUS9f8MEsvXUOmz+8VmIrwazXw9ELuUoB994E07XWl+/QHXOWFQ0u
   Vdj+jMahY5RfXHt2sqTCmRQA/5/kBCGRpAeTSO2frefKhNqFKvu0UXSm1
   s8UEZp8WhpTrczZpvawz3N6w3lCd+Mwc+QcF7De+DoBEp60Hpmc+aAcWR
   w1CSRBTK+3J15pTXCE8EzmfceIpTujf03yNfYQfY0VpAkNRqgYB2QyQxM
   bxKbBspEdikd5VlBoohesz+ghcVuGMeSZ7EtiCWz2pv1JHuhtXzfjESkZ
   uEK8frAd6+GzsI5qjIUrKMHvlGYFQe2+c0mqO37ThGUpS8IToVMMVsn0C
   g==;
X-CSE-ConnectionGUID: nBUU8Zm0SHe71DTPyy54wQ==
X-CSE-MsgGUID: 92+vsJmCQgWIthKg7anJVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5187593"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5187593"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:41:22 -0800
X-CSE-ConnectionGUID: OKJseTe7T3u+u/KenmNuPA==
X-CSE-MsgGUID: cmyL2bWHSl+Vfno6X78New==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13806256"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 03 Dec 2026 11:41:22 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCgB-000000003tu-1eir;
	Thu, 03 Dec 2026 19:41:19 +0000
Date: Thu, 03 Dec 2026 20:40:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/platform/rockchip/rkcif/rkcif-dev.c:56:9:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203203953.pfP6Gm4M-lkp@intel.com>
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
TO: Michael Riesch <michael.riesch@collabora.com>
CC: Hans Verkuil <hverkuil@kernel.org>
CC: Gerald Loacker <gerald.loacker@wolfvision.net>
CC: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
CC: Mehdi Djait <mehdi.djait@linux.intel.com>
CC: Sakari Ailus <sakari.ailus@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: f53fb31a388901cfe11b95a3a2cf1594355321e4 media: rockchip: add driver for the rockchip camera interface
date:   1 year, 1 month ago
:::::: branch date: 3 hours ago
:::::: commit date: 1 year, 1 month ago
config: arm64-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203203953.pfP6Gm4M-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203203953.pfP6Gm4M-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: f53fb31a3889 ("media: rockchip: add driver for the rockchip camera interface")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203203953.pfP6Gm4M-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/platform/rockchip/rkcif/rkcif-dev.c:56:9: sparse: sparse: Initializer entry defined twice
   drivers/media/platform/rockchip/rkcif/rkcif-dev.c:60:9: sparse:   also defined here

vim +56 drivers/media/platform/rockchip/rkcif/rkcif-dev.c

f53fb31a388901 Michael Riesch 2025-11-14  50  
f53fb31a388901 Michael Riesch 2025-11-14  51  static const struct of_device_id rkcif_plat_of_match[] = {
f53fb31a388901 Michael Riesch 2025-11-14  52  	{
f53fb31a388901 Michael Riesch 2025-11-14  53  		.compatible = "rockchip,px30-vip",
f53fb31a388901 Michael Riesch 2025-11-14  54  		.data = &px30_vip_match_data,
f53fb31a388901 Michael Riesch 2025-11-14  55  	},
f53fb31a388901 Michael Riesch 2025-11-14 @56  	{
f53fb31a388901 Michael Riesch 2025-11-14  57  		.compatible = "rockchip,rk3568-vicap",
f53fb31a388901 Michael Riesch 2025-11-14  58  		.data = &rk3568_vicap_match_data,
f53fb31a388901 Michael Riesch 2025-11-14  59  	},
f53fb31a388901 Michael Riesch 2025-11-14  60  	{}
f53fb31a388901 Michael Riesch 2025-11-14  61  };
f53fb31a388901 Michael Riesch 2025-11-14  62  MODULE_DEVICE_TABLE(of, rkcif_plat_of_match);
f53fb31a388901 Michael Riesch 2025-11-14  63  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
