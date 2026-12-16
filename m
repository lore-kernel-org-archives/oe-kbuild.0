Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422456;
	b=QVdvjGageVtCFg/N9HLV0UEOqkjSTqUbp3SyqP0HJYlZ7d8830MscuhITCke9oQqsCt3
	 ad2EO00ExOvKz8Ke0/OKCa2b8bndV8Q+fWHFL1AURXH3EAabyb7d/Gs/TZksKARswXpT8
	 4liebYWsSTvDKdHcwm6VtniPdb5cG0HhTF6Y1qwOImlzsHkdFBMUhntmy1+xWJf/H7/xH
	 Gd/rLq3reMdvIPWNfG6MMWEmQxwr2F2BXcGGSDMjYrdIBWh2mEch81wSFWPJOM4FMGgRs
	 brd6aUX4pntKUQNqmq0ynmoVYHeBU6hte5f+3ePQDFVKEQnClpn9Nb4bSNsBnViDEyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422456;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KGZQPPHBYceXeHarHpTu6yOcrB3IvhAi+3dIAEhYn5A=;
	b=RIe/nC33dKTuhhtXWYogKGG6lRP5O4+cau+aIO/3vL9Hdcr+SmK1m/D5iJUWB+aV0Lwj
	 wdIUTMrkQ/BxODCMjPdYctJr/iY+voHkXM7byOetEaeiQSOFlYLZ2++lLiIshnVEVGo20
	 WE7f0FKu/SJk9/wz1uSYzTcqAV/ju8uL9I1Mjov89tFdd0swEIjVEaO2OCKszRJ5zXcSx
	 /kYNPqlio8tqMDAlQzgrlvYDj2O6dZveope8T8fM8r9seWAtVuGSGcTSvxbvHYpOidiVq
	 gEFD3Ft4nNEOYoKK/QuPs9+/iXSaRAXtn0e1HiiLO2XkvbvaXuTHmrxu5IRGgwihdIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jztGZK9o;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461B2606A31D
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 12:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jztGZK9o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797422456; x=1828958456;
  h=date:from:to:cc:subject:message-id;
  bh=KGZQPPHBYceXeHarHpTu6yOcrB3IvhAi+3dIAEhYn5A=;
  b=jztGZK9oQFAACNexCBpF1UmHfGF+EeoZ4ePGnFVLLt/DqIY1EW82gfrH
   F7/uRf7O3MNF3XheHnswht94CyuOVAqvOQwEa37Hb/BbKjvuhWJpkuN9v
   Yeunh7Ro4v04v4xuu5jmQZYPTEtjh6X9Dp/AD6eMDGb907B9VGSQCJMVK
   iwnqD0zPRa6yBZmzIv2VJgwKs2QRi4Dqu0OVut2swBeSKOzPn+trpQIuF
   3XAYh8UmMtpH7E+lrxowEK0CnN+B0WbzqRqWrqktCHB4kr3378l/cj9GZ
   w+IsAQGtqN6jBN+IVA+U472AG4iZdGQpjHfDU9nv/+MGiPKB6d91cSRLZ
   Q==;
X-CSE-ConnectionGUID: 7fBzCSy/Ts6sFwjVvYICzA==
X-CSE-MsgGUID: PW9CUW1CQu+1GRHfNGYo/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6438884"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6438884"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:00:55 -0800
X-CSE-ConnectionGUID: r6lM3fJfQJCxJ4BeFmAyPA==
X-CSE-MsgGUID: xRZ8SybsR36WpI7VQy0VrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17823134"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 16 Dec 2026 04:00:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdngh-000000003jd-2HYj;
	Wed, 16 Dec 2026 12:00:51 +0000
Date: Wed, 16 Dec 2026 13:00:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [morimoto:sound-cleanup-2026-12-16-2 158/288]
 sound/soc/codecs/cs35l56.c:701:19: error: incomplete definition of type
 'struct snd_soc_dai'
Message-ID: <20261216125754.Q2QysngM-lkp@intel.com>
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
commit: 54e1072f36ccc3e7b542eabc390c4983e21dd9de [158/288] ASoC: soc-dai: move struct snd_soc_dai to soc-dai.c
:::::: branch date: 8 hours ago
:::::: commit date: 8 hours ago
config: x86_64-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216125754.Q2QysngM-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216125754.Q2QysngM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216125754.Q2QysngM-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/soc/codecs/cs35l56.c:701:19: error: incomplete definition of type 'struct snd_soc_dai'
     701 |         pconfig.num = dai->driver->base;
         |                       ~~~^
   include/sound/soc.h:419:8: note: forward declaration of 'struct snd_soc_dai'
     419 | struct snd_soc_dai;
         |        ^
   sound/soc/codecs/cs35l56.c:706:53: error: incomplete definition of type 'struct snd_soc_dai'
     706 |                 dev_err(dev, "%s: Failed to add stream: %d\n", dai->name, ret);
         |                                                                ~~~^
   include/sound/soc.h:419:8: note: forward declaration of 'struct snd_soc_dai'
     419 | struct snd_soc_dai;
         |        ^
   2 errors generated.
