Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684313;
	b=CDv6A9EIB9390zXeiFKNxZvcmhFQdQYsXyHy1PnN84mqUHUy5I3UndCRPYf/Idplz9Pr
	 oQChBIMDZHEVW/Ge1+LZWtfhY6bt4a+HKpllSImI44uEFrhwxi0+PefRYfFkqj1Fh7ywP
	 n0zwzqfuihKwhYDz4U4pD/viSjBr/1bb0Mtl3Fnn9ocmJkF9SkuTqhmDf4xF4lDFMBzHc
	 gJD17QEadj3rN+Tm7RRGdJRBs5gBKU4Tlf9CpjLBcAWuKAafinVuzT/OSlb6rlZ2k6WCI
	 m8HBOcX9SyjnxZdBF8zpQNEbodSgiHXa2RNpoNLufL4ZpzMQr2ArhuxXcm2vA9LFXoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684313;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=32ETEIzXKpdrkZh7TTMavxI8SiE7ZGYhb5SoBYaMRqg=;
	b=y8geOV0w2NLETXeusbe2KOeZdPruKurqGu4RieRyz38DNk+JL7wI51gn9ZGfYd39DRpl
	 NyJreeVo1odamKrtGR+6SZ0hw/pSBrgAP1ktiIqOs6l47hbRQsxCQl+FCTO0BTYh/Ha4/
	 3fhr4Cow3dSdgbYIkZ3RPyCpfavNSbWI2OiEcbnEclb7oXwd6DzCLvJ9mG6WU3Xp0wZgw
	 rwS0ISLulEGsvbDBPI2txFK+7tkUP0AFIig5ivS9AQfD6h/XHOyvcDc3s9/M9z6xvjZED
	 1u9Lmfc7CbUNMGw+TPxU3739WM/c3jd8iOAsqRKDiRh3Vv1aJUxGxKp5rUBIHhsq9Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ju0QxEsH;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4B3606A683
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 02:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4B3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ju0QxEsH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798684311; x=1830220311;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=32ETEIzXKpdrkZh7TTMavxI8SiE7ZGYhb5SoBYaMRqg=;
  b=Ju0QxEsHVrb8yxlraAJn8bVhbDV1q396xGsvTTAgWTIQ/d9YtYyyHL3W
   2Vae87zNzH4kQa4YGwJB7NvIM1fGL/msb1ptE/U/jTmuE8HZqyNjJ8+yL
   LAtX48n6i5xcRB81VDutFLZQd6QMk22dMtAweBM/BGmlBrbdlcEQni8gs
   3pdEXGVL26WAnBh192QK6KYkTzau6QGW2UV0aMI21IciTuGbjISm3EH1y
   +f2mvHnwiZsLVWoPJmEm1787NA1NxCewk22IBWLlx2cxAmsmaAAm7mnNI
   4bAJzkriaAKyuNkAV6iuOXSgrgUTSkiqVZy38SEmaSQl56cVWdY+1yTPl
   w==;
X-CSE-ConnectionGUID: QEKX/t0TSPWZ1oSpo3h7AQ==
X-CSE-MsgGUID: GBKRi6i+TQK2UQ6j34LVsw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7738993"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7738993"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:31:51 -0800
X-CSE-ConnectionGUID: 8F47r1gLS6SPOxyvFAlMPw==
X-CSE-MsgGUID: lKaar1b8Sj2KX8QVYPuKTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22775373"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Dec 2026 18:31:49 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj5xC-000000000E7-3CfX;
	Thu, 31 Dec 2026 02:31:46 +0000
Date: Thu, 31 Dec 2026 03:30:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v21 01/13] media: mediatek: jpeg: fix jpeg cores' amounts
 setting
Message-ID: <20261231031952.HsjyYqan-lkp@intel.com>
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

:::::: 
:::::: Manual check reason: "linux-review patch is more than 7 days old, verify it wasn't already superseded"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: llvm@lists.linux.dev
BCC: lkp@intel.com

In-Reply-To: <20261222074704.2813744-2-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-2-kyrie.wu@mediatek.com>
TO: Kyrie Wu <kyrie.wu@mediatek.com>
TO: Mauro Carvalho Chehab <mchehab@kernel.org>
CC: linux-media@vger.kernel.org
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Matthias Brugger <matthias.bgg@gmail.com>
TO: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
TO: Bin Liu <bin.liu@mediatek.com>
TO: kyrie wu <kyrie.wu@mediatek.corp-partner.google.com>
TO: Hans Verkuil <hverkuil@kernel.org>
TO: irui wang <irui.wang@mediatek.com>
TO: Nicolas Dufresne <nicolas.dufresne@collabora.com>
TO: devicetree@vger.kernel.org
TO: linux-kernel@vger.kernel.org
TO: linux-arm-kernel@lists.infradead.org
TO: linux-mediatek@lists.infradead.org
CC: Kyrie Wu <kyrie.wu@mediatek.com>

