Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140732;
	b=JtjxJ7mPAGklAy6qAsvAXgnd5oN32oETW/NK2K5S35wlHA/KvcJAsw7Vb6yXzmmNW1GX
	 euelOQBNcTzWrpmrbTN0m14T2myo6f772vWDgDFCJytPZdH9vTCtELUZXwM7EhY2UNjjX
	 eRVT2/n8PCbIZb8D0oH/hYZKFGWkOzCkZdq6XD3WxjK4phnwICsR5fMSFqgznXNsGlTYd
	 FSNvy3soNdMBcVKrk1hfRC0yBjKfAk8Bn0eTpZ51Dom3fdy1VxZhYS9xH+3Q5OhYcynLg
	 eCoLC0vX6d3IWnLpNgOx7o8LJmdSiTx217O/R4t5nyeWkFlQQlaVgN5W8x98xmn1Mcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140732;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=edote9a1GzPWQc6g6QpeM+McHWERIMZctd29PNwxx68=;
	b=LRtpBO5w9Je/MHzzwhBLj0Jye2YVBHAbVgYsW1wxZxv+sOuz/Ck987CvBtH16AVuzak8
	 8+XiliKm8YQBcIAkgtSLKoosRs95xSfq4bOzUyhVxgflFk2+wW+EMVTYfKnfv3wxTKOaO
	 tRRPr5rKvD+1W7ti3iIG9XzqvJvnsvZGARGi5T9Zlxp62imAYLeGH98MjwogWrNeWtMdO
	 kkL+j0E4vZzO+Gey7N+gJYWZDe/JsVc5Yy/OUlNIo3rK2Gy4tLQb0HITLAxVYpcPfa65q
	 bioeyXCkqZw6ZpxBzrRwsAQW0+SSdTaox6RJx4ehLoU8XHaNAu9SH1wWOkN5eh7oEGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QdUXAyyu;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557FB606A320
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 19:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557FB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QdUXAyyu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798140732; x=1829676732;
  h=date:from:to:cc:subject:message-id;
  bh=edote9a1GzPWQc6g6QpeM+McHWERIMZctd29PNwxx68=;
  b=QdUXAyyuJJp1jlEqse/T3PyiQqi5G742fEAZDtRUjBxMsT0ceg3Wwgmr
   4XZ2sCy1xJnbLfAplJSON1/Vp+DFoqBaYtmLP62Q1X75AnxcmLMqtpA01
   E2XZWobOLsFpG+ciGsRXlutAp3mk79VUBQDRrDklK53e0HFyVdM0H4FfD
   aaGiRmUXh8u9CPbmzdmAB5wtwguam2Fo6IqNDzUpme5AqV7euekUN6+0D
   K3GS8spvyRaHe8V6oQ6gyY1pDPIqqJtjS2vcT/BFTEsAX7YHZ9GlgJuL/
   tn6SSgQAZhLfQSVKL3qhUQRri8rc6fhvZNpf1+xbDtbSwyiQtgZNNctxO
   g==;
X-CSE-ConnectionGUID: vb+iULa0SxWl/7DoaukIqw==
X-CSE-MsgGUID: 8h95MO+ASDiewALYGsan3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7110422"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7110422"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 11:32:10 -0800
X-CSE-ConnectionGUID: ncIw3PjdRAOQCdHT+LLWTQ==
X-CSE-MsgGUID: Un6NUiADTCmohTPMjVqj7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19613213"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 24 Dec 2026 11:32:08 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgoXm-000000001wv-0UBl;
	Thu, 24 Dec 2026 19:32:06 +0000
Date: Thu, 24 Dec 2026 20:31:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse:
 sparse: Trying to use reserved word 'typeof' as identifier
