Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037247;
	b=zjEDxd6MJGw/JgWZn4cZZKzeuZA38zLLH2a/is/HcYiaXOfbOekh1LY9THRfD6/5uTSd
	 qOwmlK1uomkOlAzbWtQi/gF28tQSFYA3hpFQCTiFBF5KJNgYFHgITEyQmhKA7byeSjiQb
	 FbG+r0OxFLee++v75n3Ct7cSm8eM9LRLqBz3sNQWQi20RuvQ8tPVncYZV/xweQLWBWBKp
	 Tj06c3qFkErzN2koISIL0DImXeyxSYR4HLj91TxpnYmUecHZu96cVqVuah15f5PJ9bKC2
	 jQjyZp80caRwxqGxC1qWME5xkA43F4ArbxohBzl9EWejoYmdX7C3pcEfBfEcrzysIBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037247;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=//gIhIU+hDNc8UxqarRXiJbvKdElJL4wDlBvF6OuZ6M=;
	b=l/qYd4Rxb8ngLjwnKhEk0VrzehhDc1k3i857J4yr63G90J+7N9sSXa+whUuna4Yjbyyr
	 m3tKHWKQVxnuHaQBC3duu3RzsTLtFfT8VetONoWhWzo0mQgjfRf1EFWKLJAKzgL0+jR+H
	 HAsjAp79L78rg1Owk+jVAmuY4sX7lTBVsX00iOPyiPOTnjDbsvWjHkyAXNlBVuBPy0uan
	 lE7Ep9b44UBr/MA5sZLwFZ52wyGPTxgWaG3zptcCCjWQ2J8MT8oWdoRncE8vq67SN/FF8
	 O5/oy1XhROc6DSHHQfhkZ2MRgRSFnzyJ4J2Jh2gLRcazjBULUa73RkIf0aCzG3wDnBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="fh/udOGN";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13E5606A325
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 11:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A13E5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fh/udOGN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796037247; x=1827573247;
  h=date:from:to:cc:subject:message-id;
  bh=//gIhIU+hDNc8UxqarRXiJbvKdElJL4wDlBvF6OuZ6M=;
  b=fh/udOGNfWREPFSFZUK6ENCoj0+4g9YeSBsRaBn+0lENbi38Vu747UXY
   k7V3x84NxHN3l9y+hmA2xfunJU4h89snuGj83o5gwI1G78tgcuAlsfRCK
   Gak59iTPpOq8x812TZH5GrZ9D6PnbDpmpR2tnPv31xUgHN8wWHMRe6jDh
   ur0wRpN0hG/DyQj+pT6p2BIrEHPA0OHnjcEqFGAo2BMCV8N8c5zYsToNN
   bwy/7Y6YMAvsZxhjdszwKOmga2Ia7Ah3fdsW3qhqjihFVkNIGAitq8b9W
   nuPSrn7jFkBLz6S8AdM+qDYRbP6bFcd4+h6E8XbFFMJwzYWelU0OqhhMG
   Q==;
X-CSE-ConnectionGUID: oQxucfLOTWy/dYxIUa5IPg==
X-CSE-MsgGUID: IxUZxck4TBes2ePQLx3cCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4859832"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4859832"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:14:06 -0800
X-CSE-ConnectionGUID: PudD/I3RSFelKhlF56Ps2A==
X-CSE-MsgGUID: Q52fbVtYTyadCrDeiC5SSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12938074"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 03:14:06 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXzKd-000000001Lq-0bz1;
	Mon, 30 Nov 2026 11:14:03 +0000
Date: Mon, 30 Nov 2026 12:13:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [akpm-mm:mm-nonmm-unstable 193/202] lib/atomic64.c:30:10:
 sparse: sparse: index out of bounds in initializer
Message-ID: <20261130121307.ZrBM35va-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: lib/atomic64.c:30:10: sparse: sparse: index out of bounds in initializer"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: David Hildenbrand <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: mm-commits@vger.kernel.org
TO: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-nonmm-unstable
head:   87ffe1d768dce89729caba4829db89bbd96ca9b6
commit: 2ccc5a5e0dbffa6308ac8100303a020ba7c6ed5d [193/202] lib/atomic64: separate hashed locks by SMP cache line
:::::: branch date: 4 hours ago
:::::: commit date: 4 hours ago
config: openrisc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130121307.ZrBM35va-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130121307.ZrBM35va-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130121307.ZrBM35va-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> lib/atomic64.c:30:10: sparse: sparse: index out of bounds in initializer

vim +30 lib/atomic64.c

09d4e0edd4614e Paul Mackerras 2009-06-12  23  
09d4e0edd4614e Paul Mackerras 2009-06-12  24  /*
09d4e0edd4614e Paul Mackerras 2009-06-12  25   * Ensure each lock is in a separate cacheline.
09d4e0edd4614e Paul Mackerras 2009-06-12  26   */
2ccc5a5e0dbffa Andrew Morton  2026-11-29  27  static struct {
6c8ad3ab45ad0e Steven Rostedt 2025-01-22  28  	arch_spinlock_t lock;
2ccc5a5e0dbffa Andrew Morton  2026-11-29  29  } ____cacheline_aligned_in_smp atomic64_lock[NR_LOCKS] __cacheline_aligned_in_smp = {
fcc16882ac4532 Stephen Boyd   2012-12-19 @30  	[0 ... (NR_LOCKS - 1)] = {
6c8ad3ab45ad0e Steven Rostedt 2025-01-22  31  		.lock =  __ARCH_SPIN_LOCK_UNLOCKED,
fcc16882ac4532 Stephen Boyd   2012-12-19  32  	},
fcc16882ac4532 Stephen Boyd   2012-12-19  33  };
09d4e0edd4614e Paul Mackerras 2009-06-12  34  

:::::: The code at line 30 was first introduced by commit
:::::: fcc16882ac4532aaa644bff444f0c5d6228ba71e lib: atomic64: Initialize locks statically to fix early users

:::::: TO: Stephen Boyd <sboyd@codeaurora.org>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
