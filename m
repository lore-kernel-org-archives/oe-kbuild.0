Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159700;
	b=qla5maiuEAuS54sc9cJ+v7q6Szkn9+9PuNHSJWsytGclAWRKHZ3+6gFGUmNi74UtdBG9
	 tOIpsGmm1U4z0SKYPD/5XmR+zVkOfZB1UUnAzsqwP8MYev42dYU7OzbpHUU4PUhHIl3lr
	 frnuj9zjA9KkRNiq3PntRN397Gg/hGzDGviXxv0LThTO139cXsI7zuVGy0uCIDkHh57lK
	 t6EqqAlPA0eV3etqQd7YvC0os70+DykPHv8E6+lnKjs6BV9F6HZKG6VegiCXt2uewUXFt
	 bbdWbHdv3NOuNwXh7KyXKxKeO+Dz7x2/jYZYH1DfHQ94gQk7M95w/ubJ49MrU6E6dmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159700;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ni+fIdJLrzjABgIBPLrpzJp8ERvbzU/FKQzSwg8Zr/s=;
	b=y0mTjipAYgVAC33uOFwQIkxvxEfrGtlFwDvYvA96RKlROyJhP0MIP/a05bm87+x2bZTi
	 ghU7r5e6qJ262BqYR0MbwP2TOEf0Be6ViVUqUkZ4AISeeyQyy+oT6yddWwwF5UFY7Um/x
	 e+KABWwKkl0uhJbGVx8IEO5VsBbJ7LbRy/DBF2RKtOJ0WzV7UNKStCTls3E7k/RDo8fLq
	 yZSRp0Jql13eBVKiZ7NyYwRRQxaOyW3J6aMIZUyH9GAXK9yAd6SOPy5kx52cMbjl3q7nj
	 8uMc/x+fSN9P/4JRyjWyFRW29i30IoWGOlDWjvZ/qXIAeMtq9JKknqexmNyoV/xUiIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZxplrD4d;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E16606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 21:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZxplrD4d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796159700; x=1827695700;
  h=date:from:to:cc:subject:message-id;
  bh=ni+fIdJLrzjABgIBPLrpzJp8ERvbzU/FKQzSwg8Zr/s=;
  b=ZxplrD4dfS2RAfEeQ5QP2l3ZjM3B8y25ta+oGRwEK1VubKXHlMPNUCq+
   hHe9RyTEEkXAy9JB1T35N2goqDp4zWL/1QVMBqVA6+avbhrStudFx+uK1
   ssmBV24ARg3hFWtf/+DU2X0uG6sF+CO2QuCHzdfmV620o1+9GGF8KVXZG
   XM5pl2GCx1KXXQQ0DcQqNXL5NZHx5ohLnKYI+wGbiLT2YVVW7p/652pif
   ear09EV5uszwvq6jB3NdV0o2Qb7P/j16+dhJELkNlpqJ1vVtIbP/vIIBQ
   mU2DfBIohDI3IWLxEWi+rPZ+p/E+cXGfgcx/5ERD90GFxRCfleVcq0SP0
   g==;
X-CSE-ConnectionGUID: +BZRSZtpSI+lvdIwLu+3Gg==
X-CSE-MsgGUID: dJxOngMJQKuGlwxIxysU7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4974688"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4974688"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 13:14:59 -0800
X-CSE-ConnectionGUID: 6rXP5LQKQ6CMiYcRp4VHEw==
X-CSE-MsgGUID: qSEIVfwJRiOrTxzWaWOUEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4783826"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Dec 2026 13:14:58 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYVBf-000000002Pm-1DKU;
	Tue, 01 Dec 2026 21:14:55 +0000
Date: Tue, 01 Dec 2026 22:14:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpu/drm/i915/gvt/handlers.c:491:14: sparse: error:
 Expected constant expression in case statement
