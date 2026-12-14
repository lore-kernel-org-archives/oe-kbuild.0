Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210893;
	b=vC/MgamL/4yhICY5Cs65Nw+3dyh/3pMl/kmlEcESMuZzu6gI3b/rXUVnCdk1ptTAdeuf
	 jkcm7y47UrxaZoeVfcB6vi0Wrwq+WoBhmBXlCdfmG5GTsJeqtCx1aktGnBVwWF5WUtyMb
	 r0u0iGhhkNTr7hwQDHZMU50prI1xv5DwCNJRCuvkBysQ/HSxeWDite2ce/1TAIgNQyVDP
	 7/JbxazC7AfwIfLq2/MQqrX+i0VEOf5Xjl5sg2Qyjyeq3hHOvc+ZpIOPOUUmqC0r8det3
	 5t7qc3AwkxMo2UQdvR7qmEUSrTw3nA233fWpNOABbLd9isXpB30WhQ0x/9nvHiNjYSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210893;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A2h3lhO59eZVTTFfdyc9KjfVvjC/JuArmF5nzd4cfaQ=;
	b=b1KmxCUtSg2xmqm2JeBh48+DWMGcWgnMvzWDASc1zAPOyW9K/V49sRH+gsUPY5MhE27J
	 wIw/3ZxF5AWxhjqkFna8IiSlFnwTEi4X0JrNQOS1Ck3Mw/DoEu/HUIHSrD5j9kIMUqhkL
	 AAwj5ZYoHSY+LRpc8nd3/1orcZ1xaEqp2pGC3HDToFtOW+yRag/yMXLfzy24x7EvM9B34
	 XZdB9qLfpIuIx2WQIHaCn3dyQCYB/JbHrd5y3qSeLlL1r8ecQ4sP2M/VqqL/3DCV+8L32
	 aCJS/OGCBZzvZiP9G47Nj4KL75/GNN/P4Y9VXWGckyOqY00He7sFk+2wRKoDXvhAzoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N96QE4D4;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70581606A31D
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 01:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70581606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N96QE4D4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797210893; x=1828746893;
  h=date:from:to:cc:subject:message-id;
  bh=A2h3lhO59eZVTTFfdyc9KjfVvjC/JuArmF5nzd4cfaQ=;
  b=N96QE4D4PuUyAyA4wQ10lk6Q1yQibCG4Mu6Qqe2vSIdA4AW8Y5hnGPm3
   otzMGl7Ivw3jZlFUCEsM8TOIVrofwYT8GnaCnqa0wvBc7/H827qYLNLuZ
   0gIJEP0EJR0jFAqrBXazGPRLeQlSwLXVtJw3xur7wddXz4GYcQSmCMql7
   Cg3l9P/mdEJK+KufKlwMxWKUqE726K8qkmHUFwPDYO7zEp+H4FsYV7NKj
   7kDvTbdfguZGs2KA7cl1+VI2h3IQWDmpX50esEs2xaSKDFeh/Vlw2ux2o
   QCANnOjahlKBLqzu5OkBI31Y0GQsucDEPlMhN3YQ+GJkehLvWwZEywIyx
   g==;
X-CSE-ConnectionGUID: blExoEhZQMeJPLTNDjaWaA==
X-CSE-MsgGUID: nJwEf2LkR/ut2wMk7E09EA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6098682"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6098682"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 17:14:52 -0800
X-CSE-ConnectionGUID: aQo6zd3rQZuYFQnthspB9w==
X-CSE-MsgGUID: rje3OYZjT7Gimi6r7WpYSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16266055"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 13 Dec 2026 17:14:50 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcueN-000000002ir-41rW;
	Mon, 14 Dec 2026 01:14:47 +0000
Date: Mon, 14 Dec 2026 02:14:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [linux-next:master 7646/20321]
 sound/soc/codecs/nau8310.c:684:28-29: WARNING opportunity for max()
