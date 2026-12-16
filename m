Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440354;
	b=U3DnRYYtY1TZ2dnSnnpjpCxTUstfKGnL8ofQgTJ5znI2GVgxi4j2qp45N4objXa3MeWk
	 0u13Q5UOar9nVt9ZevwEIsXZtDTuwlqJEEfkoLBVpHmpSbCJubG3ie6vjoPet99oY9ezA
	 /A4kHbDHCoo+WVLbvQN0HVyaAIQAQvZdSoGR5NhkGCDuwedFXPdFhO35sGNEvlaqaZU0g
	 6ls3cRymMplpMSbJzdl/7CGNrfo456O9lKnjRVZUXq14Fd6cIsS2vuI/6dZAy63gyCCBt
	 8T3Vw1X5XUIdZrpxTA9fhsb+MjBBLuAwuvP6/1BZDWWknk2xoYcqtYlsb9W+gAZZ1PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440354;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gitdTNW/dLyifNrs0ssOtehbI+6WmQnmI6yDlTYwwBs=;
	b=YDDCqpF8pdFenIafY6mxGxpKcjD8lhkOmBXpAflkAY9iF3A8tjFqr73DF4fFW3M/ySXj
	 Tvbrb2qsywmPXkejlNkk7YduasbIk20hZNgMC9PliLZyqOqoXh7yi+NDvlvGeOvy3Pwi8
	 YghzXlqiTiCpGpqBryYwgAhWIk3OzJHn1lc4sy7UxMlE3XiAQ/2jEEQJ2GAfFr1vHTH7a
	 j4BIqYrmtGcytGrynOVJePi1DB0e9ldz4rrpD6zW9tZqT2SD+RNMhAzSHnEf5GJ7kJqUl
	 +wKst9HGRMdELw54W9ZIGNWSkmD01o7wGBS1UofMbPNwpuMyEm4NK8++Y8nTTSaTxCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HIHbxnZc;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEC4606A321
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 16:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEC4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HIHbxnZc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797440353; x=1828976353;
  h=date:from:to:cc:subject:message-id;
  bh=gitdTNW/dLyifNrs0ssOtehbI+6WmQnmI6yDlTYwwBs=;
  b=HIHbxnZcuvCSWjRI0Wom8caqx6Uwa9CBvwVbF2P2HzxbZcSdqyicH/pW
   579SScA2E5qwwpxUCiKxwHNEDRBOG+o98jPPFZMgBeOmwcpjvv1LVpDQ/
   Y0lbhWeetnsEwmLodQR4tzd8ZoHIPEiDnY3LGWZ3Y3+nZCr4Ai/UvNhmC
   +ihS/JxbfM28BSHJVCPpwXtSY19v3mSas9PDOkhav59K4atdNfBdezr+o
   FVZljpdkeeSK67o/+boug6tNPtj7xOjQBl+40G0GHj/AUCABZFWk2h1Jm
   yYWO5mrmvpl/h8Hg5Z4LbHr2EWMB+9ZLBESz4Ml0r2y9JcucA5ViG0+n6
   A==;
X-CSE-ConnectionGUID: OI8WEG5+TOavDZ6UvpLuVA==
X-CSE-MsgGUID: 058bKZnoTKWEbEYZDYEMdw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6608315"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6608315"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:59:09 -0800
X-CSE-ConnectionGUID: RLCyBrcMRkWBRaqR4rkDjA==
X-CSE-MsgGUID: +V0Hn6mQSGO3LpEaSxnThw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17463047"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 16 Dec 2026 08:59:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdsLJ-000000003p3-274y;
	Wed, 16 Dec 2026 16:59:05 +0000
Date: Wed, 16 Dec 2026 17:58:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [morimoto:sound-cleanup-2026-12-16-2 161/288]
 sound/soc/soc-ops-test.c:609:36: error: incomplete definition of type 'struct
 snd_soc_component'