Hi Kyrie,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 1e61db4fe7c354e8414e0ea90424301678ab0d41]

url:    https://github.com/intel-lab-lkp/linux/commits/Kyrie-Wu/media-mediatek-jpeg-fix-jpeg-cores-amounts-setting/20261222-154651
base:   1e61db4fe7c354e8414e0ea90424301678ab0d41
patch link:    https://lore.kernel.org/r/20261222074704.2813744-2-kyrie.wu%40mediatek.com
patch subject: [PATCH v21 01/13] media: mediatek: jpeg: fix jpeg cores' amounts setting
:::::: branch date: 9 days ago
:::::: commit date: 9 days ago
config: hexagon-randconfig-2000-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231031952.HsjyYqan-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231031952.HsjyYqan-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231031952.HsjyYqan-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c:1330:69: warning: conditional expression between different enumeration types ('enum mtk_jpegenc_hw_id' and 'enum mtk_jpegdec_hw_id') [-Wenum-compare-conditional]
    1330 |                 hw_max = jpeg->variant->cap_q_default_fourcc == V4L2_PIX_FMT_JPEG ?
         |                                                                                   ^
    1331 |                          MTK_JPEGENC_HW_MAX : MTK_JPEGDEC_HW_MAX;
         |                          ~~~~~~~~~~~~~~~~~~   ~~~~~~~~~~~~~~~~~~
   1 warning generated.


vim +1330 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c

