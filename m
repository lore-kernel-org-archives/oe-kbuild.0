Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169540;
	b=JE9g0MXXQfKJ7YHz93r7jf1fk54Tm+YtJalNCJUbEixKhK4g4kTJvpmTwP2QXEWozMX2
	 9KwUyaZGsP7mEhxYBHj9t4fYdEPP91XaB6x7UjwnRYsVS5duBO9bL7rgE2MqtAbs6iTxT
	 pswO9HNzzT7wjdpgIu9YjbglK5xZbjSx514ILHR77hnvK6kHPbo1cvIPQoUraORbTwxWj
	 pc8zUxUhjrNMKifXskgySz4+6a+hl4ZnW1H+ZEXp7O6e8auH8Sf75UNj3whx+jZKfw8bD
	 oajnrUuHpjEwsnnpJfpXuGTyu2G2PQba7JholLCSzZL8j4N9xs37JorkGL7B4P+kvMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169540;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4eLsmVsNmlCn8Y2+IVEfXFFq40a5G1+eL2mAYaPQHME=;
	b=u5xUfghayngH8j3r6Z+sb4DbJtnVAUEWbXsGQuwYlvyNCMUy51llbpIcyGaFLeusWSnF
	 eS82bhnaJkDxfEXjrS4Mb1AEFIvEQSmjlsvW/YZCw6JeZklFpcp7q8MtUDk9OBmvIm4mB
	 XhVcVvb6d85mKpowI2EcXjIkhBAckWULmvsqDIC8IAtjc8qCnXtXe/C7yAFq4NffrXuWl
	 lETcfPUWdwQzTq+Ju/cOjJYdlSkWVU2/vG862C/3Aid5dQLSfBvmpfa7xqWP7Izu8aLf2
	 r4kyyuk1h+osyf+DrOmaMD+aRwgnnACnIiBQaY4hR9vWCQhib/BofMdiGwAHI2FYQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIX3FpG2;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E863A606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 23:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E863A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIX3FpG2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796169540; x=1827705540;
  h=date:from:to:cc:subject:message-id;
  bh=4eLsmVsNmlCn8Y2+IVEfXFFq40a5G1+eL2mAYaPQHME=;
  b=NIX3FpG2FjLuqK2bkdk2m1cp7eD0V4vUACu+7GRf3pkBAgOC0XwSTf1u
   MyC3LgeaauUGw+qDwOoksFJXyftt7jCTyWhEpAKCO4c6QP/9SSLmVBEhG
   pL2f95uZZ/oCVXi2QWWw+GMEcuTgpOzhzi4BkPQDT569oLqEut7ODqO+4
   TUjLPmVMWNz3S8GtDSTdbIUaKDrOBb/Kcpmn46tDdmf+Khzg3Q8OHs7OZ
   cKjgXLxMl6jh3Nj0BFupfexVMdbIYcjRCXOsPQXOimVwbSfLOiHj+AB1m
   vdB1rrUj9o5TDxgDkkFU7FjVl/KtfEXKejGHVVkYJKbzn06cDmxHevmIX
   w==;
X-CSE-ConnectionGUID: GHV4+ubsQO6v/wfZ+bK3Jg==
X-CSE-MsgGUID: BNNEU/K7T2uLnKbUMKawfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4986582"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4986582"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 15:58:25 -0800
X-CSE-ConnectionGUID: iHe8C4eRSiOr00n+NCy9Gg==
X-CSE-MsgGUID: Mx22DwvjQ3e2sXVI4et3oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13619394"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 01 Dec 2026 15:58:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYXjp-000000002YE-3W3n;
	Tue, 01 Dec 2026 23:58:21 +0000
Date: Wed, 02 Dec 2026 00:57:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: sound/soc/codecs/uda1380.c:812:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261202005539.gxFSnRAr-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: sound/soc/codecs/uda1380.c:812:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Linus Walleij <linusw@kernel.org>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 0cb7aa965ad02e90ba7d6bf847f3de07e8d0c05e ASoC: uda1380: Modernize the driver
date:   8 months ago
:::::: branch date: 7 hours ago
:::::: commit date: 8 months ago
config: i386-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202005539.gxFSnRAr-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202005539.gxFSnRAr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0cb7aa965ad0 ("ASoC: uda1380: Modernize the driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202005539.gxFSnRAr-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/codecs/uda1380.c:812:9: sparse: warning: Initializer entry defined twice
   sound/soc/codecs/uda1380.c:813:9: sparse:   also defined here

vim +812 sound/soc/codecs/uda1380.c

1abd91849990ed6 Philipp Zabel            2009-06-15  810  
ea22a26e676ebc3 Javier Martinez Canillas 2017-04-04  811  static const struct of_device_id uda1380_of_match[] = {
ea22a26e676ebc3 Javier Martinez Canillas 2017-04-04 @812  	{ .compatible = "nxp,uda1380", },
ea22a26e676ebc3 Javier Martinez Canillas 2017-04-04  813  	{ }
ea22a26e676ebc3 Javier Martinez Canillas 2017-04-04  814  };
ea22a26e676ebc3 Javier Martinez Canillas 2017-04-04  815  MODULE_DEVICE_TABLE(of, uda1380_of_match);
ea22a26e676ebc3 Javier Martinez Canillas 2017-04-04  816  

:::::: The code at line 812 was first introduced by commit
:::::: ea22a26e676ebc39a2ba7836e814864bf85324e7 ASoC: uda1380: Add OF device ID table

:::::: TO: Javier Martinez Canillas <javier@osg.samsung.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
