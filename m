Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154783;
	b=trK0dnwEu+fLxpw6ccK/XPeoYe7+tpYWsDbfdMT4iwUGoEITzlGhGvBHSopkgFo+yytS
	 OChX5b6dA7UTYejWMmgkr+lpHmCT1nPt0Q82i2WnznR/412RXEza1uRlPXiGQcau0OvXS
	 4HXKKzi21ZUFFXaIy9P5kn0ziO97Sz0ZXym8+B2dwBmjjwlmYyOpHP66+2+BRizyAzEsg
	 0ifsoHwWwKBw/WWgHYd16TcIR7P6DgWFUx1B3gygadSK6/PrbUyJ7wiHM9+4A6UVRjfxh
	 vKwNVkvIEugA6fY9egL1Ik8MSnFHpIXacNlCwBvBpQVrl0QRRtJy45FzkDyTwXMak9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UO0gHaeDFpszHaVK+xguDmxD1HofnFqPaEDXtE2mHds=;
	b=0Sp7ccxAyUgxRwvCpHO+Bv1JEb8HifVHYMCUrRIxJ7sQfRFdACDOq4T0BaAc0mY4eYvi
	 SpMT90IHpnPpbzx+fDdnK9AaTMK9qfODsWuFtbIyaoId3mjscCK1hAd3ODlRgPR3gMfk3
	 QML3lOGZuC7OYGXswD7SWwLJMvTEDbfndzUV5HrFSb02EnfwumeSufa7snecWcPHtCpgo
	 4UJOdQ5t3kxsUVjqgNYk2uoVdab/zUPUk71lhzCwiqZ1SnX9gvSMoHDqTUx1Le7le/cID
	 xFXIht+BBgGCl+cdONsfgfXqT2W2RYWBpymts7VViUsIWi2b70+NYLHZEJdClAbW9ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hYIVHLMm;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B71A606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 19:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B71A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hYIVHLMm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796154782; x=1827690782;
  h=date:from:to:cc:subject:message-id;
  bh=UO0gHaeDFpszHaVK+xguDmxD1HofnFqPaEDXtE2mHds=;
  b=hYIVHLMmMr9Mwrk0v3Nvgk5yVFCWKOLXDjn78xVplPBvZ1H4BCxx8k2X
   kh0VkOlecaD5e1GFeUiSbQUE0Bub8zDcXzrFjcmvuXTxc+HM2afpjHjhG
   jSf2IVo3HK7XzFspb4+oesoKZYOjY02LDSARPxcpxLMvcayEutbes7kTN
   IVEUcZQ3WYmU8RDSFKL1Jykz9e6X8UEWC3jqa2z/MN1em/MczSBmYYCbp
   SP5g8joe071YkHcNG5GyZkONYkny+aLqryyO3kKMIAhSOdeZMfyPd/0k9
   JTu/x/H9VbJfBCrv+se1U8Pbi3ohIn1MM57+TGsZepshMY1nLUXw6UD0c
   A==;
X-CSE-ConnectionGUID: JIcaPT1eTnKHtGtHCkpwoQ==
X-CSE-MsgGUID: S5sjuTd5RB+mcW5PTaGmXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4968199"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4968199"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 11:52:57 -0800
X-CSE-ConnectionGUID: RkGGiEiBQPycL+96CX7arQ==
X-CSE-MsgGUID: kFYww+GoSAeCxxz6PBxQwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13617798"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 01 Dec 2026 11:52:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYTuF-000000002Li-3o0U;
	Tue, 01 Dec 2026 19:52:51 +0000
Date: Tue, 01 Dec 2026 20:52:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android14-6.1 2/2]
 drivers/hwtracing/coresight/coresight-etb10.c:792 etb_probe() warn:
 'drvdata->atclk' from clk_prepare_enable() not released on lines:
 745,755,760,767,778,792.
Message-ID: <20261201205049.5ooANQ0Q-lkp@intel.com>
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

tree:   https://android.googlesource.com/kernel/common android14-6.1
head:   c3ec7dfb37bc1d769e587ec33c4916217630beb1
commit: 0cc29cd50bd4cff27204561c358bc13cdc52cf82 [2/2] ANDROID: ABI: Add workingset refault vendor hook into pixel list and update ABI definition
:::::: branch date: 4 hours ago
:::::: commit date: 16 hours ago
config: arm64-randconfig-2200-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201205049.5ooANQ0Q-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 7.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261201205049.5ooANQ0Q-lkp@intel.com/

smatch warnings:
drivers/hwtracing/coresight/coresight-etb10.c:792 etb_probe() warn: 'drvdata->atclk' from clk_prepare_enable() not released on lines: 745,755,760,767,778,792.

vim +792 drivers/hwtracing/coresight/coresight-etb10.c

fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  715  
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  716  static int etb_probe(struct amba_device *adev, const struct amba_id *id)
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  717  {
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  718  	int ret;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  719  	void __iomem *base;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  720  	struct device *dev = &adev->dev;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  721  	struct coresight_platform_data *pdata = NULL;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  722  	struct etb_drvdata *drvdata;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  723  	struct resource *res = &adev->res;
9486295ad159fac drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2016-08-25  724  	struct coresight_desc desc = { 0 };
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  725  
0f5f9b6ba9e1a70 drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-06-19  726  	desc.name = coresight_alloc_device_name(&etb_devs, dev);
0f5f9b6ba9e1a70 drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-06-19  727  	if (!desc.name)
0f5f9b6ba9e1a70 drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-06-19  728  		return -ENOMEM;
0f5f9b6ba9e1a70 drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-06-19  729  
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  730  	drvdata = devm_kzalloc(dev, sizeof(*drvdata), GFP_KERNEL);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  731  	if (!drvdata)
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  732  		return -ENOMEM;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  733  
267b2c2358255ab drivers/hwtracing/coresight/coresight-etb10.c Linus Walleij    2015-05-19  734  	drvdata->atclk = devm_clk_get(&adev->dev, "atclk"); /* optional */
267b2c2358255ab drivers/hwtracing/coresight/coresight-etb10.c Linus Walleij    2015-05-19  735  	if (!IS_ERR(drvdata->atclk)) {
267b2c2358255ab drivers/hwtracing/coresight/coresight-etb10.c Linus Walleij    2015-05-19  736  		ret = clk_prepare_enable(drvdata->atclk);
267b2c2358255ab drivers/hwtracing/coresight/coresight-etb10.c Linus Walleij    2015-05-19  737  		if (ret)
267b2c2358255ab drivers/hwtracing/coresight/coresight-etb10.c Linus Walleij    2015-05-19  738  			return ret;
267b2c2358255ab drivers/hwtracing/coresight/coresight-etb10.c Linus Walleij    2015-05-19  739  	}
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  740  	dev_set_drvdata(dev, drvdata);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  741  
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  742  	/* validity for the resource is already checked by the AMBA core */
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  743  	base = devm_ioremap_resource(dev, res);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  744  	if (IS_ERR(base))
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  745  		return PTR_ERR(base);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  746  
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  747  	drvdata->base = base;
6e736c60a9fe905 drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2021-02-01  748  	desc.access = CSDEV_ACCESS_IOMEM(base);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  749  
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  750  	spin_lock_init(&drvdata->spinlock);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  751  
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  752  	drvdata->buffer_depth = etb_get_buffer_depth(drvdata);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  753  
f5da7cb24b78f23 drivers/hwtracing/coresight/coresight-etb10.c Mark Brown       2015-04-10  754  	if (drvdata->buffer_depth & 0x80000000)
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  755  		return -EINVAL;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  756  
a86854d0c599b32 drivers/hwtracing/coresight/coresight-etb10.c Kees Cook        2018-06-12  757  	drvdata->buf = devm_kcalloc(dev,
a86854d0c599b32 drivers/hwtracing/coresight/coresight-etb10.c Kees Cook        2018-06-12  758  				    drvdata->buffer_depth, 4, GFP_KERNEL);
0f9df80ef5f4be1 drivers/hwtracing/coresight/coresight-etb10.c Markus Elfring   2017-06-05  759  	if (!drvdata->buf)
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  760  		return -ENOMEM;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  761  
75d7dbd3882450c drivers/hwtracing/coresight/coresight-etb10.c Mathieu Poirier  2019-04-25  762  	/* This device is not associated with a session */
75d7dbd3882450c drivers/hwtracing/coresight/coresight-etb10.c Mathieu Poirier  2019-04-25  763  	drvdata->pid = -1;
75d7dbd3882450c drivers/hwtracing/coresight/coresight-etb10.c Mathieu Poirier  2019-04-25  764  
af7cfd0f80d7cfb drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-06-19  765  	pdata = coresight_get_platform_data(dev);
af7cfd0f80d7cfb drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-06-19  766  	if (IS_ERR(pdata))
af7cfd0f80d7cfb drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-06-19  767  		return PTR_ERR(pdata);
af7cfd0f80d7cfb drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-06-19  768  	adev->dev.platform_data = pdata;
af7cfd0f80d7cfb drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-06-19  769  
9486295ad159fac drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2016-08-25  770  	desc.type = CORESIGHT_DEV_TYPE_SINK;
9486295ad159fac drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2016-08-25  771  	desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_BUFFER;
9486295ad159fac drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2016-08-25  772  	desc.ops = &etb_cs_ops;
9486295ad159fac drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2016-08-25  773  	desc.pdata = pdata;
9486295ad159fac drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2016-08-25  774  	desc.dev = dev;
9486295ad159fac drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2016-08-25  775  	desc.groups = coresight_etb_groups;
9486295ad159fac drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2016-08-25  776  	drvdata->csdev = coresight_register(&desc);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  777  	if (IS_ERR(drvdata->csdev))
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  778  		return PTR_ERR(drvdata->csdev);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  779  
2ede79a6e8a541d drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-06-19  780  	drvdata->miscdev.name = desc.name;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  781  	drvdata->miscdev.minor = MISC_DYNAMIC_MINOR;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  782  	drvdata->miscdev.fops = &etb_fops;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  783  	ret = misc_register(&drvdata->miscdev);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  784  	if (ret)
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  785  		goto err_misc_register;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  786  
850ccfe3e891b66 drivers/hwtracing/coresight/coresight-etb10.c Suzuki K Poulose 2019-04-25  787  	pm_runtime_put(&adev->dev);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  788  	return 0;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  789  
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  790  err_misc_register:
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  791  	coresight_unregister(drvdata->csdev);
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03 @792  	return ret;
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  793  }
fdfc0d8a06b56c3 drivers/coresight/coresight-etb10.c           Pratik Patel     2014-11-03  794  

:::::: The code at line 792 was first introduced by commit
:::::: fdfc0d8a06b56c3ca8fc3d7d271b3c8e99e6d55c coresight-etb: add CoreSight ETB driver

:::::: TO: Pratik Patel <pratikp@codeaurora.org>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
