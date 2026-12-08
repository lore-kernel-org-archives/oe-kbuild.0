Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689686;
	b=kewavi88ikE5iuBuOGW1Ivx8dcDWdZDd3wULUvxv+dTT19vusSjW+57ySmYMOW9Fu44a
	 EAcelEMhMWkvAmBBDW/uiZE3Zo/2+reNptILrBakYt3V9UOrhCCB4YGx+AsKo2MXI2Thk
	 ilm5lzRshuqfzsO6V5KeFKILyU/Jex0q3ez1RRsJvr/9CKqXL/mqdUicP9HeZ0mngLVns
	 JviZAbgE0sPLtz3Qgi5wYwmu9yPCfAGkmzs9bXfCXTSHMk+drnThzgp1WSYgEnhnUcP24
	 S8vF8xrQHDv2VYcYBk06CNOpKqm4bgvllRHTgX2ABa0PcivcREF/kzEqJPD8YrL3p5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689686;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CIQ9YwCnG+zENwGSdCjG2rfsckzEu28pwc5Z35yjXDs=;
	b=codeBGkBcU87GwM4k+8CAwZmGDPA77nqQ4cXdCDl8yClNqLifoxdveWcgAGjPLk9b9Wx
	 w+M2qH3arDv9nmhQEh6M+mwUo6gSz8QZPm/KKJbHZWoLqFtjxHVHWaoXTCxNhtuzwAlIR
	 H/8/YZ/+WqSG8gIkK2GLv2eaxkcv+eo6LG+mlnXuzRFhPT1GHKz3iL4fzArLLz3XUY8TF
	 swvAwXsLewc7JPe0gq9YG/C72pynAXJzHmTuXdsvkjEll5qgr+5dlUJnCrvQW3I1n4fAt
	 QK/TCAJIUsKGebEnTO32PTlNqefZA3rSicBOUC8WJPZihBIeDm7yls1RuYP0nO063Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="LAiCzC1/";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4B7606A32D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 00:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4B7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LAiCzC1/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796689685; x=1828225685;
  h=date:from:to:cc:subject:message-id;
  bh=CIQ9YwCnG+zENwGSdCjG2rfsckzEu28pwc5Z35yjXDs=;
  b=LAiCzC1/swuoDDONm6dfQGsaSiETTiA0MFC1dQjkT7pWL+PdkO/tnt6J
   kDyVZN1Bom87ygeHqvNy0/MO8FOjHsdMO934CRULuaO4J8iglYKJEPWMY
   vUmRnjGDN/QR9J1McI0Jh6zCTURwE/EsG1pmr5yrI239d5qOggsEaX6/0
   G8I87/smY4JWbtPrBjon6WqcYOiHfBeMOfJ28TQJFjP7f+vJzj+3OzAN8
   Oh8DTvT9nmnDNmori1RdpC1dsIO3t9/4msx8G8PRNXt8mtM58pamdfRj0
   L/0cJUVIftEjQz2vrDRh+YfHnbcRDXlp0QxxE6wOAWYeJi4ADxQ2XY2md
   A==;
X-CSE-ConnectionGUID: D7i87lGSQRWyivOfG688CA==
X-CSE-MsgGUID: tblCzNHSRuGj7Y4Ww0LkZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5628470"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5628470"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:28:04 -0800
X-CSE-ConnectionGUID: PGdBpRtHRKSt7rmtbrBjog==
X-CSE-MsgGUID: e07ZomlVTiayKPnGArKAlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14858293"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 07 Dec 2026 16:28:02 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaj3o-000000005iU-0eRJ;
	Tue, 08 Dec 2026 00:28:00 +0000
Date: Tue, 08 Dec 2026 01:27:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [linux-next:master 15621/17698]
 drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use
 && instead of &