Message-ID: <20261201221318.3HQJMqRz-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: drivers/gpu/drm/i915/gvt/handlers.c:491:14: sparse: error: Expected constant expression in case statement"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Yury Norov <ynorov@nvidia.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 09472f591aa0b72c2dd6c693f48b2d6fea66c7ba bitfield: wire __bf_shf to __builtin_ctzll
date:   7 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 7 months ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201221318.3HQJMqRz-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201221318.3HQJMqRz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 09472f591aa0 ("bitfield: wire __bf_shf to __builtin_ctzll")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201221318.3HQJMqRz-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/i915/gvt/handlers.c:491:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/handlers.c:494:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/handlers.c:497:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/handlers.c:500:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/handlers.c:519:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/handlers.c:520:14: sparse: error: Expected constant expression in case statement
--
>> drivers/gpu/drm/i915/gvt/dmabuf.c:278:22: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/dmabuf.c:281:22: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/dmabuf.c:285:22: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/dmabuf.c:289:22: sparse: error: Expected constant expression in case statement
--
>> drivers/gpu/drm/i915/gvt/fb_decoder.c:95:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:98:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:101:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:104:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:107:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:110:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:127:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:130:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:133:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:139:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:142:14: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:166:22: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:169:22: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:172:22: sparse: error: Expected constant expression in case statement
   drivers/gpu/drm/i915/gvt/fb_decoder.c:175:22: sparse: error: Expected constant expression in case statement

vim +491 drivers/gpu/drm/i915/gvt/handlers.c

