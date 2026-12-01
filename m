Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086967;
	b=R0J3Eiyqa4PJ7krnXE4n5EtVaxyNev6iyssMJWdAEaKCNaWy3bHVMO+6ACFZ0VPXfJiJ
	 1E2UbmdGK7fVzZXejUbn0YsJWZ/UQLhjrqN8wYjHayvq4T+jDaZPVj1WMxS9XFy83dJ8K
	 Bz+a1YojIHn0oHZhDWFexBUfAb/t//QvqKNAr1Q8X6hm897t2B09uKyYOY49Zai9aulwd
	 OhWdDsuqPx62D4p/OEBKwL6E+RLQqt4YEiSylnsxUQKz9sTbFa/0OnlACBA2aPr0j9Bzx
	 jcpQaZTSBRUgbdBKvIMAS5rLgE5Db2Wb26PgKaYt+QbMXToXe8rlU7s0UO7vmM0S+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086967;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2Lbh5U76UzHrccxisxsAAAtUoZYm6hqFhwNWD+G9gQs=;
	b=lv8tTb+LfAncF7p60OR8YBkMHEOtdSKblGPTjsyz5JY2TTLhuom//XAnGR+BZmfKkdE/
	 Ok/YP+5gIYbRHN9+8Y/AiuxUyaCIJ7Pi2PbSSY9MV3syKhWl0x8J8H/56ozIBfyf0KBZP
	 VlmSmGwnXLA4y4dlySUqh0bVnO3zLXcZFx3e1Eb6tWmg2bl+s/BVYdTFZP+X8Mssaqueg
	 bB0NhuL3jVTveDXViJyfhBb9SiXfn6oN1UYv2i2uWcLoQPqf90w8vAZaILtZEDC+dPsb/
	 5W87t1IOnhZVAu6Kxjh18Bj1JufTpUgs5vT3bbiYOwx/JUpaNYGguddkg976PbYLT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q2zTsdE2;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EAB606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 01:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15EAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q2zTsdE2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796086967; x=1827622967;
  h=date:from:to:cc:subject:message-id;
  bh=2Lbh5U76UzHrccxisxsAAAtUoZYm6hqFhwNWD+G9gQs=;
  b=Q2zTsdE22sGBH7cVI+Ea9gce0QIPTRqF2hqeHIuq7S2bb2912qwC8lTs
   AjQIBygWQe02ywVLaRuehbzuFRxurlNiILIVeEG8JjDHxGsUy0bAjRYat
   m+v7q80SS96qv4zmRg0dMcNDEOTsGWVjJyyhKh2TrIWaT8uCyQ4NfAFT6
   c8lyjL2AaNoOYni6ykypBUNwF8Pi/zZgSSJPpuXLPIBKs++/iyKXAfjQR
   3kvZA16RLFxQp+k66ADOpC99xJUG049CUJnGglPj4wcjJGzn2HfgCAG4n
   AIAu3CuPCbSz6G0IGhsBPuhHYbraYSx1HPw7+SDxjrpwFNrrCowh1Rutv
   Q==;
X-CSE-ConnectionGUID: dYJCjJsERnys/z5kvANJ+Q==
X-CSE-MsgGUID: WzN1D3fJRSuTG7rMBO9iFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5039097"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5039097"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 17:02:47 -0800
X-CSE-ConnectionGUID: F7Sor1lRSzG5mM341TPSTg==
X-CSE-MsgGUID: XZcybuPCQl+OYObYu6o3zQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13318784"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 30 Nov 2026 17:02:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYCGZ-000000001XK-3NhT;
	Tue, 01 Dec 2026 01:02:43 +0000
Date: Tue, 01 Dec 2026 02:02:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/clk/qcom/camcc-kaanapali.c:50:22: sparse: warning:
 decimal constant 2500000000 is between LONG_MAX and ULONG_MAX. For C99 that
 means long long, C90 compilers are very likely to produce unsigned long (and
 a warning) here
Message-ID: <20261201015608.gYSVyw2Y-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/clk/qcom/camcc-kaanapali.c:50:22: sparse: warning: decimal constant 2500000000 is between LONG_MAX and ULONG_MAX. For C99 that means long long, C90 compilers are very likely to produce unsigned long (and a warning) here"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Taniya Das <taniya.das@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Jingyi Wang <jingyi.wang@oss.qualcomm.com>
CC: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: 92aae35f667cd62359f5938e3259dc72e080e28c clk: qcom: camcc: Add support for camera clock controller for Kaanapali
date:   11 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 11 months ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201015608.gYSVyw2Y-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201015608.gYSVyw2Y-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 92aae35f667c ("clk: qcom: camcc: Add support for camera clock controller for Kaanapali")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201015608.gYSVyw2Y-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/qcom/camcc-kaanapali.c:50:22: sparse: warning: decimal constant 2500000000 is between LONG_MAX and ULONG_MAX. For C99 that means long long, C90 compilers are very likely to produce unsigned long (and a warning) here
>> drivers/clk/qcom/camcc-kaanapali.c:533:9: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:534:9: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:551:9: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:552:9: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:568:9: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:569:9: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:581:9: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:582:9: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:591:9: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:592:9: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:601:9: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:602:9: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:611:9: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:612:9: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:621:9: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:622:9: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:2386:10: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:2382:10: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:2398:10: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:2401:10: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:2411:10: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:2416:10: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:2424:10: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:2429:10: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:2437:10: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:2442:10: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:2450:10: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:2455:10: sparse:   also defined here
   drivers/clk/qcom/camcc-kaanapali.c:2640:9: sparse: warning: Initializer entry defined twice
   drivers/clk/qcom/camcc-kaanapali.c:2641:9: sparse:   also defined here

vim +50 drivers/clk/qcom/camcc-kaanapali.c

92aae35f667cd6 Taniya Das 2026-01-07  48  
92aae35f667cd6 Taniya Das 2026-01-07  49  static const struct pll_vco taycan_eko_t_vco[] = {
92aae35f667cd6 Taniya Das 2026-01-07 @50  	{ 249600000, 2500000000, 0 },
92aae35f667cd6 Taniya Das 2026-01-07  51  };
92aae35f667cd6 Taniya Das 2026-01-07  52  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
