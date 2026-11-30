Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029242;
	b=264Tq1ATDaZTRPGTW0WSKFMnq61Wxv8AnPY4fN8dz0q4+U6hQViIMtci8JjZWdCfjWYZ
	 QebzgFzMlGq4jUV215mBj3KqXis9x0sBm/gz3LK33eWN0Clpxe6kJV28dENs0P3ADAFB+
	 KOG+ZueuNsoC+9XdOybVgomKWzgnxi8A/MznRLytgP+l7GvF10sbu/vKE7dh8iF3OftLL
	 /TORG+sEcTYpYP1PEhtH8twdseQq1NQrmYkCF99on6ovw4AvwUZ7esA/csEdKCl7/qTlk
	 HxwJVkiGbBtuYTTgVQR2TcaSytt9+6iKl0WEFhJhAlXRefiOnBGNoxRMj1AmEYb+wgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029242;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A05h7QwBze2jVDRhIEX+Vkr/HkWpR4WX1h36IdM/yL4=;
	b=j+IIEooXz7CFFWoVxRMA7dvta2B6o7qd5O29tKnBhaTwf1PS1/IqhWR4/fbWXN6Tavsc
	 VZUzWIOxCU5tT7cY+VZDABAI2pc2C8vRCBjATDjWPRrH2bv9SB9rpZBPNEmVYJAbUlzvb
	 qjH0FxuneHXriMbC0tDcrAI7Nek3kscgwT2GK8oluUXs0oowcF3t4zhkys1M2YoEZIpfA
	 qfvoCnn7646xC5RCwE67LfpkIA6AeBYZ8kn8JV3tjI6PwI/rvtj+36gDc5MX9WxyP9PFE
	 T+VEtwNU/jCsXIRNj16Pm6QpVVTcGfMgqJ6DRpYZyzYMSZLsvhUTdSoo/3+mr2ETvkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fAbyIiVf;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE2E606A31C
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 09:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE2E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fAbyIiVf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796029242; x=1827565242;
  h=date:from:to:cc:subject:message-id;
  bh=A05h7QwBze2jVDRhIEX+Vkr/HkWpR4WX1h36IdM/yL4=;
  b=fAbyIiVfhuPMuPb4ahBhuHEAf2xgujQGUgw09xyLeg4TXxydb/emqyPw
   /IxeFjQxqQhWPdnxs1BakYj2H6sI9Uah6iFNOYCilFZgzqDIHaIxyyvSr
   AqrQ1laq7nX5N25gDtIjSDYrEMBq5bQfIdPWBBiAT3i6CZAqx09Pj2iMG
   Bohd+LOurIQQ7ZwKNMccWmVZFnsYOOT6/0mjVCqE2ILFiYT5PLp+ptCbf
   AjxU08A3CXc6z4uuUJwElZgWfKCAVTjiN7O9ZgN0UV+VGW3IypDmZJBti
   pUbaD0XYZ125cG6c/epvWtbKZaJOZ4NqtFPXOaF4QjAUh9iroj/CMUyMY
   A==;
X-CSE-ConnectionGUID: cC1ZjF5ISf2CrEJ1OArLJA==
X-CSE-MsgGUID: Rc1dFi1JSraL64kArTkUag==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4756376"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4756376"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:59:59 -0800
X-CSE-ConnectionGUID: hy4VkbaVR4SsYfROwX5f8w==
X-CSE-MsgGUID: aDyJB9hiQ2mtgasQaw3/0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12764774"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 30 Nov 2026 00:59:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXxEo-000000001KQ-3WCB;
	Mon, 30 Nov 2026 08:59:54 +0000
Date: Mon, 30 Nov 2026 09:59:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/compiler_types.h:706:45: error: call to
 '__compiletime_assert_954' declared with attribute error: BUILD_BUG failed
Message-ID: <20261130095135.aDiY5kVb-lkp@intel.com>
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
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Matthew Brost <matthew.brost@intel.com>
CC: Francois Dugast <francois.dugast@intel.com>
CC: Balbir Singh <balbirs@nvidia.com>