04d348ae3f0aea Zhi Wang    2016-04-25  468  
6a4500c7b83f9e Colin Xu    2021-02-26  469  /*
6a4500c7b83f9e Colin Xu    2021-02-26  470   * Only PIPE_A is enabled in current vGPU display and PIPE_A is tied to
6a4500c7b83f9e Colin Xu    2021-02-26  471   *   TRANSCODER_A in HW. DDI/PORT could be PORT_x depends on
6a4500c7b83f9e Colin Xu    2021-02-26  472   *   setup_virtual_dp_monitor().
6a4500c7b83f9e Colin Xu    2021-02-26  473   * emulate_monitor_status_change() set up PLL for PORT_x as the initial enabled
6a4500c7b83f9e Colin Xu    2021-02-26  474   *   DPLL. Later guest driver may setup a different DPLLx when setting mode.
6a4500c7b83f9e Colin Xu    2021-02-26  475   * So the correct sequence to find DP stream clock is:
6a4500c7b83f9e Colin Xu    2021-02-26  476   *   Check TRANS_DDI_FUNC_CTL on TRANSCODER_A to get PORT_x.
6a4500c7b83f9e Colin Xu    2021-02-26  477   *   Check correct PLLx for PORT_x to get PLL frequency and DP bitrate.
6a4500c7b83f9e Colin Xu    2021-02-26  478   * Then Refresh rate then can be calculated based on follow equations:
6a4500c7b83f9e Colin Xu    2021-02-26  479   *   Pixel clock = h_total * v_total * refresh_rate
6a4500c7b83f9e Colin Xu    2021-02-26  480   *   stream clock = Pixel clock
6a4500c7b83f9e Colin Xu    2021-02-26  481   *   ls_clk = DP bitrate
6a4500c7b83f9e Colin Xu    2021-02-26  482   *   Link M/N = strm_clk / ls_clk
6a4500c7b83f9e Colin Xu    2021-02-26  483   */
6a4500c7b83f9e Colin Xu    2021-02-26  484  
6a4500c7b83f9e Colin Xu    2021-02-26  485  static u32 bdw_vgpu_get_dp_bitrate(struct intel_vgpu *vgpu, enum port port)
6a4500c7b83f9e Colin Xu    2021-02-26  486  {
6a4500c7b83f9e Colin Xu    2021-02-26  487  	u32 dp_br = 0;
6a4500c7b83f9e Colin Xu    2021-02-26  488  	u32 ddi_pll_sel = vgpu_vreg_t(vgpu, PORT_CLK_SEL(port));
6a4500c7b83f9e Colin Xu    2021-02-26  489  
6a4500c7b83f9e Colin Xu    2021-02-26  490  	switch (ddi_pll_sel) {
6a4500c7b83f9e Colin Xu    2021-02-26 @491  	case PORT_CLK_SEL_LCPLL_2700:
6a4500c7b83f9e Colin Xu    2021-02-26  492  		dp_br = 270000 * 2;
6a4500c7b83f9e Colin Xu    2021-02-26  493  		break;
6a4500c7b83f9e Colin Xu    2021-02-26  494  	case PORT_CLK_SEL_LCPLL_1350:
6a4500c7b83f9e Colin Xu    2021-02-26  495  		dp_br = 135000 * 2;
6a4500c7b83f9e Colin Xu    2021-02-26  496  		break;
6a4500c7b83f9e Colin Xu    2021-02-26  497  	case PORT_CLK_SEL_LCPLL_810:
6a4500c7b83f9e Colin Xu    2021-02-26  498  		dp_br = 81000 * 2;
6a4500c7b83f9e Colin Xu    2021-02-26  499  		break;
6a4500c7b83f9e Colin Xu    2021-02-26  500  	case PORT_CLK_SEL_SPLL:
6a4500c7b83f9e Colin Xu    2021-02-26  501  	{
6a4500c7b83f9e Colin Xu    2021-02-26  502  		switch (vgpu_vreg_t(vgpu, SPLL_CTL) & SPLL_FREQ_MASK) {
6a4500c7b83f9e Colin Xu    2021-02-26  503  		case SPLL_FREQ_810MHz:
6a4500c7b83f9e Colin Xu    2021-02-26  504  			dp_br = 81000 * 2;
6a4500c7b83f9e Colin Xu    2021-02-26  505  			break;
6a4500c7b83f9e Colin Xu    2021-02-26  506  		case SPLL_FREQ_1350MHz:
6a4500c7b83f9e Colin Xu    2021-02-26  507  			dp_br = 135000 * 2;
6a4500c7b83f9e Colin Xu    2021-02-26  508  			break;
6a4500c7b83f9e Colin Xu    2021-02-26  509  		case SPLL_FREQ_2700MHz:
6a4500c7b83f9e Colin Xu    2021-02-26  510  			dp_br = 270000 * 2;
6a4500c7b83f9e Colin Xu    2021-02-26  511  			break;
6a4500c7b83f9e Colin Xu    2021-02-26  512  		default:
6a4500c7b83f9e Colin Xu    2021-02-26  513  			gvt_dbg_dpy("vgpu-%d PORT_%c can't get freq from SPLL 0x%08x\n",
6a4500c7b83f9e Colin Xu    2021-02-26  514  				    vgpu->id, port_name(port), vgpu_vreg_t(vgpu, SPLL_CTL));
6a4500c7b83f9e Colin Xu    2021-02-26  515  			break;
6a4500c7b83f9e Colin Xu    2021-02-26  516  		}
6a4500c7b83f9e Colin Xu    2021-02-26  517  		break;
6a4500c7b83f9e Colin Xu    2021-02-26  518  	}
6a4500c7b83f9e Colin Xu    2021-02-26  519  	case PORT_CLK_SEL_WRPLL1:
6a4500c7b83f9e Colin Xu    2021-02-26  520  	case PORT_CLK_SEL_WRPLL2:
6a4500c7b83f9e Colin Xu    2021-02-26  521  	{
6a4500c7b83f9e Colin Xu    2021-02-26  522  		u32 wrpll_ctl;
6a4500c7b83f9e Colin Xu    2021-02-26  523  		int refclk, n, p, r;
6a4500c7b83f9e Colin Xu    2021-02-26  524  
6a4500c7b83f9e Colin Xu    2021-02-26  525  		if (ddi_pll_sel == PORT_CLK_SEL_WRPLL1)
6a4500c7b83f9e Colin Xu    2021-02-26  526  			wrpll_ctl = vgpu_vreg_t(vgpu, WRPLL_CTL(DPLL_ID_WRPLL1));
6a4500c7b83f9e Colin Xu    2021-02-26  527  		else
6a4500c7b83f9e Colin Xu    2021-02-26  528  			wrpll_ctl = vgpu_vreg_t(vgpu, WRPLL_CTL(DPLL_ID_WRPLL2));
6a4500c7b83f9e Colin Xu    2021-02-26  529  
6a4500c7b83f9e Colin Xu    2021-02-26  530  		switch (wrpll_ctl & WRPLL_REF_MASK) {
6a4500c7b83f9e Colin Xu    2021-02-26  531  		case WRPLL_REF_PCH_SSC:
da1d515eb1692e Jani Nikula 2025-03-21  532  			refclk = 135000;
6a4500c7b83f9e Colin Xu    2021-02-26  533  			break;
6a4500c7b83f9e Colin Xu    2021-02-26  534  		case WRPLL_REF_LCPLL:
6a4500c7b83f9e Colin Xu    2021-02-26  535  			refclk = 2700000;
6a4500c7b83f9e Colin Xu    2021-02-26  536  			break;
6a4500c7b83f9e Colin Xu    2021-02-26  537  		default:
6a4500c7b83f9e Colin Xu    2021-02-26  538  			gvt_dbg_dpy("vgpu-%d PORT_%c WRPLL can't get refclk 0x%08x\n",
6a4500c7b83f9e Colin Xu    2021-02-26  539  				    vgpu->id, port_name(port), wrpll_ctl);
6a4500c7b83f9e Colin Xu    2021-02-26  540  			goto out;
6a4500c7b83f9e Colin Xu    2021-02-26  541  		}
6a4500c7b83f9e Colin Xu    2021-02-26  542  
6a4500c7b83f9e Colin Xu    2021-02-26  543  		r = wrpll_ctl & WRPLL_DIVIDER_REF_MASK;
6a4500c7b83f9e Colin Xu    2021-02-26  544  		p = (wrpll_ctl & WRPLL_DIVIDER_POST_MASK) >> WRPLL_DIVIDER_POST_SHIFT;
6a4500c7b83f9e Colin Xu    2021-02-26  545  		n = (wrpll_ctl & WRPLL_DIVIDER_FB_MASK) >> WRPLL_DIVIDER_FB_SHIFT;
6a4500c7b83f9e Colin Xu    2021-02-26  546  
6a4500c7b83f9e Colin Xu    2021-02-26  547  		dp_br = (refclk * n / 10) / (p * r) * 2;
6a4500c7b83f9e Colin Xu    2021-02-26  548  		break;
6a4500c7b83f9e Colin Xu    2021-02-26  549  	}
6a4500c7b83f9e Colin Xu    2021-02-26  550  	default:
6a4500c7b83f9e Colin Xu    2021-02-26  551  		gvt_dbg_dpy("vgpu-%d PORT_%c has invalid clock select 0x%08x\n",
6a4500c7b83f9e Colin Xu    2021-02-26  552  			    vgpu->id, port_name(port), vgpu_vreg_t(vgpu, PORT_CLK_SEL(port)));
6a4500c7b83f9e Colin Xu    2021-02-26  553  		break;
6a4500c7b83f9e Colin Xu    2021-02-26  554  	}
6a4500c7b83f9e Colin Xu    2021-02-26  555  
6a4500c7b83f9e Colin Xu    2021-02-26  556  out:
6a4500c7b83f9e Colin Xu    2021-02-26  557  	return dp_br;
6a4500c7b83f9e Colin Xu    2021-02-26  558  }
6a4500c7b83f9e Colin Xu    2021-02-26  559  

:::::: The code at line 491 was first introduced by commit
:::::: 6a4500c7b83f9e4470dd20cf89f691abd132d090 drm/i915/gvt: Get accurate vGPU virtual display refresh rate from vreg

:::::: TO: Colin Xu <colin.xu@intel.com>
:::::: CC: Zhenyu Wang <zhenyuw@linux.intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
