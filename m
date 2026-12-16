Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416323;
	b=Ztej733pw2w+caVLXutapIBpY12G7KEQBDOqS2VMPc2U+YE0OcrI1jUnb/oTcNm1EwDn
	 DYqjpmOLvTT6Z0sugamethOiVyL/ps8CEtr7fYxh9TJL6spPaHqrd5HiFYFq7e5+ITSPQ
	 9nF0NMLAgqhc6jMprJB93whwI0h4yVX9lez/v5AwUYqbqA5ECFa6QaG2vIbkuwVQd/p76
	 ApNocewhKZB6oGjETcb2y2zJjkuuwCCp65Rpi7E2tXLLUQXcGDmi2Dfk+iApFdS0zneQH
	 LpA3aUFHIlHj7nP6o7aK2ryE56oiJVpwEmuBafGH4LApsTDi7uns9ZZYaLJZuOXmoEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416323;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IhE5gqVmn1qiQJPcrtch4mZJgwIU0H/Mt386ZK6RnVw=;
	b=giki3NIH8uWHltyNxD6AhIlsnPvBdpGXIqm3DVCZUBMwwCUAcd1H9nj+JVQw2ZfWDgI+
	 J5TEAwKx3o2tIJ5gj8AZvrP6BgTsxDu/34W/vI4DQyaETUI2yvZr+ceOGNKrzbpN+R088
	 3cHMwl24udLRodbOfmYJS20/hkOlDDcSijwxNLa1NDy6drBLaP7NLULxjT9t/3ek8oeEk
	 WPSKCN2UtFi5CT9sWu4M6GCWdR7qdXMyt5hauDgq8c2XLBhqeJSzRFeUnr4tR096WXUco
	 4/QmEZUSJav+pyc9JHL0UhPJiIeqa9JfYLSlSNOr+6wvtJ5u5sDMFYh3e0nTKYYJ2RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jtbCbXRv;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F322606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 10:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F322606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jtbCbXRv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797416323; x=1828952323;
  h=date:from:to:cc:subject:message-id;
  bh=IhE5gqVmn1qiQJPcrtch4mZJgwIU0H/Mt386ZK6RnVw=;
  b=jtbCbXRvldWSdDEh51UNK0efGgBKSkiPw7RG8wCRBZM6386ktC8wntS6
   Fuyo0TMcI06hatyUO4yilIjujc3XRAQsCdBEPCyDcP6sK1FqSYx4/JFoy
   PjEnkHAGLMD+wAA07k123/+Y05lmaLCoHnXCPY7yFFeVwNKVp5urOOJp+
   mpwKPifE6JxIXsFEq+eTXJgPuRqmoIXIcxuRaz2JaaMZlo0M8c+KFdaQi
   23nY+76QCfi1RTRo4UVNWDEAdEfQWR9Gch45+Oc3DpuD+xb2Ll2UvNEdA
   +W4YqOzNAS4JYp5blm5SryOQibHE8wcI0v10R4YA0V1OemCoZy1h/jd6z
   g==;
X-CSE-ConnectionGUID: SaLuC54bQBe6T/q3eP+jvw==
X-CSE-MsgGUID: gV1XegjqSBWV3WkH3sIhSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6520312"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6520312"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:18:43 -0800
X-CSE-ConnectionGUID: bXlbj0/BT7OYlnJtIIJFXw==
X-CSE-MsgGUID: P6p4TedxTZ+9FyERT0KX/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="18932021"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 02:18:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdm5n-000000003ef-1tzu;
	Wed, 16 Dec 2026 10:18:39 +0000
Date: Wed, 16 Dec 2026 11:17:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [morimoto:sound-cleanup-2026-12-16-2 158/288]
 sound/soc/codecs/cs35l56.c:701:26: error: invalid use of undefined type
 'struct snd_soc_dai'
Message-ID: <20261216111218.vGqzjiXv-lkp@intel.com>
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
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261216/20261216111218.vGqzjiXv-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216111218.vGqzjiXv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216111218.vGqzjiXv-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/codecs/cs35l56.c: In function 'cs35l56_sdw_dai_hw_params':
>> sound/soc/codecs/cs35l56.c:701:26: error: invalid use of undefined type 'struct snd_soc_dai'
     701 |         pconfig.num = dai->driver->base;
         |                          ^~
   In file included from include/linux/device.h:15,
                    from include/linux/acpi.h:15,
                    from sound/soc/codecs/cs35l56.c:10:
   sound/soc/codecs/cs35l56.c:706:67: error: invalid use of undefined type 'struct snd_soc_dai'
     706 |                 dev_err(dev, "%s: Failed to add stream: %d\n", dai->name, ret);
         |                                                                   ^~
   include/linux/dev_printk.h:110:37: note: in definition of macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                                     ^~~~~~~~~~~
   sound/soc/codecs/cs35l56.c:706:17: note: in expansion of macro 'dev_err'
     706 |                 dev_err(dev, "%s: Failed to add stream: %d\n", dai->name, ret);
         |                 ^~~~~~~
--
   sound/soc/sdca/sdca_asoc.c: In function 'sdca_asoc_dai_is_pdm':
>> sound/soc/sdca/sdca_asoc.c:1933:61: error: invalid use of undefined type 'struct snd_soc_dai'
    1933 |         struct sdca_entity *entity = &function->entities[dai->id];
         |                                                             ^~
--
   sound/soc/intel/boards/bytcr_rt5640.c: In function 'byt_rt5640_exit':
>> sound/soc/intel/boards/bytcr_rt5640.c:1511:79: error: invalid use of undefined type 'struct snd_soc_dai'
    1511 |         struct snd_soc_component *component = snd_soc_rtd_to_codec(runtime, 0)->component;
         |                                                                               ^~
--
   sound/soc/intel/boards/bytcr_rt5651.c: In function 'byt_rt5651_exit':
>> sound/soc/intel/boards/bytcr_rt5651.c:717:75: error: invalid use of undefined type 'struct snd_soc_dai'
     717 |         struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
         |                                                                           ^~
--
   sound/soc/intel/boards/bytcht_cx2072x.c: In function 'byt_cht_cx2072x_exit':
>> sound/soc/intel/boards/bytcht_cx2072x.c:108:71: error: invalid use of undefined type 'struct snd_soc_dai'
     108 |         struct snd_soc_component *codec = snd_soc_rtd_to_codec(rtd, 0)->component;
         |                                                                       ^~
--
   sound/soc/intel/boards/bytcht_es8316.c: In function 'byt_cht_es8316_exit':
>> sound/soc/intel/boards/bytcht_es8316.c:272:75: error: invalid use of undefined type 'struct snd_soc_dai'
     272 |         struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
         |                                                                           ^~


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