17af2b39daf1287 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Guoqing Jiang 2024-09-12  1291  
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1292  static int mtk_jpeg_probe(struct platform_device *pdev)
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1293  {
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1294  	struct mtk_jpeg_dev *jpeg;
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1295  	struct device_node *child;
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1296  	int num_child = 0;
3ebaad3d0a98bdb drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kyrie Wu      2026-12-22  1297  	int hw_max;
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1298  	int ret;
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1299  
4dd10fbbeb9c337 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kees Cook     2026-10-28  1300  	jpeg = devm_kzalloc_obj(&pdev->dev, *jpeg);
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1301  	if (!jpeg)
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1302  		return -ENOMEM;
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1303  
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1304  	mutex_init(&jpeg->lock);
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1305  	spin_lock_init(&jpeg->hw_lock);
3ebaad3d0a98bdb drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kyrie Wu      2026-12-22  1306  	atomic_set(&jpeg->hw_rdy, 0);
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1307  	jpeg->dev = &pdev->dev;
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1308  	jpeg->variant = of_device_get_match_data(jpeg->dev);
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1309  
8329d0c7355bfb7 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Chen-Yu Tsai  2023-07-10  1310  	platform_set_drvdata(pdev, jpeg);
8329d0c7355bfb7 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Chen-Yu Tsai  2023-07-10  1311  
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1312  	ret = devm_of_platform_populate(&pdev->dev);
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1313  	if (ret) {
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1314  		v4l2_err(&jpeg->v4l2_dev, "Master of platform populate failed.");
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1315  		return -EINVAL;
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1316  	}
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1317  
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1318  	if (!jpeg->variant->multi_core) {
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1319  		ret = mtk_jpeg_single_core_init(pdev, jpeg);
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1320  		if (ret) {
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1321  			v4l2_err(&jpeg->v4l2_dev, "mtk_jpeg_single_core_init failed.");
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1322  			return -EINVAL;
9ceca28e4f9811c drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1323  		}
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1324  	} else {
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1325  		init_waitqueue_head(&jpeg->hw_wq);
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1326  
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1327  		for_each_child_of_node(pdev->dev.of_node, child)
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1328  			num_child++;
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1329  
3ebaad3d0a98bdb drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kyrie Wu      2026-12-22 @1330  		hw_max = jpeg->variant->cap_q_default_fourcc == V4L2_PIX_FMT_JPEG ?
3ebaad3d0a98bdb drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kyrie Wu      2026-12-22  1331  			 MTK_JPEGENC_HW_MAX : MTK_JPEGDEC_HW_MAX;
3ebaad3d0a98bdb drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kyrie Wu      2026-12-22  1332  		if (num_child > hw_max)
3ebaad3d0a98bdb drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kyrie Wu      2026-12-22  1333  			return dev_err_probe(jpeg->dev, -EINVAL,
3ebaad3d0a98bdb drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kyrie Wu      2026-12-22  1334  					     "Too many JPEG cores: %d (max %d)\n",
3ebaad3d0a98bdb drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kyrie Wu      2026-12-22  1335  					     num_child, hw_max);
3ebaad3d0a98bdb drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kyrie Wu      2026-12-22  1336  
3ebaad3d0a98bdb drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Kyrie Wu      2026-12-22  1337  		jpeg->max_hw_count = num_child;
0a2f03bbdca75de drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1338  		atomic_set(&jpeg->hw_index, 0);
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1339  
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1340  		jpeg->workqueue = alloc_ordered_workqueue(MTK_JPEG_NAME,
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1341  							  WQ_MEM_RECLAIM
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1342  							  | WQ_FREEZABLE);
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1343  		if (!jpeg->workqueue)
09aea13ecf6f89e drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2023-03-10  1344  			return -EINVAL;
17af2b39daf1287 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Guoqing Jiang 2024-09-12  1345  		ret = devm_add_action_or_reset(&pdev->dev,
17af2b39daf1287 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Guoqing Jiang 2024-09-12  1346  					       mtk_jpeg_destroy_workqueue,
17af2b39daf1287 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Guoqing Jiang 2024-09-12  1347  					       jpeg->workqueue);
17af2b39daf1287 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Guoqing Jiang 2024-09-12  1348  		if (ret)
17af2b39daf1287 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c Guoqing Jiang 2024-09-12  1349  			return ret;
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1350  	}
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1351  
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1352  	ret = v4l2_device_register(&pdev->dev, &jpeg->v4l2_dev);
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1353  	if (ret) {
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1354  		dev_err(&pdev->dev, "Failed to register v4l2 device\n");
934e8bccac95425 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c kyrie wu      2022-09-29  1355  		return -EINVAL;
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1356  	}
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1357  
b4a82f5d15102ad drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1358  	jpeg->m2m_dev = v4l2_m2m_init(jpeg->variant->m2m_ops);
b4a82f5d15102ad drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1359  
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1360  	if (IS_ERR(jpeg->m2m_dev)) {
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1361  		v4l2_err(&jpeg->v4l2_dev, "Failed to init mem2mem device\n");
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1362  		ret = PTR_ERR(jpeg->m2m_dev);
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1363  		goto err_m2m_init;
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1364  	}
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1365  
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1366  	jpeg->vdev = video_device_alloc();
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1367  	if (!jpeg->vdev) {
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1368  		ret = -ENOMEM;
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1369  		goto err_vfd_jpeg_alloc;
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1370  	}
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1371  	snprintf(jpeg->vdev->name, sizeof(jpeg->vdev->name),
b4a82f5d15102ad drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1372  		 "%s", jpeg->variant->dev_name);
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1373  	jpeg->vdev->fops = &mtk_jpeg_fops;
b4a82f5d15102ad drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1374  	jpeg->vdev->ioctl_ops = jpeg->variant->ioctl_ops;
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1375  	jpeg->vdev->minor = -1;
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1376  	jpeg->vdev->release = video_device_release;
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1377  	jpeg->vdev->lock = &jpeg->lock;
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1378  	jpeg->vdev->v4l2_dev = &jpeg->v4l2_dev;
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1379  	jpeg->vdev->vfl_dir = VFL_DIR_M2M;
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1380  	jpeg->vdev->device_caps = V4L2_CAP_STREAMING |
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1381  				  V4L2_CAP_VIDEO_M2M_MPLANE;
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1382  
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1383  	ret = video_register_device(jpeg->vdev, VFL_TYPE_VIDEO, -1);
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1384  	if (ret) {
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1385  		v4l2_err(&jpeg->v4l2_dev, "Failed to register video device\n");
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1386  		goto err_vfd_jpeg_register;
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1387  	}
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1388  
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1389  	video_set_drvdata(jpeg->vdev, jpeg);
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1390  	v4l2_info(&jpeg->v4l2_dev,
b4a82f5d15102ad drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1391  		  "%s device registered as /dev/video%d (%d,%d)\n",
b4a82f5d15102ad drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1392  		  jpeg->variant->dev_name, jpeg->vdev->num,
b4a82f5d15102ad drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1393  		  VIDEO_MAJOR, jpeg->vdev->minor);
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1394  
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1395  	pm_runtime_enable(&pdev->dev);
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1396  
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1397  	return 0;
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1398  
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1399  err_vfd_jpeg_register:
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1400  	video_device_release(jpeg->vdev);
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1401  
2ac8015f156b55c drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Xia Jiang     2020-08-14  1402  err_vfd_jpeg_alloc:
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1403  	v4l2_m2m_release(jpeg->m2m_dev);
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1404  
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1405  err_m2m_init:
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1406  	v4l2_device_unregister(&jpeg->v4l2_dev);
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1407  
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1408  	return ret;
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1409  }
b2f0d2724ba477d drivers/media/platform/mtk-jpeg/mtk_jpeg_core.c      Rick Chang    2016-12-14  1410  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
