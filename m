Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797919117;
	b=s6RAfene0hxa6zM6AHHorPBnHpwusC6502eRzcN+uDyZMMjP/1R6Ywmo/7A/sz8IRdDs
	 0FfAxlzT+7Tc2QpDoz5iatIKnj9Xu8VVIULyhRrUuZSYI1QpwMYl8vgXh5SxXkqsMK0tK
	 0aMxLBmciqBTRxctl/7209Ml0TOGAbfBu11huRMCZY4dmK47FDdRJp4UM0QHwL9TKis6o
	 B/FG0K8jOVl+g+/ox02nShdlkxaKNW4chsKEntRppWFl7qQZuFCVAYBB4ITMQQNBPUJim
	 wzRK/aqHRZDAcPvRc7OZxr8LQMQWKS/EbdMKY28GKF84d5l11kWLrXSzxAqZnyVtuzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797919117;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4lA3uZhcS1BvYFWxagMNM9b6cpWveK9Gg3o6lZiUic4=;
	b=GbUPlKwMc6FDgJZRT4Lo3acydYi4mkh46PB6X9JZyljl3sR1AVIQe3BXxfQU6qg4r/OH
	 SXI56ZjpJgMdEWUXSz7S5fN7xF9NOLuUKsryZ34ANU1X/xjurPxh+U1jldgw+LGtJqhq+
	 cZ1ff9/qFNweCNxfg08LqyiuN2eDvzZPKmlf2+HDwcRGPzjT22FUp2cwq+KszkaQMiIGp
	 ihvlFWFEhmDNfsVSc0pwjKzcx23QQTsGpNCnkUll/zkbjafMpIEeRc6D39lUvM9ocrkk8
	 S/pmeAuzqi4eRDARpHqksxR+5NBHAsPGTYnRJGKMxRfYyLxEFNXvtAlh/9KjUsjGoRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m68qnlJE;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9899D606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 05:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9899D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m68qnlJE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797919117; x=1829455117;
  h=date:from:to:cc:subject:message-id;
  bh=4lA3uZhcS1BvYFWxagMNM9b6cpWveK9Gg3o6lZiUic4=;
  b=m68qnlJEkuR0myz7YQ2g4k/w2t3l8ueo+sy6pkmK/lHSsPADpkzsS2mu
   XgAFYnPudZs6KBn87uwfoOUcbekIiUTgWjw66tGi+1yXYYEPw2xhxmuvx
   7SPHr43367Ke5rk/whBJutrw78ZHPABBTsKMvzZTsvf1vrqyRiLAgLHdG
   dtWNvmsOPJ/HhdPMhzZBEyKZfxge03DJKd0Z7evksgVUhpmXOwhSWzQ1l
   5u3RqYOwARwAw7ahoD6GxsvrstIaqr2WGpAwmXjhmaOCZWcnvQCgPe8Gb
   /zYHIp+/9X3tDaIHiNd017QrfZ/C5u43w1qbYs28kOivAdSSGTwQ80eGo
   A==;
X-CSE-ConnectionGUID: 107dq1WXTAq6lfQQiHhDhQ==
X-CSE-MsgGUID: RZqa1sn5RSqD9nM2o1uufg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6939925"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6939925"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:58:36 -0800
X-CSE-ConnectionGUID: W0WygnMpTiG/KGvbBGlzNA==
X-CSE-MsgGUID: dIuUV/ZDS76BZ8lmPNV0ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18727121"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 21 Dec 2026 21:58:35 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfstM-000000000g7-43tN;
	Tue, 22 Dec 2026 05:58:32 +0000
Date: Tue, 22 Dec 2026 06:58:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fs/f2fs/iostat.c:339:2: error: call to
 '__compiletime_assert_610' declared with 'error' attribute: BUILD_BUG_ON
 failed: NR_PAGE_ORDERS > F2FS_IOSTAT_RD_FOLIO_ORDERS
Message-ID: <20261222065721.5ZoCWgus-lkp@intel.com>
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
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Hajime Tazaki <thehajime@gmail.com>
CC: Johannes Berg <johannes.berg@intel.com>
CC: Ricardo Koller <ricarkol@google.com>

