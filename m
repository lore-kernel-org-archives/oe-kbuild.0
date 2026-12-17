Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503996;
	b=HRSAn24q0yYnPAI+gbyzhM3mvc1eSr0Xhkt8aJot5iwLLDPHNsdngMmNn1ngSmb5Fap3
	 L8u6s5bIp98LzvGAL4HcADJYd3Qixm+ke0SsYhYjbTntE8Cbplaw5ssZNK5rS7YeZ4vKI
	 fOFpYItgbgSKA2flnlUU8LhFmNOH9vED+kdObjForQhmZpMHzJv05PmUDbdJf2knZGceN
	 vwciJR9w33kRchkMkLkpbHRSuK40FXNN+k5MkF0f+jMFOb6GtQH1TnyjxDEbt6ml//+wU
	 DsqGIsoVJa7hZEsa/1bxqc9zsW6Y4pvDihBSL5fs7Hs13/PnfUZvCGnKI5S5+TnaaXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503996;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oEMGjsoiP1fz93ZHvm4Vog6oAI3HC7VLuckm7C5J2mQ=;
	b=4I+bIJIsZQuPS3ZAn7KUd4fVMQiKuAck/licnMPOaM0+BoixzM/+RbpVFMFSFu9K2Tf4
	 naGKeJWUsyJuQyXWeovxEFVMG7v2qxmedv1oIMtlFtf5scuN7BMbjlFYlIzrnyeXUCu76
	 XsYEdngRs06OuCDBqCcYrnsjp8NKe+af8p75A5lNrKwZkbB6LH+u2JnlPH5DNlhD0Uf4B
	 zJWGdojg5E2PFGSgV2Rah0Kbjbu3807tCcCgR01Vn0nLhe95T33JL8xPBaEF5GWphCO9N
	 PVA4+qAidhCTgKTCQUl8jVF+zcxQe9Nqjhpn3jJqi5kgeHrlzF2OFrGGdDuZvJNdkPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QviRGb0h;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556CA606A31D
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 10:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QviRGb0h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797503995; x=1829039995;
  h=date:from:to:cc:subject:message-id;
  bh=oEMGjsoiP1fz93ZHvm4Vog6oAI3HC7VLuckm7C5J2mQ=;
  b=QviRGb0hb8rltRSQ5WgZ3TRya1dNF2/EOlafog4x28g6l5qoBx3ueHI4
   V+e1AtOf+dnoscnK6o4lL0bHpK5Zf2R548X6oQ+J77CDq1m/dAs4S6/LB
   bMX6AWJWyNab0dbJCuuFFyx17DyL6XlZ62NWlp0EIZnu62yBjcETW91BL
   NwwtihfxsB67Myb7L8OkxD3EndYCOV501VrVs61MlPSGUW7XDSRjpxz3U
   h8nW8sJIRLlDdRKYikSm8o5thlJKFjBtOQDWg5M2HhBTzDDVE2mmSrg73
   /xlH/8Kqbt7xGyErijujLNf2jE+9/FCsw/0c6ycOal/RzhcFqxiCVuB9w
   Q==;
X-CSE-ConnectionGUID: z9yOfagaQPynRWqvK5lqAQ==
X-CSE-MsgGUID: lnAtSK4BR56rE7+9WcmCpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6543047"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6543047"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 02:39:54 -0800
X-CSE-ConnectionGUID: pxowuvY6THyz78j+MZ7nLw==
X-CSE-MsgGUID: Jk5IMfWVT3+vZepmHKlUcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19378053"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 17 Dec 2026 02:39:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe8tr-00000000485-2axE;
	Thu, 17 Dec 2026 10:39:51 +0000
Date: Thu, 17 Dec 2026 11:39:06 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android12-kiwi-5.10 349/349]
 drivers/gpu/drm/hisilicon/kirin/kirin_drm_dsi.c:366 dsi_probe() error: we
 previously assumed 'hisi_dsi_ops' could be null (see line 364)
Message-ID: <20261217112859.EMv54DoB-lkp@intel.com>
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
head:   fb04b6f9fc0938dcda887fe905e2b0137bcaa144
commit: 34ebaf13befc0cd9274a190affbeae8e94f16ced [349/349] ANDROID: drm: kirin: Introduce kirin960
:::::: branch date: 20 hours ago
:::::: commit date: 6 years ago
config: arm64-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261217/20261217112859.EMv54DoB-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261217112859.EMv54DoB-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/hisilicon/kirin/kirin_drm_dsi.c:366 dsi_probe() error: we previously assumed 'hisi_dsi_ops' could be null (see line 364)

