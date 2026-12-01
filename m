Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095029;
	b=qzoTeiWfRvTafsuz9KLhKOp74uHD1ybHhJR63fwuDfvqdSTS2ufOswvB91ic6vEQMdpW
	 8DfYqg0vntib8QdZ7Qy0vjYp/FcNBQg4TS/uIZvo8od0TTSKmbgFrTiuD9D22qyfKI39F
	 5RtS+o0y+wM8os7PL7UkGwQz3mQy4o44on2fgfoEqvKfDG52ezgip/OfW6XU/GZXzEA0l
	 EhVjLVtN2vXXzfC1ljGUpazWo5o6HhTqvmSgxk1iZW/n1gkAfYKySpJ1+Sr9Vl3R5nT3P
	 QUPqcP+3arKuJxeLZOXRkNwN/KNyHq5xGQexepOWnk4UddvZCiKYypf71S7JkQx03ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095029;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3Gel6awiJrxYhMqzbjLcXthGrK3dRoHhUv+bfMXJI1A=;
	b=RzZaQe5t315OMwzi6D8vNoi0L4C/ApG1bnZNQwrhiKKnzGx3988ziJ832wTzHt3l0Y8r
	 ly3g5/euHVaFMFj4jWp5XFd28zv6jAtJnx41QYHHmEqpJtspo3rvlMMP4Au4xTazUrP5n
	 rk8tu9nG0M7tdX0OJSB5irJ3VBl4j2aWt/R/il2//rq2bfHVMr0leW3nr4jJHMnrO35z7
	 +3ptd4p3t0ZRuIPOs8PYJ6aDPyFZYMkUpmJ6KcXZprcxOX6og7tZaIaeaf81XLr4G7rZL
	 GTBfX8x7WeHes7LT18co1ewTNfrdh81u9QzdEkokdvIWjc8dfrFm3Z4hgIID1NUthqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eN5fDo+U;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691E6606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 03:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eN5fDo+U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796095028; x=1827631028;
  h=date:from:to:cc:subject:message-id;
  bh=3Gel6awiJrxYhMqzbjLcXthGrK3dRoHhUv+bfMXJI1A=;
  b=eN5fDo+UYkBUe1B6ZLYkvV/dhD18lzB5380K1YWGo8Ok+6cgd/wbDsQ+
   zBYtz+bn6AsaqqDeDRFxYjt+L3Iu5CRud3LgeZbEU2cNnFj/zEnfPeqi5
   q6GBT8OCMjU1OYlYIarI9tsUP5a2HsCSM9z2wB+m0pdZgv9VFqhiFJRJb
   Dl2EDqhSEFqDRhdRICPEBwLImhaaV8SZ2qP8X9mUbPiQNa/aucuZM7ysS
   RzM+vaHbogfj6BHwfnjIKUnqc4GDUO40NQJDZqso1aKrhztuWXahFRIAM
   pUc9ma3a+6K47gxO+gVi7q0HNKL20Z6yUAYSNfxZ18uDcraPJcxmfME1X
   Q==;
X-CSE-ConnectionGUID: M/6ELQlzSxO/kihP8UyEvw==
X-CSE-MsgGUID: bNCDcXZySii7Frsv+Ogm+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4805718"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4805718"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 19:16:08 -0800
X-CSE-ConnectionGUID: mi3TXbR1RhSqgy+IRP7jRA==
X-CSE-MsgGUID: FAWpgKQOTaCGxpRKnRtJrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13487638"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 30 Nov 2026 19:15:49 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYELK-000000001Yk-0hjS;
	Tue, 01 Dec 2026 03:15:46 +0000
Date: Tue, 01 Dec 2026 04:15:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [linusw-pinctrl:ib-x2600-fixes 1/2]
 drivers/pinctrl/pinctrl-ingenic.c:172 is_soc() warn: bitwise AND condition is
 false here
Message-ID: <20261201041316.9I7T4H9w-lkp@intel.com>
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
CC: linux-gpio@vger.kernel.org
TO: Paul Cercueil <paul@crapouillou.net>
CC: Linus Walleij <linusw@kernel.org>
CC: "H. Nikolaus Schaller" <hns@goldelico.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git ib-x2600-fixes
head:   2b098538c9a547de1300fe8c1f25ddc38d805391
commit: 9a046b52ee458a276d4ecf5732142b90e45f3184 [1/2] pinctrl: ingenic: Swap ID_X1600 and ID_X1830
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: sparc-randconfig-2200-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201041316.9I7T4H9w-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261201041316.9I7T4H9w-lkp@intel.com/

New smatch warnings:
drivers/pinctrl/pinctrl-ingenic.c:172 is_soc() warn: bitwise AND condition is false here

Old smatch warnings:
drivers/pinctrl/pinctrl-ingenic.c:179 is_soc_or_above() warn: bitwise AND condition is false here

vim +172 drivers/pinctrl/pinctrl-ingenic.c

e72394e2ea196a0 Paul Cercueil 2018-08-21  151  
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  152  static const unsigned long enabled_socs =
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  153  	IS_ENABLED(CONFIG_MACH_JZ4730) << ID_JZ4730 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  154  	IS_ENABLED(CONFIG_MACH_JZ4740) << ID_JZ4740 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  155  	IS_ENABLED(CONFIG_MACH_JZ4725B) << ID_JZ4725B |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  156  	IS_ENABLED(CONFIG_MACH_JZ4750) << ID_JZ4750 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  157  	IS_ENABLED(CONFIG_MACH_JZ4755) << ID_JZ4755 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  158  	IS_ENABLED(CONFIG_MACH_JZ4760) << ID_JZ4760 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  159  	IS_ENABLED(CONFIG_MACH_JZ4770) << ID_JZ4770 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  160  	IS_ENABLED(CONFIG_MACH_JZ4775) << ID_JZ4775 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  161  	IS_ENABLED(CONFIG_MACH_JZ4780) << ID_JZ4780 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  162  	IS_ENABLED(CONFIG_MACH_X1000) << ID_X1000 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  163  	IS_ENABLED(CONFIG_MACH_X1500) << ID_X1500 |
4da56f9c6f14342 Paul Boddie   2025-03-01  164  	IS_ENABLED(CONFIG_MACH_X1600) << ID_X1600 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  165  	IS_ENABLED(CONFIG_MACH_X1830) << ID_X1830 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  166  	IS_ENABLED(CONFIG_MACH_X2000) << ID_X2000 |
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  167  	IS_ENABLED(CONFIG_MACH_X2100) << ID_X2100;
8d2d607c6cd8c8b Paul Cercueil 2022-04-12  168  
9a046b52ee458a2 Paul Cercueil 2026-11-25  169  static bool
9a046b52ee458a2 Paul Cercueil 2026-11-25  170  is_soc(const struct ingenic_pinctrl *jzpc, enum jz_version version)
9a046b52ee458a2 Paul Cercueil 2026-11-25  171  {
9a046b52ee458a2 Paul Cercueil 2026-11-25 @172  	return (enabled_socs & BIT(version)) && jzpc->info->version == version;
9a046b52ee458a2 Paul Cercueil 2026-11-25  173  }
9a046b52ee458a2 Paul Cercueil 2026-11-25  174  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