--
>> sound/soc/codecs/aw88261.c:912:61: error: incomplete definition of type 'struct snd_soc_dai'
     912 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                                                 ~~~^
   include/sound/soc.h:419:8: note: forward declaration of 'struct snd_soc_dai'
     419 | struct snd_soc_dai;
         |        ^
   sound/soc/codecs/aw88261.c:922:61: error: incomplete definition of type 'struct snd_soc_dai'
     922 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                                                 ~~~^
   include/sound/soc.h:419:8: note: forward declaration of 'struct snd_soc_dai'
     419 | struct snd_soc_dai;
         |        ^
   2 errors generated.
--
>> sound/soc/sdca/sdca_asoc.c:1933:54: error: incomplete definition of type 'struct snd_soc_dai'
    1933 |         struct sdca_entity *entity = &function->entities[dai->id];
         |                                                          ~~~^
   include/sound/sdca_asoc.h:24:8: note: forward declaration of 'struct snd_soc_dai'
      24 | struct snd_soc_dai;
         |        ^
   1 error generated.


vim +701 sound/soc/codecs/cs35l56.c

e496112529006c Richard Fitzgerald 2023-03-20  679  
e496112529006c Richard Fitzgerald 2023-03-20  680  static int cs35l56_sdw_dai_hw_params(struct snd_pcm_substream *substream,
e496112529006c Richard Fitzgerald 2023-03-20  681  				     struct snd_pcm_hw_params *params,
e496112529006c Richard Fitzgerald 2023-03-20  682  				     struct snd_soc_dai *dai)
e496112529006c Richard Fitzgerald 2023-03-20  683  {
5be715ca417ad7 Kuninori Morimoto  2026-12-16  684  	struct snd_soc_component *component = snd_soc_dai_to_component(dai);
5be715ca417ad7 Kuninori Morimoto  2026-12-16  685  	struct device *dev = snd_soc_component_to_dev(component);
5be715ca417ad7 Kuninori Morimoto  2026-12-16  686  	struct cs35l56_private *cs35l56 = dev_get_drvdata(dev);
5be715ca417ad7 Kuninori Morimoto  2026-12-16  687  	struct sdw_stream_runtime *sdw_stream = snd_soc_dai_stream_dma_data_get(dai, substream);
20c1531c1d557c Richard Fitzgerald 2026-12-14  688  	struct sdw_stream_config sconfig = { };
20c1531c1d557c Richard Fitzgerald 2026-12-14  689  	struct sdw_port_config pconfig = { };
e496112529006c Richard Fitzgerald 2023-03-20  690  	int ret;
e496112529006c Richard Fitzgerald 2023-03-20  691  
5be715ca417ad7 Kuninori Morimoto  2026-12-16  692  	dev_dbg(cs35l56->base.dev, "%s: rate %d\n", snd_soc_dai_name(dai), params_rate(params));
e496112529006c Richard Fitzgerald 2023-03-20  693  
898673b905b931 Simon Trimmer      2023-07-21  694  	if (!cs35l56->base.init_done)
e496112529006c Richard Fitzgerald 2023-03-20  695  		return -ENODEV;
e496112529006c Richard Fitzgerald 2023-03-20  696  
e496112529006c Richard Fitzgerald 2023-03-20  697  	if (!sdw_stream)
e496112529006c Richard Fitzgerald 2023-03-20  698  		return -EINVAL;
e496112529006c Richard Fitzgerald 2023-03-20  699  
20c1531c1d557c Richard Fitzgerald 2026-12-14  700  	snd_sdw_params_to_config(substream, params, &sconfig, &pconfig);
b391ef03ccb08e Richard Fitzgerald 2026-12-14 @701  	pconfig.num = dai->driver->base;
e496112529006c Richard Fitzgerald 2023-03-20  702  
e496112529006c Richard Fitzgerald 2023-03-20  703  	ret = sdw_stream_add_slave(cs35l56->sdw_peripheral, &sconfig, &pconfig,
e496112529006c Richard Fitzgerald 2023-03-20  704  				   1, sdw_stream);
e496112529006c Richard Fitzgerald 2023-03-20  705  	if (ret) {
5be715ca417ad7 Kuninori Morimoto  2026-12-16  706  		dev_err(dev, "%s: Failed to add stream: %d\n", dai->name, ret);
e496112529006c Richard Fitzgerald 2023-03-20  707  		return ret;
e496112529006c Richard Fitzgerald 2023-03-20  708  	}
e496112529006c Richard Fitzgerald 2023-03-20  709  
e496112529006c Richard Fitzgerald 2023-03-20  710  	return 0;
e496112529006c Richard Fitzgerald 2023-03-20  711  }
e496112529006c Richard Fitzgerald 2023-03-20  712  

:::::: The code at line 701 was first introduced by commit
:::::: b391ef03ccb08e364a5def8b9a0cd799ef2516e5 ASoC: cs35l56: Merge the SoundWire DAI hw_params() callbacks

:::::: TO: Richard Fitzgerald <rf@opensource.cirrus.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
