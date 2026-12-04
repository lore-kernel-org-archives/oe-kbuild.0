Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347357;
	b=c5tWzzeXHnzFcX40CWVrj3cusv5PItSUDgmwRxns24KoVD9fN9+O4g0y7eejkaXcR+r1
	 VY1fWKzIvcGbIootzFMR4PG0mrKhNgeC7g0t6FJWxYfwwQssTP/2nHzI1ZUzVOnKtF2Hy
	 nOQmfuJ+fsM+mP/iu1K4tJ8Ml04qvgbHPZ+Ejh+RrNddM1YHs5UrDEeVwtDlb7CIFiN3x
	 VhMZzObD3B8kShRTKb0V3wE8EbPaOTmP96sCCtqC5ogy1UMnQQiPeBYA0tec6O2YfTZ3A
	 hBBLVQv6GJI2IV9w6TnTwnxRNfslW7igRDHV3z/kwQL2+vrXO5TCVUfm3qtQBNCwFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347357;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wpAabX700xcSmZRUJYDbjNzaw8VLpp7lEvPVPctz+1A=;
	b=odiZ5M8rYT2wI1LYxLvVzSkmB0vNvFbT8MeWZLZmLcvyq8OB7r75mPG+etiP+8KVVMuT
	 A0xG0mT8poAOWOT3bRtF5D4LPdCl0oaTVjLkvgl2Dr2or9Sa6GwHwvrRRVf2fllPHMPFo
	 FqHjVvOFFsj8aSTQwT26ts2tVRNdOWhXOKlcwW6jEbaOIn8QLQ9zoDt6Dmg6hB0dmjQec
	 WreExGVK/eAKOIeou3UfawyDbzH+dWmvkbHQsYIkYmK7hsGb2AAsPFkU33QlOQEiwQb/8
	 8iOSwIVSIyW/KHyjJCBZ48IG4saMLmacr4wZl5ZmdcWFW1WxxwbAL7bBFvBmaOfFr1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DpmSpctb;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71A6606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 01:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C71A6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DpmSpctb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796347357; x=1827883357;
  h=date:from:to:cc:subject:message-id;
  bh=wpAabX700xcSmZRUJYDbjNzaw8VLpp7lEvPVPctz+1A=;
  b=DpmSpctb55DRb8DmAUIjKRrrHxNl9maeKhz8M8Q4K1fIjLZN+Rp95w8G
   wijAcdBN/wZhkDpnPYKsXKTDMUHTz1p43LhynYzdV9qOIzoQW/EXI2ciS
   Wxk9bU30K89XUsm5uEWFH+3w7qydInf/hrlX94elAZFFUhO6jDTpDqMoO
   AYSCGHmbpIVnoeoNWzlWQUHcVA7obT6Dh/VyQoz7aMqE6Yy2mfpH8o1yH
   BtDZxz6R2Ih7nlbCw8YLP30yLuPD74/2rKVrzHT45i5XC0g5NGUNbbBK2
   MPuwr5dPeScFrQaAAa4Hab5cLIEH2Oyw1cQ9nPe5wTJXEhBqKXChspAyx
   Q==;
X-CSE-ConnectionGUID: DLxGJ1CCSLSRYaaFpnOgdw==
X-CSE-MsgGUID: Vx/we4oPQJSSdvx/Yedmsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5333940"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5333940"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:22:36 -0800
X-CSE-ConnectionGUID: tIvwmRTiRBO+IAZtvFZnnA==
X-CSE-MsgGUID: jNP54XMYT1i7SS5Pd8rOmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13987510"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 17:22:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZI0P-00000000472-0n3X;
	Fri, 04 Dec 2026 01:22:33 +0000
Date: Fri, 04 Dec 2026 02:22:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 1180/15362]
 drivers/iio/adc/mt6397-auxadc.c:378:9: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261204021913.EPqrDLRO-lkp@intel.com>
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
TO: Ryan Brue <ryanbrue.dev@gmail.com>
CC: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
CC: Andy Shevchenko <andriy.shevchenko@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 073d79dbb24dda26ae4e8b7581df1307cc1d4786 [1180/15362] iio: adc: mt6397-auxadc: add mt6397 PMIC AUXADC driver
:::::: branch date: 6 hours ago
:::::: commit date: 5 weeks ago
config: riscv-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204021913.EPqrDLRO-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204021913.EPqrDLRO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204021913.EPqrDLRO-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/adc/mt6397-auxadc.c:378:9: sparse: sparse: Initializer entry defined twice
   drivers/iio/adc/mt6397-auxadc.c:379:9: sparse:   also defined here

vim +378 drivers/iio/adc/mt6397-auxadc.c

073d79dbb24dda Ryan Brue 2026-10-25  376  
073d79dbb24dda Ryan Brue 2026-10-25  377  static const struct of_device_id mt6397_auxadc_of_match[] = {
073d79dbb24dda Ryan Brue 2026-10-25 @378  	{ .compatible = "mediatek,mt6397-auxadc" },
073d79dbb24dda Ryan Brue 2026-10-25  379  	{ }
073d79dbb24dda Ryan Brue 2026-10-25  380  };
073d79dbb24dda Ryan Brue 2026-10-25  381  MODULE_DEVICE_TABLE(of, mt6397_auxadc_of_match);
073d79dbb24dda Ryan Brue 2026-10-25  382  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
