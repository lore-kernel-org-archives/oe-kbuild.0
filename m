Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448335;
	b=GaJEqdIltRYDo1JcF/OXEyVd9YEnM+N5GiturOgXK4y8zJxfhJBEp+0ezHuImnzb20hM
	 DzO0OFz7yqbWtuCCx/dcG/UaUrtFudmbGN0D8odQa6FVBRZTzluWippEMqhoNr/FXhEbH
	 BEXfjVVlT5IwfgqzttSE/JTMaJUwzZd52tf5q1COzASZiS5TjI8e+lywNaTXceMO5gTj6
	 NbnKu9gMtADSWmsvr2Gih/0zF9mn/ABrIBQpyvpv6ClWQiaQh0TpzWuVE2KUdkNoo3I44
	 Rdy1GfQLFbMFPd5ITjbWVUpuZ3R7ntIT8loHYbzK/SuxWUcFhX7vtggSKU4tUcJ/xRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448335;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gknUE55pr7O95F9dcDQNVmoH59wtIVgXafC52GG8SYI=;
	b=qNi5XDPYrrfyYDVptKBe0qpoM+8z7f5fLoDJr0jXPW3PLKMnM4grsFdf9Icxk+QWCoYV
	 GV8FcbYlylqYbrP//YeMaPU5WmnDCXebZO83wpEuQCNSeMuY6w6ddHIVRYs2o+4WjFA7y
	 7lfYxAUtwQyN2Gs/dh7tFbqj82ltkI3jQ7ev4LK6o9YAmUKsMFA+XW9PGfekq4nwivlv0
	 hlXc8K3DsZ4k+wHaLJHUkb1mkmgdz9qVtdZzF4yetzDiLcAgVicw5XNL8E0ZjaIGHMG0z
	 DmrK599jlQfz0ApmYUGdhrLsWUba7RgVx7xhlrLBkeJlFijyTMf7ppfkY82au/z3vCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OsTGFot7;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721D4606A320
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 19:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721D4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OsTGFot7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797448335; x=1828984335;
  h=date:from:to:cc:subject:message-id;
  bh=gknUE55pr7O95F9dcDQNVmoH59wtIVgXafC52GG8SYI=;
  b=OsTGFot7MOCYY73XrUbvTFYp5SkAX2UfjZsuO9gLXWIbAGmZH7Rmv2P6
   6Y3i8UtHYRHNkBxPsc/kL0PTefO13ttCxG9KdRWtUEjuBHqo655R0Ec3M
   kVlSkTa445qADD6BeuHrgYM8/g/bKilObQ5tge/vmMWY6f/kCsqKkJUqD
   VvzYTAWISk3tbIwRZQ5bI+PteMPSG6adnGaA7o0yCFzg4SscA6wJMXXyo
   pK7ZxJKzxkt6TXm5Bs3jdsuo3mwpgxgQJOxXpY+pImzUZwo8sJ5NzGrQn
   FTcMo4/4Esaq7SUDhNpnHhm7U+2gpeZGznTs1ttbpFLABrM1IKB9JYkLm
   w==;
X-CSE-ConnectionGUID: xMw6FwtmTDSXan+xSEtkHw==
X-CSE-MsgGUID: 8BF6rSXrR5WaBq2vidhn1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6574297"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6574297"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 11:12:14 -0800
X-CSE-ConnectionGUID: 70zcovgoQjynmdx7rdUUnw==
X-CSE-MsgGUID: UGWE4JXBQx2aIi+w80OhAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19069704"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 11:12:13 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xduQ7-000000003rR-1J44;
	Wed, 16 Dec 2026 19:12:11 +0000
Date: Wed, 16 Dec 2026 20:11:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [morimoto:sound-cleanup-2026-12-16-2 177/288]
 sound/soc/soc-ops-test.c:596:35: error: invalid application of 'sizeof' to an
 incomplete type 'struct snd_soc_card'
