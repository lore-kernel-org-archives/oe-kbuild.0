Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332587;
	b=OyXPsT/jAhcutM0/wMVNA8TCleGBLZfkE2f85wtg9Gg7vJk1/3N3gTerWvc/MKHu5nJM
	 geKNQsz1QZRKYgntYBi2Fk2GQ9GEKjUjmsFKaKQ8AAHduOyk5/zYuT7tenm66vtkJptlJ
	 aNr38Bi5RyqjrVBWJ9E2/nuunq5C4rne7KFBCw6Pcgg1UKlEKuUmll81HiI0WyrrQLwpY
	 OrS3nkJNkEkaPR+yruHhprYPFAznaPPtdZxe/3C6gMA2n5RZ3axtygfcCtoKcVupzW1nG
	 cJDVHJG0QSmZXOxMHrhUPzDpAKfeXnl3TUWhcDmpgCcVKOtJq3EGajb7qbY9P7uiKIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332587;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=QUFXpirafYE25vl4fvwe1SOtsH3VAGx52ud6QkMPhL0=;
	b=UMaEDpH9Q5QdlWxvd60MfjhxW2kDU7bX+dKHUHKKOOlrAT0OYKoQjFY4g+Szd1lt24Hs
	 jC/ITzn25ipg3HUrZOMXp0Xa5kaOy98N+JW+R5kn78iylpkLrAlkvNfBg0w3keNo1RA1+
	 nQ9zuqfvXAeaj7XdhfcwrBUg4836SgEAjti/u0RuATYoXuoICWCbFbSzs1sFLbo45EavW
	 u40fe4ntR0Sf+vTADhGizAiTDYZLua9R31GtmRSoFcgNh40CWqbcm6V6iKjWLofSa223x
	 WVB2iK+GbwBPqojbhTHpDnJy/JmVqt5GQjNjlHYx0jIhvq6J5AD76SntQjaW7qCSrHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ApsNfbUm;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBFD606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 21:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ApsNfbUm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796332587; x=1827868587;
  h=date:from:to:cc:subject:message-id;
  bh=QUFXpirafYE25vl4fvwe1SOtsH3VAGx52ud6QkMPhL0=;
  b=ApsNfbUm0zFZr06UpuES2oegXCjtY7y3ed/v5r62F633d5jGRBuLctfo
   lc3x7kzbwvEmLPTuRoqJJv3BVzmLnSvUpJJ8tgukarALnx6Wo8yPdWbto
   VAVOozYvZbZWEX1Rdpgi3Iw+qmUpIptxC6SDbY8lwzZn1NEJAweUzZy5O
   1eOe7fQHrMItK95Ioiq5AUQYGZ+Vqi4Ma5EgdU+48kWeDnBcHLMGBRzFd
   Y6QHR5JuAgW0euphXovOBp9wpgCIhf6/vLYhMI3lonKcL3E2Ug/bAFCZI
   2i2MeoFpiQyJ/F7xCHQfc3ytUFaPYSHOccKO+MvsMNStSYaBLJ0dL0D3V
   w==;
X-CSE-ConnectionGUID: 0CngEYMAStmA/U9bz4RZQg==
X-CSE-MsgGUID: Z/+JMyDBSl662YrYUS4J8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5304348"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5304348"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:16:26 -0800
X-CSE-ConnectionGUID: UqQ5BBg/RI2hI4qEHh/o5g==
X-CSE-MsgGUID: qsv2epziRuGRF70FEuKtHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13733471"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 03 Dec 2026 13:16:25 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZEAA-000000003xy-3paW;
	Thu, 03 Dec 2026 21:16:22 +0000
Date: Thu, 03 Dec 2026 22:16:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/pmdomain/qcom/cpr.c:1710:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203220821.DiGj0P8h-lkp@intel.com>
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
TO: Rosen Penev <rosenp@gmail.com>
CC: Ulf Hansson <ulf.hansson@linaro.org>

Hi Rosen,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: a6112de8f4a05bb10f62868990f47fb7169acd60 pmdomain: qcom: cpr: add COMPILE_TEST support
date:   8 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 8 months ago
config: powerpc64-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203220821.DiGj0P8h-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203220821.DiGj0P8h-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a6112de8f4a0 ("pmdomain: qcom: cpr: add COMPILE_TEST support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203220821.DiGj0P8h-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pmdomain/qcom/cpr.c:1710:9: sparse: sparse: Initializer entry defined twice
   drivers/pmdomain/qcom/cpr.c:1711:9: sparse:   also defined here

vim +1710 drivers/pmdomain/qcom/cpr.c

bf6910abf54871b drivers/power/avs/qcom-cpr.c Niklas Cassel 2019-11-29  1708  
bf6910abf54871b drivers/power/avs/qcom-cpr.c Niklas Cassel 2019-11-29  1709  static const struct of_device_id cpr_match_table[] = {
bf6910abf54871b drivers/power/avs/qcom-cpr.c Niklas Cassel 2019-11-29 @1710  	{ .compatible = "qcom,qcs404-cpr", .data = &qcs404_cpr_acc_desc },
bf6910abf54871b drivers/power/avs/qcom-cpr.c Niklas Cassel 2019-11-29  1711  	{ }
bf6910abf54871b drivers/power/avs/qcom-cpr.c Niklas Cassel 2019-11-29  1712  };
bf6910abf54871b drivers/power/avs/qcom-cpr.c Niklas Cassel 2019-11-29  1713  MODULE_DEVICE_TABLE(of, cpr_match_table);
bf6910abf54871b drivers/power/avs/qcom-cpr.c Niklas Cassel 2019-11-29  1714  

:::::: The code at line 1710 was first introduced by commit
:::::: bf6910abf54871b0e976e52f56fb3b3dd1b90e48 power: avs: Add support for CPR (Core Power Reduction)

:::::: TO: Niklas Cassel <niklas.cassel@linaro.org>
:::::: CC: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
