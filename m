Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335108;
	b=l1i3yqpTgEOOvkSTqsZHKC/Xs3TabLdtdO8J6csvrHLAfUddsyEpnaO0HdqBJ/4dH8qa
	 cYmZ+/zYRijL0hbXWIVEi6q5vIX5qJtmer8SipZgLBFbhJOC/eNJykJ+HBSl3VKM6c9Ag
	 /mtgYRZCXicG1TVgqYRc8dkXdWBFsiu/jfuHXv71IQkZsknY5S4l5OzgCOV2BOLy8bXoD
	 VbNapTaamWjQ+qs7G20YJVPwzmJ/79YyH1VwR7/bo5Aipkwj0nE9ICsaRvyoeBh3pAbxP
	 GZPAFrRGG0m2yzGEoNSVAUxACvWv2SveKmiYraPnWRARAohuo+Q1Tu8g0XbbFxB58bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335108;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=61mFAZZH+H9cLCrxeYjqnKdoP2Wgq8d5Q22uVWC8Et8=;
	b=184yPT42czywerTzxTfb9uABbKgvx72cqmmWg2c1WQctZvkzZc4CfWxML0eL3FFaAzuP
	 /nXJjWwBycOdyVGFaTGA6vpVrcT/oSamG7uoFcVrQMERvVLPNGoBI/sIC8qC6d/icrs8S
	 Yb55QBcILrWpPaoZh/HHTd/L0D72pw6eF3RlaCfOeD6ONXp6IFYGUvfNYRKNY6ox2NSOV
	 9xDABe6OGICu+Ssur3V8gpw8lF1mJclD6EBMr2RfpKxbL51x/L2RY5i3I8aYF2pWDy+Is
	 geIbISEflfVg1k08SY8TKI0eDe4lJ7z0odgjtDB6ZYm4nWYynJ4QUrLQerpUmnI6vmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ds+YNuWH;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FFA606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 21:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4FFA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ds+YNuWH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796335107; x=1827871107;
  h=date:from:to:cc:subject:message-id;
  bh=61mFAZZH+H9cLCrxeYjqnKdoP2Wgq8d5Q22uVWC8Et8=;
  b=Ds+YNuWHqPDoaVIK4kQc5Ac0S46bwNCCe24Ie9PRYb3u2tFHq37FGn4P
   LVqjIgC+Zr6lMCah5SzjMqYWj5wFEt0TxbtTUep2dsg3ICAmX4mtyvnTL
   +V7I2c2drzokwRXR0joCYuz+yvC7P2JzOGpWIpNzSF8BKsGHsmjo4zAqs
   Si5VffN6d4NBjTI2vRmVg4HkgRwJNg+RdWvevBfE7t2VcHoj7LbtsPu+J
   PJ1MAAOiEryxdkD+oCyMF/+xBmT471N4SpA6YcPW7SOzGaqExHypiC79v
   vvTqKVBDxaJbwHdvyhnSMhRfgr3mJiG+XE0yioGUcz1X1f4Lx04xdO9p5
   A==;
X-CSE-ConnectionGUID: SLFWlufgS3mrexLHLX+xog==
X-CSE-MsgGUID: XwdOEC4sRIKDtIuY16UVaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5172467"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5172467"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:58:26 -0800
X-CSE-ConnectionGUID: cVJjj+wMRDWUWsuR29PzAg==
X-CSE-MsgGUID: VhL0KQ8vQ7aFO5G6HPnAwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13983853"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 03 Dec 2026 13:58:26 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZEop-000000003yY-1oB5;
	Thu, 03 Dec 2026 21:58:23 +0000
Date: Thu, 03 Dec 2026 22:57:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 3139/15362]
 drivers/clk/qcom/dprxcc1-nord.c:124:9: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203225006.ajmWoLLA-lkp@intel.com>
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
TO: Taniya Das <taniya.das@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Shawn Guo <shengchao.guo@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 8f95d9bf51467db9009a79c552caa9b58e726551 [3139/15362] clk: qcom: dprxcc: Add Nord DPRX clock controller support
:::::: branch date: 2 hours ago
:::::: commit date: 4 weeks ago
config: nios2-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203225006.ajmWoLLA-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203225006.ajmWoLLA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203225006.ajmWoLLA-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/clk/qcom/dprxcc1-nord.c:44:22: sparse: sparse: decimal constant 2300000000 is between LONG_MAX and ULONG_MAX. For C99 that means long long, C90 compilers are very likely to produce unsigned long (and a warning) here
   drivers/clk/qcom/dprxcc1-nord.c:48:22: sparse: sparse: decimal constant 3600000000 is between LONG_MAX and ULONG_MAX. For C99 that means long long, C90 compilers are very likely to produce unsigned long (and a warning) here
>> drivers/clk/qcom/dprxcc1-nord.c:124:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/qcom/dprxcc1-nord.c:125:9: sparse:   also defined here
   drivers/clk/qcom/dprxcc1-nord.c:139:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/qcom/dprxcc1-nord.c:140:9: sparse:   also defined here
   drivers/clk/qcom/dprxcc1-nord.c:419:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/qcom/dprxcc1-nord.c:420:9: sparse:   also defined here
--
   drivers/clk/qcom/dprxcc0-nord.c:44:22: sparse: sparse: decimal constant 2300000000 is between LONG_MAX and ULONG_MAX. For C99 that means long long, C90 compilers are very likely to produce unsigned long (and a warning) here
   drivers/clk/qcom/dprxcc0-nord.c:48:22: sparse: sparse: decimal constant 3600000000 is between LONG_MAX and ULONG_MAX. For C99 that means long long, C90 compilers are very likely to produce unsigned long (and a warning) here
>> drivers/clk/qcom/dprxcc0-nord.c:124:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/qcom/dprxcc0-nord.c:125:9: sparse:   also defined here
   drivers/clk/qcom/dprxcc0-nord.c:139:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/qcom/dprxcc0-nord.c:140:9: sparse:   also defined here
   drivers/clk/qcom/dprxcc0-nord.c:420:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/qcom/dprxcc0-nord.c:421:9: sparse:   also defined here

vim +124 drivers/clk/qcom/dprxcc1-nord.c

8f95d9bf51467db Taniya Das 2026-10-27  122  
8f95d9bf51467db Taniya Das 2026-10-27  123  static const struct clk_parent_data dprx_cc_1_parent_data_0[] = {
8f95d9bf51467db Taniya Das 2026-10-27 @124  	{ .index = DT_BI_TCXO },
8f95d9bf51467db Taniya Das 2026-10-27  125  	{ .hw = &dprx_1_dprx_cc_pll0.clkr.hw },
8f95d9bf51467db Taniya Das 2026-10-27  126  	{ .hw = &dprx_1_dprx_cc_pll0.clkr.hw },
8f95d9bf51467db Taniya Das 2026-10-27  127  	{ .hw = &dprx_1_dprx_cc_pll0.clkr.hw },
8f95d9bf51467db Taniya Das 2026-10-27  128  	{ .index = DT_SLEEP_CLK },
8f95d9bf51467db Taniya Das 2026-10-27  129  };
8f95d9bf51467db Taniya Das 2026-10-27  130  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
