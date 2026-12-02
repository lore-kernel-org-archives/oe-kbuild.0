Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186747;
	b=JroAMk4vFZy4oKUKxsxYOwY//DywxQ1SvYU8NnrOTK/ULpJQGmPgNYj4dxaWCshJhYmP
	 NuJ/yb7h7+VoNM2bzuBFZ06kJuq8qlUkWDu+NyN1po3ovPyEM7QsIH0k2P8OA4WAge1+V
	 /7teR3nCjyx3cmkCbhoLHRYXgcm3JSizJ5UxLm7ZNY6kctnc99FHc2cNhCg9J+NgUpucL
	 jwTVBc9wz1SgzCIkWYRwxA8IZ+k4bQVxeZyBaRtMst0MUM0ZaWRq61FRu/e8aEnXdLN1t
	 felnZyTvKkJXHnPMBjwZuyeMOJ6lsgfqK6lIzTqSMWWE+3Uq6m31oJHykBX6S7KxzDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186747;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=x4i0iHia7yV6pjRRZ+4o2ozE2pMsW3uDS9OwClt2Bro=;
	b=JqRoz/2IFR8UJxCPUSDQDaioON9LSNOgtBhC1gfQYkrAkSpzgcb46LhHlfDpJUvlNabd
	 Q2DkRKaDiF30YR1lyBrI+50OaKwc7TZ0zew5D5O6QI0MZKOVG2QhpEstY49cvEwDKXmJB
	 rZxuaQYvl8UYE4q9KcPRa/5cq/8LCFF2h7slutU/cx1tnf1k6UTX8VrMzq8FjOgaQNMOR
	 771kxyFRLC0CWs5KfpWPdycWUb1XFX21LUd26RE26t2aDNNf7BXOWTdKf71FXv5wEunLa
	 uywvYtiqqVcjv5gni2bD4adSmJue/UN/33CKd0sc7rVESR8fMdEU+M/2Ht2rzWmTM+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NYWID4Qq;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE96A606A329
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 04:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE96A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NYWID4Qq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796186747; x=1827722747;
  h=date:from:to:cc:subject:message-id;
  bh=x4i0iHia7yV6pjRRZ+4o2ozE2pMsW3uDS9OwClt2Bro=;
  b=NYWID4Qqa/3OM8XrOYTPaDc0a77h19bokUiEM0cPK0MWWm4GIXc4IpDz
   IqkUKw886+uKbfGB6Qj89678IaHeJiimHlFZjx2dxhKn6gw7TzPpbVnWH
   cF9ze29RWKy0Hk8D/FvqjHM1iPDL4erhmDsZQA0ni70SP5iG+L8hHsOJK
   jFZkmyB+pHtqhRW5aFLhBriz90w9/WZyOvwExRLVgnJWxBErW6IPPN7vB
   47cxWAYqzRmMO++NAtZe1fpzAOeICZRMtatX4W98ZJcwDNMuD+m4NJGTq
   iMD5Nr1I3KD/zwrkI/6kXrqAjX0nuhsUiihfLdhG9bKSDRwemBf6V4DkZ
   Q==;
X-CSE-ConnectionGUID: KsL0lXIkR9GzW3jGMcH3Sw==
X-CSE-MsgGUID: qyX6ORZ+Ro2+nqHE+bsjnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5030932"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5030932"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:45:46 -0800
X-CSE-ConnectionGUID: f/4jwy2dTcy/I5yYANunYw==
X-CSE-MsgGUID: NubZd2BHRM2eZZ2K91R6eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15048112"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 01 Dec 2026 20:45:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYcDu-000000002lq-3tW4;
	Wed, 02 Dec 2026 04:45:42 +0000
