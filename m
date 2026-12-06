Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=AmmOoFVygVIat5aAVs8/nYlZ/l/yiS/UpCY+BmxIMIpOIpeM7hEv028DRhESM42VhY8x
	 /fLg0/4AJbwdi4k3dMMPZlYIbNoVTaQU8zjf94mrDn6ri/oJSO62mOczHMPZfkIPUEFIB
	 QiP7CC0aZeyNeZGDqPdbK3L+SzYXsTGQpm8IIwD3pPWFS0WRuC4Ve0JKVHVGcaiDs+rJ/
	 lQsvI/o5jjGW7o2f9NK50N/4DdsZ2SGs2y9NTAP8BYnsylrPio6Uawha6waSZXKdy0YES
	 WcfU4LLtmV09gKD5QnhAeGE4JfMYlz1Wvk/lqkL4WePhcTBArke607lemHX+J43McYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=b4PrXKYuix4Ivj5g3Mg8jKFxnaRDXL7dPOJy7/Q1YZ0=;
	b=km3gC7Y7YFhIcHx8u/ZiLMQMQRaBgxDU+A/u4UHLWpJGT31Azpdw3r7NtTyj3NwMjuCo
	 hGdyZQhAc36AYjq2bb90FO5dYYLodV01A6kLxK5pHt43YyLMv1RWI5M6JxOdilOJfD5y4
	 k4P67lDkE0T+Qrwu3myOA9Wm9zBqWdrhTvuiA81+81k75VnJl3AcL4UtXLU3Sh0VBEK5V
	 ZdvmzQ3LsYxYppRoiU1ySob/dwTTbIGbf85tT+pquQs3tEpBmoH8FGRgyR6fv50l7XHlX
	 VwXkupm89iObIq11xCwVMEgJ5W2ZLPma1PeGYBN8hCVAqHevifQ4ddQmTK/uJnDzvCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PGE9WNaC;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB800606A337
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB800606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PGE9WNaC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556476; x=1828092476;
  h=date:from:to:cc:subject:message-id;
  bh=b4PrXKYuix4Ivj5g3Mg8jKFxnaRDXL7dPOJy7/Q1YZ0=;
  b=PGE9WNaCq9PZ4lD+cLY/GbEjmOWMKwIknqE782OmDG5AkPmiTr85+LgT
   VuK+kSH2UqO1CTPFoLB/mpEpnuKstGr244kgD8jp9Bf7jHPFVaUqrZJGA
   JHETWEvq9FdoUmhgk3c/Cr0SweUkAS1OpPGnIcAZqPvomJzoC/OtXXbeV
   x5rEqzxZsajU5Rz4WBJX6KRGmZEqf1bke/Wwfpbpz1xQXqINdEpmcw+Ly
   6QVAXr1BWHaTstzyUnUlug5fyAoS+bdoYknbY0cMiUTlVBHI+WjQWZVkX
   D/5eVDQklxI4/LuxwREkoeWjk57jSiygMmZMyb7zkH2OfXEFOl36XXyQR
   Q==;
X-CSE-ConnectionGUID: fVnB4huYTvyQ/o39+2kyYg==
X-CSE-MsgGUID: K3FFEPusS3uXmozQAkkipw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384237"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384237"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: z+cX0E4PT5GE6V1XDWKgkw==
X-CSE-MsgGUID: HujK1oSRS/ePNsZmr2dpgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498742"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004tL-2mMS;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 10851/15362] include/linux/clk.h:1239:
 undefined reference to `clk_set_rate_range'
Message-ID: <20261204094159.dLbRDDa4-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
CC: "Bryan O'Donoghue" <bod@kernel.org>
CC: Loic Poulain <loic.poulain@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: b3c9799138d8b822b49fee12dce25a6a605ffb5c [10851/15362] media: qcom: camss: share VFE clock sources by the highest rate
:::::: branch date: 13 hours ago
:::::: commit date: 7 days ago
config: m68k-randconfig-r2107-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204094159.dLbRDDa4-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204094159.dLbRDDa4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204094159.dLbRDDa4-lkp@intel.com/

All errors (new ones prefixed by >>):

   m68k-linux-ld: drivers/media/i2c/tc358746.o: in function `tc358746_setup_mclk_provider':
   drivers/media/i2c/tc358746.c:1278: undefined reference to `devm_clk_hw_register'
   m68k-linux-ld: drivers/media/platform/qcom/camss/camss-vfe.o: in function `clk_drop_range':
>> include/linux/clk.h:1239: undefined reference to `clk_set_rate_range'
   m68k-linux-ld: drivers/media/platform/qcom/camss/camss-vfe.o: in function `vfe_set_clock_rates':
>> drivers/media/platform/qcom/camss/camss-vfe.c:1040: undefined reference to `clk_set_rate_range'


vim +1239 include/linux/clk.h

3c48d86cc95930 Bjorn Andersson 2017-07-12  1230  
c97448437847bd Maxime Ripard   2022-02-25  1231  /**
c97448437847bd Maxime Ripard   2022-02-25  1232   * clk_drop_range - Reset any range set on that clock
c97448437847bd Maxime Ripard   2022-02-25  1233   * @clk: clock source
c97448437847bd Maxime Ripard   2022-02-25  1234   *
c97448437847bd Maxime Ripard   2022-02-25  1235   * Returns success (0) or negative errno.
c97448437847bd Maxime Ripard   2022-02-25  1236   */
c97448437847bd Maxime Ripard   2022-02-25  1237  static inline int clk_drop_range(struct clk *clk)
c97448437847bd Maxime Ripard   2022-02-25  1238  {
c97448437847bd Maxime Ripard   2022-02-25 @1239  	return clk_set_rate_range(clk, 0, ULONG_MAX);
c97448437847bd Maxime Ripard   2022-02-25  1240  }
c97448437847bd Maxime Ripard   2022-02-25  1241  

:::::: The code at line 1239 was first introduced by commit
:::::: c97448437847bd76116b3a077e44808e946bb1ae clk: Add clk_drop_range

:::::: TO: Maxime Ripard <maxime@cerno.tech>
:::::: CC: Stephen Boyd <sboyd@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