Hi Hajime,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: 626ff2b34dbb7679b798f7a4962a8b3def695045 um: allow deselecting CONFIG_MMU
date:   3 months ago
:::::: branch date: 5 hours ago
:::::: commit date: 3 months ago
config: um-randconfig-2002-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222065721.5ZoCWgus-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222065721.5ZoCWgus-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 626ff2b34dbb ("um: allow deselecting CONFIG_MMU")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222065721.5ZoCWgus-lkp@intel.com/

All errors (new ones prefixed by >>):

>> fs/f2fs/iostat.c:339:2: error: call to '__compiletime_assert_610' declared with 'error' attribute: BUILD_BUG_ON failed: NR_PAGE_ORDERS > F2FS_IOSTAT_RD_FOLIO_ORDERS
     339 |         BUILD_BUG_ON(NR_PAGE_ORDERS > F2FS_IOSTAT_RD_FOLIO_ORDERS);
         |         ^
   include/linux/build_bug.h:51:2: note: expanded from macro 'BUILD_BUG_ON'
      51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
         |         ^
   include/linux/build_bug.h:40:37: note: expanded from macro 'BUILD_BUG_ON_MSG'
      40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^
   include/linux/compiler_types.h:702:2: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^
   <scratch space>:31:1: note: expanded from here
      31 | __compiletime_assert_610
         | ^
   1 error generated.


vim +339 fs/f2fs/iostat.c

a4b6817625e71d5 Daeho Jeong  2021-08-20  332  
521187439abfb3e Daeho Jeong  2021-08-19  333  int f2fs_init_iostat(struct f2fs_sb_info *sbi)
521187439abfb3e Daeho Jeong  2021-08-19  334  {
575f6f8ef2abe85 Zhan Xusheng 2026-06-23  335  	/*
575f6f8ef2abe85 Zhan Xusheng 2026-06-23  336  	 * The f2fs_iostat tracepoint emits a fixed number of read folio order
575f6f8ef2abe85 Zhan Xusheng 2026-06-23  337  	 * buckets; make sure every order fits so none is silently dropped.
575f6f8ef2abe85 Zhan Xusheng 2026-06-23  338  	 */
575f6f8ef2abe85 Zhan Xusheng 2026-06-23 @339  	BUILD_BUG_ON(NR_PAGE_ORDERS > F2FS_IOSTAT_RD_FOLIO_ORDERS);
575f6f8ef2abe85 Zhan Xusheng 2026-06-23  340  
521187439abfb3e Daeho Jeong  2021-08-19  341  	/* init iostat info */
521187439abfb3e Daeho Jeong  2021-08-19  342  	spin_lock_init(&sbi->iostat_lock);
a4b6817625e71d5 Daeho Jeong  2021-08-20  343  	spin_lock_init(&sbi->iostat_lat_lock);
521187439abfb3e Daeho Jeong  2021-08-19  344  	sbi->iostat_enable = false;
521187439abfb3e Daeho Jeong  2021-08-19  345  	sbi->iostat_period_ms = DEFAULT_IOSTAT_PERIOD_MS;
a4b6817625e71d5 Daeho Jeong  2021-08-20  346  	sbi->iostat_io_lat = f2fs_kzalloc(sbi, sizeof(struct iostat_lat_info),
a4b6817625e71d5 Daeho Jeong  2021-08-20  347  					GFP_KERNEL);
a4b6817625e71d5 Daeho Jeong  2021-08-20  348  	if (!sbi->iostat_io_lat)
a4b6817625e71d5 Daeho Jeong  2021-08-20  349  		return -ENOMEM;
521187439abfb3e Daeho Jeong  2021-08-19  350  
521187439abfb3e Daeho Jeong  2021-08-19  351  	return 0;
521187439abfb3e Daeho Jeong  2021-08-19  352  }
a4b6817625e71d5 Daeho Jeong  2021-08-20  353  

:::::: The code at line 339 was first introduced by commit
:::::: 575f6f8ef2abe8552af96e42c65d70964db53563 f2fs: don't drop the top folio order in the f2fs_iostat tracepoint

:::::: TO: Zhan Xusheng <zhanxusheng1024@gmail.com>
:::::: CC: Jaegeuk Kim <jaegeuk@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
