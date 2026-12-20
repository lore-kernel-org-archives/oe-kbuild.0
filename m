Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748140;
	b=DlxM1tbnsVd7xa1jnCJHsCHGZBs5jV23mwM+didQpoFHbT4G6+Wqgdm3yCOwj15bdr6Y
	 gko2WOaaVs2jqn8vS7Y9T0goNOiZm/6bCexs4fl9DGLvlT/94PRQpeHGqkZC24rTxtcs2
	 KXTImqYHb4ry1Eltjldl015p8VgFtW/4i2suxjXnzirUaSIngheTLnFvuBQiKwIWWxQrL
	 2uqe57Jj0WYybr9liOTSxqP9WTD2hLRG2640S1X0uIMEpQr490wvQjAPCMfBWsfYNcYx6
	 tW4Kt5elQSaGwq3DhXSmFO/WT34Fp/72MvW2ZK4N9NQfZXPfkyvJP6YcBjnsC9lXpCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748140;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=lso0sXA7IrsfJdLodWlgpdnm2+wwLYnkwxh3SgPum+E=;
	b=sUyJt2NWacGbLdmY/JhkHMBn9dot2Shgc9fsm9AzqWfyf8nAuHHdO3F5dLuHd+mE7ln9
	 O7jKe9+5sME2yJ8W6xBxPS7PERA5bGg7sOqab9nPpXt0RdmPAPq/qU6hEoUsamzxmh9uE
	 ui93/pVPIk/I+o7Jo5c2fEn3pNtGQh1rq2DQOOx4wbqwq5pWlgKwQMf6EGldOYJf0fA+h
	 iVDGsc+zwnaHH58ZOKfGugJyr4HykWOFxs0rkCMuEZGEUh8nnFg+wGvlbgn5fL8QXUcen
	 k0f1fPFaDp6f9fZpOhAuKzmbRL8CEfcZfKsY7bqvOdM1y+ZO9FDNWPPe/iTIUeBwuBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J7dDluO3;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51715606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 06:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51715606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J7dDluO3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797748138; x=1829284138;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=lso0sXA7IrsfJdLodWlgpdnm2+wwLYnkwxh3SgPum+E=;
  b=J7dDluO3BgvxXkxzNdIejSBJKPiXV9XjXO99EpeA6QgEcs9KbMbZc/Yt
   wMb5qHmZUDYPs1Y+Z34a438Oq+wjoqS/WJlsPmVvl9fLWGIZoRMDewKr5
   rOIGvVNjgX2syOw6y3Ner8D/E5XhQPSfrB/KiHfCyZP6p79yty517QiK4
   yNh5SyvbXjZ2JVSxsB9oxXaR+zBbEG/TGDILaDtM6HR/gXoFoXOTCoMw5
   eU+DLJgBxQHYLrM5FoO5yfMOZndtZfNqfTze60Putbdueg9Si/8Y4H2Ge
   M5J4WdLAL4fvMdRua7ILdqkwWTD/8rsSFo2rRU4WXR9gQepHZUBE8qnqs
   Q==;
X-CSE-ConnectionGUID: 1r9jZvcTQcO8canD+FHWug==
X-CSE-MsgGUID: FvdK4HUWQKuiD8hakSLj5A==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6875775"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6875775"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 22:28:57 -0800
X-CSE-ConnectionGUID: SLCIxECCSPGV5Ht/Imp9Bg==
X-CSE-MsgGUID: 4y91sVdcRU+VPoDtT38JcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18431597"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 19 Dec 2026 22:28:56 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfAPe-000000005Fz-0EFI;
	Sun, 20 Dec 2026 06:28:54 +0000
Date: Sun, 20 Dec 2026 07:28:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v6 2/4] i2c: atciic100: Add ATCIIC100 I2C driver
Message-ID: <20261220072748.YkLJ80fU-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261217134125.370158-3-cl634@andestech.com>
References: <20261217134125.370158-3-cl634@andestech.com>
TO: CL Wang <cl634@andestech.com>
TO: Andi Shyti <andi.shyti@kernel.org>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Paul Walmsley <pjw@kernel.org>
TO: Palmer Dabbelt <palmer@dabbelt.com>
TO: Albert Ou <aou@eecs.berkeley.edu>
TO: Alexandre Ghiti <alex@ghiti.fr>
CC: linux-i2c@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: linux-riscv@lists.infradead.org
CC: "Ben Zong-You Xie" <ben717@andestech.com>
CC: "Tim Shih-Ting Ouyang" <tim609@andestech.com>
CC: CL Wang <cl634@andestech.com>

Hi CL,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 7b3612147f0d23c50b2c4dd6d4fd2b02996d0b39]

url:    https://github.com/intel-lab-lkp/linux/commits/CL-Wang/dt-bindings-i2c-Add-support-for-Andes-ATCIIC100/20261217-214122
base:   7b3612147f0d23c50b2c4dd6d4fd2b02996d0b39
patch link:    https://lore.kernel.org/r/20261217134125.370158-3-cl634%40andestech.com
patch subject: [PATCH v6 2/4] i2c: atciic100: Add ATCIIC100 I2C driver
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: m68k-randconfig-2200-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220072748.YkLJ80fU-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261220072748.YkLJ80fU-lkp@intel.com/