Message-ID: <20261214020927.hOUcAHeD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Neo Chang <YLCHANG2@nuvoton.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: 8aaede9ea8acf58db6e2622d97c29902a8acf0e3 [7646/20321] ASoC: codecs: nau8310: Add support for NAU83G10 amplifier
:::::: branch date: 2 days ago
:::::: commit date: 3 weeks ago
config: hexagon-randconfig-r2109-20261212 (https://download.01.org/0day-ci/archive/20261214/20261214020927.hOUcAHeD-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 46df0d77dc500b16a9688600632595f2523acea4)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261214020927.hOUcAHeD-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> sound/soc/codecs/nau8310.c:684:28-29: WARNING opportunity for max()

vim +684 sound/soc/codecs/nau8310.c

8aaede9ea8acf5 Neo Chang 2026-11-18  657  
8aaede9ea8acf5 Neo Chang 2026-11-18  658  static int nau8310_clock_apply(struct nau8310 *nau8310,
8aaede9ea8acf5 Neo Chang 2026-11-18  659  	const struct nau8310_srate_attr *srate_table,
8aaede9ea8acf5 Neo Chang 2026-11-18  660  	int n1_sel, int mclk_mult_sel, int n2_sel, int dsp_mult_sel)
8aaede9ea8acf5 Neo Chang 2026-11-18  661  {
8aaede9ea8acf5 Neo Chang 2026-11-18  662  	struct regmap *regmap = nau8310->regmap;
8aaede9ea8acf5 Neo Chang 2026-11-18  663  	int mult_sel;
8aaede9ea8acf5 Neo Chang 2026-11-18  664  	unsigned int ctrl_val = 0;
8aaede9ea8acf5 Neo Chang 2026-11-18  665  
8aaede9ea8acf5 Neo Chang 2026-11-18  666  	static const unsigned int mclkx_val[] = {
8aaede9ea8acf5 Neo Chang 2026-11-18  667  		/* multiplier 4x, i.e. 2^2 */
8aaede9ea8acf5 Neo Chang 2026-11-18  668  		[2] = NAU8310_MCLK4XEN,
8aaede9ea8acf5 Neo Chang 2026-11-18  669  		/* multiplier 8x, i.e. 2^3 */
8aaede9ea8acf5 Neo Chang 2026-11-18  670  		[3] = NAU8310_MCLK8XEN | NAU8310_MCLK4XEN,
8aaede9ea8acf5 Neo Chang 2026-11-18  671  		/* multiplier 16x, i.e. 2^4 */
8aaede9ea8acf5 Neo Chang 2026-11-18  672  		[4] = NAU8310_MCLK16XEN | NAU8310_MCLK8XEN | NAU8310_MCLK4XEN,
8aaede9ea8acf5 Neo Chang 2026-11-18  673  	};
8aaede9ea8acf5 Neo Chang 2026-11-18  674  
8aaede9ea8acf5 Neo Chang 2026-11-18  675  	if (dsp_mult_sel < 0 || dsp_mult_sel >= ARRAY_SIZE(dsp_src_mult) ||
8aaede9ea8acf5 Neo Chang 2026-11-18  676  		n2_sel < 0 || n2_sel >= ARRAY_SIZE(mclk_n2_div) ||
8aaede9ea8acf5 Neo Chang 2026-11-18  677  		n1_sel < 0 || n1_sel >= ARRAY_SIZE(mclk_n1_div)) {
8aaede9ea8acf5 Neo Chang 2026-11-18  678  		dev_err(nau8310->dev, "The fs %d isn't support in DSP.", srate_table->fs);
8aaede9ea8acf5 Neo Chang 2026-11-18  679  		return -EINVAL;
8aaede9ea8acf5 Neo Chang 2026-11-18  680  	}
8aaede9ea8acf5 Neo Chang 2026-11-18  681  
8aaede9ea8acf5 Neo Chang 2026-11-18  682  	if (mclk_mult_sel != CLK_PROC_BYPASS) {
8aaede9ea8acf5 Neo Chang 2026-11-18  683  		ctrl_val |= mclk_src_mult[mclk_mult_sel].val << NAU8310_MCLK_SEL_SFT;
8aaede9ea8acf5 Neo Chang 2026-11-18 @684  		mult_sel = (mclk_mult_sel > dsp_mult_sel ? mclk_mult_sel : dsp_mult_sel);
8aaede9ea8acf5 Neo Chang 2026-11-18  685  	} else
8aaede9ea8acf5 Neo Chang 2026-11-18  686  		mult_sel = dsp_mult_sel;
8aaede9ea8acf5 Neo Chang 2026-11-18  687  
8aaede9ea8acf5 Neo Chang 2026-11-18  688  	if (mult_sel < 2 || mult_sel > 4)
8aaede9ea8acf5 Neo Chang 2026-11-18  689  		return -EINVAL;
8aaede9ea8acf5 Neo Chang 2026-11-18  690  
8aaede9ea8acf5 Neo Chang 2026-11-18  691  	if (srate_table->adc_div >= 0) {
8aaede9ea8acf5 Neo Chang 2026-11-18  692  		regmap_update_bits(regmap, NAU8310_R03_CLK_CTRL,
8aaede9ea8acf5 Neo Chang 2026-11-18  693  			NAU8310_CLK_ADC_DIV2 | NAU8310_CLK_ADC_DIV4,
8aaede9ea8acf5 Neo Chang 2026-11-18  694  			srate_table->adc_div << NAU8310_CLK_ADC_DIV4_SFT);
8aaede9ea8acf5 Neo Chang 2026-11-18  695  	}
8aaede9ea8acf5 Neo Chang 2026-11-18  696  
8aaede9ea8acf5 Neo Chang 2026-11-18  697  	regmap_update_bits(regmap, NAU8310_R40_CLK_DET_CTRL,
8aaede9ea8acf5 Neo Chang 2026-11-18  698  		NAU8310_SRATE_MASK | NAU8310_DIV_MAX | NAU8310_ALT_SRATE_EN,
8aaede9ea8acf5 Neo Chang 2026-11-18  699  		(srate_table->range << NAU8310_SRATE_SFT) |
8aaede9ea8acf5 Neo Chang 2026-11-18  700  		(srate_table->max ? NAU8310_DIV_MAX : 0) |
8aaede9ea8acf5 Neo Chang 2026-11-18  701  		(srate_table->fs == 44100 ? NAU8310_ALT_SRATE_EN : 0));
8aaede9ea8acf5 Neo Chang 2026-11-18  702  
8aaede9ea8acf5 Neo Chang 2026-11-18  703  	regmap_update_bits(regmap, NAU8310_R03_CLK_CTRL,
8aaede9ea8acf5 Neo Chang 2026-11-18  704  		NAU8310_MCLK_SRC_MASK, mclk_n2_div[n2_sel].val);
8aaede9ea8acf5 Neo Chang 2026-11-18  705  
8aaede9ea8acf5 Neo Chang 2026-11-18  706  	ctrl_val |= (dsp_src_mult[dsp_mult_sel].val << NAU8310_CLK_DSP_SRC_SFT) |
8aaede9ea8acf5 Neo Chang 2026-11-18  707  		(mclk_n1_div[n1_sel].val << NAU8310_CLK_MUL_SRC_SFT);
8aaede9ea8acf5 Neo Chang 2026-11-18  708  	regmap_update_bits(regmap, NAU8310_R04_ENA_CTRL,
8aaede9ea8acf5 Neo Chang 2026-11-18  709  		NAU8310_CLK_DSP_SRC_MASK | NAU8310_CLK_MUL_SRC_MASK |
8aaede9ea8acf5 Neo Chang 2026-11-18  710  		NAU8310_MCLK_SEL_MASK, ctrl_val);
8aaede9ea8acf5 Neo Chang 2026-11-18  711  
8aaede9ea8acf5 Neo Chang 2026-11-18  712  	regmap_update_bits(regmap, NAU8310_R68_ANALOG_CONTROL_7,
8aaede9ea8acf5 Neo Chang 2026-11-18  713  		NAU8310_MCLKX_MASK, mclkx_val[mult_sel]);
8aaede9ea8acf5 Neo Chang 2026-11-18  714  
8aaede9ea8acf5 Neo Chang 2026-11-18  715  	return 0;
8aaede9ea8acf5 Neo Chang 2026-11-18  716  }
8aaede9ea8acf5 Neo Chang 2026-11-18  717  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
