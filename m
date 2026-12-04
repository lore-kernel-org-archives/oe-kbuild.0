Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345437;
	b=bG/fmewiyqhz51wCG8oB+JJgLkFZVNh/Hc6NGguywG7chrQtejs+ZgyfhQg/KZSmCxQt
	 B/dH4P1s0STjJvT/pCv3S1d3bhWjnOkieT9aKygTxOi14CMDq0gwPNLtb+ZQXDtcSyf0q
	 fsVN3p3dM/Vfzcg7js1egF6Ivlzt+gLgZiErJCRtN001RRPQjsNY444YHuKLaaBv+q0EM
	 eZCcWSQXjPNPTb+ewUS5wY+fTg7kEfulLgnPs3IcgJJaqlhnbKDOFVH7Wc/l9OWriHSNU
	 Wjdssr19kzANoED9m/4GM6qJ5ALQT2Ezz2YubFU+ghczz9fByprJ/oJaoBxPR3jyoAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345437;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=p0OijEuXq7quL9Sg9mBkoB9k/VIf2FJr2BXxkbbSuTY=;
	b=O+WrxCzEL4Eb6imskgz4BzoyERCEodo88uC1f380WAjlFTjnVtQcuyao3/hGLw5LnQPG
	 gMBkewooE87pieU8VpSc/WDQNNHfrB9KOeT/1QANfqSn1ZISbV/3CSmxBeI+XHLOeSCMF
	 9MuDqV2M/zeUz+MhDHj3NmLOAmaNnf9NNueKVTutDaUC3h5LVi2yT/xdbddvpJIornhcB
	 /tMzAX7mO9LxqrTQHdqu08qWpNtr7DxlkN26WcYXOVLzu57LOPr0w5dsk4HNp+bVAMR3E
	 DdBlNXu3WBoxapMBWO3bNawKydtE/aInOtPRbZUSWRfD7qBuR2/s3eb7fg6zev+Ot5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lU6K5Tz4;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCB5606A32D
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 00:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FCB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lU6K5Tz4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796345437; x=1827881437;
  h=date:from:to:cc:subject:message-id;
  bh=p0OijEuXq7quL9Sg9mBkoB9k/VIf2FJr2BXxkbbSuTY=;
  b=lU6K5Tz4HHMNYPidbwdZ1NJQcwgx4lzERQFL8P+S3YTg536oomhRQl4D
   Rki/16nmSUSfSF1k2X+TYHM08juydS8YbFz1p9BqfkWN9yYJzkLumLuwu
   2Fe6WVeBvShExp4dF8SQXuSzX6zWUDuuowYViFiDJ8iuTSsaQfAtVdSUE
   VsUa9VmbNGexE6lk90Fn+X8fg2MFlnxpdOXtoGK4a/ntsHjeXB09vnGWY
   X+QbeUoe3Fd0nJUnkutL812/be5+WoYJnJpS1TCFxUlFORY2S/3MdJHLL
   3wSqTsD/qWkIbxo9P0rxhm1wj+4Pthr6rGdiiGFcaqRIhr5iS9jtGSum9
   Q==;
X-CSE-ConnectionGUID: pyn9cogoSma6VX1M4b2agA==
X-CSE-MsgGUID: SpDkrlodSnalTbN+vLyIuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5318271"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5318271"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 16:50:35 -0800
X-CSE-ConnectionGUID: ePACos3MQ/StqaeQfbpu/g==
X-CSE-MsgGUID: yllCzELcQI2DgE80uXEHgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13734358"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 03 Dec 2026 16:50:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHVQ-00000000468-1RAz;
	Fri, 04 Dec 2026 00:50:32 +0000
Date: Fri, 04 Dec 2026 01:49:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 10992/15362]
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c:2606:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261204014813.ngTgAI9Q-lkp@intel.com>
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
TO: Akhil P Oommen <akhilpo@oss.qualcomm.com>
CC: Rob Clark <robin.clark@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 0d5461dd40f021eaec452876838a3caa440d738d [10992/15362] drm/msm: Attach a driver to the GMU
:::::: branch date: 5 hours ago
:::::: commit date: 6 days ago
config: powerpc64-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204014813.ngTgAI9Q-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204014813.ngTgAI9Q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204014813.ngTgAI9Q-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/gpu/drm/msm/adreno/a6xx_gmu.c:2240:31: sparse: sparse: incorrect type in return expression (different address spaces) @@     expected void [noderef] __iomem * @@     got void * @@
   drivers/gpu/drm/msm/adreno/a6xx_gmu.c:2240:31: sparse:     expected void [noderef] __iomem *
   drivers/gpu/drm/msm/adreno/a6xx_gmu.c:2240:31: sparse:     got void *
   drivers/gpu/drm/msm/adreno/a6xx_gmu.c:2246:31: sparse: sparse: incorrect type in return expression (different address spaces) @@     expected void [noderef] __iomem * @@     got void * @@
   drivers/gpu/drm/msm/adreno/a6xx_gmu.c:2246:31: sparse:     expected void [noderef] __iomem *
   drivers/gpu/drm/msm/adreno/a6xx_gmu.c:2246:31: sparse:     got void *
>> drivers/gpu/drm/msm/adreno/a6xx_gmu.c:2606:9: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/msm/adreno/a6xx_gmu.c:2607:9: sparse:   also defined here

vim +2606 drivers/gpu/drm/msm/adreno/a6xx_gmu.c

0d5461dd40f021 Akhil P Oommen 2026-10-30  2602  
0d5461dd40f021 Akhil P Oommen 2026-10-30  2603  static const struct of_device_id a6xx_gmu_dt_match[] = {
0d5461dd40f021 Akhil P Oommen 2026-10-30  2604  	{ .compatible = "qcom,adreno-gmu", .data = a6xx_gmu_pdev_bind },
0d5461dd40f021 Akhil P Oommen 2026-10-30  2605  	{ .compatible = "qcom,adreno-rgmu", .data = a6xx_gmu_wrapper_pdev_bind },
0d5461dd40f021 Akhil P Oommen 2026-10-30 @2606  	{ .compatible = "qcom,adreno-gmu-wrapper", .data = a6xx_gmu_wrapper_pdev_bind },
0d5461dd40f021 Akhil P Oommen 2026-10-30  2607  	{ }
0d5461dd40f021 Akhil P Oommen 2026-10-30  2608  };
0d5461dd40f021 Akhil P Oommen 2026-10-30  2609  MODULE_DEVICE_TABLE(of, a6xx_gmu_dt_match);
0d5461dd40f021 Akhil P Oommen 2026-10-30  2610  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
