Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915205;
	b=f8SfpfvJBuxuhmoqaSLI46H4IdaCNF3FTHM0qEBVCoVyZ3UvV/DUFNyJPx73c0PWa/t2
	 MLOwTIpalzVIpfcKLOpLKaHBG1pdUW2PAuPgT6xD4wGcd9fm+3JrlkGBc3R5T9zy8FaEV
	 d4T46g0+daxzshr0B695dEnbqEjfHA0Q8nuGyQcNXhiAv1pXmeIDiBiZczBlzU7r0EXjG
	 xRug5VdUsdRxUDtuNjX3Yu0fIFt7MlKFjlFYqnd7pvqYjnjZ5j/+E5+09UcxPQB9wm/VI
	 nILj4tUultNpzNx2ZgpMRos5g4CiAtCqw40Z12K+g7CnvvVs+6DSpfzOdo9NkIXhm9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915205;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rPDUOQsuiAffF7FDhKnuYYPBZn2ebQeCc2X7ddnJXXU=;
	b=vNvLCiXfuGE7aA/ZX8KNbjiV50ItjfRQJRtoob7+buUnwhJO41JuO/Z+9BpLWPRYfKSq
	 gurY3sqNikWKD57bZK6YEbLa++BfvXNLBW/MJEh5ueB1WiBYZWzzOs6bLFmkv3P+x+X/W
	 /nJq3mGyxCkwbp/3Vmfwpe7kMD16Wez0mzY6sxdqTVuCI6nylm3E5kz8pgEf3Wdwx0zFm
	 FrYOC3E4E2ARaecIvI1IP9yjaraIVm/pqY6Zp2AmgjMk6umTzR81d2C4ELoF6yRelAsTL
	 REiDzlTE2DQSSboIYHd/s6jR1zFWOonkngYDqyVpqer/Z3yHVBYv7T/rFSc4WDCgatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="RYyJ+DF/";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B36F606A323
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 01:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B36F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RYyJ+DF/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795915204; x=1827451204;
  h=date:from:to:cc:subject:message-id;
  bh=aTMSkWd5oXd9kKj/b13GfgVuEAj77pjjByUqRAvCpes=;
  b=RYyJ+DF/dShptGhmDf1cjGOPWZs81BnwXy+I4DGHugorn2DzPzAbOB4H
   HX7HPsJbrDUZyYHxsFQTcgxgN+a88ygS54urWLJueFlQ8byiMxt247kNo
   NGryPmsGYnZBzPb0ObWSM6072uoXxd82+NPznaBSzpz49xh65h+Q9Y2D+
   PdQOexuSCmg5a0wueIqGvs3gVwAHWHkS+SRC6E/PFbnFUY6zmzvL8Xyln
   SCK3GsoogjegEOvagfNkUaT6PQYmV8NwE6/cBunRMG4jnH7Fx1ZCZLdoK
   4Vc8U2B/IQfgeqjtxXbWBFZOTtJtN1hLa68B2gfwjeqAZiZcHGcphlE1T
   A==;
X-CSE-ConnectionGUID: 1FyR8NXQSzib4hmlThLwfg==
X-CSE-MsgGUID: ZTRbOGhzQgGdPJMkxKuDCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4702423"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4702423"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 17:20:04 -0800
X-CSE-ConnectionGUID: BCw1fwtnSHKqgqSM303hUg==
X-CSE-MsgGUID: CJBanp9ATvONduKU6A+bkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="13009653"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 28 Nov 2026 17:20:03 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXTaC-000000000tO-3mih;
	Sun, 29 Nov 2026 01:20:00 +0000
Date: Sun, 29 Nov 2026 02:19:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/i2c/maxim-serdes/max96717.c:607:9: error: call
 to '__compiletime_assert_540' declared with 'error' attribute: field_prep:
 value too large for the field
Message-ID: <20261129021502.vG4FeIZE-lkp@intel.com>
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
head:   946d9ed1aa021d572467a1cdcdc2991f89b788a1
commit: ea15bcd94f0f916b46bb1ba200ca84d2bd67ec5e media: i2c: maxim-serdes: add MAX96717 driver
date:   8 weeks ago
:::::: branch date: 3 hours ago
:::::: commit date: 8 weeks ago
config: s390-randconfig-r2107-20261128 (https://download.01.org/0day-ci/archive/20261129/20261129021502.vG4FeIZE-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129021502.vG4FeIZE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ea15bcd94f0f ("media: i2c: maxim-serdes: add MAX96717 driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129021502.vG4FeIZE-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/media/i2c/maxim-serdes/max96717.c:607:9: error: call to '__compiletime_assert_540' declared with 'error' attribute: field_prep: value too large for the field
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
   <scratch space>:206:1: note: expanded from here
     206 | __compiletime_assert_540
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
