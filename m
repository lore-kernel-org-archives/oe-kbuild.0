Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427462;
	b=C4JPt7NBoxSsYz2HqMJ1Ec3dYFP0T7TBwCopBnWLiVq1UrQC1Z88jUVg9hdCzJXcCYlK
	 gfRdhqAzGzw7kRD5gCvNZ4Z+IoQ6jnop3x/UHI/fofoouoMPznIpRgXTWr8NuVq+NncTF
	 63NYvZR36UFSlSMqyR7RD2cBOAJcw+f8UTPBIfAl5RgKsNHETGeA+ChmTPNNlCS+TkXQc
	 vFdNiqPYIuzdRTPWFcf0cAFXNCCPwf3qLxrRK48n4qetH1jSNOBMqtmwjss+/3jHcbvZv
	 AW5ixHre/nzEDgYMgK1SSLywSBNgTAV3iUc6ROSYVX6poVJi4I4RLrb2QQt88BMcADw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427462;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wbCvYTz5BtR7IyKXa66AVeoJfHrW6oWRvLHOf7hCZVU=;
	b=ImzYeTlSiMl02LGx2bPNE6om6MDgVu+4mbNnTp+i9QfQpQ43koxXzmOmJclMn9Il8lKP
	 5cHF32fMPyj2A7/qmFq7qhEdiiNyK8hoHHi+jNBwL8FsHF7XRl+Skom66DHZveqDad41p
	 MtQSaVvDhSD0iBuWOqd1SNsYBcQ/L/mbthF1C09tnlwJQmyPxK1eCsf3lhi/FJz/djLbm
	 RBXI0wY4d114TsQf6OTbUEV1m0qighWzl3eJI1vaYYr3zhHVWb0E+kQCRFsdK2wD0m1BW
	 559v5HZNSnQTkO4aG3U65HUPjNEu+RTHMZGs5qfFb6GZycTgQT3PzmkCs9dzLiCQWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GFiIseot;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A0E606A320
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 13:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A0E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GFiIseot
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797427462; x=1828963462;
  h=date:from:to:cc:subject:message-id;
  bh=wbCvYTz5BtR7IyKXa66AVeoJfHrW6oWRvLHOf7hCZVU=;
  b=GFiIseotpsSbJXdXrcmNjXGUsVwEfJ4Ilj5tJ7C49Q8g8Av5Q2I1dymC
   DYRUCcBKKSHejYwEFYrK2tA9Y7G5r08g0Z5TDgo+n5rMWc0ehQtkXOFVF
   /8sCyQ4b+13+U1aQPfKtqgKZ4wTPch7YZEXncfpcyUMt1KBZD+tUya7CB
   SHn0PTeiom94LQlwMh8HP+04PfYMC91o5Yl9q2YFtOSwfmnwPDBCQqG84
   Un3TPRSSkXjtw11YvLpZs/Oq+pabEJVzpwYeFsk4OJWvjIZSD1XOpeQeW
   I4KrjUGQcFFQ/bkzBPrpx0e3ZdseZLYSEEsvJ0N/PG23eYIxLtD+pP+Nn
   Q==;
X-CSE-ConnectionGUID: ntJuHq1+Q1aogpmeXqhQPQ==
X-CSE-MsgGUID: uvOIHsfwTSOHg4e0DimpZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6407710"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6407710"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:23:57 -0800
X-CSE-ConnectionGUID: esAnY757RsOSoNRUTZ4Vrg==
X-CSE-MsgGUID: eAT+cj3RSNCniUaxXOJUNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="8866038"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 16 Dec 2026 05:23:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdoz3-000000003kp-0EuS;
	Wed, 16 Dec 2026 13:23:53 +0000
Date: Wed, 16 Dec 2026 14:23:06 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [morimoto:sound-cleanup-2026-12-16-2 161/288]
 sound/soc/codecs/nau8810.c:628:50: error: invalid use of undefined type
 'struct snd_soc_component'