Message-ID: <20261224202214.G1EsZoKT-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'typeof' as identifier"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Christoph Hellwig <hch@lst.de>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 769d603fc44f896e7f61de7f0cdb8b78d46bc8c8 raid6: hide internals
date:   7 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 7 months ago
config: powerpc64-randconfig-r2308-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224202214.G1EsZoKT-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224202214.G1EsZoKT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 769d603fc44f ("raid6: hide internals")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224202214.G1EsZoKT-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   include/linux/preempt.h:515:20: sparse: sparse: got preempt_model_preemptible
   include/linux/preempt.h:518:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/preempt.h:518:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/cpumask_types.h:9:57: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask_types.h:9:57: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/atomic.h, include/linux/llist.h, include/linux/smp_types.h, include/linux/sched.h, ...):
   include/linux/atomic/atomic-arch-fallback.h:2127:1: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2127:1: sparse: sparse: got raw_atomic_try_cmpxchg
   include/linux/atomic/atomic-arch-fallback.h:2140:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2140:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2140:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2142:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2142:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2142:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2144:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2144:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2174:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2174:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2174:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2176:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2176:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2178:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2178:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2207:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2207:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2207:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2209:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2209:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2209:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2211:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2211:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2237:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2237:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2237:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2239:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2239:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2239:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2241:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2241:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2262:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2262:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2282:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2282:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2302:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2302:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2329:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2329:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2356:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2356:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2382:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2382:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2405:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2405:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2435:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2435:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2458:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2458:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2479:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2479:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2500:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2500:12: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2500:12: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2503:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2503:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2505:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2505:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2505:16: sparse: sparse: got true
   include/linux/atomic/atomic-arch-fallback.h:2507:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2507:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2528:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2528:12: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2528:12: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2531:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2531:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2533:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2533:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2533:16: sparse: sparse: got true
   include/linux/atomic/atomic-arch-fallback.h:2535:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2535:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2564:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2564:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2584:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2584:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2604:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2604:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2604:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got !
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in nested declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got volatile
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got *
>> include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2606:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2606:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2609:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2609:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2613:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2613:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2630:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2630:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got !
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2651:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2651:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2654:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2654:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2673:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2673:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2696:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2696:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2696:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2700:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2700:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2721:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2721:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2721:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2727:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2727:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2747:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2747:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2747:16: sparse: sparse: got arch_atomic64_add_return_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2753:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2753:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2776:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2776:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2799:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2799:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2799:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2803:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2803:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2824:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2824:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2824:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2830:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2830:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2850:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2850:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2850:16: sparse: sparse: got arch_atomic64_fetch_add_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2856:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2856:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2879:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2879:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2896:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2896:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2919:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2919:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2919:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2923:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2923:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2944:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2944:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2944:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2950:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2950:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2970:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2970:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2970:16: sparse: sparse: got arch_atomic64_sub_return_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2976:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2976:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2999:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3022:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3022:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3022:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:3026:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:3026:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3047:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3047:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3047:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:3053:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:3053:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3073:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3073:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3073:16: sparse: sparse: got arch_atomic64_fetch_sub_relaxed
   include/linux/atomic/atomic-arch-fallback.h:3079:1: sparse: sparse: Expected ; at the end of type declaration
--
   include/linux/preempt.h:515:20: sparse: sparse: got preempt_model_preemptible
   include/linux/preempt.h:518:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/preempt.h:518:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/cpumask_types.h:9:57: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask_types.h:9:57: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/atomic.h, include/linux/llist.h, include/linux/smp_types.h, include/linux/sched.h, ...):
   include/linux/atomic/atomic-arch-fallback.h:2127:1: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2127:1: sparse: sparse: got raw_atomic_try_cmpxchg
   include/linux/atomic/atomic-arch-fallback.h:2140:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2140:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2140:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2142:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2142:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2142:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2144:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2144:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2174:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2174:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2174:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2176:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2176:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2178:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2178:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2207:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2207:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2207:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2209:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2209:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2209:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2211:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2211:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2237:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2237:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2237:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2239:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2239:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2239:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2241:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2241:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2262:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2262:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2282:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2282:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2302:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2302:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2329:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2329:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2356:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2356:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2382:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2382:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2405:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2405:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2435:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2435:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2458:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2458:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2479:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2479:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2500:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2500:12: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2500:12: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2503:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2503:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2505:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2505:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2505:16: sparse: sparse: got true
   include/linux/atomic/atomic-arch-fallback.h:2507:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2507:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2528:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2528:12: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2528:12: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2531:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2531:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2533:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2533:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2533:16: sparse: sparse: got true
   include/linux/atomic/atomic-arch-fallback.h:2535:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2535:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2564:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2564:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2584:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2584:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2604:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2604:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2604:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got !
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in nested declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got volatile
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got *
>> include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2606:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2606:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2609:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2609:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2613:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2613:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2630:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2630:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got !
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2651:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2651:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2654:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2654:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2673:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2673:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2696:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2696:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2696:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2700:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2700:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2721:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2721:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2721:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2727:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2727:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2747:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2747:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2747:16: sparse: sparse: got arch_atomic64_add_return_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2753:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2753:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2776:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2776:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2799:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2799:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2799:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2803:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2803:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2824:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2824:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2824:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2830:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2830:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2850:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2850:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2850:16: sparse: sparse: got arch_atomic64_fetch_add_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2856:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2856:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2879:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2879:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2896:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2896:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2919:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2919:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2919:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2923:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2923:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2944:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2944:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2944:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2950:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2950:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2970:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2970:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2970:16: sparse: sparse: got arch_atomic64_sub_return_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2976:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2976:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2999:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3022:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3022:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3022:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:3026:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:3026:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3047:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3047:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3047:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:3053:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:3053:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3073:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3073:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3073:16: sparse: sparse: got arch_atomic64_fetch_sub_relaxed
   include/linux/atomic/atomic-arch-fallback.h:3079:1: sparse: sparse: Expected ; at the end of type declaration
