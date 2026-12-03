Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339074;
	b=zEdD4xJDD88VD6P3/O6U8qgKg0N6rQm7B+cVkMz0GEtFlu4veEbfTitntyZwFNOZ+sAI
	 CjRWotpbSTy4qoSjQ0sfYzom3XW7ZRGVt7zqUfw4XFeMhy4m9y5N1QyEP4ReqTzL7HyYc
	 ehsKKXPoNmDvv/4BNRq16CuDf9MKAf0ihFTsD3NVe+tJYl2casSohQV+Z8pP9jlDZY4pX
	 VqkYjv2eq3CMZarBq/gIJHkdVNn+BgS/LNcWFOEq7eeYjY38rIq3iyxwW9SNqnlJEkDeo
	 bqePypDuqANyP7FUHoCWQdVVzM0lUihyZc0x0fh7FM3wLv3HuVSoMpIBuWdCzscmDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339074;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mdINB0rr3d1iDodnBFYPUFfLvaZfs9a2DXvc/xsuTk8=;
	b=VBTcteXwJXe2hJdbSW//WEVmGmMEwBurFPA2bGY3prZBB2yz1YWnWCV1I5XKqf4Xavyl
	 L19EnWOuFsrps//gaYtanentlKAnOJvkfodxtZYyGmibulCNBxIuat8pRQDfnkkj+GRa5
	 YhwnHvOiT5rTC7JyJpqZo+JiD6netSSiX7uzl+9VY02fngL83WCWme7pPXk+sZeJwvWEV
	 z+o4feKo1v3mjMBpbEggIUvvtBzPdNSR4mMKGwGEvxkN2k2lp+boHZTYp4c8ebL/t9iwR
	 CeUSg/un4NP5kCM7w8fRdjApen0uVDIu2RZd2+iY4+xuRNBZ8oHeOPJ5/YQkcz7uNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LDhieow2;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1F1606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LDhieow2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339072; x=1827875072;
  h=date:from:to:cc:subject:message-id;
  bh=mdINB0rr3d1iDodnBFYPUFfLvaZfs9a2DXvc/xsuTk8=;
  b=LDhieow2y7VBWU4QRF8WIpJrkCBtrarTHB5dhzWMTE4GrJ7eRSosioLF
   XoL44ZWxkUhE7FuMW2WjFSdWEvS24CI4o8qebYdItnYVxmL9qwtt4wktf
   YB/YWh+ocjHDCT+v7M99K8T6mzRwO3xZI9pfBQirJI2oWYEgevdZv72s0
   vUd3r4HJ8dKtJaSGkASPJ7o80U5TPlOuBxQcoowEWmJ7HiLm127dXQ+vb
   TNnaAyFnruzfS93nGBCbxR2zS47uihWsfgsVNTx2ENjTl5LQWiAU2P56F
   vVcaQXTrzkBjNZouLHQ95D6WQYnFBfwbPUSYF6CI3eiQ/fUXH7BOXdV83
   Q==;
X-CSE-ConnectionGUID: c1o2U41ISJqbZx4goIhHxQ==
X-CSE-MsgGUID: 4TrkUA30RmGg966AscJ67A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5312088"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5312088"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:04:30 -0800
X-CSE-ConnectionGUID: k+HprrvySbKvmxNIyxQC7A==
X-CSE-MsgGUID: MpIx/7t5QUujd26060SQ5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14134842"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 15:04:29 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFql-0000000041i-0d5j;
	Thu, 03 Dec 2026 23:04:27 +0000
Date: Fri, 04 Dec 2026 00:03:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 9007/15362]
 drivers/interconnect/qcom/halliday.c:1753:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261204000210.B3KEhbYU-lkp@intel.com>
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
TO: Stanislav Aleksandrov <lightofmysoul@gmail.com>
CC: Georgi Djakov <djakov@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 9435b6e2555e07ca66c392da1c9a36bdd519b616 [9007/15362] interconnect: qcom: Add Halliday interconnect provider driver
:::::: branch date: 4 hours ago
:::::: commit date: 10 days ago
config: nios2-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204000210.B3KEhbYU-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204000210.B3KEhbYU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204000210.B3KEhbYU-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/interconnect/qcom/halliday.c:1753:9: sparse: sparse: Initializer entry defined twice
   drivers/interconnect/qcom/halliday.c:1754:9: sparse:   also defined here

vim +1753 drivers/interconnect/qcom/halliday.c

9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1741  
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1742  static const struct of_device_id qnoc_of_match[] = {
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1743  	{ .compatible = "qcom,halliday-aggre1-noc", .data = &halliday_aggre1_noc },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1744  	{ .compatible = "qcom,halliday-aggre2-noc", .data = &halliday_aggre2_noc },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1745  	{ .compatible = "qcom,halliday-clk-virt", .data = &halliday_clk_virt },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1746  	{ .compatible = "qcom,halliday-config-noc", .data = &halliday_config_noc },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1747  	{ .compatible = "qcom,halliday-gem-noc", .data = &halliday_gem_noc },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1748  	{ .compatible = "qcom,halliday-lpass-ag-noc", .data = &halliday_lpass_ag_noc },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1749  	{ .compatible = "qcom,halliday-mc-virt", .data = &halliday_mc_virt },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1750  	{ .compatible = "qcom,halliday-mmss-noc", .data = &halliday_mmss_noc },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1751  	{ .compatible = "qcom,halliday-nsp-noc", .data = &halliday_nsp_noc },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1752  	{ .compatible = "qcom,halliday-pcie-anoc", .data = &halliday_pcie_anoc },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16 @1753  	{ .compatible = "qcom,halliday-system-noc", .data = &halliday_system_noc },
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1754  	{ }
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1755  };
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1756  MODULE_DEVICE_TABLE(of, qnoc_of_match);
9435b6e2555e07c Stanislav Aleksandrov 2026-11-16  1757  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
