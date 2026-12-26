Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265055;
	b=UujCciWndmxMp1JBqwKu9K6w6d3vWTmb1/AqzilY5vQ5zl06TLGbRe57JEGhpRjTl8wy
	 O95JhAcr9BAKwGNHkTVUpXxj+JJjPv1Lhivfp4DaN++rF9r08/UFivwyad8N680WorZGo
	 ZPNW19NSajBId9uCcGYvjGH9oq0Y9peCFNCqMbBucvfYYtfQlNiFK+DPxdA95EO5SOe5V
	 LaJaW2GCkAkgH+sjXMIaA7oDIJh/tC2wUdM6GKKAw/khF08Jp7JFj6w4+w4jAGuIx6OV/
	 OBRBWpOdq7bxbK/hLf/h6I0Hi/Ca7U7z6yUhwIa8/RFbjrP4i4TJNXSwuGiT2ijm9dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fGn7zrvb+jLLFjR+qyrHAzMZeR+FX7Nf5J0PrdXpIlA=;
	b=NzG5odzfwvvpydwi1VAyhBL0Vr3elakv62RT7YJpecioTXsj+QTAl/NeKcFT28O9J1qR
	 HoytFMQDFJ2NJfpuCfx7OFMWr1i1BRp80ru/Ldv622G8R+h0WgG++BrsFNoTOqPIq3rYK
	 D/rYiK3GS9TKHuJSxfpNZt8BbueKa6n05Pw6NbIM9lnSL4gOilqPFttnAjD8HqZErC0FF
	 GoFolJUYLkxDeGU/UlFDfigH3mRL5towBDomY6ayk0udHpTiIAVknZbL/6QTKw2jFVqfl
	 N4A8jyuw/AE1vnzNjEpb5LczFO394jAJXIz/uDCLSMzACiwq0o9NDRVd2FyXXD15HCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBmBX2jI;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACCE606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 06:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBmBX2jI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798265053; x=1829801053;
  h=date:from:to:cc:subject:message-id;
  bh=fGn7zrvb+jLLFjR+qyrHAzMZeR+FX7Nf5J0PrdXpIlA=;
  b=OBmBX2jIKJylZkXe0s5itkS2dav7LEPHMPinz+NLL0ExCOFgA7UlPPrB
   jcesu1sIP1W6gtTIvvQ6cV6BITpqPtuaAzY+3sX0fo6We8pl+6xrHcxLr
   MQ7RGrpjgFtJO1o8sTtuDgN5Z/GyWZAJ+p2vimhCucHa8bH4lI38oKpI/
   6+us7h+RjkGBXMHc/9tiLrt4Myq29zPxpOnqRuGYz/4HMOJ352JYs/RR6
   m5BEa1c4ij+9u+3M4TZgThmcP7WeCdlL6W5qvPIoI9FX9hxXoKRKjBIJm
   6FhYgTT6zwhcOtR8yGDvh5bSTRh0ZKznNDvybiMjbeEvWGmn95tGC/+KT
   A==;
X-CSE-ConnectionGUID: uVxtZ0a6QxKTDbkqU1laMA==
X-CSE-MsgGUID: agmCYyFWSAWOlDSvmWtavw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7437684"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7437684"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 22:04:13 -0800
X-CSE-ConnectionGUID: 072ao+3MSOmv5/6/Ek2oXw==
X-CSE-MsgGUID: NKQdV0qFSSWLKwvgf1hANg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="17002795"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 25 Dec 2026 22:04:11 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhKsz-000000002pr-27GO;
	Sat, 26 Dec 2026 06:04:09 +0000
Date: Sat, 26 Dec 2026 07:03:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/i2c/maxim-serdes/max96717.c:607:9: error: call
 to '__compiletime_assert_520' declared with 'error' attribute: field_prep:
 value too large for the field
Message-ID: <20261226065547.i701xkNl-lkp@intel.com>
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
:::::: Manual check reason: "__compiletime_assert_NNN"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Cosmin Tanislav <demonsingur@gmail.com>
CC: Sakari Ailus <sakari.ailus@linux.intel.com>