--
   include/linux/preempt.h:515:20: sparse: sparse: got preempt_model_preemptible
   include/linux/preempt.h:518:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/preempt.h:518:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/cpumask_types.h:9:57: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask_types.h:9:57: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/atomic.h, include/linux/llist.h, include/linux/smp_types.h, include/linux/sched.h, ...):
   include/linux/atomic/atomic-arch-fallback.h:2127:1: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2127:1: sparse: sparse: got raw_atomic_try_cmpxchg
   include/linux/atomic/atomic-arch-fallback.h:2140:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2140:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2140:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2142:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2142:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2142:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2144:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2144:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2174:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2174:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2174:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2176:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2176:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2178:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2178:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2207:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2207:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2207:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2209:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2209:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2209:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2211:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2211:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2237:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2237:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2237:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2239:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2239:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2239:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2241:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2241:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2262:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2262:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2282:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2282:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2302:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2302:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2329:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2329:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2356:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2356:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2382:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2382:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2405:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2405:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2435:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2435:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2458:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2458:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2479:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2479:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2500:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2500:12: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2500:12: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2503:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2503:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2505:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2505:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2505:16: sparse: sparse: got true
   include/linux/atomic/atomic-arch-fallback.h:2507:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2507:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2528:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2528:12: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2528:12: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2531:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2531:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2533:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2533:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2533:16: sparse: sparse: got true
   include/linux/atomic/atomic-arch-fallback.h:2535:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2535:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2564:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2564:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2584:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2584:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2604:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2604:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2604:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got !
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in nested declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got volatile
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got *
>> include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2606:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2606:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2609:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2609:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2613:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2613:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2630:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2630:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got !
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2651:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2651:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2654:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2654:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2673:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2673:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2696:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2696:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2696:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2700:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2700:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2721:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2721:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2721:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2727:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2727:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2747:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2747:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2747:16: sparse: sparse: got arch_atomic64_add_return_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2753:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2753:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2776:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2776:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2799:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2799:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2799:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2803:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2803:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2824:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2824:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2824:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2830:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2830:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2850:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2850:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2850:16: sparse: sparse: got arch_atomic64_fetch_add_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2856:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2856:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2879:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2879:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2896:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2896:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2919:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2919:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2919:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2923:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2923:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2944:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2944:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2944:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2950:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2950:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2970:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2970:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2970:16: sparse: sparse: got arch_atomic64_sub_return_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2976:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2976:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2999:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3022:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3022:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3022:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:3026:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:3026:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3047:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3047:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3047:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:3053:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:3053:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3073:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3073:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3073:16: sparse: sparse: got arch_atomic64_fetch_sub_relaxed
   include/linux/atomic/atomic-arch-fallback.h:3079:1: sparse: sparse: Expected ; at the end of type declaration