Message-ID: <20261216200851.v98JZqbQ-lkp@intel.com>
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
commit: f250a538c3aa9894d17b54ffab61f22c2b79f08c [177/288] ASoC: move struct snd_soc_card/snd_soc_card_driver to soc-card.[hc]
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: x86_64-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216200851.v98JZqbQ-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216200851.v98JZqbQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216200851.v98JZqbQ-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/soc/soc-ops-test.c:596:35: error: invalid application of 'sizeof' to an incomplete type 'struct snd_soc_card'
     596 |         card = kunit_kzalloc(test, sizeof(*card), GFP_KERNEL);
         |                                          ^~~~~~~
   include/sound/soc.h:417:8: note: forward declaration of 'struct snd_soc_card'
     417 | struct snd_soc_card;
         |        ^
>> sound/soc/soc-ops-test.c:598:6: error: incomplete definition of type 'struct snd_soc_card'
     598 |         card->dev = dev;
         |         ~~~~^
   include/sound/soc.h:417:8: note: forward declaration of 'struct snd_soc_card'
     417 | struct snd_soc_card;
         |        ^
   sound/soc/soc-ops-test.c:600:57: error: incomplete definition of type 'struct snd_soc_card'
     600 |         ret = snd_card_new(dev, -1, NULL, THIS_MODULE, 0, &card->snd_card);
         |                                                            ~~~~^
   include/sound/soc.h:417:8: note: forward declaration of 'struct snd_soc_card'
     417 | struct snd_soc_card;
         |        ^
   sound/soc/soc-ops-test.c:602:68: error: incomplete definition of type 'struct snd_soc_card'
     602 |         ret = kunit_add_action_or_reset(test, soc_ops_test_card_free, card->snd_card);
         |                                                                       ~~~~^
   include/sound/soc.h:417:8: note: forward declaration of 'struct snd_soc_card'
     417 | struct snd_soc_card;
         |        ^
   sound/soc/soc-ops-test.c:605:24: error: incomplete definition of type 'struct snd_soc_card'
     605 |         ret = snd_ctl_add(card->snd_card,
         |                           ~~~~^
   include/sound/soc.h:417:8: note: forward declaration of 'struct snd_soc_card'
     417 | struct snd_soc_card;
         |        ^
   sound/soc/soc-ops-test.c:609:36: error: member reference type 'struct snd_soc_component *' is a pointer; did you mean to use '->'?
     609 |         ret = regmap_write(priv->component.regmap, 0x0, 0x0);
         |                            ~~~~~~~~~~~~~~~^
         |                                           ->
   sound/soc/soc-ops-test.c:609:36: error: incomplete definition of type 'struct snd_soc_component'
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
   11 errors generated.
--
>> sound/soc/sdw_utils/soc_sdw_ti_amp.c:35:15: error: incomplete definition of type 'struct snd_soc_card'
      35 |                 dev_err(card->dev, "%s update failed %d\n",
         |                         ~~~~^
   include/sound/soc.h:417:8: note: forward declaration of 'struct snd_soc_card'
     417 | struct snd_soc_card;
         |        ^
   1 error generated.


vim +596 sound/soc/soc-ops-test.c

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
27702ec9baefa0 HyeongJun An 2026-12-13 @596  	card = kunit_kzalloc(test, sizeof(*card), GFP_KERNEL);
27702ec9baefa0 HyeongJun An 2026-12-13  597  	KUNIT_ASSERT_NOT_NULL(test, card);
27702ec9baefa0 HyeongJun An 2026-12-13 @598  	card->dev = dev;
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
27702ec9baefa0 HyeongJun An 2026-12-13  609  	ret = regmap_write(priv->component.regmap, 0x0, 0x0);
27702ec9baefa0 HyeongJun An 2026-12-13  610  	KUNIT_ASSERT_FALSE(test, ret);
27702ec9baefa0 HyeongJun An 2026-12-13  611  
27702ec9baefa0 HyeongJun An 2026-12-13  612  	return card;
27702ec9baefa0 HyeongJun An 2026-12-13  613  }
27702ec9baefa0 HyeongJun An 2026-12-13  614  

:::::: The code at line 596 was first introduced by commit
:::::: 27702ec9baefa04c222990d222aa77a410a4e79c ASoC: ops-test: Test snd_soc_limit_volume()

:::::: TO: HyeongJun An <sammiee5311@gmail.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