Message-ID: <20261216141215.bVEx5hCL-lkp@intel.com>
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
TO: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

tree:   https://github.com/morimoto/linux sound-cleanup-2026-12-16-2
head:   c97cbcd0278895db76de46684cfd2dffd15ec506
commit: fb11cb1ed1fbf04b5f0c25204048b0922378ba2b [161/288] ASoC: soc-component: capsuling Component
:::::: branch date: 9 hours ago
:::::: commit date: 9 hours ago
config: i386-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216141215.bVEx5hCL-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216141215.bVEx5hCL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216141215.bVEx5hCL-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/device.h:15,
                    from include/linux/acpi.h:15,
                    from include/linux/i2c.h:13,
                    from sound/soc/codecs/nau8810.c:19:
   sound/soc/codecs/nau8810.c: In function 'nau8810_set_sysclk':
>> sound/soc/codecs/nau8810.c:628:50: error: invalid use of undefined type 'struct snd_soc_component'
     628 |                                 dev_err(component->dev, "Failed to set PLL\n");
         |                                                  ^~
   include/linux/dev_printk.h:110:25: note: in definition of macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                         ^~~
   sound/soc/codecs/nau8810.c:628:33: note: in expansion of macro 'dev_err'
     628 |                                 dev_err(component->dev, "Failed to set PLL\n");
         |                                 ^~~~~~~
--
   In file included from include/linux/device.h:15,
                    from include/linux/acpi.h:15,
                    from include/linux/i2c.h:13,
                    from sound/soc/codecs/wm8962.c:19:
   sound/soc/codecs/wm8962.c: In function 'wm8962_gpio_direction_in':
>> sound/soc/codecs/wm8962.c:3587:34: error: invalid use of undefined type 'struct snd_soc_component'
    3587 |                 dev_err(component->dev, "Only GPIO5/GPIO6 can be used as inputs!\n");
         |                                  ^~
   include/linux/dev_printk.h:110:25: note: in definition of macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                         ^~~
   sound/soc/codecs/wm8962.c:3587:17: note: in expansion of macro 'dev_err'
    3587 |                 dev_err(component->dev, "Only GPIO5/GPIO6 can be used as inputs!\n");
         |                 ^~~~~~~
   sound/soc/codecs/wm8962.c: In function 'wm8962_gpio_get':
   sound/soc/codecs/wm8962.c:3624:50: error: invalid use of undefined type 'struct snd_soc_component'
    3624 |         ret = pm_runtime_resume_and_get(component->dev);
         |                                                  ^~
   sound/soc/codecs/wm8962.c:3626:34: error: invalid use of undefined type 'struct snd_soc_component'
    3626 |                 dev_err(component->dev, "Failed to resume device: %d\n", ret);
         |                                  ^~
   include/linux/dev_printk.h:110:25: note: in definition of macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                         ^~~
   sound/soc/codecs/wm8962.c:3626:17: note: in expansion of macro 'dev_err'
    3626 |                 dev_err(component->dev, "Failed to resume device: %d\n", ret);
         |                 ^~~~~~~
   sound/soc/codecs/wm8962.c:3630:45: error: invalid use of undefined type 'struct snd_soc_component'
    3630 |         ret = regmap_read_bypassed(component->regmap, WM8962_GPIO_BASE + offset, &val);
         |                                             ^~
   sound/soc/codecs/wm8962.c:3632:34: error: invalid use of undefined type 'struct snd_soc_component'
    3632 |                 dev_err(component->dev, "Failed to read GP%d_LVL: %d\n", offset + 1, ret);
         |                                  ^~
   include/linux/dev_printk.h:110:25: note: in definition of macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                         ^~~
   sound/soc/codecs/wm8962.c:3632:17: note: in expansion of macro 'dev_err'
    3632 |                 dev_err(component->dev, "Failed to read GP%d_LVL: %d\n", offset + 1, ret);
         |                 ^~~~~~~
   sound/soc/codecs/wm8962.c:3633:41: error: invalid use of undefined type 'struct snd_soc_component'
    3633 |                 pm_runtime_put(component->dev);
         |                                         ^~
   sound/soc/codecs/wm8962.c:3637:33: error: invalid use of undefined type 'struct snd_soc_component'
    3637 |         pm_runtime_put(component->dev);
         |                                 ^~