Hi Cosmin,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: ea15bcd94f0f916b46bb1ba200ca84d2bd67ec5e media: i2c: maxim-serdes: add MAX96717 driver
date:   3 months ago
:::::: branch date: 2 days ago
:::::: commit date: 3 months ago
config: s390-randconfig-r2310-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226065547.i701xkNl-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226065547.i701xkNl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ea15bcd94f0f ("media: i2c: maxim-serdes: add MAX96717 driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261226065547.i701xkNl-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/media/i2c/maxim-serdes/max96717.c:607:9: error: call to '__compiletime_assert_520' declared with 'error' attribute: field_prep: value too large for the field
     607 |                 val = field_prep(mask, arg ? en_val : ~en_val);
         |                       ^
   include/linux/bitfield.h:296:32: note: expanded from macro 'field_prep'
     296 |         (__builtin_constant_p(mask) ? __FIELD_PREP(mask, val, "field_prep: ") \
         |                                       ^
   include/linux/bitfield.h:91:3: note: expanded from macro '__FIELD_PREP'
      91 |                 __BF_FIELD_CHECK_MASK(mask, val, pfx);                  \
         |                 ^
   include/linux/bitfield.h:70:3: note: expanded from macro '__BF_FIELD_CHECK_MASK'
      70 |                 BUILD_BUG_ON_MSG(__builtin_constant_p(_val) ?           \
         |                 ^
   note: (skipping 2 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^
   <scratch space>:53:1: note: expanded from here
      53 | __compiletime_assert_520
         | ^
   1 error generated.


vim +607 drivers/media/i2c/maxim-serdes/max96717.c

ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  576  
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  577  static int max96717_conf_pin_config_set_one(struct max96717_priv *priv,
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  578  					    unsigned int offset,
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  579  					    unsigned long config)
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  580  {
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  581  	u32 param = pinconf_to_config_param(config);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  582  	u32 arg = pinconf_to_config_argument(config);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  583  	unsigned int reg, mask, val, en_val;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  584  	int ret;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  585  
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  586  	ret = max96717_get_pin_config_reg(offset, param, &reg, &mask, &en_val);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  587  	if (ret)
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  588  		return ret;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  589  
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  590  	switch (param) {
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  591  	case PIN_CONFIG_DRIVE_OPEN_DRAIN:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  592  	case PIN_CONFIG_DRIVE_PUSH_PULL:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  593  	case PIN_CONFIG_BIAS_DISABLE:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  594  	case PIN_CONFIG_BIAS_PULL_DOWN:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  595  	case PIN_CONFIG_BIAS_PULL_UP:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  596  		val = field_prep(mask, en_val);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  597  
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  598  		ret = regmap_update_bits(priv->regmap, reg, mask, val);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  599  		break;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  600  	case MAX96717_PINCTRL_JITTER_COMPENSATION_EN:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  601  	case MAX96717_PINCTRL_PULL_STRENGTH_HIGH:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  602  	case MAX96717_PINCTRL_TX_EN:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  603  	case MAX96717_PINCTRL_RX_EN:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  604  	case PIN_CONFIG_OUTPUT_ENABLE:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  605  	case PIN_CONFIG_INPUT_ENABLE:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  606  	case PIN_CONFIG_LEVEL:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30 @607  		val = field_prep(mask, arg ? en_val : ~en_val);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  608  
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  609  		ret = regmap_update_bits(priv->regmap, reg, mask, val);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  610  		break;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  611  	case MAX96717_PINCTRL_TX_ID:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  612  	case MAX96717_PINCTRL_RX_ID:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  613  	case PIN_CONFIG_SLEW_RATE:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  614  		val = field_prep(mask, arg);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  615  
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  616  		ret = regmap_update_bits(priv->regmap, reg, mask, val);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  617  		break;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  618  	default:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  619  		return -ENOTSUPP;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  620  	}
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  621  
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  622  	if (ret)
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  623  		return ret;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  624  
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  625  	switch (param) {
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  626  	case PIN_CONFIG_BIAS_PULL_DOWN:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  627  	case PIN_CONFIG_BIAS_PULL_UP:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  628  		arg = arg >= MAX96717_BIAS_PULL_STRENGTH_1000000_OHM;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  629  		config = pinconf_to_config_packed(MAX96717_PINCTRL_PULL_STRENGTH_HIGH, arg);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  630  		return max96717_conf_pin_config_set_one(priv, offset, config);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  631  	case PIN_CONFIG_LEVEL:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  632  		config = pinconf_to_config_packed(PIN_CONFIG_OUTPUT_ENABLE, 1);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  633  		return max96717_conf_pin_config_set_one(priv, offset, config);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  634  	case PIN_CONFIG_OUTPUT_ENABLE:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  635  		config = pinconf_to_config_packed(MAX96717_PINCTRL_RX_EN, 0);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  636  		return max96717_conf_pin_config_set_one(priv, offset, config);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  637  	case MAX96717_PINCTRL_TX_ID:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  638  		config = pinconf_to_config_packed(MAX96717_PINCTRL_TX_EN, 1);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  639  		return max96717_conf_pin_config_set_one(priv, offset, config);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  640  	case MAX96717_PINCTRL_RX_ID:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  641  		config = pinconf_to_config_packed(MAX96717_PINCTRL_RX_EN, 1);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  642  		return max96717_conf_pin_config_set_one(priv, offset, config);
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  643  	default:
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  644  		break;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  645  	}
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  646  
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  647  	return 0;
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  648  }
ea15bcd94f0f91 Cosmin Tanislav 2026-09-30  649  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
