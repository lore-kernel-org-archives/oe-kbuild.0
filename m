Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748090;
	b=m+W+8CJZXMieBgm4sBGw67ew+Rvjb/6MiP9eG3/1/shKggsNWCkaSUcQ2Mxb9/b6xkX9
	 8scVaVOo8ItXab6LfLnAF0oVGROUmpMyO8893H0EhyyA7JiQeK9p9cepBDDQxk0IonjM0
	 GsbaJEpWVDcR4hJ+Aac6OXDsmbIlvqYB21ZFSQPR0sPfEQtKvVtOxI2qS1cgZPPtg8l4i
	 0+60iS6yirkSVpKorr/7nihXhjGpBF2RVk9gUenrlcuoyCU3wDTrV5lDTrkvrsnPquZR4
	 2qtNeznt4gOf4fjFU/Zvo38FT9cQxS7BlXrmOUQZDZHY1NQczUmQhWFKCIpNCs2R+3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748090;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=iOoJVw2sS0bu0t/ruIk4lQOLofpsjYIX8k8Pi1JOD74=;
	b=ryJbVBbL4I8ljxeURYy2TefIuLtRyClBddsKD5mapmx5017GN9Qgy0WQlCUziK62Lbh+
	 xYTb7bFB4s+0D4V1FgieXxNsJFSrSBKBQ2QnvDo79m807ItIbmZmJ1LUIZ/lpagVaI0EN
	 vROCuNoq498CTZepGOgi1hbkJNXih3DSJKYtOrXIeqOGOgMeDXeFZPpp3KM2MT4+33k1Q
	 j9SeKdJRJ+PLxtL+dooJg/C5MbE8qzk4XrRb2P4ceyoPEI2Ai3xTlRUCKHlTiZ9pCYy06
	 be7PVgo+h9Wtd91/z8CcCRgDE+wm9sC6y5zp0g7JRg/FcuPk2TR/2f5+7szhx7mdz3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="SS/q7/QB";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DDC606A684
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 16:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DDC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SS/q7/QB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796748088; x=1828284088;
  h=date:from:to:cc:subject:message-id;
  bh=iOoJVw2sS0bu0t/ruIk4lQOLofpsjYIX8k8Pi1JOD74=;
  b=SS/q7/QBITaYC/ar2QUNb7ISnSWDRfrqmuqL2Bf50wvlB+VbOT6Q9Z8A
   o707jEutrOd7UmBYmGMwKWXIw8NjIoUbVcFoT1zXXw/cT0g9v1O6Em43+
   +cibzNF9u3vk/NqIq9u6IemyuOBbWAZHFkYOINeuEirH37KSDFh5evSzE
   us/Lk3aOl4hSRrYuX6V0IVEASX8L1CpLVFHT0a6a/bdRnPLDNH697l24E
   E2h1k8QXiPkDfhpNs5V1F6qrF+VoLqpzWIoqq4R/92Y+84r9zncTFC9Yv
   3uophpCfxvPPO5HvK62vVU+I6AO12y1trLRhwooeIEjvQLkJoU0+Kp81X
   w==;
X-CSE-ConnectionGUID: nyRkJ2tDSvKsp5f0RWE1+g==
X-CSE-MsgGUID: iXqebtcMSNq55aZUACUNUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5775740"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5775740"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:41:28 -0800
X-CSE-ConnectionGUID: zVRF2/K+TJmaOZYDBk/8Jw==
X-CSE-MsgGUID: o7V8sfh1Tl2CCQ88VMJsWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14789752"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 08 Dec 2026 08:41:27 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xayFo-000000000Bb-33Nt;
	Tue, 08 Dec 2026 16:41:24 +0000
Date: Tue, 08 Dec 2026 17:41:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android12-kiwi-5.10 344/344]
 drivers/pinctrl/ti/pinctrl-ti-iodelay.c:872 ti_iodelay_probe() warn: missing
 error code 'ret'
Message-ID: <20261208173656.NhakF7Mf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android12-kiwi-5.10
head:   7bff5f224ee5a390a614e2f75ad5e75d582a75ab
commit: d2de7746e5e95ecd862f129f21d237bdce9fb27a [344/344] pinctrl: ti: ti-iodelay: fix possible memory leak when pinctrl_enable() fails
:::::: branch date: 18 hours ago
:::::: commit date: 2 years, 4 months ago
config: arm-randconfig-2200-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208173656.NhakF7Mf-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 7.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261208173656.NhakF7Mf-lkp@intel.com/

smatch warnings:
drivers/pinctrl/ti/pinctrl-ti-iodelay.c:872 ti_iodelay_probe() warn: missing error code 'ret'