smatch warnings:
drivers/i2c/busses/i2c-atciic100.c:550 atciic_probe() warn: passing zero to 'dev_err_probe'

vim +/dev_err_probe +550 drivers/i2c/busses/i2c-atciic100.c

91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  475  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  476  static int atciic_probe(struct platform_device *pdev)
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  477  {
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  478  	struct device *dev = &pdev->dev;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  479  	struct i2c_timings timings;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  480  	struct i2c_adapter *adap;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  481  	struct atciic *i2c;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  482  	void __iomem *reg_base;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  483  	struct clk *clk;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  484  	unsigned int i2c_id;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  485  	unsigned int cfg;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  486  	int ret;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  487  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  488  	i2c = devm_kzalloc(dev, sizeof(*i2c), GFP_KERNEL);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  489  	if (!i2c)
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  490  		return -ENOMEM;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  491  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  492  	reg_base = devm_platform_ioremap_resource(pdev, 0);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  493  	if (IS_ERR(reg_base))
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  494  		return dev_err_probe(dev, PTR_ERR(reg_base),
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  495  				     "failed to map I/O space\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  496  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  497  	i2c->map = devm_regmap_init_mmio(dev, reg_base,
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  498  					 &atciic_regmap_config);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  499  	if (IS_ERR(i2c->map))
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  500  		return dev_err_probe(dev, PTR_ERR(i2c->map),
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  501  				     "failed to initialize regmap\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  502  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  503  	clk = devm_clk_get_enabled(dev, NULL);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  504  	if (IS_ERR(clk))
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  505  		return dev_err_probe(dev, PTR_ERR(clk),
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  506  				     "failed to get clock\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  507  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  508  	ret = regmap_read(i2c->map, ATCIIC_ID_REG, &i2c_id);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  509  	if (ret)
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  510  		return dev_err_probe(dev, ret, "failed to read hardware ID\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  511  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  512  	if (FIELD_GET(ATCIIC_ID_MASK, i2c_id) != ATCIIC_ID)
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  513  		return dev_err_probe(dev, -ENODEV,
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  514  				     "unmatched hardware ID 0x%x\n", i2c_id);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  515  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  516  	ret = regmap_write(i2c->map, ATCIIC_CMD_REG, ATCIIC_CMD_RESET);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  517  	if (ret)
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  518  		return dev_err_probe(dev, ret, "failed to reset controller\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  519  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  520  	ret = regmap_read(i2c->map, ATCIIC_CFG_REG, &cfg);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  521  	if (ret)
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  522  		return dev_err_probe(dev, ret,
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  523  				     "failed to read configuration\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  524  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  525  	i2c->fifo_size = 2 << FIELD_GET(ATCIIC_CFG_FIFOSIZE, cfg);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  526  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  527  	init_completion(&i2c->completion);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  528  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  529  	i2c_parse_fw_timings(dev, &timings, true);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  530  	ret = atciic_init_hw(i2c, clk_get_rate(clk), timings.bus_freq_hz);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  531  	if (ret)
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  532  		return dev_err_probe(dev, ret, "failed to set up bus timing\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  533  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  534  	ret = devm_add_action_or_reset(dev, atciic_disable, i2c);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  535  	if (ret)
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  536  		return dev_err_probe(dev, ret,
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  537  				     "failed to register disable action\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  538  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  539  	i2c->irq = platform_get_irq_optional(pdev, 0);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  540  	if (i2c->irq > 0) {
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  541  		ret = devm_request_irq(dev, i2c->irq, atciic_irq_handler, 0,
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  542  				       dev_name(dev), i2c);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  543  		if (ret)
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  544  			return dev_err_probe(dev, ret,
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  545  					     "unable to request IRQ %d\n",
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  546  					     i2c->irq);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  547  	} else if (i2c->irq == -ENXIO) {
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  548  		dev_warn(dev, "no IRQ resource, falling back to poll mode\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  549  	} else {
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17 @550  		return dev_err_probe(dev, i2c->irq, "failed to get IRQ\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  551  	}
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  552  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  553  	adap = &i2c->adap;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  554  	strscpy(adap->name, pdev->name, sizeof(adap->name));
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  555  	adap->algo = &atciic_algo;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  556  	adap->class = I2C_CLASS_HWMON;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  557  	adap->dev.parent = dev;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  558  	adap->dev.of_node = dev->of_node;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  559  	adap->owner = THIS_MODULE;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  560  	adap->quirks = &atciic_quirks;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  561  	adap->retries = 1;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  562  	adap->timeout = ATCIIC_TIMEOUT;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  563  	i2c_set_adapdata(adap, i2c);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  564  	platform_set_drvdata(pdev, i2c);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  565  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  566  	ret = devm_i2c_add_adapter(dev, adap);
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  567  	if (ret)
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  568  		return dev_err_probe(dev, ret, "failed to add adapter\n");
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  569  
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  570  	return 0;
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  571  }
91cb2a1a94ef69 Ben Zong-You Xie 2026-12-17  572  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
