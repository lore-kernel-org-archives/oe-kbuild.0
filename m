Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053217;
	b=CtswPwgNwXoT9M/9ZeiyJrgDcY+XE/6acjSl0WCr0lThS3hduxkygy0ora2+3aSIgLry
	 Au766Jre9RoGTKh2sP5/738UmXoaIG8QzKnXnpedT74K6NXCgvWtEymqzrH7SYXP2NIX/
	 2vfBl482CUd6hmyFbsKMw/JkaozSQ3nR26JrfudHgoISYAFgi/iepfhLDm4xXLocxOSIF
	 F2aV/41W9MIw+ioHC0d5Xv6qf0rTn/pnkbBDYnQsOTH0B2ccW0Hy6gpzAszyWdFcbwTaU
	 +6InrGmemgvai+yqKLeNgyWrexcN2ZQBIyBAeUYCVDBvwKON4k7/pxI29wtRU16obbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053217;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gztV3xN6ep2dWR2fgqDYhJulilj2iQ4Vaz3ljUfyj4k=;
	b=290mlOw7ZZ9PU+KqKgpfCOs2Tq/nzt+uuOapXCTRV8LGHPMl9M2Mrca/ZV7CiZtmmaVR
	 mZwywq5thduFliO7QbMnkzqUHLKDHGOzmC+rYtfzifWQUQpU3oznA8i3sB/WmMj2iSSVw
	 H4fmZq6izvJ+1jApdO/B3YG6R9BXBPT9EvEMUhpP/v1OZGY+Ejh9gDT6dYv9KUB996DUo
	 gxq4J9MrORLKztDaDPpn8LcRd1k9Cl4AHibVCw/rGoggX0DQP7v9asJIIV9kxJOIUfIij
	 RDSIgquoNXwq81lapKDKMTHlOcCdc9y4QGxfzF5REoZomEarkAR3tm4ts3ztyrf9rdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lCmiyvCg;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5B7606A31C
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 15:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5B7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lCmiyvCg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796053217; x=1827589217;
  h=date:from:to:cc:subject:message-id;
  bh=gztV3xN6ep2dWR2fgqDYhJulilj2iQ4Vaz3ljUfyj4k=;
  b=lCmiyvCgkvaJGPF5+gYik1hLAbRWaC6oBm94KLoKdUzbGXkrPBirjP5d
   5B5KagqIiiWfWVdwAhELbyXNypl49N+OVxxMefMr0/X3/Zae2PxQmY9mK
   YmQMzuS0n/PT5tuN7ijO+FFXo9jSrSYdYIux3ZhSSp6xtxOhphOePIGVa
   0BwkwVRWSVvW5M54mghJJ3+iEQ1ZJ/Go4sDEjZ08ol9LeaKCtxBlDrHQY
   ICxInnJ1Rwt/yioCYtWosKyn9WTF4CncVe34lU097IONHgj4sqdt284t6
   saUhEdep0Nn1okG51GOqDpstKxPlUtiq7iAfjaBgHaRcsezp5szKPHALm
   w==;
X-CSE-ConnectionGUID: enDP+5j6Rz6evmQyrkW9dA==
X-CSE-MsgGUID: bmWSN6ffSPm+eu1KPIYVcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4740469"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4740469"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 07:40:16 -0800
X-CSE-ConnectionGUID: Z4le/98oRgqBAu9S9HWgFA==
X-CSE-MsgGUID: oCFkkF++Q4CaZ1+yXKCcwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4467308"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 30 Nov 2026 07:40:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY3UC-000000001OY-3Ecq;
	Mon, 30 Nov 2026 15:40:12 +0000
Date: Mon, 30 Nov 2026 16:39:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: sound/soc/codecs/cs530x-spi.c:33:12: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261130163537.CyVyu6SX-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: sound/soc/codecs/cs530x-spi.c:33:12: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Vitaly Rodionov <vitalyr@opensource.cirrus.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
commit: e7434adf0c53a84d548226304cdb41c8818da1cb ASoC: cs530x: Add SPI bus support for cs530x parts
date:   1 year, 1 month ago
:::::: branch date: 17 hours ago
:::::: commit date: 1 year, 1 month ago
config: i386-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130163537.CyVyu6SX-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130163537.CyVyu6SX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e7434adf0c53 ("ASoC: cs530x: Add SPI bus support for cs530x parts")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130163537.CyVyu6SX-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/codecs/cs530x-spi.c:33:12: sparse: warning: Initializer entry defined twice
   sound/soc/codecs/cs530x-spi.c:37:9: sparse:   also defined here

vim +33 sound/soc/codecs/cs530x-spi.c

e7434adf0c53a8 Vitaly Rodionov 2025-10-23  13  
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  14  static const struct of_device_id cs530x_of_match[] = {
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  15  	{
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  16  		.compatible = "cirrus,cs4282",
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  17  		.data = (void *)CS4282,
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  18  	}, {
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  19  		.compatible = "cirrus,cs4302",
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  20  		.data = (void *)CS4302,
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  21  	}, {
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  22  		.compatible = "cirrus,cs4304",
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  23  		.data = (void *)CS4304,
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  24  	}, {
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  25  		.compatible = "cirrus,cs4308",
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  26  		.data = (void *)CS4308,
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  27  	}, {
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  28  		.compatible = "cirrus,cs5302",
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  29  		.data = (void *)CS5302,
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  30  	}, {
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  31  		.compatible = "cirrus,cs5304",
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  32  		.data = (void *)CS5304,
e7434adf0c53a8 Vitaly Rodionov 2025-10-23 @33  	}, {
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  34  		.compatible = "cirrus,cs5304",
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  35  		.data = (void *)CS5308,
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  36  	},
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  37  	{}
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  38  };
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  39  MODULE_DEVICE_TABLE(of, cs530x_of_match);
e7434adf0c53a8 Vitaly Rodionov 2025-10-23  40  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