vim +/ret +872 drivers/pinctrl/ti/pinctrl-ti-iodelay.c

003910ebc83bca Nishanth Menon 2017-01-05  811  
003910ebc83bca Nishanth Menon 2017-01-05  812  /**
003910ebc83bca Nishanth Menon 2017-01-05  813   * ti_iodelay_probe() - Standard probe
003910ebc83bca Nishanth Menon 2017-01-05  814   * @pdev: platform device
003910ebc83bca Nishanth Menon 2017-01-05  815   *
003910ebc83bca Nishanth Menon 2017-01-05  816   * Return: 0 if all went fine, else appropriate error value.
003910ebc83bca Nishanth Menon 2017-01-05  817   */
003910ebc83bca Nishanth Menon 2017-01-05  818  static int ti_iodelay_probe(struct platform_device *pdev)
003910ebc83bca Nishanth Menon 2017-01-05  819  {
003910ebc83bca Nishanth Menon 2017-01-05  820  	struct device *dev = &pdev->dev;
003910ebc83bca Nishanth Menon 2017-01-05  821  	struct device_node *np = of_node_get(dev->of_node);
003910ebc83bca Nishanth Menon 2017-01-05  822  	const struct of_device_id *match;
003910ebc83bca Nishanth Menon 2017-01-05  823  	struct resource *res;
003910ebc83bca Nishanth Menon 2017-01-05  824  	struct ti_iodelay_device *iod;
003910ebc83bca Nishanth Menon 2017-01-05  825  	int ret = 0;
003910ebc83bca Nishanth Menon 2017-01-05  826  
003910ebc83bca Nishanth Menon 2017-01-05  827  	if (!np) {
003910ebc83bca Nishanth Menon 2017-01-05  828  		ret = -EINVAL;
003910ebc83bca Nishanth Menon 2017-01-05  829  		dev_err(dev, "No OF node\n");
003910ebc83bca Nishanth Menon 2017-01-05  830  		goto exit_out;
003910ebc83bca Nishanth Menon 2017-01-05  831  	}
003910ebc83bca Nishanth Menon 2017-01-05  832  
003910ebc83bca Nishanth Menon 2017-01-05  833  	match = of_match_device(ti_iodelay_of_match, dev);
003910ebc83bca Nishanth Menon 2017-01-05  834  	if (!match) {
003910ebc83bca Nishanth Menon 2017-01-05  835  		ret = -EINVAL;
003910ebc83bca Nishanth Menon 2017-01-05  836  		dev_err(dev, "No DATA match\n");
003910ebc83bca Nishanth Menon 2017-01-05  837  		goto exit_out;
003910ebc83bca Nishanth Menon 2017-01-05  838  	}
003910ebc83bca Nishanth Menon 2017-01-05  839  
003910ebc83bca Nishanth Menon 2017-01-05  840  	iod = devm_kzalloc(dev, sizeof(*iod), GFP_KERNEL);
003910ebc83bca Nishanth Menon 2017-01-05  841  	if (!iod) {
003910ebc83bca Nishanth Menon 2017-01-05  842  		ret = -ENOMEM;
003910ebc83bca Nishanth Menon 2017-01-05  843  		goto exit_out;
003910ebc83bca Nishanth Menon 2017-01-05  844  	}
003910ebc83bca Nishanth Menon 2017-01-05  845  	iod->dev = dev;
003910ebc83bca Nishanth Menon 2017-01-05  846  	iod->reg_data = match->data;
003910ebc83bca Nishanth Menon 2017-01-05  847  
003910ebc83bca Nishanth Menon 2017-01-05  848  	/* So far We can assume there is only 1 bank of registers */
003910ebc83bca Nishanth Menon 2017-01-05  849  	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
003910ebc83bca Nishanth Menon 2017-01-05  850  	if (!res) {
003910ebc83bca Nishanth Menon 2017-01-05  851  		dev_err(dev, "Missing MEM resource\n");
003910ebc83bca Nishanth Menon 2017-01-05  852  		ret = -ENODEV;
003910ebc83bca Nishanth Menon 2017-01-05  853  		goto exit_out;
003910ebc83bca Nishanth Menon 2017-01-05  854  	}
003910ebc83bca Nishanth Menon 2017-01-05  855  
003910ebc83bca Nishanth Menon 2017-01-05  856  	iod->phys_base = res->start;
003910ebc83bca Nishanth Menon 2017-01-05  857  	iod->reg_base = devm_ioremap_resource(dev, res);
003910ebc83bca Nishanth Menon 2017-01-05  858  	if (IS_ERR(iod->reg_base)) {
003910ebc83bca Nishanth Menon 2017-01-05  859  		ret = PTR_ERR(iod->reg_base);
003910ebc83bca Nishanth Menon 2017-01-05  860  		goto exit_out;
003910ebc83bca Nishanth Menon 2017-01-05  861  	}
003910ebc83bca Nishanth Menon 2017-01-05  862  
003910ebc83bca Nishanth Menon 2017-01-05  863  	iod->regmap = devm_regmap_init_mmio(dev, iod->reg_base,
003910ebc83bca Nishanth Menon 2017-01-05  864  					    iod->reg_data->regmap_config);
003910ebc83bca Nishanth Menon 2017-01-05  865  	if (IS_ERR(iod->regmap)) {
003910ebc83bca Nishanth Menon 2017-01-05  866  		dev_err(dev, "Regmap MMIO init failed.\n");
003910ebc83bca Nishanth Menon 2017-01-05  867  		ret = PTR_ERR(iod->regmap);
003910ebc83bca Nishanth Menon 2017-01-05  868  		goto exit_out;
003910ebc83bca Nishanth Menon 2017-01-05  869  	}
003910ebc83bca Nishanth Menon 2017-01-05  870  
003910ebc83bca Nishanth Menon 2017-01-05  871  	if (ti_iodelay_pinconf_init_dev(iod))
003910ebc83bca Nishanth Menon 2017-01-05 @872  		goto exit_out;
003910ebc83bca Nishanth Menon 2017-01-05  873  
003910ebc83bca Nishanth Menon 2017-01-05  874  	ret = ti_iodelay_alloc_pins(dev, iod, res->start);
003910ebc83bca Nishanth Menon 2017-01-05  875  	if (ret)
003910ebc83bca Nishanth Menon 2017-01-05  876  		goto exit_out;
003910ebc83bca Nishanth Menon 2017-01-05  877  
003910ebc83bca Nishanth Menon 2017-01-05  878  	iod->desc.pctlops = &ti_iodelay_pinctrl_ops;
003910ebc83bca Nishanth Menon 2017-01-05  879  	/* no pinmux ops - we are pinconf */
003910ebc83bca Nishanth Menon 2017-01-05  880  	iod->desc.confops = &ti_iodelay_pinctrl_pinconf_ops;
003910ebc83bca Nishanth Menon 2017-01-05  881  	iod->desc.name = dev_name(dev);
003910ebc83bca Nishanth Menon 2017-01-05  882  	iod->desc.owner = THIS_MODULE;
003910ebc83bca Nishanth Menon 2017-01-05  883  
d2de7746e5e95e Yang Yingliang 2024-06-06  884  	ret = devm_pinctrl_register_and_init(dev, &iod->desc, iod, &iod->pctl);
950b0d91dc108f Tony Lindgren  2017-01-11  885  	if (ret) {
003910ebc83bca Nishanth Menon 2017-01-05  886  		dev_err(dev, "Failed to register pinctrl\n");
003910ebc83bca Nishanth Menon 2017-01-05  887  		goto exit_out;
003910ebc83bca Nishanth Menon 2017-01-05  888  	}
003910ebc83bca Nishanth Menon 2017-01-05  889  
003910ebc83bca Nishanth Menon 2017-01-05  890  	platform_set_drvdata(pdev, iod);
003910ebc83bca Nishanth Menon 2017-01-05  891  
d2de7746e5e95e Yang Yingliang 2024-06-06  892  	ret = pinctrl_enable(iod->pctl);
d2de7746e5e95e Yang Yingliang 2024-06-06  893  	if (ret)
d2de7746e5e95e Yang Yingliang 2024-06-06  894  		goto exit_out;
d2de7746e5e95e Yang Yingliang 2024-06-06  895  
d2de7746e5e95e Yang Yingliang 2024-06-06  896  	return 0;
6118714275f0a3 Tony Lindgren  2017-03-30  897  
003910ebc83bca Nishanth Menon 2017-01-05  898  exit_out:
003910ebc83bca Nishanth Menon 2017-01-05  899  	of_node_put(np);
003910ebc83bca Nishanth Menon 2017-01-05  900  	return ret;
003910ebc83bca Nishanth Menon 2017-01-05  901  }
003910ebc83bca Nishanth Menon 2017-01-05  902  

:::::: The code at line 872 was first introduced by commit
:::::: 003910ebc83bcac2ea543dbc6dfff2bc4fa67789 pinctrl: Introduce TI IOdelay configuration driver

:::::: TO: Nishanth Menon <nm@ti.com>
:::::: CC: Linus Walleij <linus.walleij@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
