Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706011;
	b=q2l7a7MtC0hiy7dQNnykqL7eWyTorhyN5QMiJzgbZmmP6UNj4ZpmY20I5TC5KYnEOrJh
	 YxZroTwwkpY0JIjHEqbC73y7MN7XWSH6ByPvWXYPuH4WwCdlqn2hbZRvG6j7JZVa5TF9h
	 dUSNDXJz0poU4WQti2fRX5CFJzhUxtHtlkO6vwD0eLxsBanp+b+3WbINhcRQs9snVNJX2
	 QYqn0wRljCF/S+nQHa8OTmNp3yDTKTWRA2m64ZnrqpuHG7/i5j6qA9iPJHjvMJiXN4Qvj
	 SnjG7BDMPTVD3IZ8kTihGcLmDd+QufhDrEOcF/iXbTFigyPltbgrD3niRd+nw4JhjBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706011;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZsaA3F/FeE7uanenurqdUkyS+oetyesvIUtPAjr5xOg=;
	b=m1ntrGFBVQRdbKVb0yr6j9WHGfCDf4j4mcD41iPphkcZV0O7lNS2+ZXEVsd6i1lVtL+x
	 0V+8UAehTUbP8jAattQ32ZgYJgv2fjWe5S8r7B6eksk0vHmDzAzP6xEr9XfU9rYB0jPeB
	 +bM3XtjXJS+skFr3WcBqmj/roTfljIepVQSc7DAK+C835Z/1TC4FVd1JLihXbxDJUWYAu
	 Aw/qb6zQLco0plA3vDlRxoUntQ7lgd6uImkHedCcIs16ifjB8HK5UBgbcz1tyEa7AX4x8
	 Fsaooh+cJQl9h3OVerQGxgn3gWNW2AUq3FzTow8m0Ql4sQC3q+670pOEkfv2gPUoW3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xmmr6v+1;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44060606A32D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 05:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44060606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xmmr6v+1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796706009; x=1828242009;
  h=date:from:to:cc:subject:message-id;
  bh=ZsaA3F/FeE7uanenurqdUkyS+oetyesvIUtPAjr5xOg=;
  b=Xmmr6v+1eyx8siJvPIE8/7x3RwBVOUEo/y36ar2ZCYou91Xs2su+zvLJ
   aw76joVN8a7WCm+ja3u/0UrrQlayKcxy4rfWc1By5Ir7lS0GjqfRKIFp0
   UPuH6A3z5zyCHBevI7uvFPxQJUEKRxyix0ZpRxs3vAJf/cB2BN/rumfLw
   9+A3LrS8ro9l3bl3XmwkHOLJhiS/rM+YW5NF5H6PURRZbCIJ1QHgP7Tbg
   2Bx0EyrekKUCUPsWfzWlBgtnKUAMUVCtIjleiMBSRyFaQXDzWL/aA3rSq
   /g4QVneTN8ONiiAApkFXMVgRACsXiUhh22T+0X2xKigx9bJYjirZz84oY
   Q==;
X-CSE-ConnectionGUID: zk1U0a9HSm2EBm+SSqBd6g==
X-CSE-MsgGUID: JNJQ+iNhSR2UmqyVhWce3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5641362"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5641362"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 21:00:09 -0800
X-CSE-ConnectionGUID: MxdhQIc9RnSplq8xKY5n/g==
X-CSE-MsgGUID: QnnU2D4XQDW4SmuUln/uog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14671421"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 07 Dec 2026 21:00:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xanJ7-000000005mU-428q;
	Tue, 08 Dec 2026 05:00:05 +0000
Date: Tue, 08 Dec 2026 06:00:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/u64_stats_sync.h:134:2: error: call to
 '__compiletime_assert_506' declared with 'error' attribute: BUILD_BUG_ON
 failed: len % sizeof(u64_stats_t)
Message-ID: <20261208055342.IEtuoPXD-lkp@intel.com>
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
TO: David Yang <mmyangfl@gmail.com>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Ido Schimmel <idosch@nvidia.com>

Hi David,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   36727e33dc6a7655d52370afb22696a0b418d70c
commit: 35710f0db8011e7ebbfb5b929a0575c3a09b761d macsec: fix memcpy with u64_stats
date:   11 months ago
:::::: branch date: 8 hours ago
:::::: commit date: 11 months ago
config: um-randconfig-r2103-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208055342.IEtuoPXD-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project ab706b50e254becdbaeecc3eda55d472ebc7bf39)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208055342.IEtuoPXD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 35710f0db801 ("macsec: fix memcpy with u64_stats")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208055342.IEtuoPXD-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/net/macsec.c:13:
   In file included from include/linux/etherdevice.h:21:
   In file included from include/linux/netdevice.h:38:
   In file included from include/net/net_namespace.h:17:
   In file included from include/net/netns/mib.h:5:
   In file included from include/net/snmp.h:42:
>> include/linux/u64_stats_sync.h:134:2: error: call to '__compiletime_assert_506' declared with 'error' attribute: BUILD_BUG_ON failed: len % sizeof(u64_stats_t)
     134 |         BUILD_BUG_ON(len % sizeof(u64_stats_t));
         |         ^
   include/linux/build_bug.h:50:2: note: expanded from macro 'BUILD_BUG_ON'
      50 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^
   include/linux/build_bug.h:39:37: note: expanded from macro 'BUILD_BUG_ON_MSG'
      39 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^
   include/linux/compiler_types.h:631:2: note: expanded from macro 'compiletime_assert'
     631 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:619:2: note: expanded from macro '_compiletime_assert'
     619 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:612:4: note: expanded from macro '__compiletime_assert'
     612 |                         prefix ## suffix();                             \
         |                         ^
   <scratch space>:65:1: note: expanded from here
      65 | __compiletime_assert_506
         | ^
   1 error generated.

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for OF_GPIO
   Depends on [n]: GPIOLIB [=y] && OF [=y] && HAS_IOMEM [=n]
   Selected by [y]:
   - REGULATOR_RT5133 [=y] && REGULATOR [=y] && I2C [=y] && GPIOLIB [=y] && OF [=y]


vim +134 include/linux/u64_stats_sync.h

316580b69d0a7ae Eric Dumazet 2019-11-07  131  
df153517e4d4403 David Yang   2026-01-20  132  static inline void *u64_stats_copy(void *dst, const void *src, size_t len)
df153517e4d4403 David Yang   2026-01-20  133  {
df153517e4d4403 David Yang   2026-01-20 @134  	BUILD_BUG_ON(len % sizeof(u64_stats_t));
df153517e4d4403 David Yang   2026-01-20  135  	return memcpy(dst, src, len);
df153517e4d4403 David Yang   2026-01-20  136  }
df153517e4d4403 David Yang   2026-01-20  137  

:::::: The code at line 134 was first introduced by commit
:::::: df153517e4d4403d13d603cccef68255783d396b u64_stats: Introduce u64_stats_copy()

:::::: TO: David Yang <mmyangfl@gmail.com>
:::::: CC: Jakub Kicinski <kuba@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