vim +628 sound/soc/codecs/nau8810.c

b6970b48e384a60 John Hsu          2016-08-19  610  
76f1de02af571bf Mehmet Fide       2026-12-03  611  static int nau8810_set_sysclk(struct snd_soc_dai *dai,
76f1de02af571bf Mehmet Fide       2026-12-03  612  				 int clk_id, unsigned int freq, int dir)
76f1de02af571bf Mehmet Fide       2026-12-03  613  {
5be715ca417ad74 Kuninori Morimoto 2026-12-16  614  	struct snd_soc_component *component = snd_soc_dai_to_component(dai);
5be715ca417ad74 Kuninori Morimoto 2026-12-16  615  	struct device *dev = snd_soc_component_to_dev(component);
5be715ca417ad74 Kuninori Morimoto 2026-12-16  616  	struct nau8810 *nau8810 = dev_get_drvdata(dev);
04618f0ed2b1692 Mehmet Fide       2026-12-03  617  	unsigned long mclk_freq;
76f1de02af571bf Mehmet Fide       2026-12-03  618  
76f1de02af571bf Mehmet Fide       2026-12-03  619  	nau8810->clk_id = clk_id;
76f1de02af571bf Mehmet Fide       2026-12-03  620  	nau8810->sysclk = freq;
04618f0ed2b1692 Mehmet Fide       2026-12-03  621  
04618f0ed2b1692 Mehmet Fide       2026-12-03  622  	if (nau8810->mclk) {
04618f0ed2b1692 Mehmet Fide       2026-12-03  623  		mclk_freq = clk_get_rate(nau8810->mclk);
04618f0ed2b1692 Mehmet Fide       2026-12-03  624  		if (mclk_freq != freq) {
04618f0ed2b1692 Mehmet Fide       2026-12-03  625  			int ret = nau8810_set_pll(dai, NAU8810_SCLK_MCLK,
04618f0ed2b1692 Mehmet Fide       2026-12-03  626  				NAU8810_SCLK_MCLK, mclk_freq, freq);
04618f0ed2b1692 Mehmet Fide       2026-12-03  627  			if (ret) {
04618f0ed2b1692 Mehmet Fide       2026-12-03 @628  				dev_err(component->dev, "Failed to set PLL\n");
04618f0ed2b1692 Mehmet Fide       2026-12-03  629  				return ret;
04618f0ed2b1692 Mehmet Fide       2026-12-03  630  			}
04618f0ed2b1692 Mehmet Fide       2026-12-03  631  			nau8810->clk_id = NAU8810_SCLK_PLL;
04618f0ed2b1692 Mehmet Fide       2026-12-03  632  		}
04618f0ed2b1692 Mehmet Fide       2026-12-03  633  	}
04618f0ed2b1692 Mehmet Fide       2026-12-03  634  
76f1de02af571bf Mehmet Fide       2026-12-03  635  	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
04618f0ed2b1692 Mehmet Fide       2026-12-03  636  		freq, nau8810->clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
76f1de02af571bf Mehmet Fide       2026-12-03  637  
76f1de02af571bf Mehmet Fide       2026-12-03  638  	return 0;
76f1de02af571bf Mehmet Fide       2026-12-03  639  }
76f1de02af571bf Mehmet Fide       2026-12-03  640  

:::::: The code at line 628 was first introduced by commit
:::::: 04618f0ed2b1692b593f281e54d4714ac89ab459 ASoC: nau8810: add MCLK support

:::::: TO: Mehmet Fide <mehmet.fide@screeningeagle.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
