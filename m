Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913528;
	b=RY38AF/sg6nrxT41jWbka9zaXiRn2Q1l715bLn6fnoSg6qD8QI4KynMduvm5ZgVpWRB3
	 TVnVwbOlBis65apeOI0OF6Aqbj23NXLy5CEiZBgPb9VXmraGFAjd+hfBLdxL43RuSqoJl
	 PqrC49hIY3us3BkdWfo+CbAPIpFdT/kmW/tqvt+o2V2mvWG6nbD6mvvrNftGJTzOfsvbt
	 2l30nkGGMCbJ4GKGZC5Zkxvm5UILkrKVH3KPK5USlIeRtkk1q/jae93bGvDhiI+hatk9l
	 B9dIqE3uKWxDiOf+t7nfC3S+50PnKMI+hhYJZ68IHHAEJfe3R8iq+WormcYL11upukg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913528;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=7NrVkyjMivle6NXFn88R1FhBSrIe51uFL8yDh2ttCns=;
	b=UxAL1LZTWjGnclOkRqPTaPWkPKFylPYMafeAQyYG3lBMPIxOo+s1SjtSA9zvvdWTreaL
	 DdEYgzrq8yUZD8ALEaonq9oagh5ivkm5lk5MpPmiBiZo8B6GhPiKZGIZbuRljc4zvIyDD
	 lw2OufzNT+U4bgH/PQCYWVwKvUCBf5SR4BgxlcmT/aGpUrhXN/wqDvgfFKfUdSt4R875v
	 TuiSFdc1t8FLWjxSGQM0kJ+yhogofdIjxlGbQASyD7WC4RBdXmbfb18ZCSb76QJLjDbGS
	 yzCf2dq6XVf+oM5Uhtzy3K2bG4xdAkIDqOBa0TTQbBTUyF/1Sf6w9s+lFtBl77jHERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djv2lKOG;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80BD606A698
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 04:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80BD606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djv2lKOG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797913527; x=1829449527;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=7NrVkyjMivle6NXFn88R1FhBSrIe51uFL8yDh2ttCns=;
  b=djv2lKOGH1k/bQP9Syrr1m3qOiu/y0j80BcMpH7QRKsfdlvEqG2ncLXa
   W6AKtpmoM8bVvjfGDlGRdSL/hxveG3f4kq00K6Dp0e970pej2pWgf8kAo
   cQJIVIXAxccG3DrUYzDwGFzHFO/IVRoqAYckLEpruYBJW+aMiLuDi7TBs
   RrHYVAQU1ghaU1HvFHChMWmq9b3+qWDWCLdt8BzLpC0mnzk6RS2KsbWEM
   CdwdMHpMfG+jBZAMiwney+Kv1n6v13Dfbmx/uyTnYytps6RGDon88489L
   //31OvcnuZ6ZH5yn8fCelpzOYd+ev09VGOSZ1s5ioCpAT/f6kiKWInnuQ
   w==;
X-CSE-ConnectionGUID: Piaevb50RxeI8gBQlsnlWA==
X-CSE-MsgGUID: oJxwj9qATmeYECEIIRBjbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6870299"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6870299"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 20:25:27 -0800
X-CSE-ConnectionGUID: KkMjFtPQS9i3S22FwQE5EA==
X-CSE-MsgGUID: NqOANPptR1y8PEOpi27AiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18718230"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 21 Dec 2026 20:25:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfrRD-000000000eZ-1f7D;
	Tue, 22 Dec 2026 04:25:23 +0000
Date: Tue, 22 Dec 2026 05:24:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] locking/mutex: remove unused 'pos' parameter in
 __mutex_add_waiter
Message-ID: <20261222052302.XUnc7Igm-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <SN1PR12MB2528A7B7804A845EE763183CA5592@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528A7B7804A845EE763183CA5592@SN1PR12MB2528.namprd12.prod.outlook.com>
TO: Victor Chernyakin <chernyakin.victor.j@outlook.com>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Ingo Molnar <mingo@redhat.com>
TO: Will Deacon <will@kernel.org>
TO: Boqun Feng <boqun@kernel.org>
TO: Waiman Long <longman@redhat.com>
CC: linux-kernel@vger.kernel.org
CC: Victor Chernyakin <chernyakin.victor.j@outlook.com>

Hi Victor,

kernel test robot noticed the following build errors:

[auto build test ERROR on tip/locking/core]
[also build test ERROR on tip/master arm-perf/for-next/perf linus/master v7.4 next-20261221]
[cannot apply to tip/auto-latest]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Victor-Chernyakin/locking-mutex-remove-unused-pos-parameter-in-__mutex_add_waiter/20261221-122518
base:   tip/locking/core
patch link:    https://lore.kernel.org/r/SN1PR12MB2528A7B7804A845EE763183CA5592%40SN1PR12MB2528.namprd12.prod.outlook.com
patch subject: [PATCH] locking/mutex: remove unused 'pos' parameter in __mutex_add_waiter
:::::: branch date: 9 hours ago
:::::: commit date: 9 hours ago
config: m68k-m5475evb_defconfig (https://download.01.org/0day-ci/archive/20261222/20261222052302.XUnc7Igm-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222052302.XUnc7Igm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222052302.XUnc7Igm-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/locking/mutex.c:307:
   kernel/locking/ww_mutex.h: In function '__ww_waiter_add':
>> kernel/locking/ww_mutex.h:83:9: error: too many arguments to function '__mutex_add_waiter'; expected 2, have 3
      83 |         __mutex_add_waiter(lock, waiter, pos);
         |         ^~~~~~~~~~~~~~~~~~               ~~~
   kernel/locking/mutex.c:205:1: note: declared here
     205 | __mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter)
         | ^~~~~~~~~~~~~~~~~~


vim +/__mutex_add_waiter +83 kernel/locking/ww_mutex.h

23d599eb2377404 Peter Zijlstra          2021-08-15  78  
843dac28f90ef80 Peter Zijlstra          2021-08-15  79  static inline void
843dac28f90ef80 Peter Zijlstra          2021-08-15  80  __ww_waiter_add(struct mutex *lock, struct mutex_waiter *waiter, struct mutex_waiter *pos)
5c4326231cde36f Peter Zijlstra          2026-01-20  81  	__must_hold(&lock->wait_lock)
843dac28f90ef80 Peter Zijlstra          2021-08-15  82  {
25500ba7e77ce9d Matthew Wilcox (Oracle  2026-03-05 @83) 	__mutex_add_waiter(lock, waiter, pos);
843dac28f90ef80 Peter Zijlstra          2021-08-15  84  }
843dac28f90ef80 Peter Zijlstra          2021-08-15  85  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