vim +/hisi_dsi_ops +366 drivers/gpu/drm/hisilicon/kirin/kirin_drm_dsi.c

34ebaf13befc0c John Stultz 2019-01-10  343  
34ebaf13befc0c John Stultz 2019-01-10  344  static int dsi_probe(struct platform_device *pdev)
34ebaf13befc0c John Stultz 2019-01-10  345  {
34ebaf13befc0c John Stultz 2019-01-10  346  	struct device *dev = &pdev->dev;
34ebaf13befc0c John Stultz 2019-01-10  347  	struct dsi_data *data;
34ebaf13befc0c John Stultz 2019-01-10  348  	struct dw_dsi *dsi;
34ebaf13befc0c John Stultz 2019-01-10  349  	struct dsi_hw_ctx *ctx;
34ebaf13befc0c John Stultz 2019-01-10  350  	int ret;
34ebaf13befc0c John Stultz 2019-01-10  351  
34ebaf13befc0c John Stultz 2019-01-10  352  	hisi_dsi_ops = (struct kirin_dsi_ops *)of_device_get_match_data(dev);
34ebaf13befc0c John Stultz 2019-01-10  353  
34ebaf13befc0c John Stultz 2019-01-10  354  	DRM_INFO("+.\n");
34ebaf13befc0c John Stultz 2019-01-10  355  	data = devm_kzalloc(dev, sizeof(*data), GFP_KERNEL);
34ebaf13befc0c John Stultz 2019-01-10  356  	if (!data) {
34ebaf13befc0c John Stultz 2019-01-10  357  		DRM_ERROR("failed to allocate dsi data.\n");
34ebaf13befc0c John Stultz 2019-01-10  358  		return -ENOMEM;
34ebaf13befc0c John Stultz 2019-01-10  359  	}
34ebaf13befc0c John Stultz 2019-01-10  360  	dsi = &data->dsi;
34ebaf13befc0c John Stultz 2019-01-10  361  	ctx = &data->ctx;
34ebaf13befc0c John Stultz 2019-01-10  362  	dsi->ctx = ctx;
34ebaf13befc0c John Stultz 2019-01-10  363  
34ebaf13befc0c John Stultz 2019-01-10 @364  	if (hisi_dsi_ops == NULL)
34ebaf13befc0c John Stultz 2019-01-10  365  		DRM_ERROR("hisi_dsi_ops is not bind\n");
34ebaf13befc0c John Stultz 2019-01-10 @366  	ret = hisi_dsi_ops->host_init(dev, dsi);
34ebaf13befc0c John Stultz 2019-01-10  367  	if (ret)
34ebaf13befc0c John Stultz 2019-01-10  368  		return ret;
34ebaf13befc0c John Stultz 2019-01-10  369  
34ebaf13befc0c John Stultz 2019-01-10  370  	ret = hisi_dsi_ops->parse_dt(pdev, dsi);
34ebaf13befc0c John Stultz 2019-01-10  371  	if (ret)
34ebaf13befc0c John Stultz 2019-01-10  372  		goto err_host_unregister;
34ebaf13befc0c John Stultz 2019-01-10  373  
34ebaf13befc0c John Stultz 2019-01-10  374  	platform_set_drvdata(pdev, data);
34ebaf13befc0c John Stultz 2019-01-10  375  
34ebaf13befc0c John Stultz 2019-01-10  376  	ret = component_add(dev, &dsi_ops);
34ebaf13befc0c John Stultz 2019-01-10  377  	if (ret)
34ebaf13befc0c John Stultz 2019-01-10  378  		goto err_host_unregister;
34ebaf13befc0c John Stultz 2019-01-10  379  
34ebaf13befc0c John Stultz 2019-01-10  380  	DRM_INFO("-.\n");
34ebaf13befc0c John Stultz 2019-01-10  381  	return 0;
34ebaf13befc0c John Stultz 2019-01-10  382  
34ebaf13befc0c John Stultz 2019-01-10  383  err_host_unregister:
34ebaf13befc0c John Stultz 2019-01-10  384  	mipi_dsi_host_unregister(&dsi->host);
34ebaf13befc0c John Stultz 2019-01-10  385  	return ret;
34ebaf13befc0c John Stultz 2019-01-10  386  }
34ebaf13befc0c John Stultz 2019-01-10  387  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
