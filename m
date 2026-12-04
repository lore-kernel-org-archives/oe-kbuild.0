Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351140;
	b=TcN40wzY194PiOuqKB4irCFYUVD2O9t8L2a8F9Mt95Ry5E0O5q3YJRJGJ4NKsgj1Y0cO
	 7Tc5G8WyVgaJluwWMGbZxhKeIWGIwkW9IPcHdHsETztyTH6myujMX8/ti9cMm8D1+fY2F
	 g56X0eTy5w6W1k9g0UeATo54eRIYK2VFJ+dtf03B6BSUmDDsdRwf9tM6E+JuPByr5W0zw
	 BidgabbMkbpWzzt8Xm5b+C3E1Rz9rN49br9o7IhA150ZsnG0d6n4H8KkRdoAkNyk3T5NK
	 y9UgGewCEnHq/x7KfSeXOP5YeC+F/FxyjOgmrNtrJFNYpAwkGOZ4aFcDiZTpv9AWy2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351140;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DTRN1jRpA2QCWU5mHoS8A/uKJ60eWXezMg6tUD9kdYo=;
	b=N+axrSTUvva586qzLpPPL/QcqgElwzyO1cFCNVj5TyBXUDHCoa1vHVUt3Qz5GWkWek3H
	 XlVONTJiLlf+OJsILam0Pu8WrhFXi0B6MaZMjeGS/WFf4po26GfupaPgx7oEiTIrv6be3
	 c6QE6vwX08pPwd3Z2YQHZS0fCC4VU5G/ovLNrr/xvXA2B4xxKLsZZ7ZpZvgJCX2ZLQVhd
	 toA60qplnDyJZF1iMIxB4/2F4J1mQQr73X/P3d7aDHNSMVactkKMElByr7SByXaRbA354
	 ik/lSuvGlZPBVmc5f5tH3Q1Q9I0yNlrv/7wTjXgxYrG7oIRcD30E+hBlFxrMvfjwWCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyEK6jrx;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7760C606A330
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 02:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7760C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyEK6jrx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796351138; x=1827887138;
  h=date:from:to:cc:subject:message-id;
  bh=DTRN1jRpA2QCWU5mHoS8A/uKJ60eWXezMg6tUD9kdYo=;
  b=GyEK6jrxau3iyh7KSV8RtGQokuYxUpe3vbXLacOE9Uymtapy+ySzqUFR
   Dozzf1yxwyeEgzwCrnW2xkmVgEMjh5WNickvbeiH5AW7Y1pMOwweA7izy
   Z87PCjdYUB42C4ekz9iP5xaOHSA7EJYpzOJW5HIb3mC63S5vWRTaPQ80h
   hattXmjcyueZa354E3MqMPsTSA1jst9Hx9zsL0AW/6B0LdxVT6UrNrXmN
   zvcm0nMJWMaBIws5xhjkp4Gn5ErrVikYe//EOzfmJDQ7/vAzM9pa0FqqW
   uaU/zpgYpF4Cg53pw1cz0ySSgb8HYB9SfTbxzFCsNtPEjWSVYEe+auHJ1
   Q==;
X-CSE-ConnectionGUID: IM20FRGHScCG1lQGEnfjXQ==
X-CSE-MsgGUID: VDitJEe2Rv2I3IfVEGp5qg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5324104"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5324104"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:25:37 -0800
X-CSE-ConnectionGUID: TqAPqBtDTJeayxdeUFMuDg==
X-CSE-MsgGUID: y+aQPsEMSL+M1YdXuR5gQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13780576"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 03 Dec 2026 18:25:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZIzO-0000000048S-3DuR;
	Fri, 04 Dec 2026 02:25:34 +0000
Date: Fri, 04 Dec 2026 03:25:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: sound/soc/spacemit/k1_i2s.c:314:10: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261204032401.ngRtYOn4-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Troy Mitchell <troy.mitchell@linux.spacemit.com>
CC: Mark Brown <broonie@kernel.org>
CC: Jinmei Wei <weijinmei@linux.spacemit.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: fce217449075d59b29052b8cdac567f0f3e22641 ASoC: spacemit: add i2s support for K1 SoC
date:   1 year, 1 month ago
:::::: branch date: 9 hours ago
:::::: commit date: 1 year, 1 month ago
config: microblaze-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204032401.ngRtYOn4-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 12.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204032401.ngRtYOn4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fce217449075 ("ASoC: spacemit: add i2s support for K1 SoC")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204032401.ngRtYOn4-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/spacemit/k1_i2s.c:314:10: sparse: sparse: Initializer entry defined twice
   sound/soc/spacemit/k1_i2s.c:330:10: sparse:   also defined here
   sound/soc/spacemit/k1_i2s.c:443:9: sparse: sparse: Initializer entry defined twice
   sound/soc/spacemit/k1_i2s.c:444:9: sparse:   also defined here

vim +314 sound/soc/spacemit/k1_i2s.c

fce217449075d59 Troy Mitchell 2025-10-17  311  
fce217449075d59 Troy Mitchell 2025-10-17  312  static struct snd_soc_dai_driver spacemit_i2s_dai = {
fce217449075d59 Troy Mitchell 2025-10-17  313  	.ops = &spacemit_i2s_dai_ops,
fce217449075d59 Troy Mitchell 2025-10-17 @314  	.playback = {
fce217449075d59 Troy Mitchell 2025-10-17  315  		.channels_min = 1,
fce217449075d59 Troy Mitchell 2025-10-17  316  		.channels_max = 2,
fce217449075d59 Troy Mitchell 2025-10-17  317  		.rates = SPACEMIT_PCM_RATES,
fce217449075d59 Troy Mitchell 2025-10-17  318  		.rate_min = SNDRV_PCM_RATE_8000,
fce217449075d59 Troy Mitchell 2025-10-17  319  		.rate_max = SNDRV_PCM_RATE_48000,
fce217449075d59 Troy Mitchell 2025-10-17  320  		.formats = SPACEMIT_PCM_FORMATS,
fce217449075d59 Troy Mitchell 2025-10-17  321  	},
fce217449075d59 Troy Mitchell 2025-10-17  322  	.capture = {
fce217449075d59 Troy Mitchell 2025-10-17  323  		.channels_min = 1,
fce217449075d59 Troy Mitchell 2025-10-17  324  		.channels_max = 2,
fce217449075d59 Troy Mitchell 2025-10-17  325  		.rates = SPACEMIT_PCM_RATES,
fce217449075d59 Troy Mitchell 2025-10-17  326  		.rate_min = SNDRV_PCM_RATE_8000,
fce217449075d59 Troy Mitchell 2025-10-17  327  		.rate_max = SNDRV_PCM_RATE_48000,
fce217449075d59 Troy Mitchell 2025-10-17  328  		.formats = SPACEMIT_PCM_FORMATS,
fce217449075d59 Troy Mitchell 2025-10-17  329  	},
fce217449075d59 Troy Mitchell 2025-10-17  330  	.symmetric_rate = 1,
fce217449075d59 Troy Mitchell 2025-10-17  331  };
fce217449075d59 Troy Mitchell 2025-10-17  332  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
