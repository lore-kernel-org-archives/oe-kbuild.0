Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099212;
	b=J4oc/CPQP3CfinWJ/nTEGn6lrsbNvYT7QKSA9Gl7hWmsLn3gMhRNxuado9kq4JWeQ6Fu
	 khPIWxsCaP25tpKe416/KO7k7prybHyhh9G3SGpDSQJNrCtUEADQr/DT3i49ohfqaLAFg
	 fBPcfdRymSjvYEetVz2Hbxe5gCtYXSO8tjXNZ7iSFZop5FScJfQDwTF+6egbfpzvdJ7wz
	 fvBO6IaioSkLPHqNSH2+7hTvvS8aAzaMt6AHf5yXT/SdwIAVZZX9xEVU78qzo7Ds1pYQa
	 XizFKRndJ4fGDxtumhw4e7bipOP1N6bC4xMRae+Df/6UNTav+E+aNSWNUUIF6hkynEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099212;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XWbIjWuMLt/JNUFhslAwyWO1RE8yZcZajilYr3JWvLc=;
	b=yHuHGo9ILCXcR2Y1uzdAf/Tla8IkxDBgfoN5Hvpd7n0J0anoO3mOrtKvkmxKKf8wtU3w
	 zz2WBtyWzJzOY+8/2unqiu5P8U1gXmkzJ1/x3MR95V7aEn7R+cmpskPwenANiRgyVzKya
	 4kw34+8MeKScrs24fa7ZHPmJ4gw7uuoYjCjf4AAC8C+kndyXStUtHdhAsHj4r6bmo4kir
	 vIak0vDlHC5cVeuyABVnacuazhfFVMDSRMsszalf4xjRy0dqdA6xqKu9asIb2SGeSC+NX
	 Yfpxq0W01Ub/9VInsg380Nn1BsNZVdDRjX9Dnw1uOqNhuzUMDxMu0PnphirpmsgIATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BjETjsDC;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EDD606A335
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 04:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9EDD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BjETjsDC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796099212; x=1827635212;
  h=date:from:to:cc:subject:message-id;
  bh=XWbIjWuMLt/JNUFhslAwyWO1RE8yZcZajilYr3JWvLc=;
  b=BjETjsDCbNo1B0jLtELscZ9Orr1oS4cy9t207Z4fLZYdYoGespFpZLd/
   tJS12LdB2w7DM8elxYz7Q7NjOReaIf1jS1BPO3crtm+v73cZ7e0pOrXNA
   NHCdJHZZn45+YlE2P9jzDSdlHFCC692ZSvdYGgWD6qngLiKw9HNw3CQWF
   5be4AWO/uKlrWKZ/0XnuUncFxwzzmXSntNM4IDHVxEmOSSLrnKVeydZGP
   RMIlMRhon/d52WkLOhxI+1OnsUw+g+ce8eznK/jdKB0dBl86EkmkXOeDL
   Ok6x1d9yYnvmvJmr8o55rSqbri9NbGlatE6hVqVMWFGT2pgJY0R9EaHlC
   w==;
X-CSE-ConnectionGUID: yOQxKKkDQBae9fvJye7dqw==
X-CSE-MsgGUID: k/5reGQjTdmquba31H+I4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4846149"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4846149"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 20:26:52 -0800
X-CSE-ConnectionGUID: UTYtnUpVQICoGLpvhuUYlg==
X-CSE-MsgGUID: c0Cg/NvES4W772ouiObUTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="12993181"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 30 Nov 2026 20:26:50 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYFS3-000000001ZO-4B8b;
	Tue, 01 Dec 2026 04:26:48 +0000
Date: Tue, 01 Dec 2026 05:26:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: sound/soc/codecs/aw87390.c:597:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261201052540.L3pfSYn9-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: sound/soc/codecs/aw87390.c:597:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Chris Morgan <macromorgan@hotmail.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: a145cfd0ffe7bd7d61ce25839cec737c449b0d2c ASoC: codecs: aw87390: Add Anbernic RG-DS amp driver
date:   10 months ago
:::::: branch date: 7 hours ago
:::::: commit date: 10 months ago
config: i386-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201052540.L3pfSYn9-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201052540.L3pfSYn9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a145cfd0ffe7 ("ASoC: codecs: aw87390: Add Anbernic RG-DS amp driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201052540.L3pfSYn9-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/codecs/aw87390.c:597:9: sparse: warning: Initializer entry defined twice
   sound/soc/codecs/aw87390.c:598:9: sparse:   also defined here

vim +597 sound/soc/codecs/aw87390.c

4717636f3fc257f Weidong Wang 2023-09-28  594  
a145cfd0ffe7bd7 Chris Morgan 2026-01-28  595  static const struct of_device_id aw87390_of_match[] = {
a145cfd0ffe7bd7 Chris Morgan 2026-01-28  596  	{ .compatible = "awinic,aw87390" },
a145cfd0ffe7bd7 Chris Morgan 2026-01-28 @597  	{ .compatible = "anbernic,rgds-amp", .data = &soc_codec_dev_anbernic_rgds },
a145cfd0ffe7bd7 Chris Morgan 2026-01-28  598  	{},
a145cfd0ffe7bd7 Chris Morgan 2026-01-28  599  };
a145cfd0ffe7bd7 Chris Morgan 2026-01-28  600  MODULE_DEVICE_TABLE(of, aw87390_of_match);
a145cfd0ffe7bd7 Chris Morgan 2026-01-28  601  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
