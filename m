Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339672;
	b=0Q/RMzQciIwzvbY60kkjMkI2Xg2+d6H5eg/08PoVZ+7UyeImsQBi4sBTF6z7npGf0ZMW
	 rAk88LtY/OV42Zjy1Jk+//E5CV6Pvfku8w7jRn5Tflpc50OgJuN7eu1+jcOQoBatDS2Lz
	 tESUJ6yyqjltKap8hApfMnC5N3HIMysExhCFat7k4p913a0Pj+7PsdVYaJFENBdZXZEe8
	 s2M1IeReEGBNXJRcUMz0IFVzM1gHc4T8zEAHnyY5G+z0kHFup+jW5HEX79POClTcE9ilU
	 P9LUKG3m5mHsq7XocOM/jNLqCGZK4oy86eSvlaSUtTxUfI8Dl2VpFHAc2+tOX82lO9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339672;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=QU8SPcKEFBty7Sz0Wu0xaX2FZ0edP22jPoGIiAIHWUg=;
	b=W4kz8JdTFqEzIISGzuegDqIlpSt0yUeq4BfmS0iCRdItbkl0a5CI46/qD61Iz2zT3Rft
	 ycATC3iNUSeT24QVgopSZm/QtxherZfWVouVgtDW0ejIDcNPrEWAzxFIuT+dyknV8x+WG
	 FWN1PGWaY1Ed3FK5VEporjiuPG9+TaBkNYnvhR33c1MgmmNmqogcd7LoMsxYa0TcQQJJH
	 osPMCLEY5GUUS5uw6TbPN44BnxtOp1B3rM6XwXk2H/5hM5Kx9or/mHTS5Vc9kpWAHTbrm
	 59kLlfIc7b6KNQ3XDI4Jg+pWJRc/gD+FHhBkza0TjD896R6/4cISmXb+wP1ajDanBUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KOdEBkNZ;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4944B606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4944B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KOdEBkNZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339673; x=1827875673;
  h=date:from:to:cc:subject:message-id;
  bh=QU8SPcKEFBty7Sz0Wu0xaX2FZ0edP22jPoGIiAIHWUg=;
  b=KOdEBkNZqgqcFveAabKV6GVePfMq1N2dW2dvTcOc8rWQ4ncQ4eYd1+5n
   Rz+dv+HE4/0076aL3+Q35T/aY15Nzv9MkRc7vb2ujRtvM4LBIXgnm/FD4
   aUrJASmgC8mpCwDauHo2yVexJVpYKEm/QJC76vqiQjdAhQ0AbGh9XxtTO
   0VLQyG142vnrjssdjPYiHgvDC7fhtuZWYk3LVijrDQCEQJstTjayrgCQ1
   cHRLbzOXb0OX+1HFiiWjetcvE/48sPM+AVnbOWYc3/+B3GrhOkuf3yeKc
   tGsUfsHeHWM7K1i1/YIGLAR/EKezmgSIK3xd6ds95NO43gQd7thMu+X9n
   g==;
X-CSE-ConnectionGUID: z2Wu4KHVTvqLyYMg/jhbrg==
X-CSE-MsgGUID: /Bg/vn5RQ26yjOUX+zpg9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5323828"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5323828"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:14:31 -0800
X-CSE-ConnectionGUID: jgbJ6f6eRaqohgtqY4UV3Q==
X-CSE-MsgGUID: QMaPhZjSSOuwa6UcCcrDNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13966638"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 15:14:30 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZG0S-0000000042O-03Tc;
	Thu, 03 Dec 2026 23:14:28 +0000
Date: Fri, 04 Dec 2026 00:14:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/pinctrl/cix/pinctrl-sky1.c:506:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261204001355.7Soz0V03-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Gary Yang <gary.yang@cixtech.com>
CC: Linus Walleij <linus.walleij@linaro.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 920500c5fe66168f138be7f66089e8c8547694f1 pinctrl: cix: Add pin-controller support for sky1
date:   1 year, 1 month ago
:::::: branch date: 6 hours ago
:::::: commit date: 1 year, 1 month ago
config: parisc-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204001355.7Soz0V03-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204001355.7Soz0V03-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 920500c5fe66 ("pinctrl: cix: Add pin-controller support for sky1")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204001355.7Soz0V03-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/pinctrl/cix/pinctrl-sky1.c:525:25: sparse: sparse: symbol 'sky1_pinctrl_pm_ops' was not declared. Should it be static?
>> drivers/pinctrl/cix/pinctrl-sky1.c:506:9: sparse: sparse: Initializer entry defined twice
   drivers/pinctrl/cix/pinctrl-sky1.c:507:9: sparse:   also defined here

vim +506 drivers/pinctrl/cix/pinctrl-sky1.c

920500c5fe6616 Gary Yang 2025-10-21  503  
920500c5fe6616 Gary Yang 2025-10-21  504  static const struct of_device_id sky1_pinctrl_of_match[] = {
920500c5fe6616 Gary Yang 2025-10-21  505  	{ .compatible = "cix,sky1-pinctrl-s5", .data = &sky1_pinctrl_s5_info, },
920500c5fe6616 Gary Yang 2025-10-21 @506  	{ .compatible = "cix,sky1-pinctrl", .data = &sky1_pinctrl_info, },
920500c5fe6616 Gary Yang 2025-10-21  507  	{ /* sentinel */ }
920500c5fe6616 Gary Yang 2025-10-21  508  };
920500c5fe6616 Gary Yang 2025-10-21  509  MODULE_DEVICE_TABLE(of, sky1_pinctrl_of_match);
920500c5fe6616 Gary Yang 2025-10-21  510  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
