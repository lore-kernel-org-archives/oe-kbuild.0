Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326798;
	b=lOjcxXVpLI2rRDrPhrIlNGb94fzIARVtHOmGc/iWPFEUIfuS1JGprLl6mDryTk3Dur5Y
	 hf8ZYjBjhSbiTbk+gjs8hJuaMwQcDHGMQCNlvcQGw99DCSTCclZ654IMeUttx3stAM5W3
	 IMfAYoA7S3e+swmZXA9+gl7LC1svQgTHrUpjzQS5px4PCcKHjb3gqd7gzJk6TNX/WQAqA
	 WyAKzwIRSu2DTTANk8+H7F0LMX2yImw9SwwFaiuSlQ7I8Cx4cArXBmPi/a0c2FUvh2bvH
	 DvqWmJtQNG2Uf4myJ2UsvXJBCGQdYGIECLFp9Ln/iKoPQziXpBCOESgZ9AxE6pFc/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326798;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JLMWcnsT8MrTrzwYPn4JXk96cak63Ak8cEVoO7imyVM=;
	b=hhFlSD0F74rivyqAYGBPZ3Q3Al3j8E9nQWhHxV50XMC16htVCEGcuDvhbhtOP9PlXMCA
	 bcRBrpZCVsNJPGesWvhs1GiKD2x+Md9Op11C1XJuyKFpc/CiMZVpCe97DmVYGCFkfJ8ik
	 I+aZXLn3BCg5nL4BcF3YtVd8r88C3qC5Evh69praYz1gl/Lpjz2aarZhdSIoY3JfUoBrN
	 izBR0HbzlUDoX4Viyr/3cArOU2NfYlN2dheamA8Nq5EOkvndKcRUG5IqvNPZmKUosfsPs
	 erJTWumZ8wnAqRs8LbT4MfLO0B07F5A+aF3VLfwl1zohNGUDODWRdI26cjZ483VQYoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aRaWuRCX;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5531560A3825
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 19:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5531560A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aRaWuRCX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796326798; x=1827862798;
  h=date:from:to:cc:subject:message-id;
  bh=JLMWcnsT8MrTrzwYPn4JXk96cak63Ak8cEVoO7imyVM=;
  b=aRaWuRCXn5ccqX8w37XNwxwWy4LKTxEh7DhubKxSDykNiDDqzZRQfpFL
   5buwsAyKoe1jJlyXL4P2lG5NxNP9ULcVTEww5BL8zQDGdt/LbKGYrgU3n
   6vejKKP07BkYENPkYY2/ieEr2BHXMqn3+Tztq0rGnXon1PhvG0+8O4gOS
   E4qhnVsXQWFqR9snvqyiqWw1fD1UsWu5eO2o2s8A9f43W2J2wiFagsC3D
   JzdU0F3vwoIwId7yKIc0Koj8Lp9YbZnRdjdkvmey7iJ8Kg8tg7eOItPwd
   dHP8KWdcoGe870i3B6eM5XYr0rM1SFgfNJs86oLj70+mklIGjKts/exSp
   g==;
X-CSE-ConnectionGUID: HLrCU1LpSeqVJQiECAgxCQ==
X-CSE-MsgGUID: yr/1L79wSCqolRLPMjkHcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5213671"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5213671"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:39:57 -0800
X-CSE-ConnectionGUID: L0VuhzqkRXmADRYF57wQlA==
X-CSE-MsgGUID: Duer2S6DTPCM2eZFIqCYLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14020473"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 11:39:55 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCem-00000001iWD-3r2t;
	Thu, 03 Dec 2026 19:39:52 +0000
Date: Fri, 04 Dec 2026 03:39:31 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [nsc-kbuild:kbuild-next-unstable 32/33]
 arch/powerpc/kernel/vdso/vdso32.so.dbg: dynamic relocations are not supported
Message-ID: <20261204033506.qOxsFygQ-lkp@intel.com>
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
:::::: Manual check reason: "dynamic relocations are not supported"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Vincent Mailhol <mailhol@kernel.org>
CC: Nicolas Schier <nsc@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/nsc/kbuild.git kbuild-next-unstable
head:   3591da247d764905231f3a0b27bc093378508182
commit: 1b9279a567d09a2be46f5ac233071b3aea0e7f8c [32/33] kbuild: move scripts/mod target out of single-build
:::::: branch date: 9 hours ago
:::::: commit date: 8 days ago
config: powerpc-randconfig-1000-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204033506.qOxsFygQ-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204033506.qOxsFygQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204033506.qOxsFygQ-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/powerpc/kernel/vdso/vdso32.so.dbg: dynamic relocations are not supported
   make[3]: *** [arch/powerpc/kernel/vdso/Makefile:86: arch/powerpc/kernel/vdso/vdso32.so.dbg] Error 1 shuffle=3654835120
   make[3]: Target 'include/generated/vdso32-offsets.h' not remade because of errors.
   make[2]: *** [arch/powerpc/Makefile:395: vdso_prepare] Error 2 shuffle=3654835120
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=3654835120
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=3654835120
   make: Target 'prepare' not remade because of errors.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
