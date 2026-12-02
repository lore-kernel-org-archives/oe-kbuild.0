Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173772;
	b=ZP2YL2kA8QVcny9j7v9/7hljDZnXESTWUk/w+Fc5lImSPK55PzdHecGtuYSiRkrvndBT
	 NKMxP1af+5HMT+W6oWQfvVVNS4NGyuVFNbmjONb/74LzyzitvsKEKZYzQ+TNrko7IGaoD
	 VMNGRXuyxwEpfF6PZrMyn7+KPgHFrIVITAfMW5EEAQ1g0j2d03EgyAN/QK9mIZUK7wGix
	 T+DjAh4aqMQNq4fthE7E/1zjJWkB9dcLsxqrQ1lbfrQiVQYapabi9mGmskmjHaTIaivVy
	 87lNjyXcEvkUd3n+WTp7vdIBZTjmG+6Zaqxk3/wmRpVUB84ny6rtIaa3qb28HwP5Jvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173772;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zqZ+BkkdTJurp1Q6CbkacDvs0JFD2jpGWKAKP5UJia8=;
	b=MwwOwpqflwTkdzoM1/8akgDRXPEemnzGkVlVWLrAeaS2kjhYJzgPjsjcpOBOlwfsaBve
	 BC9MFncEhZtmmrPvdOCKeRnoVCTuYr0Ihj/PGpokR/l/5Be+V/tpflw6iGLAFflf+Y8lZ
	 kFC/imsdEU1TZHvaPlZ60FDq2k/85GkxJzHzAsDnqhikSS3YL2RmOPoQNDrM/9/2oWQgm
	 4dMP7IWp90dt+9D3Dn3ICWztEIVYYP07RYujf+UFTNBko655qgkTveBI1dtarlJwG0nT4
	 tvaFSJ8nlsTP4whmT/N4B3aV7bwK5jrVEERnp3C2KL1MbnqSZV/yOChLSAtwzd7qvFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RpHWI1ty;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736C1606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 01:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RpHWI1ty
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796173771; x=1827709771;
  h=date:from:to:cc:subject:message-id;
  bh=zqZ+BkkdTJurp1Q6CbkacDvs0JFD2jpGWKAKP5UJia8=;
  b=RpHWI1tyarGU45vevth088v4yIf44kkE0fW/Di/ZtFQcxDZXOoFBAXt4
   dwLKOlFY9yFPnB3V1vNvS/DI3llbH1Plu8OSoyCUAljVD2mJHxG+hPzF7
   HO6yGUWE7urAh/4EuvaO+hZFadCP1NGkDb99Zr8C9sInKY5fXAKBasF7Y
   /7wNyGCzTAtO8nEQLlkaI+aHFlKhYDF5dfwbCO8p2l42yMNfLJjT31r7G
   C8hppQaj3WNwiuSCSTxF7rE7V+4Zu6P8VdVzRGfHND94q/ph72cTkh0rP
   IbUIefGlC5jHJxj9q/1NX18+NfeXlq5lrTN1K5BZsXQiH43GunqOkMufg
   w==;
X-CSE-ConnectionGUID: v8n2i9N7RVSbbTPxDcgZzQ==
X-CSE-MsgGUID: B9qWjMz/QHmqQ3sVTiO0cg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5046383"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5046383"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 17:09:30 -0800
X-CSE-ConnectionGUID: XXQ1viD9QZWHKMyGfeM+pA==
X-CSE-MsgGUID: 1KZvNfcMQnan0ocy0WOpBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13933955"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 01 Dec 2026 17:09:30 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYYqd-000000002cg-1gb1;
	Wed, 02 Dec 2026 01:09:27 +0000
Date: Wed, 02 Dec 2026 02:09:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/pinctrl/qcom/pinctrl-hawi-lpass-lpi.c:220:9: sparse:
 warning: Initializer entry defined twice
Message-ID: <20261202020700.ysy2BkUb-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/pinctrl/qcom/pinctrl-hawi-lpass-lpi.c:220:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
CC: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 6f168dea0db7bf35089a7fe942f1df6214464fcc pinctrl: qcom: hawi-lpass-lpi: add Hawi LPASS LPI TLMM
date:   3 months ago
:::::: branch date: 8 hours ago
:::::: commit date: 3 months ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202020700.ysy2BkUb-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202020700.ysy2BkUb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6f168dea0db7 ("pinctrl: qcom: hawi-lpass-lpi: add Hawi LPASS LPI TLMM")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202020700.ysy2BkUb-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pinctrl/qcom/pinctrl-hawi-lpass-lpi.c:220:9: sparse: warning: Initializer entry defined twice
   drivers/pinctrl/qcom/pinctrl-hawi-lpass-lpi.c:224:9: sparse:   also defined here

vim +220 drivers/pinctrl/qcom/pinctrl-hawi-lpass-lpi.c

6f168dea0db7bf Prasad Kumpatla 2026-08-21  218  
6f168dea0db7bf Prasad Kumpatla 2026-08-21  219  static const struct of_device_id lpi_pinctrl_of_match[] = {
6f168dea0db7bf Prasad Kumpatla 2026-08-21 @220  	{
6f168dea0db7bf Prasad Kumpatla 2026-08-21  221  		.compatible = "qcom,hawi-lpass-lpi-pinctrl",
6f168dea0db7bf Prasad Kumpatla 2026-08-21  222  		.data = &hawi_lpi_data,
6f168dea0db7bf Prasad Kumpatla 2026-08-21  223  	},
6f168dea0db7bf Prasad Kumpatla 2026-08-21  224  	{ }
6f168dea0db7bf Prasad Kumpatla 2026-08-21  225  };
6f168dea0db7bf Prasad Kumpatla 2026-08-21  226  MODULE_DEVICE_TABLE(of, lpi_pinctrl_of_match);
6f168dea0db7bf Prasad Kumpatla 2026-08-21  227  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