Hi Matthew,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
commit: 139ab31aea8a9436460568d556b432bb7e9311f7 drm/pagemap: Correct cpages calculation for migrate_vma_setup
date:   9 months ago
:::::: branch date: 11 hours ago
:::::: commit date: 9 months ago
config: x86_64-randconfig-2004-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130095135.aDiY5kVb-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130095135.aDiY5kVb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 139ab31aea8a ("drm/pagemap: Correct cpages calculation for migrate_vma_setup")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130095135.aDiY5kVb-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from <command-line>:
   In function 'drm_pagemap_cpages',
       inlined from 'drm_pagemap_migrate_to_devmem' at drivers/gpu/drm/drm_pagemap.c:593:6:
>> include/linux/compiler_types.h:706:45: error: call to '__compiletime_assert_954' declared with attribute error: BUILD_BUG failed
     706 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                                             ^
   include/linux/compiler_types.h:687:25: note: in definition of macro '__compiletime_assert'
     687 |                         prefix ## suffix();                             \
         |                         ^~~~~~
   include/linux/compiler_types.h:706:9: note: in expansion of macro '_compiletime_assert'
     706 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:39:37: note: in expansion of macro 'compiletime_assert'
      39 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
         |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:59:21: note: in expansion of macro 'BUILD_BUG_ON_MSG'
      59 | #define BUILD_BUG() BUILD_BUG_ON_MSG(1, "BUILD_BUG failed")
         |                     ^~~~~~~~~~~~~~~~
   include/linux/huge_mm.h:113:28: note: in expansion of macro 'BUILD_BUG'
     113 | #define HPAGE_PMD_SHIFT ({ BUILD_BUG(); 0; })
         |                            ^~~~~~~~~
   include/linux/huge_mm.h:117:26: note: in expansion of macro 'HPAGE_PMD_SHIFT'
     117 | #define HPAGE_PMD_ORDER (HPAGE_PMD_SHIFT-PAGE_SHIFT)
         |                          ^~~~~~~~~~~~~~~
   drivers/gpu/drm/drm_pagemap.c:480:33: note: in expansion of macro 'HPAGE_PMD_ORDER'
     480 |                         order = HPAGE_PMD_ORDER;
         |                                 ^~~~~~~~~~~~~~~


vim +/__compiletime_assert_954 +706 include/linux/compiler_types.h

eb5c2d4b45e3d2 Will Deacon 2020-07-21  692  
eb5c2d4b45e3d2 Will Deacon 2020-07-21  693  #define _compiletime_assert(condition, msg, prefix, suffix) \
eb5c2d4b45e3d2 Will Deacon 2020-07-21  694  	__compiletime_assert(condition, msg, prefix, suffix)
eb5c2d4b45e3d2 Will Deacon 2020-07-21  695  
eb5c2d4b45e3d2 Will Deacon 2020-07-21  696  /**
eb5c2d4b45e3d2 Will Deacon 2020-07-21  697   * compiletime_assert - break build and emit msg if condition is false
eb5c2d4b45e3d2 Will Deacon 2020-07-21  698   * @condition: a compile-time constant condition to check
eb5c2d4b45e3d2 Will Deacon 2020-07-21  699   * @msg:       a message to emit if condition is false
eb5c2d4b45e3d2 Will Deacon 2020-07-21  700   *
eb5c2d4b45e3d2 Will Deacon 2020-07-21  701   * In tradition of POSIX assert, this macro will break the build if the
eb5c2d4b45e3d2 Will Deacon 2020-07-21  702   * supplied condition is *false*, emitting the supplied error message if the
eb5c2d4b45e3d2 Will Deacon 2020-07-21  703   * compiler has support to do so.
eb5c2d4b45e3d2 Will Deacon 2020-07-21  704   */
eb5c2d4b45e3d2 Will Deacon 2020-07-21  705  #define compiletime_assert(condition, msg) \
eb5c2d4b45e3d2 Will Deacon 2020-07-21 @706  	_compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
eb5c2d4b45e3d2 Will Deacon 2020-07-21  707  

:::::: The code at line 706 was first introduced by commit
:::::: eb5c2d4b45e3d2d5d052ea6b8f1463976b1020d5 compiler.h: Move compiletime_assert() macros into compiler_types.h

:::::: TO: Will Deacon <will@kernel.org>
:::::: CC: Will Deacon <will@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
