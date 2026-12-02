Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230039;
	b=QzWGfnVZc1hgH96izOb7VI20lOGSEylPMytMIvRR4jJRnHxKVZhpeD04EBpskgIdVTyD
	 YlMsjQC74QjVd4jMDgp6xzLEKx95mfgA3g4kCb+7C+wKDVHrkzv57JjsJXstoSbkdwRXZ
	 hgJSe8gye13lWQURZSAlpJXbBeEXnmQDwVD6L1uIkfWQ5S1Pbzpe7qY/HIoXDQeFCllnS
	 BEmpCxnGmTjNElLmI7+T4Cp48RwUr//v0ySb7nngrBso3grEzA1rWWsG4xkGRVqgg7Dwu
	 UHWJvWP1NEXQCBWjGV7LcB8IoXShvv3KtRA8ouxKKp2tt908J5KU2UJBy5f5LsuP9Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230039;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Dp5tWjLdFvEga7UNnqoa1jVQ6xDG1qJSDT/LUTkXMjA=;
	b=NDnkiMOPU+q6CofcymdSa8yK6rIPOo3W3lP8Zq2mSYtiX5lCyMC/GQMaXCXgrqM3IWVq
	 41xA0PaVPzjQjvJumBQveoVsNrckdzse8j/xc+GL3HBGAZF7IsTYl+lcfTESFbxzzhs6o
	 NPwGwlNMA/by/SvlpOGuAXwRGOPKN6ByWDba+0HB9Br2AnEkbzX+jSKYPcOHDz1RruBYl
	 0buta3qxyAVdgR4TwxsYEeAsnyktl20TZaouVEk+5BtZSxYvXJyhpkdCEyamYKGdWyVzV
	 rX4eDeiuagGsQI7Ei0WVQKyYhjKXW7HuXlQujxGzCYltxa3WOYeXrCkrMDtmE3vlAwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yw5vu9wT;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63A4606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 16:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yw5vu9wT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796230038; x=1827766038;
  h=date:from:to:cc:subject:message-id;
  bh=Dp5tWjLdFvEga7UNnqoa1jVQ6xDG1qJSDT/LUTkXMjA=;
  b=Yw5vu9wTpfIaMhukdpg8zyfKSeUbRKvddB5N0zOTSy0m4Nr2TpWSxPaA
   NVVIMIK2AVjARJCJsTpJovO3npuTjjd666qsZyJwXx4S0Wu51PVCIiNYg
   G6v5Uzed3SGAETdGayFnMeLxJCRp2qyeCHGnlj/AcZi15qJyimI535aWt
   7KUpn4XlTRAZXPcIv3Vsn4yUKm8aFQifTI/uUuNj7I6dinjijPRNqfFiK
   ZAQbzByt1lt8Cs5wHuvfV9KTTmT7h24rhU//sUVfTZai4Wo7AJMI4NiLS
   xozExJX07rzFZWblA65O0BGKUqpmFI5o/klWYoOQFc+dcoqP8l/VnLTU9
   g==;
X-CSE-ConnectionGUID: SZgN494eRzqe7zQ1nc9FHg==
X-CSE-MsgGUID: mJvXVcMVSPOGaOe4ejaIQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5071961"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5071961"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 08:47:18 -0800
X-CSE-ConnectionGUID: n3ZGSObWRaWJe0Pc5/AJjA==
X-CSE-MsgGUID: YNOELjWSQuWzKYvs3C0V2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13786614"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 02 Dec 2026 08:47:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYnUA-0000000035i-21um;
	Wed, 02 Dec 2026 16:47:14 +0000
Date: Wed, 02 Dec 2026 17:47:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android17-6.18-2026-06 2/2]
 kernel/irq/irq_test.c:154:9: sparse: warning: context imbalance in
 'irq_shutdown_depth_test' - wrong count at exit
Message-ID: <20261202174537.fzkaCb9e-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: kernel/irq/irq_test.c:154:9: sparse: warning: context imbalance in 'irq_shutdown_depth_test' - wrong count at exit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android17-6.18-2026-06
head:   20722089a295c92da5cb2a54c07bfc667f5b5427
commit: 5b65258229117995eb6c4bd74995e15fb5f2cfe3 [2/2] genirq/test: Resolve irq lock inversion warnings
:::::: branch date: 14 hours ago
:::::: commit date: 1 year, 4 months ago
config: i386-randconfig-r2309-20261201 (https://download.01.org/0day-ci/archive/20261202/20261202174537.fzkaCb9e-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202174537.fzkaCb9e-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5b6525822911 ("genirq/test: Resolve irq lock inversion warnings")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202174537.fzkaCb9e-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/irq/irq_test.c:154:9: sparse: warning: context imbalance in 'irq_shutdown_depth_test' - wrong count at exit

vim +/irq_shutdown_depth_test +154 kernel/irq/irq_test.c

66067c3c8a1ee09 Brian Norris 2025-05-22  148  
66067c3c8a1ee09 Brian Norris 2025-05-22  149  	KUNIT_EXPECT_EQ(test, desc->depth, 1);
66067c3c8a1ee09 Brian Norris 2025-05-22  150  
66067c3c8a1ee09 Brian Norris 2025-05-22  151  	enable_irq(virq);
66067c3c8a1ee09 Brian Norris 2025-05-22  152  	KUNIT_EXPECT_EQ(test, desc->depth, 0);
66067c3c8a1ee09 Brian Norris 2025-05-22  153  
66067c3c8a1ee09 Brian Norris 2025-05-22 @154  	free_irq(virq, NULL);
66067c3c8a1ee09 Brian Norris 2025-05-22  155  }
66067c3c8a1ee09 Brian Norris 2025-05-22  156  

:::::: The code at line 154 was first introduced by commit
:::::: 66067c3c8a1ee097e9c30e8bbd643b12ba54a6b0 genirq: Add kunit tests for depth counts

:::::: TO: Brian Norris <briannorris@chromium.org>
:::::: CC: Thomas Gleixner <tglx@linutronix.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