Message-ID: <20261216175537.mxMZD42V-lkp@intel.com>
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
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: x86_64-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216175537.mxMZD42V-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216175537.mxMZD42V-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216175537.mxMZD42V-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/soc-ops-test.c:609:36: error: member reference type 'struct snd_soc_component *' is a pointer; did you mean to use '->'?
     609 |         ret = regmap_write(priv->component.regmap, 0x0, 0x0);
         |                            ~~~~~~~~~~~~~~~^
         |                                           ->
>> sound/soc/soc-ops-test.c:609:36: error: incomplete definition of type 'struct snd_soc_component'
     609 |         ret = regmap_write(priv->component.regmap, 0x0, 0x0);
         |                            ~~~~~~~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   sound/soc/soc-ops-test.c:658:35: error: member reference type 'struct snd_soc_component *' is a pointer; did you mean to use '->'?
     658 |         ret = regmap_read(priv->component.regmap, 0x0, &val);
         |                           ~~~~~~~~~~~~~~~^
         |                                          ->
   sound/soc/soc-ops-test.c:658:35: error: incomplete definition of type 'struct snd_soc_component'
     658 |         ret = regmap_read(priv->component.regmap, 0x0, &val);
         |                           ~~~~~~~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   sound/soc/soc-ops-test.c:697:35: error: member reference type 'struct snd_soc_component *' is a pointer; did you mean to use '->'?
     697 |         ret = regmap_read(priv->component.regmap, 0x0, &val);
         |                           ~~~~~~~~~~~~~~~^
         |                                          ->
   sound/soc/soc-ops-test.c:697:35: error: incomplete definition of type 'struct snd_soc_component'
     697 |         ret = regmap_read(priv->component.regmap, 0x0, &val);
         |                           ~~~~~~~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   6 errors generated.
--
>> sound/soc/codecs/nau8810.c:628:22: error: incomplete definition of type 'struct snd_soc_component'
     628 |                                 dev_err(component->dev, "Failed to set PLL\n");
         |                                         ~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   1 error generated.
--
>> sound/soc/codecs/wm8962.c:3587:20: error: incomplete definition of type 'struct snd_soc_component'
    3587 |                 dev_err(component->dev, "Only GPIO5/GPIO6 can be used as inputs!\n");
         |                         ~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   sound/soc/codecs/wm8962.c:3624:43: error: incomplete definition of type 'struct snd_soc_component'
    3624 |         ret = pm_runtime_resume_and_get(component->dev);
         |                                         ~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   sound/soc/codecs/wm8962.c:3626:20: error: incomplete definition of type 'struct snd_soc_component'
    3626 |                 dev_err(component->dev, "Failed to resume device: %d\n", ret);
         |                         ~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   sound/soc/codecs/wm8962.c:3630:38: error: incomplete definition of type 'struct snd_soc_component'
    3630 |         ret = regmap_read_bypassed(component->regmap, WM8962_GPIO_BASE + offset, &val);
         |                                    ~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   sound/soc/codecs/wm8962.c:3632:20: error: incomplete definition of type 'struct snd_soc_component'
    3632 |                 dev_err(component->dev, "Failed to read GP%d_LVL: %d\n", offset + 1, ret);
         |                         ~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   sound/soc/codecs/wm8962.c:3633:27: error: incomplete definition of type 'struct snd_soc_component'
    3633 |                 pm_runtime_put(component->dev);
         |                                ~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   sound/soc/codecs/wm8962.c:3637:26: error: incomplete definition of type 'struct snd_soc_component'
    3637 |         pm_runtime_put(component->dev);
         |                        ~~~~~~~~~^
   include/sound/soc.h:422:8: note: forward declaration of 'struct snd_soc_component'
     422 | struct snd_soc_component;
         |        ^
   7 errors generated.


vim +609 sound/soc/soc-ops-test.c

