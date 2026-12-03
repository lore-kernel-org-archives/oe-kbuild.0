Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315412;
	b=Q2i7GJi12Hn27jJUa+vtv/5P7wBLBxVTODRr3J+7lAgM1Ui/Z1JSeYIfMPTJlEJyyc4z
	 ouMjfxZ8/CCNKZKjuNvQPl34Hn9GDPg/dw3bGGHMBRuvHj2rVXo5maoRQ2VjzSmmjmr58
	 QqyW7JvdEE1lv2RFjyeiwe0ExZ26oa/yXUMVoaIwpgjQ+SuChmjRQtxjPvvxR15nbizvx
	 rjKW/YT40znwcuiyPB0gnJ9VaRwr8YiLFwJaMo5bGH05lAUOns74cGfme5LT9jmYxf97X
	 r3NQB1/qD1tMmu32gc5nkwBIJqfnkitVYRXSDVrB86V7lVrhPxLMwJX/8JnyJAsq3Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315412;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NDG7GUbifj1wKFa5XHDjKEiCxRpW5NV2qwHgJy+Axtk=;
	b=Far3iIIPgCDDnF3sDM56ubKse/LyaoNhXjeDEu+HV2IA1Gfo4T/u1LxPQlNSBxAi46RP
	 2/UVLpKlzGvZUrBkarxXwqsi5VOyDSwWO/FP2L9pzlR/wap/E4DjKpVh2Ng2cUFoCHCmj
	 sb7QzP4XpWUEgMohIjqDLmXG0sqtyeOrfKi7DwlkZuIvhhwyDhOaAJXl/c8V9DLiFcWAP
	 vpjIdZjDDwPri1pfDhncPGcMqQeHToN9TXtxV9znnzragqvHT9oM/T7l/7eeAKu8ZCF4K
	 UIs0rB6jWnbsKgDWsWarnP+tCvaPq4Q55cyI9jhBOrMfPmPcMI2edTJrhyBi+WYvZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aXFgU3LW;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8185606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 16:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8185606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aXFgU3LW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796315412; x=1827851412;
  h=date:from:to:cc:subject:message-id;
  bh=NDG7GUbifj1wKFa5XHDjKEiCxRpW5NV2qwHgJy+Axtk=;
  b=aXFgU3LWbmTrn90W9J8wS+KkzRadd/jbtPoQErQOndUkbyfXMg4eJ1kc
   KbRTEJwzQsPjMLuQqiFIE0B/PhmCYi1KHndGe6uZJX3jNEr/k+KRAMzjR
   eRB7gPIrK2or1LYoSxmObnfaisYoMH4gEy8T7LCr0uqPBYczfX5KtNbCO
   at3YN6nqAcqabLUCzAK8Kl9IE3ML7cMfuRJS4Tykj/RUe31BW5hRld9SA
   HPx+XOMwIkqz7umd5Aj4YZ9N1mdRrHApitDjLpYyf1pNiwDD7A54SGqlp
   M1LhlgcsYo9TM7nNQpMvKtzma6m638TYGhXt5TqAW9eFEXY0K0Zb94oLu
   w==;
X-CSE-ConnectionGUID: 00mxHfa0SQaEdE3cwd7Rrw==
X-CSE-MsgGUID: v4c9u5wCRbCxggTESd/UWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5218930"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5218930"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:30:12 -0800
X-CSE-ConnectionGUID: SLkJ4t5CTLmgHgpH5ooT+Q==
X-CSE-MsgGUID: 0sGlFC5ETRWfLxBEeYGBaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13773955"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 03 Dec 2026 08:30:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ9hA-000000003pK-3LAl;
	Thu, 03 Dec 2026 16:30:08 +0000
Date: Thu, 03 Dec 2026 17:29:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/thermal/imx91_thermal.c:367:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203172850.gokHxYKs-lkp@intel.com>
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
TO: Pengfei Li <pengfei.li_1@nxp.com>
CC: Daniel Lezcano <daniel.lezcano@linaro.org>
CC: Peng Fan <peng.fan@nxp.com>
CC: Frank Li <Frank.Li@nxp.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: c411d8bf06992dade7abb88690dc2d467a868cc4 thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit
date:   1 year ago
:::::: branch date: 15 hours ago
:::::: commit date: 1 year ago
config: microblaze-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203172850.gokHxYKs-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 12.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203172850.gokHxYKs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203172850.gokHxYKs-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/thermal/imx91_thermal.c:367:9: sparse: sparse: Initializer entry defined twice
   drivers/thermal/imx91_thermal.c:368:9: sparse:   also defined here

vim +367 drivers/thermal/imx91_thermal.c

c411d8bf06992d Pengfei Li 2025-10-20  362  
c411d8bf06992d Pengfei Li 2025-10-20  363  static DEFINE_RUNTIME_DEV_PM_OPS(imx91_tmu_pm_ops, imx91_tmu_runtime_suspend,
c411d8bf06992d Pengfei Li 2025-10-20  364  				 imx91_tmu_runtime_resume, NULL);
c411d8bf06992d Pengfei Li 2025-10-20  365  
c411d8bf06992d Pengfei Li 2025-10-20  366  static const struct of_device_id imx91_tmu_table[] = {
c411d8bf06992d Pengfei Li 2025-10-20 @367  	{ .compatible = "fsl,imx91-tmu", },
c411d8bf06992d Pengfei Li 2025-10-20  368  	{ },
c411d8bf06992d Pengfei Li 2025-10-20  369  };
c411d8bf06992d Pengfei Li 2025-10-20  370  MODULE_DEVICE_TABLE(of, imx91_tmu_table);
c411d8bf06992d Pengfei Li 2025-10-20  371  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
