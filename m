Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152914;
	b=J6+QsU6KSXlIF93pCEDq/8eEGfztakmvYUdvhrwb/X0IZRkpiKvIlVDw5af6mKP+Hhlg
	 O0TtJrZWbzdnMqXa+tnbsyJGhOQhTbYoS4awobC2+rwK2o/9KddteDCR9SSLeQ7q1kYQ2
	 tjq42+E7NkxuHhXs0hRCPrd91WvNRtfWlIEy7jr3IQtt8LO8yuhDbXitHgqRSzI9SpYXm
	 V4+HUbE/uJHdSBPVm+jeUG1rSGoKeupdQvf9kTzyLznqWt6FxBZmEm3KtgJbcLJaAk54P
	 IyXg5K32Wv+xPLxdsm1pZd4FDoEcV1Nw+g7lQ1wNI9fMZ7VGb1TlPIOQtRo0glspU/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152914;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FiCdHO8IlpGZErSUaDxlfvV6hekw/Pmq0H1aoJnphs0=;
	b=UkLePGYiGCCUEdwsz1os+5jT2dEdu28HKQ9MX+Q18iAqFCuQJrb1pb2rEDv8Ivc3IN9s
	 C1jgJkwxUoAe8gAM2FLcjbzbbPcmnRYQV/7PuWB8miBHVQVbBC3wP1P1iGfX/Bh6ar+t7
	 c5U9csPFi12n3L9nJBF0fFcM1NwbJ8YnPoXZiz3I6H2p7VqFGv0WrxwADc6lKkfkFmtY3
	 dnmstp7WeLwLKj3uWOdaFAcExdoyDkmeM2lqkwVa721trXchiDTfbVDMAPVwF6+aolLUn
	 gH1+gKlsia0500t4W9k527NdaCbn5Q0mvZh8g/yulfFarvP76nmcdS+MgjgwPUF3J3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CqSEz1Wv;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777E9606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 19:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CqSEz1Wv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796152913; x=1827688913;
  h=date:from:to:cc:subject:message-id;
  bh=FiCdHO8IlpGZErSUaDxlfvV6hekw/Pmq0H1aoJnphs0=;
  b=CqSEz1WvpuoBmRQuWq0jn/o0LRnZV9j8o8a/lhpeDUSJQGTMpb+nDEwW
   dWuI4yQnyfkIqJWSDguq0qBx1AkAccM2ZcgKAwiILcexGqPrLMLj3yjcz
   sN6HoEn3Vt+nf3k2LNyWVIFdFy1mT68xoI0unYc+QJ3dWrIoHa6mD6To/
   FCDVuiFHzNjG+2oaAlpD9M0BE3XBvPLTjj9Vl8GQ5tq54i73sijF8EGF7
   oLSOGh10BQgum66TFRHzIIiLVhaRWstIcOHq8VgQCRE48xD08ijPbMz0r
   zp5GaL87/IGlAMWZkEtwX3wmTI37kSDGn8CWRuHxMDA93l9k5zLgGJFcR
   Q==;
X-CSE-ConnectionGUID: +CEeKmNDSNa/zfAN7SSUUQ==
X-CSE-MsgGUID: SVX95IGtTKuMw3PYwkpOwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5015910"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5015910"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 11:21:53 -0800
X-CSE-ConnectionGUID: kpU2dt2KShK3jVSG63CFZA==
X-CSE-MsgGUID: d+5Flme7Rrya4jDoSX7ahQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="15062555"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 01 Dec 2026 11:21:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYTQE-000000002JW-0FcV;
	Tue, 01 Dec 2026 19:21:50 +0000
Date: Tue, 01 Dec 2026 20:21:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/clk/mediatek/clk-mt8173-mfgtop.c:226:9: sparse:
 warning: Initializer entry defined twice
Message-ID: <20261201201233.7uFDeJc2-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/clk/mediatek/clk-mt8173-mfgtop.c:226:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "Chen-Yu Tsai" <wenst@chromium.org>
CC: Brian Masney <bmasney@redhat.com>
CC: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: ebd0b73d2137c2277440da04124a0ce7011b2d1a clk: mediatek: Add mt8173-mfgtop driver
date:   4 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 4 months ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201201233.7uFDeJc2-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201201233.7uFDeJc2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ebd0b73d2137 ("clk: mediatek: Add mt8173-mfgtop driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201201233.7uFDeJc2-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/mediatek/clk-mt8173-mfgtop.c:226:9: sparse: warning: Initializer entry defined twice
   drivers/clk/mediatek/clk-mt8173-mfgtop.c:227:9: sparse:   also defined here

vim +226 drivers/clk/mediatek/clk-mt8173-mfgtop.c

ebd0b73d2137c2 Chen-Yu Tsai 2026-07-28  224  
ebd0b73d2137c2 Chen-Yu Tsai 2026-07-28  225  static const struct of_device_id of_match_clk_mt8173_mfgtop[] = {
ebd0b73d2137c2 Chen-Yu Tsai 2026-07-28 @226  	{ .compatible = "mediatek,mt8173-mfgtop" },
ebd0b73d2137c2 Chen-Yu Tsai 2026-07-28  227  	{ /* sentinel */ }
ebd0b73d2137c2 Chen-Yu Tsai 2026-07-28  228  };
ebd0b73d2137c2 Chen-Yu Tsai 2026-07-28  229  MODULE_DEVICE_TABLE(of, of_match_clk_mt8173_mfgtop);
ebd0b73d2137c2 Chen-Yu Tsai 2026-07-28  230  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