--
   include/linux/preempt.h:515:20: sparse: sparse: got preempt_model_preemptible
   include/linux/preempt.h:518:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/preempt.h:518:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/cpumask_types.h:9:57: sparse: sparse: Expected ; at the end of type declaration
   include/linux/cpumask_types.h:9:57: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/atomic.h, include/linux/llist.h, include/linux/smp_types.h, include/linux/sched.h, ...):
   include/linux/atomic/atomic-arch-fallback.h:2127:1: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2127:1: sparse: sparse: got raw_atomic_try_cmpxchg
   include/linux/atomic/atomic-arch-fallback.h:2140:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2140:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2140:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2142:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2142:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2142:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2144:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2144:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2174:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2174:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2174:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2176:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2176:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2176:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2178:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2178:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2207:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2207:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2207:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2209:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2209:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2209:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2211:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2211:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2237:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2237:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2237:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2239:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2239:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2239:16: sparse: sparse: got __builtin_expect
   include/linux/atomic/atomic-arch-fallback.h:2241:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2241:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2262:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2262:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2282:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2282:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2302:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2302:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2329:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2329:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2356:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2356:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2382:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2382:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2405:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2405:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2435:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2435:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2458:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2458:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2479:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2479:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2500:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2500:12: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2500:12: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2503:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2503:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2505:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2505:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2505:16: sparse: sparse: got true
   include/linux/atomic/atomic-arch-fallback.h:2507:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2507:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2528:9: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2528:12: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2528:12: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2531:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2531:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2533:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2533:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2533:16: sparse: sparse: got true
   include/linux/atomic/atomic-arch-fallback.h:2535:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2535:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2564:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2564:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2584:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2584:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2604:13: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2604:13: sparse: sparse: got (
   include/linux/atomic/atomic-arch-fallback.h:2604:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got !
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in nested declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got volatile
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'const' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got *
>> include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Trying to use reserved word 'typeof' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2605:23: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2606:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2606:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2609:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2609:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2613:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2613:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2630:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2630:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ) in function declarator
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got !
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Trying to use reserved word 'do' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got {
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2650:17: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2651:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2651:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2654:9: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2654:9: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2673:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2673:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2696:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2696:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2696:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2700:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2700:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2721:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2721:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2721:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2727:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2727:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2747:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2747:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2747:16: sparse: sparse: got arch_atomic64_add_return_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2753:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2753:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2776:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2776:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2799:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2799:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2799:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2803:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2803:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2824:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2824:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2824:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2830:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2830:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2850:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2850:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2850:16: sparse: sparse: got arch_atomic64_fetch_add_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2856:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2856:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2879:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2879:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2896:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2896:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2919:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2919:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2919:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2923:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2923:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2944:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2944:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2944:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:2950:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2950:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2970:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:2970:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:2970:16: sparse: sparse: got arch_atomic64_sub_return_relaxed
   include/linux/atomic/atomic-arch-fallback.h:2976:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2976:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:2999:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:2999:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3022:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3022:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3022:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:3026:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:3026:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3047:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3047:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3047:16: sparse: sparse: got ret
   include/linux/atomic/atomic-arch-fallback.h:3053:1: sparse: sparse: Expected ; at the end of type declaration
   include/linux/atomic/atomic-arch-fallback.h:3053:1: sparse: sparse: got }
   include/linux/atomic/atomic-arch-fallback.h:3073:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   include/linux/atomic/atomic-arch-fallback.h:3073:16: sparse: sparse: Expected ; at end of declaration
   include/linux/atomic/atomic-arch-fallback.h:3073:16: sparse: sparse: got arch_atomic64_fetch_sub_relaxed
   include/linux/atomic/atomic-arch-fallback.h:3079:1: sparse: sparse: Expected ; at the end of type declaration

vim +/typeof +2605 include/linux/atomic/atomic-arch-fallback.h

9257959a6e5b4fc include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2585  
ad8110706f38117 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2586  /**
ad8110706f38117 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2587   * raw_atomic64_read_acquire() - atomic load with acquire ordering
ad8110706f38117 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2588   * @v: pointer to atomic64_t
ad8110706f38117 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2589   *
ad8110706f38117 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2590   * Atomically loads the value of @v with acquire ordering.
ad8110706f38117 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2591   *
ad8110706f38117 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2592   * Safe to use in noinstr code; prefer atomic64_read_acquire() elsewhere.
ad8110706f38117 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2593   *
ad8110706f38117 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2594   * Return: The value loaded from @v.
ad8110706f38117 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2595   */
37f8173dd84936e include/linux/atomic-arch-fallback.h        Peter Zijlstra 2020-01-24  2596  static __always_inline s64
9257959a6e5b4fc include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2597  raw_atomic64_read_acquire(const atomic64_t *v)
37f8173dd84936e include/linux/atomic-arch-fallback.h        Peter Zijlstra 2020-01-24  2598  {
1d78814d41701c2 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2599  #if defined(arch_atomic64_read_acquire)
1d78814d41701c2 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2600  	return arch_atomic64_read_acquire(v);
1d78814d41701c2 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2601  #else
dc1b4df09acdca7 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2022-02-07  2602  	s64 ret;
dc1b4df09acdca7 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2022-02-07  2603  
dc1b4df09acdca7 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2022-02-07  2604  	if (__native_word(atomic64_t)) {
dc1b4df09acdca7 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2022-02-07 @2605  		ret = smp_load_acquire(&(v)->counter);
dc1b4df09acdca7 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2022-02-07  2606  	} else {
9257959a6e5b4fc include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2607  		ret = raw_atomic64_read(v);
dc1b4df09acdca7 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2022-02-07  2608  		__atomic_acquire_fence();
dc1b4df09acdca7 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2022-02-07  2609  	}
dc1b4df09acdca7 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2022-02-07  2610  
dc1b4df09acdca7 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2022-02-07  2611  	return ret;
37f8173dd84936e include/linux/atomic-arch-fallback.h        Peter Zijlstra 2020-01-24  2612  #endif
1d78814d41701c2 include/linux/atomic/atomic-arch-fallback.h Mark Rutland   2023-06-05  2613  }
37f8173dd84936e include/linux/atomic-arch-fallback.h        Peter Zijlstra 2020-01-24  2614  

:::::: The code at line 2605 was first introduced by commit
:::::: dc1b4df09acdca7a89806b28f235cd6d8dcd3d24 atomics: Fix atomic64_{read_acquire,set_release} fallbacks

:::::: TO: Mark Rutland <mark.rutland@arm.com>
:::::: CC: Peter Zijlstra <peterz@infradead.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