Date: Wed, 02 Dec 2026 05:45:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: sound/soc/codecs/tas675x.c:933:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261202054040.7pZiyJU1-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: sound/soc/codecs/tas675x.c:933:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Sen Wang <sen@ti.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 133c81f84471f47dadf03d0505d4c308b227a736 ASoC: codecs: Add TAS67524 quad-channel audio amplifier driver
date:   7 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 7 months ago
config: i386-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202054040.7pZiyJU1-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202054040.7pZiyJU1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 133c81f84471 ("ASoC: codecs: Add TAS67524 quad-channel audio amplifier driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202054040.7pZiyJU1-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/codecs/tas675x.c:933:9: sparse: warning: Initializer entry defined twice
   sound/soc/codecs/tas675x.c:936:9: sparse:   also defined here
   sound/soc/codecs/tas675x.c:2168:9: sparse: warning: Initializer entry defined twice
   sound/soc/codecs/tas675x.c:2169:9: sparse:   also defined here

vim +933 sound/soc/codecs/tas675x.c

133c81f84471f47 Sen Wang 2026-04-16  826  
133c81f84471f47 Sen Wang 2026-04-16  827  static SOC_ENUM_SINGLE_DECL(tas675x_ch1_mute_time_enum,
133c81f84471f47 Sen Wang 2026-04-16  828  			    TAS675X_AUTO_MUTE_TIMING_CH1_CH2_REG, 4,
133c81f84471f47 Sen Wang 2026-04-16  829  			    tas675x_auto_mute_time_texts);
133c81f84471f47 Sen Wang 2026-04-16  830  static SOC_ENUM_SINGLE_DECL(tas675x_ch2_mute_time_enum,
133c81f84471f47 Sen Wang 2026-04-16  831  			    TAS675X_AUTO_MUTE_TIMING_CH1_CH2_REG, 0,
133c81f84471f47 Sen Wang 2026-04-16  832  			    tas675x_auto_mute_time_texts);
133c81f84471f47 Sen Wang 2026-04-16  833  static SOC_ENUM_SINGLE_DECL(tas675x_ch3_mute_time_enum,
133c81f84471f47 Sen Wang 2026-04-16  834  			    TAS675X_AUTO_MUTE_TIMING_CH3_CH4_REG, 4,
133c81f84471f47 Sen Wang 2026-04-16  835  			    tas675x_auto_mute_time_texts);
133c81f84471f47 Sen Wang 2026-04-16  836  static SOC_ENUM_SINGLE_DECL(tas675x_ch4_mute_time_enum,
133c81f84471f47 Sen Wang 2026-04-16  837  			    TAS675X_AUTO_MUTE_TIMING_CH3_CH4_REG, 0,
133c81f84471f47 Sen Wang 2026-04-16  838  			    tas675x_auto_mute_time_texts);
133c81f84471f47 Sen Wang 2026-04-16  839  
133c81f84471f47 Sen Wang 2026-04-16  840  /*
133c81f84471f47 Sen Wang 2026-04-16  841   * ALSA Mixer Controls
133c81f84471f47 Sen Wang 2026-04-16  842   *
133c81f84471f47 Sen Wang 2026-04-16  843   * For detailed documentation of each control see:
133c81f84471f47 Sen Wang 2026-04-16  844   * Documentation/sound/codecs/tas675x.rst
133c81f84471f47 Sen Wang 2026-04-16  845   */
133c81f84471f47 Sen Wang 2026-04-16  846  static const struct snd_kcontrol_new tas675x_snd_controls[] = {
133c81f84471f47 Sen Wang 2026-04-16  847  	/* Volume & Gain Control */
133c81f84471f47 Sen Wang 2026-04-16  848  	SOC_DOUBLE_R_TLV("Analog Playback Volume", TAS675X_ANALOG_GAIN_CH1_CH2_REG,
133c81f84471f47 Sen Wang 2026-04-16  849  			 TAS675X_ANALOG_GAIN_CH3_CH4_REG, 1, 0x1F, 1, tas675x_ana_gain_tlv),
133c81f84471f47 Sen Wang 2026-04-16  850  	SOC_ENUM("Analog Gain Ramp Step", tas675x_ana_ramp_enum),
133c81f84471f47 Sen Wang 2026-04-16  851  	SOC_SINGLE_RANGE_TLV("CH1 Digital Playback Volume",
133c81f84471f47 Sen Wang 2026-04-16  852  			     TAS675X_DIG_VOL_CH1_REG, 0, 0x30, 0xFF, 1,
133c81f84471f47 Sen Wang 2026-04-16  853  			     tas675x_dig_vol_tlv),
133c81f84471f47 Sen Wang 2026-04-16  854  	SOC_SINGLE_RANGE_TLV("CH2 Digital Playback Volume",
133c81f84471f47 Sen Wang 2026-04-16  855  			     TAS675X_DIG_VOL_CH2_REG, 0, 0x30, 0xFF, 1,
133c81f84471f47 Sen Wang 2026-04-16  856  			     tas675x_dig_vol_tlv),
133c81f84471f47 Sen Wang 2026-04-16  857  	SOC_SINGLE_RANGE_TLV("CH3 Digital Playback Volume",
133c81f84471f47 Sen Wang 2026-04-16  858  			     TAS675X_DIG_VOL_CH3_REG, 0, 0x30, 0xFF, 1,
133c81f84471f47 Sen Wang 2026-04-16  859  			     tas675x_dig_vol_tlv),
133c81f84471f47 Sen Wang 2026-04-16  860  	SOC_SINGLE_RANGE_TLV("CH4 Digital Playback Volume",
133c81f84471f47 Sen Wang 2026-04-16  861  			     TAS675X_DIG_VOL_CH4_REG, 0, 0x30, 0xFF, 1,
133c81f84471f47 Sen Wang 2026-04-16  862  			     tas675x_dig_vol_tlv),
133c81f84471f47 Sen Wang 2026-04-16  863  	SOC_ENUM("Volume Ramp Down Rate", tas675x_ramp_down_rate_enum),
133c81f84471f47 Sen Wang 2026-04-16  864  	SOC_ENUM("Volume Ramp Down Step", tas675x_ramp_down_step_enum),
133c81f84471f47 Sen Wang 2026-04-16  865  	SOC_ENUM("Volume Ramp Up Rate", tas675x_ramp_up_rate_enum),
133c81f84471f47 Sen Wang 2026-04-16  866  	SOC_ENUM("Volume Ramp Up Step", tas675x_ramp_up_step_enum),
133c81f84471f47 Sen Wang 2026-04-16  867  	SOC_ENUM("CH1/2 Volume Combine", tas675x_vol_combine_ch12_enum),
133c81f84471f47 Sen Wang 2026-04-16  868  	SOC_ENUM("CH3/4 Volume Combine", tas675x_vol_combine_ch34_enum),
133c81f84471f47 Sen Wang 2026-04-16  869  
133c81f84471f47 Sen Wang 2026-04-16  870  	/* Auto Mute & Silence Detection */
133c81f84471f47 Sen Wang 2026-04-16  871  	SOC_SINGLE("CH1 Auto Mute Switch", TAS675X_AUTO_MUTE_EN_REG, 0, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  872  	SOC_SINGLE("CH2 Auto Mute Switch", TAS675X_AUTO_MUTE_EN_REG, 1, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  873  	SOC_SINGLE("CH3 Auto Mute Switch", TAS675X_AUTO_MUTE_EN_REG, 2, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  874  	SOC_SINGLE("CH4 Auto Mute Switch", TAS675X_AUTO_MUTE_EN_REG, 3, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  875  	SOC_SINGLE("Auto Mute Combine Switch", TAS675X_AUTO_MUTE_EN_REG, 4, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  876  	SOC_ENUM("CH1 Auto Mute Time", tas675x_ch1_mute_time_enum),
133c81f84471f47 Sen Wang 2026-04-16  877  	SOC_ENUM("CH2 Auto Mute Time", tas675x_ch2_mute_time_enum),
133c81f84471f47 Sen Wang 2026-04-16  878  	SOC_ENUM("CH3 Auto Mute Time", tas675x_ch3_mute_time_enum),
133c81f84471f47 Sen Wang 2026-04-16  879  	SOC_ENUM("CH4 Auto Mute Time", tas675x_ch4_mute_time_enum),
133c81f84471f47 Sen Wang 2026-04-16  880  
133c81f84471f47 Sen Wang 2026-04-16  881  	/* Clock & EMI Management */
133c81f84471f47 Sen Wang 2026-04-16  882  	SOC_ENUM("Spread Spectrum Mode", tas675x_ss_enum),
133c81f84471f47 Sen Wang 2026-04-16  883  	SOC_ENUM("SS Triangle Range", tas675x_ss_tri_range_enum),
133c81f84471f47 Sen Wang 2026-04-16  884  	SOC_ENUM("SS Random Range", tas675x_ss_rdm_range_enum),
133c81f84471f47 Sen Wang 2026-04-16  885  	SOC_ENUM("SS Random Dwell Range", tas675x_ss_rdm_dwell_enum),
133c81f84471f47 Sen Wang 2026-04-16  886  	SOC_SINGLE("SS Triangle Dwell Min", TAS675X_SS_DWELL_CTRL_REG, 4, 15, 0),
133c81f84471f47 Sen Wang 2026-04-16  887  	SOC_SINGLE("SS Triangle Dwell Max", TAS675X_SS_DWELL_CTRL_REG, 0, 15, 0),
133c81f84471f47 Sen Wang 2026-04-16  888  
133c81f84471f47 Sen Wang 2026-04-16  889  	/* Hardware Protection */
133c81f84471f47 Sen Wang 2026-04-16  890  	SOC_SINGLE("OTSD Auto Recovery Switch", TAS675X_OTSD_RECOVERY_EN_REG, 1, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  891  	SOC_ENUM("Overcurrent Limit Level", tas675x_oc_limit_enum),
133c81f84471f47 Sen Wang 2026-04-16  892  	SOC_ENUM("CH1 OTW Threshold", tas675x_ch1_otw_enum),
133c81f84471f47 Sen Wang 2026-04-16  893  	SOC_ENUM("CH2 OTW Threshold", tas675x_ch2_otw_enum),
133c81f84471f47 Sen Wang 2026-04-16  894  	SOC_ENUM("CH3 OTW Threshold", tas675x_ch3_otw_enum),
133c81f84471f47 Sen Wang 2026-04-16  895  	SOC_ENUM("CH4 OTW Threshold", tas675x_ch4_otw_enum),
133c81f84471f47 Sen Wang 2026-04-16  896  
133c81f84471f47 Sen Wang 2026-04-16  897  	/* DSP Signal Path & Mode */
133c81f84471f47 Sen Wang 2026-04-16  898  	SOC_ENUM("DSP Signal Path Mode", tas675x_dsp_mode_enum),
133c81f84471f47 Sen Wang 2026-04-16  899  
133c81f84471f47 Sen Wang 2026-04-16  900  	/* DC Load Diagnostics */
133c81f84471f47 Sen Wang 2026-04-16  901  	{
133c81f84471f47 Sen Wang 2026-04-16  902  		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
133c81f84471f47 Sen Wang 2026-04-16  903  		.name = "DC LDG Trigger",
133c81f84471f47 Sen Wang 2026-04-16  904  		.access = SNDRV_CTL_ELEM_ACCESS_WRITE,
133c81f84471f47 Sen Wang 2026-04-16  905  		.info = snd_ctl_boolean_mono_info,
133c81f84471f47 Sen Wang 2026-04-16  906  		.put = tas675x_set_dcldg_trigger,
133c81f84471f47 Sen Wang 2026-04-16  907  	},
133c81f84471f47 Sen Wang 2026-04-16  908  	SOC_SINGLE("DC LDG Auto Diagnostics Switch", TAS675X_DC_LDG_CTRL_REG, 0, 1, 1),
133c81f84471f47 Sen Wang 2026-04-16  909  	SOC_SINGLE("CH1 LO LDG Switch", TAS675X_DC_LDG_LO_CTRL_REG, 3, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  910  	SOC_SINGLE("CH2 LO LDG Switch", TAS675X_DC_LDG_LO_CTRL_REG, 2, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  911  	SOC_SINGLE("CH3 LO LDG Switch", TAS675X_DC_LDG_LO_CTRL_REG, 1, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  912  	SOC_SINGLE("CH4 LO LDG Switch", TAS675X_DC_LDG_LO_CTRL_REG, 0, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  913  	SOC_ENUM("DC LDG SLOL Ramp Time", tas675x_dc_slol_ramp_enum),
133c81f84471f47 Sen Wang 2026-04-16  914  	SOC_ENUM("DC LDG SLOL Settling Time", tas675x_dc_slol_settling_enum),
133c81f84471f47 Sen Wang 2026-04-16  915  	SOC_ENUM("DC LDG S2PG Ramp Time", tas675x_dc_s2pg_ramp_enum),
133c81f84471f47 Sen Wang 2026-04-16  916  	SOC_ENUM("DC LDG S2PG Settling Time", tas675x_dc_s2pg_settling_enum),
133c81f84471f47 Sen Wang 2026-04-16  917  	SOC_ENUM("CH1 DC LDG SL Threshold", tas675x_ch1_dc_ldg_sl_enum),
133c81f84471f47 Sen Wang 2026-04-16  918  	SOC_ENUM("CH2 DC LDG SL Threshold", tas675x_ch2_dc_ldg_sl_enum),
133c81f84471f47 Sen Wang 2026-04-16  919  	SOC_ENUM("CH3 DC LDG SL Threshold", tas675x_ch3_dc_ldg_sl_enum),
133c81f84471f47 Sen Wang 2026-04-16  920  	SOC_ENUM("CH4 DC LDG SL Threshold", tas675x_ch4_dc_ldg_sl_enum),
133c81f84471f47 Sen Wang 2026-04-16  921  	SOC_SINGLE_RO("DC LDG Result", TAS675X_DC_LDG_RESULT_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  922  	SOC_SINGLE_RO("CH1 DC LDG Report", TAS675X_DC_LDG_REPORT_CH1_CH2_REG, 4, 0x0F),
133c81f84471f47 Sen Wang 2026-04-16  923  	SOC_SINGLE_RO("CH2 DC LDG Report", TAS675X_DC_LDG_REPORT_CH1_CH2_REG, 0, 0x0F),
133c81f84471f47 Sen Wang 2026-04-16  924  	SOC_SINGLE_RO("CH3 DC LDG Report", TAS675X_DC_LDG_REPORT_CH3_CH4_REG, 4, 0x0F),
133c81f84471f47 Sen Wang 2026-04-16  925  	SOC_SINGLE_RO("CH4 DC LDG Report", TAS675X_DC_LDG_REPORT_CH3_CH4_REG, 0, 0x0F),
133c81f84471f47 Sen Wang 2026-04-16  926  	SOC_SINGLE_RO("CH1 LO LDG Report", TAS675X_DC_LDG_RESULT_REG, 7, 1),
133c81f84471f47 Sen Wang 2026-04-16  927  	SOC_SINGLE_RO("CH2 LO LDG Report", TAS675X_DC_LDG_RESULT_REG, 6, 1),
133c81f84471f47 Sen Wang 2026-04-16  928  	SOC_SINGLE_RO("CH3 LO LDG Report", TAS675X_DC_LDG_RESULT_REG, 5, 1),
133c81f84471f47 Sen Wang 2026-04-16  929  	SOC_SINGLE_RO("CH4 LO LDG Report", TAS675X_DC_LDG_RESULT_REG, 4, 1),
133c81f84471f47 Sen Wang 2026-04-16  930  	SOC_DC_RESIST_RO("CH1 DC Resistance", TAS675X_CH1_DC_LDG_DCR_LSB_REG),
133c81f84471f47 Sen Wang 2026-04-16  931  	SOC_DC_RESIST_RO("CH2 DC Resistance", TAS675X_CH2_DC_LDG_DCR_LSB_REG),
133c81f84471f47 Sen Wang 2026-04-16  932  	SOC_DC_RESIST_RO("CH3 DC Resistance", TAS675X_CH3_DC_LDG_DCR_LSB_REG),
133c81f84471f47 Sen Wang 2026-04-16 @933  	SOC_DC_RESIST_RO("CH4 DC Resistance", TAS675X_CH4_DC_LDG_DCR_LSB_REG),
133c81f84471f47 Sen Wang 2026-04-16  934  
133c81f84471f47 Sen Wang 2026-04-16  935  	/* AC Load Diagnostics */
133c81f84471f47 Sen Wang 2026-04-16  936  	{
133c81f84471f47 Sen Wang 2026-04-16  937  		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
133c81f84471f47 Sen Wang 2026-04-16  938  		.name = "AC LDG Trigger",
133c81f84471f47 Sen Wang 2026-04-16  939  		.access = SNDRV_CTL_ELEM_ACCESS_WRITE,
133c81f84471f47 Sen Wang 2026-04-16  940  		.info = snd_ctl_boolean_mono_info,
133c81f84471f47 Sen Wang 2026-04-16  941  		.put = tas675x_set_acldg_trigger,
133c81f84471f47 Sen Wang 2026-04-16  942  	},
133c81f84471f47 Sen Wang 2026-04-16  943  	SOC_SINGLE("AC LDG Gain", TAS675X_AC_LDG_CTRL_REG, 4, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  944  	SOC_SINGLE("AC LDG Test Frequency", TAS675X_AC_LDG_FREQ_CTRL_REG, 0, 0xFF, 0),
133c81f84471f47 Sen Wang 2026-04-16  945  	SOC_SINGLE_RO("CH1 AC LDG Real", TAS675X_AC_LDG_REPORT_CH1_R_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  946  	SOC_SINGLE_RO("CH1 AC LDG Imag", TAS675X_AC_LDG_REPORT_CH1_I_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  947  	SOC_SINGLE_RO("CH2 AC LDG Real", TAS675X_AC_LDG_REPORT_CH2_R_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  948  	SOC_SINGLE_RO("CH2 AC LDG Imag", TAS675X_AC_LDG_REPORT_CH2_I_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  949  	SOC_SINGLE_RO("CH3 AC LDG Real", TAS675X_AC_LDG_REPORT_CH3_R_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  950  	SOC_SINGLE_RO("CH3 AC LDG Imag", TAS675X_AC_LDG_REPORT_CH3_I_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  951  	SOC_SINGLE_RO("CH4 AC LDG Real", TAS675X_AC_LDG_REPORT_CH4_R_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  952  	SOC_SINGLE_RO("CH4 AC LDG Imag", TAS675X_AC_LDG_REPORT_CH4_I_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  953  
133c81f84471f47 Sen Wang 2026-04-16  954  	/* Temperature and Voltage Monitoring */
133c81f84471f47 Sen Wang 2026-04-16  955  	SOC_SINGLE_RO("PVDD Sense", TAS675X_PVDD_SENSE_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  956  	SOC_SINGLE_RO("Global Temperature", TAS675X_TEMP_GLOBAL_REG, 0, 0xFF),
133c81f84471f47 Sen Wang 2026-04-16  957  	SOC_SINGLE_RO("CH1 Temperature Range", TAS675X_TEMP_CH1_CH2_REG, 6, 3),
133c81f84471f47 Sen Wang 2026-04-16  958  	SOC_SINGLE_RO("CH2 Temperature Range", TAS675X_TEMP_CH1_CH2_REG, 4, 3),
133c81f84471f47 Sen Wang 2026-04-16  959  	SOC_SINGLE_RO("CH3 Temperature Range", TAS675X_TEMP_CH3_CH4_REG, 2, 3),
133c81f84471f47 Sen Wang 2026-04-16  960  	SOC_SINGLE_RO("CH4 Temperature Range", TAS675X_TEMP_CH3_CH4_REG, 0, 3),
133c81f84471f47 Sen Wang 2026-04-16  961  
133c81f84471f47 Sen Wang 2026-04-16  962  	/* Speaker Protection & Detection */
133c81f84471f47 Sen Wang 2026-04-16  963  	SOC_SINGLE("Tweeter Detection Switch", TAS675X_TWEETER_DETECT_CTRL_REG, 0, 1, 1),
133c81f84471f47 Sen Wang 2026-04-16  964  	SOC_SINGLE("Tweeter Detect Threshold", TAS675X_TWEETER_DETECT_THRESH_REG, 0, 0xFF, 0),
133c81f84471f47 Sen Wang 2026-04-16  965  	SOC_SINGLE_RO("CH1 Tweeter Detect Report", TAS675X_TWEETER_REPORT_REG, 3, 1),
133c81f84471f47 Sen Wang 2026-04-16  966  	SOC_SINGLE_RO("CH2 Tweeter Detect Report", TAS675X_TWEETER_REPORT_REG, 2, 1),
133c81f84471f47 Sen Wang 2026-04-16  967  	SOC_SINGLE_RO("CH3 Tweeter Detect Report", TAS675X_TWEETER_REPORT_REG, 1, 1),
133c81f84471f47 Sen Wang 2026-04-16  968  	SOC_SINGLE_RO("CH4 Tweeter Detect Report", TAS675X_TWEETER_REPORT_REG, 0, 1),
133c81f84471f47 Sen Wang 2026-04-16  969  
133c81f84471f47 Sen Wang 2026-04-16  970  	/*
133c81f84471f47 Sen Wang 2026-04-16  971  	 * Unavailable in LLP, available in Normal & FFLP
133c81f84471f47 Sen Wang 2026-04-16  972  	 */
133c81f84471f47 Sen Wang 2026-04-16  973  	SOC_SINGLE("Thermal Foldback Switch", TAS675X_DSP_CTRL_REG, 0, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  974  	SOC_SINGLE("PVDD Foldback Switch", TAS675X_DSP_CTRL_REG, 4, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  975  	SOC_SINGLE("DC Blocker Bypass Switch", TAS675X_DC_BLOCK_BYP_REG, 0, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  976  	SOC_SINGLE("Clip Detect Switch", TAS675X_CLIP_DETECT_CTRL_REG, 6, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  977  	SOC_SINGLE("Audio SDOUT Switch", TAS675X_DSP_CTRL_REG, 5, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  978  
133c81f84471f47 Sen Wang 2026-04-16  979  	/*
133c81f84471f47 Sen Wang 2026-04-16  980  	 * Unavailable in both FFLP and LLP, Normal mode only
133c81f84471f47 Sen Wang 2026-04-16  981  	 */
133c81f84471f47 Sen Wang 2026-04-16  982  	/* Real-Time Load Diagnostics */
133c81f84471f47 Sen Wang 2026-04-16  983  	SOC_SINGLE("CH1 RTLDG Switch", TAS675X_RTLDG_EN_REG, 3, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  984  	SOC_SINGLE("CH2 RTLDG Switch", TAS675X_RTLDG_EN_REG, 2, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  985  	SOC_SINGLE("CH3 RTLDG Switch", TAS675X_RTLDG_EN_REG, 1, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  986  	SOC_SINGLE("CH4 RTLDG Switch", TAS675X_RTLDG_EN_REG, 0, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  987  	SOC_SINGLE("RTLDG Clip Mask Switch", TAS675X_RTLDG_EN_REG, 4, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  988  	SOC_SINGLE("ISENSE Calibration Switch", TAS675X_ISENSE_CAL_REG, 3, 1, 0),
133c81f84471f47 Sen Wang 2026-04-16  989  	SOC_DSP_THRESH_EXT("RTLDG Open Load Threshold",
133c81f84471f47 Sen Wang 2026-04-16  990  			   tas675x_dsp_defaults[TAS675X_DSP_PARAM_ID_OL_THRESH]),
133c81f84471f47 Sen Wang 2026-04-16  991  	SOC_DSP_THRESH_EXT("RTLDG Short Load Threshold",
133c81f84471f47 Sen Wang 2026-04-16  992  			   tas675x_dsp_defaults[TAS675X_DSP_PARAM_ID_SL_THRESH]),
133c81f84471f47 Sen Wang 2026-04-16  993  	SOC_RTLDG_IMP_RO("CH1 RTLDG Impedance", TAS675X_CH1_RTLDG_IMP_MSB_REG),
133c81f84471f47 Sen Wang 2026-04-16  994  	SOC_RTLDG_IMP_RO("CH2 RTLDG Impedance", TAS675X_CH2_RTLDG_IMP_MSB_REG),
133c81f84471f47 Sen Wang 2026-04-16  995  	SOC_RTLDG_IMP_RO("CH3 RTLDG Impedance", TAS675X_CH3_RTLDG_IMP_MSB_REG),
133c81f84471f47 Sen Wang 2026-04-16  996  	SOC_RTLDG_IMP_RO("CH4 RTLDG Impedance", TAS675X_CH4_RTLDG_IMP_MSB_REG),
133c81f84471f47 Sen Wang 2026-04-16  997  };
133c81f84471f47 Sen Wang 2026-04-16  998  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
