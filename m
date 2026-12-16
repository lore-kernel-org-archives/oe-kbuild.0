Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433022;
	b=mlgmhCWuK0m3/tq5krnYj65mAmUczUarpTVEuaMcnsFMlJbTfrht89mnYl338DKrxYs+
	 Aegl8U/C5lNGWA8RxNL4AeeBFROtO00Y7e19qcp9wZ7lAG7Vu3qbUBlun6zyK1QusBSos
	 fmsuekps2SNpjtlvyNCaPUIdYgaGs3Srf0iT2Pzu56Suj3oos1M9iFibXHP28qD6LukVG
	 /jssQJ1i1yqL4jLu/cJVq4a93ykOhFhLFCi6FrsGYbWgEmjnAuL/OcOAjPlFaO7Sf27tk
	 JU30JWYvqGQcEeuQ0z32wZPvTNAz2iI5Yu5T3UXtbzOhewi5onnY404AJnzlshelWaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433022;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zLp83mroCTg5kHFtCVpfNuCpozeXJC8Swk1yOEdLahw=;
	b=J/FQYkslKWJx5el5GmidsjOdhOan1ijZ0ddoI6aARuZin0Kp+r8/Zb5x/wX5A6wcqD1Z
	 c8BqvHMGxVR4n7KaqNzvCwtl1ZrMRa/wmxlePPQJerhAp+oLCiOISTNaiqBZWHGN6vcwX
	 TNRbjZAzU+zZgUEpMR8g+wEXpDS6xc00f5ENRmSz2mmXxqh/TBwcnebRKSnxLVMHVQudc
	 2wGRBv3smKHACks2ttAejwn0k6xKxZKKHV4o7ScBCJsid80GNLMpzGeE8VwcSkn8tAIWW
	 ZrCNmijULtqE3NRnJsOoQrBzfCKBF8rOUFJbnctCOAdRqAJh4XiLmwsxq48Rx/7iXMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VJoPJikQ;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CF8606A337
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 14:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57CF8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VJoPJikQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797433022; x=1828969022;
  h=date:from:to:cc:subject:message-id;
  bh=zLp83mroCTg5kHFtCVpfNuCpozeXJC8Swk1yOEdLahw=;
  b=VJoPJikQnK/DbXAdr0sHIssGeXBS9CJLpDi/6+AcRh0DJcakVvozu0s3
   bIMXkH9A10pF6Ioj0TL6CVCt+nKlnVqmnzF4SIPflkYHn73i8gLwhVtJy
   HlRVhCWDlj0LUQAOj/WntMje4PNE1sD1S2xyMQhXbKVGcQIYiJ61ahJ3l
   B+zuNdMpx1g9CN5TFmrSwwiCs3PB6ufWGiM+SaG+10PJNQXwJY8KPPvFV
   O08G3wAYfbp29v66unzrjRdYdwCs5OASMz/OjhZ5N4PF4+zYr2kKxit+H
   bPgkm/WTRvBor15RsXPf2S66qaj5GdEyM8fxq9igK348NfdsDkCKEncRU
   w==;
X-CSE-ConnectionGUID: Us3o0UbqQPGASrb+K2FSsg==
X-CSE-MsgGUID: XUjadQ6ETuqJEuP7AWIldg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6417177"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6417177"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:57:01 -0800
X-CSE-ConnectionGUID: BQ9ZsM79SOqUs+ZhQ5OP7w==
X-CSE-MsgGUID: 7Xq9sHgRSly2N0rhFnT/1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17222905"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 16 Dec 2026 06:57:00 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdqR7-000000003mp-1fSz;
	Wed, 16 Dec 2026 14:56:57 +0000
Date: Wed, 16 Dec 2026 15:56:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [morimoto:sound-cleanup-2026-12-16-2 177/288]
 sound/soc/soc-ops-test.c:596:42: error: invalid application of 'sizeof' to
 incomplete type 'struct snd_soc_card'
Message-ID: <20261216155339.0gcgad5Q-lkp@intel.com>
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
:::::: branch date: 11 hours ago
:::::: commit date: 11 hours ago
config: i386-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216155339.0gcgad5Q-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216155339.0gcgad5Q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216155339.0gcgad5Q-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/soc-ops-test.c: In function 'soc_ops_test_limit_card':
>> sound/soc/soc-ops-test.c:596:42: error: invalid application of 'sizeof' to incomplete type 'struct snd_soc_card'
     596 |         card = kunit_kzalloc(test, sizeof(*card), GFP_KERNEL);
         |                                          ^
>> sound/soc/soc-ops-test.c:598:13: error: invalid use of undefined type 'struct snd_soc_card'
     598 |         card->dev = dev;
         |             ^~
   sound/soc/soc-ops-test.c:600:64: error: invalid use of undefined type 'struct snd_soc_card'
     600 |         ret = snd_card_new(dev, -1, NULL, THIS_MODULE, 0, &card->snd_card);
         |                                                                ^~
   sound/soc/soc-ops-test.c:602:75: error: invalid use of undefined type 'struct snd_soc_card'
     602 |         ret = kunit_add_action_or_reset(test, soc_ops_test_card_free, card->snd_card);
         |                                                                           ^~
   sound/soc/soc-ops-test.c:605:31: error: invalid use of undefined type 'struct snd_soc_card'
     605 |         ret = snd_ctl_add(card->snd_card,
         |                               ^~
   sound/soc/soc-ops-test.c:609:43: error: 'priv->component' is a pointer; did you mean to use '->'?
     609 |         ret = regmap_write(priv->component.regmap, 0x0, 0x0);
         |                                           ^
         |                                           ->
   sound/soc/soc-ops-test.c: In function 'soc_ops_test_limit_volume':
   sound/soc/soc-ops-test.c:658:42: error: 'priv->component' is a pointer; did you mean to use '->'?
     658 |         ret = regmap_read(priv->component.regmap, 0x0, &val);
         |                                          ^
         |                                          ->
   sound/soc/soc-ops-test.c: In function 'soc_ops_test_limit_volume_sx':
   sound/soc/soc-ops-test.c:697:42: error: 'priv->component' is a pointer; did you mean to use '->'?
     697 |         ret = regmap_read(priv->component.regmap, 0x0, &val);
         |                                          ^
         |                                          ->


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