b00ec42dff9952 HyeongJun An 2026-10-19  578  
27702ec9baefa0 HyeongJun An 2026-12-13  579  KUNIT_DEFINE_ACTION_WRAPPER(soc_ops_test_card_free, snd_card_free,
27702ec9baefa0 HyeongJun An 2026-12-13  580  			    struct snd_card *);
27702ec9baefa0 HyeongJun An 2026-12-13  581  
27702ec9baefa0 HyeongJun An 2026-12-13  582  /*
27702ec9baefa0 HyeongJun An 2026-12-13  583   * Add the control to a card that is never registered, so userspace
27702ec9baefa0 HyeongJun An 2026-12-13  584   * cannot reach it, and clear its register
27702ec9baefa0 HyeongJun An 2026-12-13  585   */
27702ec9baefa0 HyeongJun An 2026-12-13  586  static struct snd_soc_card *soc_ops_test_limit_card(struct kunit *test,
27702ec9baefa0 HyeongJun An 2026-12-13  587  						    const struct snd_kcontrol_new *template)
27702ec9baefa0 HyeongJun An 2026-12-13  588  {
27702ec9baefa0 HyeongJun An 2026-12-13  589  	struct soc_ops_test_priv *priv = test->priv;
27702ec9baefa0 HyeongJun An 2026-12-13  590  	struct snd_soc_card *card;
27702ec9baefa0 HyeongJun An 2026-12-13  591  	struct device *dev;
27702ec9baefa0 HyeongJun An 2026-12-13  592  	int ret;
27702ec9baefa0 HyeongJun An 2026-12-13  593  
27702ec9baefa0 HyeongJun An 2026-12-13  594  	dev = kunit_device_register(test, "soc_ops_test_card");
27702ec9baefa0 HyeongJun An 2026-12-13  595  	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
27702ec9baefa0 HyeongJun An 2026-12-13  596  	card = kunit_kzalloc(test, sizeof(*card), GFP_KERNEL);
27702ec9baefa0 HyeongJun An 2026-12-13  597  	KUNIT_ASSERT_NOT_NULL(test, card);
27702ec9baefa0 HyeongJun An 2026-12-13  598  	card->dev = dev;
27702ec9baefa0 HyeongJun An 2026-12-13  599  
27702ec9baefa0 HyeongJun An 2026-12-13  600  	ret = snd_card_new(dev, -1, NULL, THIS_MODULE, 0, &card->snd_card);
27702ec9baefa0 HyeongJun An 2026-12-13  601  	KUNIT_ASSERT_EQ(test, ret, 0);
27702ec9baefa0 HyeongJun An 2026-12-13  602  	ret = kunit_add_action_or_reset(test, soc_ops_test_card_free, card->snd_card);
27702ec9baefa0 HyeongJun An 2026-12-13  603  	KUNIT_ASSERT_EQ(test, ret, 0);
27702ec9baefa0 HyeongJun An 2026-12-13  604  
27702ec9baefa0 HyeongJun An 2026-12-13  605  	ret = snd_ctl_add(card->snd_card,
27702ec9baefa0 HyeongJun An 2026-12-13  606  			  snd_soc_cnew(template, &priv->component, NULL, NULL));
27702ec9baefa0 HyeongJun An 2026-12-13  607  	KUNIT_ASSERT_EQ(test, ret, 0);
27702ec9baefa0 HyeongJun An 2026-12-13  608  
27702ec9baefa0 HyeongJun An 2026-12-13 @609  	ret = regmap_write(priv->component.regmap, 0x0, 0x0);
27702ec9baefa0 HyeongJun An 2026-12-13  610  	KUNIT_ASSERT_FALSE(test, ret);
27702ec9baefa0 HyeongJun An 2026-12-13  611  
27702ec9baefa0 HyeongJun An 2026-12-13  612  	return card;
27702ec9baefa0 HyeongJun An 2026-12-13  613  }
27702ec9baefa0 HyeongJun An 2026-12-13  614  

:::::: The code at line 609 was first introduced by commit
:::::: 27702ec9baefa04c222990d222aa77a410a4e79c ASoC: ops-test: Test snd_soc_limit_volume()

:::::: TO: HyeongJun An <sammiee5311@gmail.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
