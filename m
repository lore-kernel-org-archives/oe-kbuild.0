Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129498;
	b=FWf94pc6VlmDQU1v289IBBwl1UkcWNyARD0ay/w/HdWnKBZPQtncR9CJ50xoAxQKLcA2
	 MiR4f0+k6JmOhi56ddcRqwxzqiAS6x+MbMK8aLuS+zszsPC8faCrVz2Z+nd+Hm5n17Tap
	 SII420c5EEirzub0vYST64QOkgAEd++429NawBgEp/WtL2w49/+egtblrzofaf6nLZ98w
	 /gEXC1LxmfiKt3NjmjEnzuhyMXAi0fca3GiHAgnQuDBRaKTAXbCG6cgm7c7Y7UXITO/DC
	 5xcQuISK3jJJR/HROAHEYKHjiyAhAAw48dJmILQFyR5xFEaeyTV6fNFGhHg2+RUG3/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129498;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=stN0cr0+PWLEwqbbqWuuMTa+17NvXkj2x/3LEKR3yKw=;
	b=CnJFITatbuJCMYzbjuRkAg1VAaPzmXNWGZIvBuBdORYZ05q5kJdQ8TXNXiSqQg/jX8Xl
	 w63yvDOzncJ5E1BXPd0o91ITLZmA7EVnQVYBKV+hP0yqhaLsxhMJaNlEapz7AvwrCNSw6
	 8DYfp98tYvEg6oPWX80eQU8/2rjM8Qd3ZC0L0Yv4bdoQOpMkXPjZMkh6a1/zVSdT+EuxR
	 g/ga9e9MNfcqi0jttB3ZR+Y141URMr7awVqKduXGDMH5tktmErhfHuL+GtI+ZZLrTvcd9
	 CA4v5lxfe7RTmL+av7hEoHZJ/4h40KPZATYNYkAnOEUcSghJtFFZqpTtSD7rpjMM+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HK8Zx+c1;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DC3606A31D
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 02:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HK8Zx+c1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797129498; x=1828665498;
  h=date:from:to:cc:subject:message-id;
  bh=stN0cr0+PWLEwqbbqWuuMTa+17NvXkj2x/3LEKR3yKw=;
  b=HK8Zx+c1f7h+mL458RXSbBn66TG5PDv3k8+jy4ENjktFI3yrJ/vydIS0
   oCjnk3k9CFM1OLvP53WiFBWBi09Zk7Ysz0Ti6/NNXbLyPA74r0s1Nfvnn
   6K6aO+cv7eJswsx+eK67V0iqMP/pybmXdC7NK6SI9BrljVMAoKoI1UBgQ
   pKhkyAbjjyXThoY/CPAbJKKZWqzwKAyfMDvQ4Wc5I9T4ldCLNaVgW4EKv
   fLR+BHBqZdJlOB3vox2+tNUDS2FSH8ukzalUuw0Qjlr+1xP7Qf4jbaE2f
   BTRkrtgCrClaJ2RhToZGoEjI8/8dFcaTP7siMMVrWCYYzAEFRChoPHDI9
   Q==;
X-CSE-ConnectionGUID: cuE39XViTk2ZN//EKEdU6Q==
X-CSE-MsgGUID: Z9kXJjNqQwywzOdQ0TC5aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6156448"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6156448"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 18:38:17 -0800
X-CSE-ConnectionGUID: TaCglmWASbaT4svxNft05w==
X-CSE-MsgGUID: FczEfazeSuaDvnoL4WcsVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16075856"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 12 Dec 2026 18:38:16 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcZTa-000000002Jn-0D8r;
	Sun, 13 Dec 2026 02:38:14 +0000
Date: Sun, 13 Dec 2026 03:37:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: error: call to '__compiletime_assert_623' declared with
 'error' attribute: BUILD_BUG failed
Message-ID: <20261213033330.IW2Wyt4j-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: Manual check reason: "__compiletime_assert_NNN"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Rong Xu <xur@google.com>
CC: Nathan Chancellor <nathan@kernel.org>
CC: Masahiro Yamada <masahiroy@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   368c8aaaef5e76664339c54d364cd65e0a1970b0
commit: 9f2aee8f7d1842be08da860e45265d30dba0d1f7 kbuild: distributed build support for Clang ThinLTO
date:   7 months ago
:::::: branch date: 10 hours ago
:::::: commit date: 7 months ago
config: arm64-randconfig-r2308-20261211 (https://download.01.org/0day-ci/archive/20261213/20261213033330.IW2Wyt4j-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213033330.IW2Wyt4j-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9f2aee8f7d18 ("kbuild: distributed build support for Clang ThinLTO")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213033330.IW2Wyt4j-lkp@intel.com/

All errors (new ones prefixed by >>):

>> error: call to '__compiletime_assert_623' declared with 'error' attribute: BUILD_BUG failed
   note: expanded from here
   error: call to '__compiletime_assert_624' declared with 'error' attribute: BUILD_BUG failed
   note: expanded from here
   error: call to '__compiletime_assert_622' declared with 'error' attribute: BUILD_BUG failed
   note: expanded from here
   3 errors generated.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
