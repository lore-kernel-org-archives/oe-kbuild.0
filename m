Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906783;
	b=t8gpRbhOhEIB28hxog9q6qXng6sh7ounwiKzIFlkShE0cJs8FCwuW+8oCZbCi0hKbrqe
	 NYN3NIv/SO/V/n0eKHGbs0xXBTFxTOKiaSjSh8/jXgEJh88B09bucR0WV1a/djjdpf2RH
	 p37XS/Rb7g/cyX72XEGsrVWOKN3eIuxL666BUXLW8ZW2YDJ5Qhytka6Qowol29HtsdXrB
	 1sIicaayH4OKZHKVH5T8oBnYNmPzifj3XWoWiCgPr0JtC1E05rooqm9CoPkLoeKIvxxCS
	 q40gGPvhJ/9uip4aaxQZK+Eva+wji86fL+F7wrmQu62wlpEmQTAIf7w5nQ6ZHYo7sAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=wDaqoH36Lj3X71w7p0D70LnBtschcfUUOrfGMUH6x5w=;
	b=MfeFSxGlu2DicB890g7hl4QG9WcZmLM5wzVM0clqCZieTTObDJWObrNHqRxkv5sBjDVQ
	 91Yi4rYer1zmp2DPGO1fUld7LR5KEGrdt6fBW3kjLOXL1wsI3a1Urc/kPbeQzb2R/Qj2Q
	 5WBqF1UyshAvX0NY83w+6rs2C53FzDFazCvRTPnL5odCSaBvPURj4db1aajxKQIdzlU95
	 bFOgZTD1mDgNWKiyuNMoFLuq1OwfvMiagIN9wDwbbmT9Y0IKDcehEnNYEil+j9RbJ95k1
	 6dt9Gi20THS7gMDO7VQlSgKwnyr/91YkBroqG+BWT+NFE2SW2NX1ZRyiehjt+MyCTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U+Zw9p8s;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F1E606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 02:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U+Zw9p8s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797906783; x=1829442783;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=wDaqoH36Lj3X71w7p0D70LnBtschcfUUOrfGMUH6x5w=;
  b=U+Zw9p8sDu6+C8d5+HFKTgJFV17f386CxFqhmM51hdf/NBx3xdHCJpR1
   72uioPjRatv9WZTh3wWFft4VVu4aTfPn4vUIDBuwyb/aL/DI10TT23M2k
   VwnHrVloJTFC+/bAu68q8zhQMNsrZ3L5MgBVoTocCyQQECpmLtiB562h/
   39o310dzfJ924k1IqYEeSQ/gZXfnSWjf6sl98eNKP1jeBkh5n2xnrbhnl
   I08DJoI1FFlP5m3az8R7QgLVwbfkHPGpSDX2b9DW6uF93z2cLOJoT4QOX
   geYoixRjNikzMFxvTsetsuff+5uEIP5vmtpvCZa/fMW5HPTAa4r7oj4FA
   Q==;
X-CSE-ConnectionGUID: f3I07D0sQCqs1XmWMLMaJg==
X-CSE-MsgGUID: 0pL3tZWyReSfxQPmrzortQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6893970"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6893970"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:33:02 -0800
X-CSE-ConnectionGUID: Z88bnm3STqCj0Dv+Bb70Tw==
X-CSE-MsgGUID: IPd0weK2Suivbsi1U5rDIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18808689"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 21 Dec 2026 18:33:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfpgR-000000000dP-0QD1;
	Tue, 22 Dec 2026 02:32:59 +0000
Date: Tue, 22 Dec 2026 03:32:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] locking/mutex: remove unused 'pos' parameter in
 __mutex_add_waiter
Message-ID: <20261222032904.AZV5IkzM-lkp@intel.com>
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
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: i386-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222032904.AZV5IkzM-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222032904.AZV5IkzM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222032904.AZV5IkzM-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/locking/mutex.c:307:
>> kernel/locking/ww_mutex.h:83:35: error: too many arguments to function call, expected 2, have 3
      83 |         __mutex_add_waiter(lock, waiter, pos);
         |         ~~~~~~~~~~~~~~~~~~               ^~~
   kernel/locking/mutex.c:205:1: note: '__mutex_add_waiter' declared here
     205 | __mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter)
         | ^                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +83 kernel/locking/ww_mutex.h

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