Message-ID: <20261208012646.ggMZmHqE-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Arnav Kapoor <kapoorarnav43@gmail.com>
CC: Yury Norov <ynorov@nvidia.com>
CC: Andy Shevchenko <andriy.shevchenko@intel.com>
CC: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   065bc586f60ad077f3887e9d1ebf3b8b9600aecf
commit: 8dc73bdb517487b97d4bff911dbfcca0ffa1701d [15621/17698] bitfield: make FIELD_FIT() check the value, not the shifted value
:::::: branch date: 7 hours ago
:::::: commit date: 3 days ago
config: sparc-randconfig-2200-20261207 (https://download.01.org/0day-ci/archive/20261208/20261208012646.ggMZmHqE-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 14.4.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261208012646.ggMZmHqE-lkp@intel.com/

New smatch warnings:
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1008 vc6_hdmi_phy_init() warn: maybe use && instead of &

Old smatch warnings:
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1049 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1049 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1049 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1049 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1049 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1049 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1049 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1049 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1049 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1049 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1090 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1090 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1090 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1090 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1090 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1090 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1090 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1090 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1090 vc6_hdmi_phy_init() warn: maybe use && instead of &
drivers/gpu/drm/vc4/vc4_hdmi_phy.c:1090 vc6_hdmi_phy_init() warn: maybe use && instead of &

vim +1008 drivers/gpu/drm/vc4/vc4_hdmi_phy.c

0b1dbe82e051a6 Maxime Ripard 2024-10-25   951  
0b1dbe82e051a6 Maxime Ripard 2024-10-25   952  void vc6_hdmi_phy_init(struct vc4_hdmi *vc4_hdmi,
0b1dbe82e051a6 Maxime Ripard 2024-10-25   953  		       struct drm_connector_state *conn_state)
0b1dbe82e051a6 Maxime Ripard 2024-10-25   954  {
0b1dbe82e051a6 Maxime Ripard 2024-10-25   955  	const struct vc6_phy_lane_settings *chan0_settings;
0b1dbe82e051a6 Maxime Ripard 2024-10-25   956  	const struct vc6_phy_lane_settings *chan1_settings;
0b1dbe82e051a6 Maxime Ripard 2024-10-25   957  	const struct vc6_phy_lane_settings *chan2_settings;
0b1dbe82e051a6 Maxime Ripard 2024-10-25   958  	const struct vc6_phy_lane_settings *clock_settings;
0b1dbe82e051a6 Maxime Ripard 2024-10-25   959  	const struct vc4_hdmi_variant *variant = vc4_hdmi->variant;
0b1dbe82e051a6 Maxime Ripard 2024-10-25   960  	unsigned long long pixel_freq = conn_state->hdmi.tmds_char_rate;
0b1dbe82e051a6 Maxime Ripard 2024-10-25   961  	unsigned long long vco_freq;
0b1dbe82e051a6 Maxime Ripard 2024-10-25   962  	unsigned char word_sel;
0b1dbe82e051a6 Maxime Ripard 2024-10-25   963  	unsigned long flags;
0b1dbe82e051a6 Maxime Ripard 2024-10-25   964  	unsigned int vco_div;
0b1dbe82e051a6 Maxime Ripard 2024-10-25   965  
0b1dbe82e051a6 Maxime Ripard 2024-10-25   966  	vco_freq = vc6_phy_get_vco_freq(pixel_freq, &vco_div);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   967  
0b1dbe82e051a6 Maxime Ripard 2024-10-25   968  	spin_lock_irqsave(&vc4_hdmi->hw_lock, flags);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   969  
0b1dbe82e051a6 Maxime Ripard 2024-10-25   970  	vc6_hdmi_reset_phy(vc4_hdmi);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   971  
0b1dbe82e051a6 Maxime Ripard 2024-10-25   972  	HDMI_WRITE(HDMI_TX_PHY_PLL_MISC_0, 0x810c6000);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   973  	HDMI_WRITE(HDMI_TX_PHY_PLL_MISC_1, 0x00b8c451);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   974  	HDMI_WRITE(HDMI_TX_PHY_PLL_MISC_2, 0x46402e31);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   975  	HDMI_WRITE(HDMI_TX_PHY_PLL_MISC_3, 0x00b8c005);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   976  	HDMI_WRITE(HDMI_TX_PHY_PLL_MISC_4, 0x42410261);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   977  	HDMI_WRITE(HDMI_TX_PHY_PLL_MISC_5, 0xcc021001);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   978  	HDMI_WRITE(HDMI_TX_PHY_PLL_MISC_6, 0xc8301c80);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   979  	HDMI_WRITE(HDMI_TX_PHY_PLL_MISC_7, 0xb0804444);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   980  	HDMI_WRITE(HDMI_TX_PHY_PLL_MISC_8, 0xf80f8000);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   981  
0b1dbe82e051a6 Maxime Ripard 2024-10-25   982  	HDMI_WRITE(HDMI_TX_PHY_PLL_REFCLK,
0b1dbe82e051a6 Maxime Ripard 2024-10-25   983  		   VC6_HDMI_TX_PHY_PLL_REFCLK_REFCLK_SEL_CMOS |
0b1dbe82e051a6 Maxime Ripard 2024-10-25   984  		   VC4_SET_FIELD(54, VC6_HDMI_TX_PHY_PLL_REFCLK_REFFRQ));
0b1dbe82e051a6 Maxime Ripard 2024-10-25   985  
0b1dbe82e051a6 Maxime Ripard 2024-10-25   986  	HDMI_WRITE(HDMI_TX_PHY_RESET_CTL, 0x7f);
0b1dbe82e051a6 Maxime Ripard 2024-10-25   987  
0b1dbe82e051a6 Maxime Ripard 2024-10-25   988  	HDMI_WRITE(HDMI_RM_OFFSET,
0b1dbe82e051a6 Maxime Ripard 2024-10-25   989  		   VC4_HDMI_RM_OFFSET_ONLY |
0b1dbe82e051a6 Maxime Ripard 2024-10-25   990  		   VC4_SET_FIELD(phy_get_rm_offset(vco_freq),
0b1dbe82e051a6 Maxime Ripard 2024-10-25   991  				 VC4_HDMI_RM_OFFSET_OFFSET));
0b1dbe82e051a6 Maxime Ripard 2024-10-25   992  
0b1dbe82e051a6 Maxime Ripard 2024-10-25   993  	HDMI_WRITE(HDMI_TX_PHY_PLL_VCOCLK_DIV,
0b1dbe82e051a6 Maxime Ripard 2024-10-25   994  		   VC6_HDMI_TX_PHY_PLL_VCOCLK_DIV_VCODIV_EN |
0b1dbe82e051a6 Maxime Ripard 2024-10-25   995  		   VC4_SET_FIELD(vco_div,
0b1dbe82e051a6 Maxime Ripard 2024-10-25   996  				 VC6_HDMI_TX_PHY_PLL_VCOCLK_DIV_VCODIV));
0b1dbe82e051a6 Maxime Ripard 2024-10-25   997  
0b1dbe82e051a6 Maxime Ripard 2024-10-25   998  	HDMI_WRITE(HDMI_TX_PHY_PLL_CFG,
0b1dbe82e051a6 Maxime Ripard 2024-10-25   999  		   VC4_SET_FIELD(0, VC4_HDMI_TX_PHY_PLL_CFG_PDIV));
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1000  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1001  	HDMI_WRITE(HDMI_TX_PHY_PLL_POST_KDIV,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1002  		   VC4_SET_FIELD(2, VC6_HDMI_TX_PHY_PLL_POST_KDIV_CLK0_SEL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1003  		   VC4_SET_FIELD(1, VC6_HDMI_TX_PHY_PLL_POST_KDIV_KDIV));
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1004  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1005  	chan0_settings =
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1006  		vc6_phy_get_channel_settings(variant->phy_lane_mapping[PHY_LANE_0],
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1007  					     pixel_freq);
0b1dbe82e051a6 Maxime Ripard 2024-10-25 @1008  	HDMI_WRITE(HDMI_TX_PHY_CTL_0,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1009  		   VC4_SET_FIELD(chan0_settings->ext_current_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1010  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1011  		   VC4_SET_FIELD(chan0_settings->ffe_enable,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1012  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_ENABLE) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1013  		   VC4_SET_FIELD(chan0_settings->slew_rate_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1014  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_RATE_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1015  		   VC4_SET_FIELD(chan0_settings->ffe_post_tap_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1016  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_POST_TAP_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1017  		   VC4_SET_FIELD(chan0_settings->ldmos_bias_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1018  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_LDMOS_BIAS_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1019  		   VC4_SET_FIELD(chan0_settings->com_mode_ldmos_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1020  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_COM_MODE_LDMOS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1021  		   VC4_SET_FIELD(chan0_settings->edge_sel,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1022  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EDGE_SEL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1023  		   VC4_SET_FIELD(chan0_settings->ext_current_src_hs_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1024  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_SRC_HS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1025  		   VC4_SET_FIELD(chan0_settings->term_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1026  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_TERM_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1027  		   VC4_SET_FIELD(chan0_settings->ext_current_src_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1028  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_SRC_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1029  		   VC4_SET_FIELD(chan0_settings->int_current_src_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1030  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_SRC_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1031  		   VC4_SET_FIELD(chan0_settings->int_current_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1032  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1033  		   VC4_SET_FIELD(chan0_settings->int_current_src_hs_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1034  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_SRC_HS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1035  		   VC4_SET_FIELD(chan0_settings->main_tap_current_select,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1036  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_MAIN_TAP_CURRENT_SELECT) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1037  		   VC4_SET_FIELD(chan0_settings->post_tap_current_select,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1038  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_POST_TAP_CURRENT_SELECT) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1039  		   VC4_SET_FIELD(chan0_settings->slew_ctl_slow_loading,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1040  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_CTL_SLOW_LOADING) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1041  		   VC4_SET_FIELD(chan0_settings->slew_ctl_slow_driving,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1042  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_CTL_SLOW_DRIVING) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1043  		   VC4_SET_FIELD(chan0_settings->ffe_pre_tap_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1044  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_PRE_TAP_EN));
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1045  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1046  	chan1_settings =
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1047  		vc6_phy_get_channel_settings(variant->phy_lane_mapping[PHY_LANE_1],
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1048  					     pixel_freq);
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1049  	HDMI_WRITE(HDMI_TX_PHY_CTL_1,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1050  		   VC4_SET_FIELD(chan1_settings->ext_current_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1051  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1052  		   VC4_SET_FIELD(chan1_settings->ffe_enable,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1053  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_ENABLE) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1054  		   VC4_SET_FIELD(chan1_settings->slew_rate_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1055  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_RATE_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1056  		   VC4_SET_FIELD(chan1_settings->ffe_post_tap_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1057  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_POST_TAP_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1058  		   VC4_SET_FIELD(chan1_settings->ldmos_bias_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1059  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_LDMOS_BIAS_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1060  		   VC4_SET_FIELD(chan1_settings->com_mode_ldmos_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1061  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_COM_MODE_LDMOS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1062  		   VC4_SET_FIELD(chan1_settings->edge_sel,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1063  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EDGE_SEL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1064  		   VC4_SET_FIELD(chan1_settings->ext_current_src_hs_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1065  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_SRC_HS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1066  		   VC4_SET_FIELD(chan1_settings->term_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1067  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_TERM_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1068  		   VC4_SET_FIELD(chan1_settings->ext_current_src_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1069  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_SRC_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1070  		   VC4_SET_FIELD(chan1_settings->int_current_src_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1071  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_SRC_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1072  		   VC4_SET_FIELD(chan1_settings->int_current_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1073  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1074  		   VC4_SET_FIELD(chan1_settings->int_current_src_hs_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1075  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_SRC_HS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1076  		   VC4_SET_FIELD(chan1_settings->main_tap_current_select,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1077  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_MAIN_TAP_CURRENT_SELECT) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1078  		   VC4_SET_FIELD(chan1_settings->post_tap_current_select,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1079  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_POST_TAP_CURRENT_SELECT) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1080  		   VC4_SET_FIELD(chan1_settings->slew_ctl_slow_loading,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1081  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_CTL_SLOW_LOADING) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1082  		   VC4_SET_FIELD(chan1_settings->slew_ctl_slow_driving,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1083  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_CTL_SLOW_DRIVING) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1084  		   VC4_SET_FIELD(chan1_settings->ffe_pre_tap_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1085  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_PRE_TAP_EN));
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1086  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1087  	chan2_settings =
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1088  		vc6_phy_get_channel_settings(variant->phy_lane_mapping[PHY_LANE_2],
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1089  					     pixel_freq);
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1090  	HDMI_WRITE(HDMI_TX_PHY_CTL_2,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1091  		   VC4_SET_FIELD(chan2_settings->ext_current_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1092  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1093  		   VC4_SET_FIELD(chan2_settings->ffe_enable,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1094  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_ENABLE) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1095  		   VC4_SET_FIELD(chan2_settings->slew_rate_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1096  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_RATE_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1097  		   VC4_SET_FIELD(chan2_settings->ffe_post_tap_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1098  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_POST_TAP_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1099  		   VC4_SET_FIELD(chan2_settings->ldmos_bias_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1100  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_LDMOS_BIAS_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1101  		   VC4_SET_FIELD(chan2_settings->com_mode_ldmos_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1102  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_COM_MODE_LDMOS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1103  		   VC4_SET_FIELD(chan2_settings->edge_sel,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1104  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EDGE_SEL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1105  		   VC4_SET_FIELD(chan2_settings->ext_current_src_hs_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1106  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_SRC_HS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1107  		   VC4_SET_FIELD(chan2_settings->term_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1108  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_TERM_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1109  		   VC4_SET_FIELD(chan2_settings->ext_current_src_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1110  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_SRC_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1111  		   VC4_SET_FIELD(chan2_settings->int_current_src_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1112  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_SRC_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1113  		   VC4_SET_FIELD(chan2_settings->int_current_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1114  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1115  		   VC4_SET_FIELD(chan2_settings->int_current_src_hs_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1116  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_SRC_HS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1117  		   VC4_SET_FIELD(chan2_settings->main_tap_current_select,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1118  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_MAIN_TAP_CURRENT_SELECT) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1119  		   VC4_SET_FIELD(chan2_settings->post_tap_current_select,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1120  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_POST_TAP_CURRENT_SELECT) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1121  		   VC4_SET_FIELD(chan2_settings->slew_ctl_slow_loading,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1122  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_CTL_SLOW_LOADING) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1123  		   VC4_SET_FIELD(chan2_settings->slew_ctl_slow_driving,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1124  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_CTL_SLOW_DRIVING) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1125  		   VC4_SET_FIELD(chan2_settings->ffe_pre_tap_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1126  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_PRE_TAP_EN));
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1127  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1128  	clock_settings =
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1129  		vc6_phy_get_channel_settings(variant->phy_lane_mapping[PHY_LANE_CK],
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1130  					     pixel_freq);
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1131  	HDMI_WRITE(HDMI_TX_PHY_CTL_CK,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1132  		   VC4_SET_FIELD(clock_settings->ext_current_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1133  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1134  		   VC4_SET_FIELD(clock_settings->ffe_enable,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1135  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_ENABLE) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1136  		   VC4_SET_FIELD(clock_settings->slew_rate_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1137  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_RATE_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1138  		   VC4_SET_FIELD(clock_settings->ffe_post_tap_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1139  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_POST_TAP_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1140  		   VC4_SET_FIELD(clock_settings->ldmos_bias_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1141  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_LDMOS_BIAS_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1142  		   VC4_SET_FIELD(clock_settings->com_mode_ldmos_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1143  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_COM_MODE_LDMOS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1144  		   VC4_SET_FIELD(clock_settings->edge_sel,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1145  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EDGE_SEL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1146  		   VC4_SET_FIELD(clock_settings->ext_current_src_hs_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1147  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_SRC_HS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1148  		   VC4_SET_FIELD(clock_settings->term_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1149  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_TERM_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1150  		   VC4_SET_FIELD(clock_settings->ext_current_src_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1151  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_EXT_CURRENT_SRC_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1152  		   VC4_SET_FIELD(clock_settings->int_current_src_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1153  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_SRC_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1154  		   VC4_SET_FIELD(clock_settings->int_current_ctl,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1155  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1156  		   VC4_SET_FIELD(clock_settings->int_current_src_hs_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1157  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_INT_CURRENT_SRC_HS_EN) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1158  		   VC4_SET_FIELD(clock_settings->main_tap_current_select,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1159  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_MAIN_TAP_CURRENT_SELECT) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1160  		   VC4_SET_FIELD(clock_settings->post_tap_current_select,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1161  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_POST_TAP_CURRENT_SELECT) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1162  		   VC4_SET_FIELD(clock_settings->slew_ctl_slow_loading,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1163  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_CTL_SLOW_LOADING) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1164  		   VC4_SET_FIELD(clock_settings->slew_ctl_slow_driving,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1165  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_SLEW_CTL_SLOW_DRIVING) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1166  		   VC4_SET_FIELD(clock_settings->ffe_pre_tap_en,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1167  				 VC6_HDMI_TX_PHY_HDMI_CTRL_CHX_FFE_PRE_TAP_EN));
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1168  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1169  	if (pixel_freq >= 340000000)
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1170  		word_sel = 3;
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1171  	else
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1172  		word_sel = 0;
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1173  	HDMI_WRITE(HDMI_TX_PHY_TMDS_CLK_WORD_SEL, word_sel);
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1174  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1175  	HDMI_WRITE(HDMI_TX_PHY_POWERUP_CTL,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1176  		   VC6_HDMI_TX_PHY_HDMI_POWERUP_CTL_BG_PWRUP |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1177  		   VC6_HDMI_TX_PHY_HDMI_POWERUP_CTL_LDO_PWRUP |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1178  		   VC6_HDMI_TX_PHY_HDMI_POWERUP_CTL_BIAS_PWRUP |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1179  		   VC6_HDMI_TX_PHY_HDMI_POWERUP_CTL_TX_CK_PWRUP |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1180  		   VC6_HDMI_TX_PHY_HDMI_POWERUP_CTL_TX_2_PWRUP |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1181  		   VC6_HDMI_TX_PHY_HDMI_POWERUP_CTL_TX_1_PWRUP |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1182  		   VC6_HDMI_TX_PHY_HDMI_POWERUP_CTL_TX_0_PWRUP);
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1183  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1184  	HDMI_WRITE(HDMI_TX_PHY_PLL_POWERUP_CTL,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1185  		   VC6_HDMI_TX_PHY_PLL_POWERUP_CTL_PLL_PWRUP);
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1186  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1187  	HDMI_WRITE(HDMI_TX_PHY_PLL_RESET_CTL,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1188  		   HDMI_READ(HDMI_TX_PHY_PLL_RESET_CTL) &
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1189  		   ~VC6_HDMI_TX_PHY_PLL_RESET_CTL_PLL_RESETB);
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1190  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1191  	HDMI_WRITE(HDMI_TX_PHY_PLL_RESET_CTL,
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1192  		   HDMI_READ(HDMI_TX_PHY_PLL_RESET_CTL) |
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1193  		   VC6_HDMI_TX_PHY_PLL_RESET_CTL_PLL_RESETB);
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1194  
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1195  	spin_unlock_irqrestore(&vc4_hdmi->hw_lock, flags);
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1196  }
0b1dbe82e051a6 Maxime Ripard 2024-10-25  1197  

:::::: The code at line 1008 was first introduced by commit
:::::: 0b1dbe82e051a6c0e360429a45fb3d8f52d57f7c drm/vc4: hdmi: Add support for BCM2712 HDMI controllers

:::::: TO: Maxime Ripard <mripard@kernel.org>
:::::: CC: Dave Stevenson <dave.stevenson@raspberrypi.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
