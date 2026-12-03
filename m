Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321780;
	b=uK6Xsdsm2fzjhaqqzW3r/ZwKGyPPFWeuUZoipOJCJUTGpFIZFqvTAT8b3eCdT/moHFvS
	 QmvdcLGCgSN9Y4USB8lSiTAnIQ8s8kwvXGud5sp75blZWvFXwMaZp7HPWTqJiXUa5TpVN
	 aZqKAT3b4FTsqKESMVCD/FaJ2zkyPYuhVDpHafq4S3idHY5R8w8u6g5/MDqAcvct6AAbY
	 RnsV+W18bYP6zi0PDUPsUcrRBhZOlxVEdFT66TxwDKXhc9kXknZDfvk8jBjyzvg0NdTaO
	 LqfCqapzC/XaN5GqmUcY3jjDpsjf20n1kT62N3HjskclrBSC1/yKwY5rSawWwVTFNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321780;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=n1Y4r5xWcNxUeIJ/k4WGHm65yL0IgOL/ex6W5UW83lw=;
	b=lgwBxFbDbHnouej0MhJ+MKtsIu8ZivoHthOumNW1xKe5TuljS6VNwQ3uGTVGggBf1hE+
	 oFTbeP1EU98XKcbr1cSqS3METZrSsOiWR6ISpvZk9p2BSqUg4tO+lbOmQoYiRrJD6g58t
	 P8pWrKAWLNdIcsDy74keTGMd946gKali+ZinfcAgzBkKcr8OWBTdErr/qenBHKP4G5XDv
	 FVejBH40/gtAM167sz6bHWCTPUoOcNVLyfvpTHv9GiTQqizt98SCSlNEB9Pc3/yhFtnA4
	 Wg8204moX+ZE5sAm77nql7Fyq+LttZ+BeVGXKLA5Va3EIcgJzNMj6ga7NGzyzgjaT6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hAn8fQDc;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A79C606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 18:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A79C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hAn8fQDc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796321779; x=1827857779;
  h=date:from:to:cc:subject:message-id;
  bh=n1Y4r5xWcNxUeIJ/k4WGHm65yL0IgOL/ex6W5UW83lw=;
  b=hAn8fQDctd7Zs9bHiBs4xIZdsDNaseY08lx4AIkwfla7NZj6vIOiZ8Aq
   sgl4BBZ96kGUs2hiClJZwB+r8OHlWzucSew0XMhVAS/ot11nOO7bBRpVP
   8QosI4UuPzEiK4fjrcBEjKmr98O+ZtIKIy/K30Dt1m4HrYjhTWGLKZtoK
   5bPObrRuTLYY9uH9Yuj5py2E+sYxQsoga0/NtCu9czKmAo6QkuxrXH3gd
   K82KmZXWNQc5aBTdCR6pOYSVwb1HzUOXu19k3XG1Kyedmj6pFfTgPQvVr
   vqKAdpL3K76gxBuJBSx/9UkNrbCuO7LTMnSRTh0uOUiHNSbripi9u4lCA
   w==;
X-CSE-ConnectionGUID: 3+U1FIu8RBuB7D3euxvBPg==
X-CSE-MsgGUID: G9h8YJd+TZes87HoPFGisg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5204339"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5204339"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:16:16 -0800
X-CSE-ConnectionGUID: emNh3n0CSrW0Vh2yBwbHng==
X-CSE-MsgGUID: pd0AaVwmRx+cZk4uWoqdGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14066572"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 10:16:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBLp-000000003s2-083Y;
	Thu, 03 Dec 2026 18:16:13 +0000
Date: Thu, 03 Dec 2026 19:15:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: arch/powerpc/include/asm/processor.h:176:35: sparse: sparse:
 flexible array member 'hw_brk' is not last
Message-ID: <20261203191226.5OGRZCWL-lkp@intel.com>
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
TO: Christoph Hellwig <hch@lst.de>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 769d603fc44f896e7f61de7f0cdb8b78d46bc8c8 raid6: hide internals
date:   6 months ago
:::::: branch date: 17 hours ago
:::::: commit date: 6 months ago
config: powerpc64-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203191226.5OGRZCWL-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203191226.5OGRZCWL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 769d603fc44f ("raid6: hide internals")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203191226.5OGRZCWL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   include/linux/bitmap.h:238:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] bitmap_zero( ... )
   include/linux/bitmap.h:639:9: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:635:22: sparse: note: previously declared as:
   include/linux/bitmap.h:635:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:639:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:692:22: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:692:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:694:9: sparse: sparse: symbol 'bitmap_zero' redeclared with different type (incompatible argument 1 (different base types)):
   include/linux/bitmap.h:694:9: sparse:    int static [signed] [toplevel] bitmap_zero( ... )
   include/linux/bitmap.h:238:29: sparse: note: previously declared as:
   include/linux/bitmap.h:238:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] bitmap_zero( ... )
   include/linux/bitmap.h:696:9: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:692:22: sparse: note: previously declared as:
   include/linux/bitmap.h:692:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:696:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: note: previously declared as:
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: note: previously declared as:
   include/linux/bitmap.h:696:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:705:48: sparse: sparse: undefined identifier 'rs'
   include/linux/bitmap.h:764:57: sparse: sparse: symbol 'pos' has multiple initializers (originally initialized at include/linux/list.h:1248)
   include/linux/bitmap.h:843:21: sparse: sparse: undefined identifier 'map'
   include/linux/bitmap.h:843:25: sparse: sparse: undefined identifier 'index'
   include/linux/bitmap.h:843:9: sparse: sparse: symbol 'value_low' redeclared with different type (different type sizes):
   include/linux/bitmap.h:843:9: sparse:    int [addressable] [toplevel] value_low
   include/linux/bitmap.h:835:23: sparse: note: previously declared as:
   include/linux/bitmap.h:835:23: sparse:    unsigned long [addressable] [toplevel] value_low
   include/linux/bitmap.h:844:22: sparse: sparse: undefined identifier 'map'
   include/linux/bitmap.h:844:26: sparse: sparse: undefined identifier 'index'
   include/linux/bitmap.h:844:39: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:844:9: sparse: sparse: symbol 'value_high' redeclared with different type (different type sizes):
   include/linux/bitmap.h:844:9: sparse:    int [addressable] [toplevel] value_high
   include/linux/bitmap.h:835:34: sparse: note: previously declared as:
   include/linux/bitmap.h:835:34: sparse:    unsigned long [addressable] [toplevel] value_high
   include/linux/bitmap.h:871:9: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bitmap.h:871:9: sparse:    int static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/bitmap.h:876:16: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:876:9: sparse: sparse: symbol 'mask' redeclared with different type (different type sizes):
   include/linux/bitmap.h:876:9: sparse:    int [addressable] [toplevel] mask
   include/linux/bitmap.h:870:23: sparse: note: previously declared as:
   include/linux/bitmap.h:870:23: sparse:    unsigned long [addressable] [toplevel] mask
   include/linux/bitmap.h:878:9: sparse: sparse: symbol 'offset' redeclared with different type (different type sizes):
   include/linux/bitmap.h:878:9: sparse:    int [addressable] [toplevel] offset
   include/linux/bitmap.h:868:23: sparse: note: previously declared as:
   include/linux/bitmap.h:868:23: sparse:    unsigned long [addressable] [toplevel] offset
   include/linux/bitmap.h:879:9: sparse: sparse: symbol 'space' redeclared with different type (different type sizes):
   include/linux/bitmap.h:879:9: sparse:    int [addressable] [toplevel] space
   include/linux/bitmap.h:869:23: sparse: note: previously declared as:
   include/linux/bitmap.h:869:23: sparse:    unsigned long [addressable] [toplevel] space
   include/linux/bitmap.h:880:24: sparse: sparse: undefined identifier 'nbits'
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/nodemask.h, include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, ...):
   include/linux/random.h:120:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/random.h:120:1: sparse:    int static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, ...):
   include/linux/nodemask.h:253:16: sparse: sparse: undefined identifier 'srcp'
   include/linux/nodemask.h:253:16: sparse: sparse: cannot dereference this type
   include/linux/nodemask.h:259:16: sparse: sparse: undefined identifier 'srcp'
   include/linux/nodemask.h:259:16: sparse: sparse: cannot dereference this type
   include/linux/nodemask.h:279:9: sparse: sparse: symbol '__node_set' redeclared with different type (different argument counts):
   include/linux/nodemask.h:279:9: sparse:    int static [signed] [toplevel] __node_set( ... )
   include/linux/nodemask.h:125:29: sparse: note: previously declared as:
   include/linux/nodemask.h:125:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] __node_set( ... )
   include/linux/nodemask.h:296:16: sparse: sparse: undefined identifier 'maskp'
   include/linux/nodemask.h:296:16: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:18:26: sparse: sparse: symbol 'entry' redeclared with different type (different base types):
   include/linux/workqueue_types.h:18:26: sparse:    struct list_head [addressable] [toplevel] entry
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:551:9: sparse: note: previously declared as:
   include/linux/list.h:551:9: sparse:    int [addressable] [toplevel] entry
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:1275:41: sparse: sparse: symbol 'lockdep_recursion' redeclared with different type (different address spaces):
   include/linux/sched.h:1275:41: sparse:    unsigned int [addressable] [toplevel] lockdep_recursion
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/lockdep.h:571:1: sparse: note: previously declared as:
   include/linux/lockdep.h:571:1: sparse:    unsigned int extern [addressable] [noderef] [toplevel] __percpu lockdep_recursion
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
   lib/raid/raid6/powerpc/altivec4.c:70:12: sparse: sparse: symbol 'p' redeclared with different type (different type sizes):
   lib/raid/raid6/powerpc/altivec4.c:70:12: sparse:    unsigned char [usertype] *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:181:23: sparse: note: previously declared as:
   arch/powerpc/include/asm/bitops.h:181:23: sparse:    unsigned long *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec4.c:79:14: sparse: sparse: undefined identifier 'disks'
   lib/raid/raid6/powerpc/altivec4.c:80:13: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec4.c:80:9: sparse: sparse: symbol 'p' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:80:9: sparse:    int [addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec4.c:70:12: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec4.c:70:12: sparse:    unsigned char [usertype] *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec4.c:81:13: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec4.c:81:9: sparse: sparse: symbol 'q' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:81:9: sparse:    int [addressable] [toplevel] q
   lib/raid/raid6/powerpc/altivec4.c:70:16: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec4.c:70:16: sparse:    unsigned char [usertype] *[addressable] [toplevel] q
   lib/raid/raid6/powerpc/altivec4.c:85:23: sparse: sparse: undefined identifier 'wp1'
   lib/raid/raid6/powerpc/altivec4.c:85:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec4.c:85:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec4.c:86:23: sparse: sparse: undefined identifier 'wp2'
   lib/raid/raid6/powerpc/altivec4.c:86:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec4.c:86:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec4.c:87:23: sparse: sparse: undefined identifier 'wp3'
   lib/raid/raid6/powerpc/altivec4.c:87:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec4.c:87:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec4.c:90:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec4.c:90:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec4.c:91:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec4.c:91:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec4.c:92:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec4.c:92:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec4.c:93:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:94:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:95:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:96:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:97:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec4.c:98:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec4.c:99:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec4.c:100:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec4.c:101:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec4.c:102:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec4.c:103:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec4.c:104:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec4.c:105:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec4.c:105:25: sparse: sparse: symbol 'w20' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:97)
   lib/raid/raid6/powerpc/altivec4.c:106:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec4.c:106:25: sparse: sparse: symbol 'w21' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:98)
   lib/raid/raid6/powerpc/altivec4.c:107:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec4.c:107:25: sparse: sparse: symbol 'w22' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:99)
   lib/raid/raid6/powerpc/altivec4.c:108:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec4.c:108:25: sparse: sparse: symbol 'w23' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:100)
   lib/raid/raid6/powerpc/altivec4.c:109:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:109:25: sparse: sparse: symbol 'w10' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:101)
   lib/raid/raid6/powerpc/altivec4.c:110:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:110:25: sparse: sparse: symbol 'w11' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:102)
   lib/raid/raid6/powerpc/altivec4.c:111:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:111:25: sparse: sparse: symbol 'w12' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:103)
   lib/raid/raid6/powerpc/altivec4.c:112:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:112:25: sparse: sparse: symbol 'w13' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:104)
   lib/raid/raid6/powerpc/altivec4.c:113:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:114:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:114:25: sparse: sparse: symbol 'wq1' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:85)
   lib/raid/raid6/powerpc/altivec4.c:115:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:115:25: sparse: sparse: symbol 'wq2' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:86)
   lib/raid/raid6/powerpc/altivec4.c:116:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec4.c:116:25: sparse: sparse: symbol 'wq3' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec4.c:87)
   lib/raid/raid6/powerpc/altivec4.c:119:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:119:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:120:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:120:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:121:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:121:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:122:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:122:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:123:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:123:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:124:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:124:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:125:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:125:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec4.c:77:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec4.c:136:9: sparse: sparse: symbol 'disable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:136:9: sparse:    int static [signed] [toplevel] disable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:62:20: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:62:20: sparse:    void static inline [gnu_inline] [toplevel] [unused] disable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec4.c:150:27: sparse: sparse: undefined identifier 'raid6_altivec4_gen_syndrome'
--
   include/linux/bitmap.h:238:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] bitmap_zero( ... )
   include/linux/bitmap.h:639:9: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:635:22: sparse: note: previously declared as:
   include/linux/bitmap.h:635:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:639:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:692:22: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:692:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:694:9: sparse: sparse: symbol 'bitmap_zero' redeclared with different type (incompatible argument 1 (different base types)):
   include/linux/bitmap.h:694:9: sparse:    int static [signed] [toplevel] bitmap_zero( ... )
   include/linux/bitmap.h:238:29: sparse: note: previously declared as:
   include/linux/bitmap.h:238:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] bitmap_zero( ... )
   include/linux/bitmap.h:696:9: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:692:22: sparse: note: previously declared as:
   include/linux/bitmap.h:692:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:696:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: note: previously declared as:
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: note: previously declared as:
   include/linux/bitmap.h:696:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:705:48: sparse: sparse: undefined identifier 'rs'
   include/linux/bitmap.h:764:57: sparse: sparse: symbol 'pos' has multiple initializers (originally initialized at include/linux/list.h:1248)
   include/linux/bitmap.h:843:21: sparse: sparse: undefined identifier 'map'
   include/linux/bitmap.h:843:25: sparse: sparse: undefined identifier 'index'
   include/linux/bitmap.h:843:9: sparse: sparse: symbol 'value_low' redeclared with different type (different type sizes):
   include/linux/bitmap.h:843:9: sparse:    int [addressable] [toplevel] value_low
   include/linux/bitmap.h:835:23: sparse: note: previously declared as:
   include/linux/bitmap.h:835:23: sparse:    unsigned long [addressable] [toplevel] value_low
   include/linux/bitmap.h:844:22: sparse: sparse: undefined identifier 'map'
   include/linux/bitmap.h:844:26: sparse: sparse: undefined identifier 'index'
   include/linux/bitmap.h:844:39: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:844:9: sparse: sparse: symbol 'value_high' redeclared with different type (different type sizes):
   include/linux/bitmap.h:844:9: sparse:    int [addressable] [toplevel] value_high
   include/linux/bitmap.h:835:34: sparse: note: previously declared as:
   include/linux/bitmap.h:835:34: sparse:    unsigned long [addressable] [toplevel] value_high
   include/linux/bitmap.h:871:9: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bitmap.h:871:9: sparse:    int static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/bitmap.h:876:16: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:876:9: sparse: sparse: symbol 'mask' redeclared with different type (different type sizes):
   include/linux/bitmap.h:876:9: sparse:    int [addressable] [toplevel] mask
   include/linux/bitmap.h:870:23: sparse: note: previously declared as:
   include/linux/bitmap.h:870:23: sparse:    unsigned long [addressable] [toplevel] mask
   include/linux/bitmap.h:878:9: sparse: sparse: symbol 'offset' redeclared with different type (different type sizes):
   include/linux/bitmap.h:878:9: sparse:    int [addressable] [toplevel] offset
   include/linux/bitmap.h:868:23: sparse: note: previously declared as:
   include/linux/bitmap.h:868:23: sparse:    unsigned long [addressable] [toplevel] offset
   include/linux/bitmap.h:879:9: sparse: sparse: symbol 'space' redeclared with different type (different type sizes):
   include/linux/bitmap.h:879:9: sparse:    int [addressable] [toplevel] space
   include/linux/bitmap.h:869:23: sparse: note: previously declared as:
   include/linux/bitmap.h:869:23: sparse:    unsigned long [addressable] [toplevel] space
   include/linux/bitmap.h:880:24: sparse: sparse: undefined identifier 'nbits'
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/nodemask.h, include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, ...):
   include/linux/random.h:120:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/random.h:120:1: sparse:    int static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, ...):
   include/linux/nodemask.h:253:16: sparse: sparse: undefined identifier 'srcp'
   include/linux/nodemask.h:253:16: sparse: sparse: cannot dereference this type
   include/linux/nodemask.h:259:16: sparse: sparse: undefined identifier 'srcp'
   include/linux/nodemask.h:259:16: sparse: sparse: cannot dereference this type
   include/linux/nodemask.h:279:9: sparse: sparse: symbol '__node_set' redeclared with different type (different argument counts):
   include/linux/nodemask.h:279:9: sparse:    int static [signed] [toplevel] __node_set( ... )
   include/linux/nodemask.h:125:29: sparse: note: previously declared as:
   include/linux/nodemask.h:125:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] __node_set( ... )
   include/linux/nodemask.h:296:16: sparse: sparse: undefined identifier 'maskp'
   include/linux/nodemask.h:296:16: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:18:26: sparse: sparse: symbol 'entry' redeclared with different type (different base types):
   include/linux/workqueue_types.h:18:26: sparse:    struct list_head [addressable] [toplevel] entry
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:551:9: sparse: note: previously declared as:
   include/linux/list.h:551:9: sparse:    int [addressable] [toplevel] entry
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:1275:41: sparse: sparse: symbol 'lockdep_recursion' redeclared with different type (different address spaces):
   include/linux/sched.h:1275:41: sparse:    unsigned int [addressable] [toplevel] lockdep_recursion
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/lockdep.h:571:1: sparse: note: previously declared as:
   include/linux/lockdep.h:571:1: sparse:    unsigned int extern [addressable] [noderef] [toplevel] __percpu lockdep_recursion
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
   lib/raid/raid6/powerpc/altivec2.c:70:12: sparse: sparse: symbol 'p' redeclared with different type (different type sizes):
   lib/raid/raid6/powerpc/altivec2.c:70:12: sparse:    unsigned char [usertype] *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:181:23: sparse: note: previously declared as:
   arch/powerpc/include/asm/bitops.h:181:23: sparse:    unsigned long *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec2.c:77:14: sparse: sparse: undefined identifier 'disks'
   lib/raid/raid6/powerpc/altivec2.c:78:13: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec2.c:78:9: sparse: sparse: symbol 'p' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec2.c:78:9: sparse:    int [addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec2.c:70:12: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec2.c:70:12: sparse:    unsigned char [usertype] *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec2.c:79:13: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec2.c:79:9: sparse: sparse: symbol 'q' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec2.c:79:9: sparse:    int [addressable] [toplevel] q
   lib/raid/raid6/powerpc/altivec2.c:70:16: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec2.c:70:16: sparse:    unsigned char [usertype] *[addressable] [toplevel] q
   lib/raid/raid6/powerpc/altivec2.c:83:23: sparse: sparse: undefined identifier 'wp1'
   lib/raid/raid6/powerpc/altivec2.c:83:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec2.c:83:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec2.c:86:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec2.c:86:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec2.c:87:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec2.c:88:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec2.c:89:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec2.c:90:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec2.c:91:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec2.c:92:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec2.c:93:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec2.c:93:25: sparse: sparse: symbol 'w20' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec2.c:89)
   lib/raid/raid6/powerpc/altivec2.c:94:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec2.c:94:25: sparse: sparse: symbol 'w21' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec2.c:90)
   lib/raid/raid6/powerpc/altivec2.c:95:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec2.c:95:25: sparse: sparse: symbol 'w10' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec2.c:91)
   lib/raid/raid6/powerpc/altivec2.c:96:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec2.c:96:25: sparse: sparse: symbol 'w11' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec2.c:92)
   lib/raid/raid6/powerpc/altivec2.c:97:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec2.c:98:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec2.c:98:25: sparse: sparse: symbol 'wq1' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec2.c:83)
   lib/raid/raid6/powerpc/altivec2.c:101:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec2.c:101:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec2.c:75:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec2.c:75:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec2.c:102:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec2.c:102:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec2.c:75:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec2.c:75:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec2.c:103:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec2.c:103:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec2.c:75:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec2.c:75:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec2.c:114:9: sparse: sparse: symbol 'disable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec2.c:114:9: sparse:    int static [signed] [toplevel] disable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:62:20: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:62:20: sparse:    void static inline [gnu_inline] [toplevel] [unused] disable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec2.c:128:27: sparse: sparse: undefined identifier 'raid6_altivec2_gen_syndrome'
   lib/raid/raid6/powerpc/altivec2.c:129:27: sparse: sparse: undefined identifier 'raid6_have_altivec'
--
   include/linux/bitmap.h:238:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] bitmap_zero( ... )
   include/linux/bitmap.h:639:9: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:635:22: sparse: note: previously declared as:
   include/linux/bitmap.h:635:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:639:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:692:22: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:692:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:694:9: sparse: sparse: symbol 'bitmap_zero' redeclared with different type (incompatible argument 1 (different base types)):
   include/linux/bitmap.h:694:9: sparse:    int static [signed] [toplevel] bitmap_zero( ... )
   include/linux/bitmap.h:238:29: sparse: note: previously declared as:
   include/linux/bitmap.h:238:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] bitmap_zero( ... )
   include/linux/bitmap.h:696:9: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:692:22: sparse: note: previously declared as:
   include/linux/bitmap.h:692:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:696:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: note: previously declared as:
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: note: previously declared as:
   include/linux/bitmap.h:696:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:705:48: sparse: sparse: undefined identifier 'rs'
   include/linux/bitmap.h:764:57: sparse: sparse: symbol 'pos' has multiple initializers (originally initialized at include/linux/list.h:1248)
   include/linux/bitmap.h:843:21: sparse: sparse: undefined identifier 'map'
   include/linux/bitmap.h:843:25: sparse: sparse: undefined identifier 'index'
   include/linux/bitmap.h:843:9: sparse: sparse: symbol 'value_low' redeclared with different type (different type sizes):
   include/linux/bitmap.h:843:9: sparse:    int [addressable] [toplevel] value_low
   include/linux/bitmap.h:835:23: sparse: note: previously declared as:
   include/linux/bitmap.h:835:23: sparse:    unsigned long [addressable] [toplevel] value_low
   include/linux/bitmap.h:844:22: sparse: sparse: undefined identifier 'map'
   include/linux/bitmap.h:844:26: sparse: sparse: undefined identifier 'index'
   include/linux/bitmap.h:844:39: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:844:9: sparse: sparse: symbol 'value_high' redeclared with different type (different type sizes):
   include/linux/bitmap.h:844:9: sparse:    int [addressable] [toplevel] value_high
   include/linux/bitmap.h:835:34: sparse: note: previously declared as:
   include/linux/bitmap.h:835:34: sparse:    unsigned long [addressable] [toplevel] value_high
   include/linux/bitmap.h:871:9: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bitmap.h:871:9: sparse:    int static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/bitmap.h:876:16: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:876:9: sparse: sparse: symbol 'mask' redeclared with different type (different type sizes):
   include/linux/bitmap.h:876:9: sparse:    int [addressable] [toplevel] mask
   include/linux/bitmap.h:870:23: sparse: note: previously declared as:
   include/linux/bitmap.h:870:23: sparse:    unsigned long [addressable] [toplevel] mask
   include/linux/bitmap.h:878:9: sparse: sparse: symbol 'offset' redeclared with different type (different type sizes):
   include/linux/bitmap.h:878:9: sparse:    int [addressable] [toplevel] offset
   include/linux/bitmap.h:868:23: sparse: note: previously declared as:
   include/linux/bitmap.h:868:23: sparse:    unsigned long [addressable] [toplevel] offset
   include/linux/bitmap.h:879:9: sparse: sparse: symbol 'space' redeclared with different type (different type sizes):
   include/linux/bitmap.h:879:9: sparse:    int [addressable] [toplevel] space
   include/linux/bitmap.h:869:23: sparse: note: previously declared as:
   include/linux/bitmap.h:869:23: sparse:    unsigned long [addressable] [toplevel] space
   include/linux/bitmap.h:880:24: sparse: sparse: undefined identifier 'nbits'
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/nodemask.h, include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, ...):
   include/linux/random.h:120:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/random.h:120:1: sparse:    int static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, ...):
   include/linux/nodemask.h:253:16: sparse: sparse: undefined identifier 'srcp'
   include/linux/nodemask.h:253:16: sparse: sparse: cannot dereference this type
   include/linux/nodemask.h:259:16: sparse: sparse: undefined identifier 'srcp'
   include/linux/nodemask.h:259:16: sparse: sparse: cannot dereference this type
   include/linux/nodemask.h:279:9: sparse: sparse: symbol '__node_set' redeclared with different type (different argument counts):
   include/linux/nodemask.h:279:9: sparse:    int static [signed] [toplevel] __node_set( ... )
   include/linux/nodemask.h:125:29: sparse: note: previously declared as:
   include/linux/nodemask.h:125:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] __node_set( ... )
   include/linux/nodemask.h:296:16: sparse: sparse: undefined identifier 'maskp'
   include/linux/nodemask.h:296:16: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:18:26: sparse: sparse: symbol 'entry' redeclared with different type (different base types):
   include/linux/workqueue_types.h:18:26: sparse:    struct list_head [addressable] [toplevel] entry
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:551:9: sparse: note: previously declared as:
   include/linux/list.h:551:9: sparse:    int [addressable] [toplevel] entry
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:1275:41: sparse: sparse: symbol 'lockdep_recursion' redeclared with different type (different address spaces):
   include/linux/sched.h:1275:41: sparse:    unsigned int [addressable] [toplevel] lockdep_recursion
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/lockdep.h:571:1: sparse: note: previously declared as:
   include/linux/lockdep.h:571:1: sparse:    unsigned int extern [addressable] [noderef] [toplevel] __percpu lockdep_recursion
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
   lib/raid/raid6/powerpc/altivec8.c:70:12: sparse: sparse: symbol 'p' redeclared with different type (different type sizes):
   lib/raid/raid6/powerpc/altivec8.c:70:12: sparse:    unsigned char [usertype] *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:181:23: sparse: note: previously declared as:
   arch/powerpc/include/asm/bitops.h:181:23: sparse:    unsigned long *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec8.c:83:14: sparse: sparse: undefined identifier 'disks'
   lib/raid/raid6/powerpc/altivec8.c:84:13: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:84:9: sparse: sparse: symbol 'p' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec8.c:84:9: sparse:    int [addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec8.c:70:12: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec8.c:70:12: sparse:    unsigned char [usertype] *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec8.c:85:13: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:85:9: sparse: sparse: symbol 'q' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec8.c:85:9: sparse:    int [addressable] [toplevel] q
   lib/raid/raid6/powerpc/altivec8.c:70:16: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec8.c:70:16: sparse:    unsigned char [usertype] *[addressable] [toplevel] q
   lib/raid/raid6/powerpc/altivec8.c:89:23: sparse: sparse: undefined identifier 'wp1'
   lib/raid/raid6/powerpc/altivec8.c:89:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:89:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:90:23: sparse: sparse: undefined identifier 'wp2'
   lib/raid/raid6/powerpc/altivec8.c:90:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:90:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:91:23: sparse: sparse: undefined identifier 'wp3'
   lib/raid/raid6/powerpc/altivec8.c:91:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:91:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:92:23: sparse: sparse: undefined identifier 'wp4'
   lib/raid/raid6/powerpc/altivec8.c:92:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:92:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:93:23: sparse: sparse: undefined identifier 'wp5'
   lib/raid/raid6/powerpc/altivec8.c:93:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:93:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:94:23: sparse: sparse: undefined identifier 'wp6'
   lib/raid/raid6/powerpc/altivec8.c:94:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:94:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:95:23: sparse: sparse: undefined identifier 'wp7'
   lib/raid/raid6/powerpc/altivec8.c:95:29: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:95:44: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:98:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:98:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:99:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:99:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:100:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:100:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:101:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:101:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:102:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:102:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:103:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:103:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:104:31: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec8.c:104:46: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec8.c:105:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:106:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:107:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:108:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:109:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:110:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:111:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:112:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:113:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec8.c:114:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec8.c:115:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec8.c:116:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec8.c:117:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec8.c:118:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec8.c:119:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec8.c:120:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec8.c:121:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec8.c:122:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec8.c:123:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec8.c:124:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec8.c:125:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec8.c:126:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec8.c:127:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec8.c:128:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec8.c:129:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec8.c:129:25: sparse: sparse: symbol 'w20' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:113)
   lib/raid/raid6/powerpc/altivec8.c:130:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec8.c:130:25: sparse: sparse: symbol 'w21' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:114)
   lib/raid/raid6/powerpc/altivec8.c:131:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec8.c:131:25: sparse: sparse: symbol 'w22' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:115)
   lib/raid/raid6/powerpc/altivec8.c:132:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec8.c:132:25: sparse: sparse: symbol 'w23' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:116)
   lib/raid/raid6/powerpc/altivec8.c:133:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec8.c:133:25: sparse: sparse: symbol 'w24' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:117)
   lib/raid/raid6/powerpc/altivec8.c:134:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec8.c:134:25: sparse: sparse: symbol 'w25' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:118)
   lib/raid/raid6/powerpc/altivec8.c:135:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec8.c:135:25: sparse: sparse: symbol 'w26' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:119)
   lib/raid/raid6/powerpc/altivec8.c:136:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec8.c:136:25: sparse: sparse: symbol 'w27' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:120)
   lib/raid/raid6/powerpc/altivec8.c:137:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:137:25: sparse: sparse: symbol 'w10' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:121)
   lib/raid/raid6/powerpc/altivec8.c:138:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:138:25: sparse: sparse: symbol 'w11' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:122)
   lib/raid/raid6/powerpc/altivec8.c:139:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:139:25: sparse: sparse: symbol 'w12' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:123)
   lib/raid/raid6/powerpc/altivec8.c:140:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec8.c:140:25: sparse: sparse: symbol 'w13' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec8.c:124)
   lib/raid/raid6/powerpc/altivec8.c:141:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
--
   include/linux/bitmap.h:238:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] bitmap_zero( ... )
   include/linux/bitmap.h:639:9: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:635:22: sparse: note: previously declared as:
   include/linux/bitmap.h:635:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:639:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:692:22: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:692:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:639:9: sparse: note: previously declared as:
   include/linux/bitmap.h:639:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:694:9: sparse: sparse: symbol 'bitmap_zero' redeclared with different type (incompatible argument 1 (different base types)):
   include/linux/bitmap.h:694:9: sparse:    int static [signed] [toplevel] bitmap_zero( ... )
   include/linux/bitmap.h:238:29: sparse: note: previously declared as:
   include/linux/bitmap.h:238:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] bitmap_zero( ... )
   include/linux/bitmap.h:696:9: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different signedness):
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:692:22: sparse: note: previously declared as:
   include/linux/bitmap.h:692:22: sparse:    unsigned int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:696:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: note: previously declared as:
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: sparse: symbol 'bit' redeclared with different type (different base types):
   include/linux/bitmap.h:696:9: sparse:    int [addressable] [toplevel] bit
   include/linux/bitmap.h:696:9: sparse: note: previously declared as:
   include/linux/bitmap.h:696:9: sparse:    incomplete type [addressable] [toplevel] bit
   include/linux/bitmap.h:705:48: sparse: sparse: undefined identifier 'rs'
   include/linux/bitmap.h:764:57: sparse: sparse: symbol 'pos' has multiple initializers (originally initialized at include/linux/list.h:1248)
   include/linux/bitmap.h:843:21: sparse: sparse: undefined identifier 'map'
   include/linux/bitmap.h:843:25: sparse: sparse: undefined identifier 'index'
   include/linux/bitmap.h:843:9: sparse: sparse: symbol 'value_low' redeclared with different type (different type sizes):
   include/linux/bitmap.h:843:9: sparse:    int [addressable] [toplevel] value_low
   include/linux/bitmap.h:835:23: sparse: note: previously declared as:
   include/linux/bitmap.h:835:23: sparse:    unsigned long [addressable] [toplevel] value_low
   include/linux/bitmap.h:844:22: sparse: sparse: undefined identifier 'map'
   include/linux/bitmap.h:844:26: sparse: sparse: undefined identifier 'index'
   include/linux/bitmap.h:844:39: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:844:9: sparse: sparse: symbol 'value_high' redeclared with different type (different type sizes):
   include/linux/bitmap.h:844:9: sparse:    int [addressable] [toplevel] value_high
   include/linux/bitmap.h:835:34: sparse: note: previously declared as:
   include/linux/bitmap.h:835:34: sparse:    unsigned long [addressable] [toplevel] value_high
   include/linux/bitmap.h:871:9: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bitmap.h:871:9: sparse:    int static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/bitmap.h:876:16: sparse: sparse: undefined identifier 'nbits'
   include/linux/bitmap.h:876:9: sparse: sparse: symbol 'mask' redeclared with different type (different type sizes):
   include/linux/bitmap.h:876:9: sparse:    int [addressable] [toplevel] mask
   include/linux/bitmap.h:870:23: sparse: note: previously declared as:
   include/linux/bitmap.h:870:23: sparse:    unsigned long [addressable] [toplevel] mask
   include/linux/bitmap.h:878:9: sparse: sparse: symbol 'offset' redeclared with different type (different type sizes):
   include/linux/bitmap.h:878:9: sparse:    int [addressable] [toplevel] offset
   include/linux/bitmap.h:868:23: sparse: note: previously declared as:
   include/linux/bitmap.h:868:23: sparse:    unsigned long [addressable] [toplevel] offset
   include/linux/bitmap.h:879:9: sparse: sparse: symbol 'space' redeclared with different type (different type sizes):
   include/linux/bitmap.h:879:9: sparse:    int [addressable] [toplevel] space
   include/linux/bitmap.h:869:23: sparse: note: previously declared as:
   include/linux/bitmap.h:869:23: sparse:    unsigned long [addressable] [toplevel] space
   include/linux/bitmap.h:880:24: sparse: sparse: undefined identifier 'nbits'
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/nodemask.h, include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, ...):
   include/linux/random.h:120:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/random.h:120:1: sparse:    int static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, ...):
   include/linux/nodemask.h:253:16: sparse: sparse: undefined identifier 'srcp'
   include/linux/nodemask.h:253:16: sparse: sparse: cannot dereference this type
   include/linux/nodemask.h:259:16: sparse: sparse: undefined identifier 'srcp'
   include/linux/nodemask.h:259:16: sparse: sparse: cannot dereference this type
   include/linux/nodemask.h:279:9: sparse: sparse: symbol '__node_set' redeclared with different type (different argument counts):
   include/linux/nodemask.h:279:9: sparse:    int static [signed] [toplevel] __node_set( ... )
   include/linux/nodemask.h:125:29: sparse: note: previously declared as:
   include/linux/nodemask.h:125:29: sparse:    void static inline [gnu_inline] [toplevel] [unused] __node_set( ... )
   include/linux/nodemask.h:296:16: sparse: sparse: undefined identifier 'maskp'
   include/linux/nodemask.h:296:16: sparse: sparse: cannot dereference this type
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/rseq_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/workqueue_types.h:18:26: sparse: sparse: symbol 'entry' redeclared with different type (different base types):
   include/linux/workqueue_types.h:18:26: sparse:    struct list_head [addressable] [toplevel] entry
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:551:9: sparse: note: previously declared as:
   include/linux/list.h:551:9: sparse:    int [addressable] [toplevel] entry
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:1275:41: sparse: sparse: symbol 'lockdep_recursion' redeclared with different type (different address spaces):
   include/linux/sched.h:1275:41: sparse:    unsigned int [addressable] [toplevel] lockdep_recursion
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/lockdep.h:571:1: sparse: note: previously declared as:
   include/linux/lockdep.h:571:1: sparse:    unsigned int extern [addressable] [noderef] [toplevel] __percpu lockdep_recursion
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
>> arch/powerpc/include/asm/processor.h:176:35: sparse: sparse: flexible array member 'hw_brk' is not last
   lib/raid/raid6/powerpc/altivec1.c:70:12: sparse: sparse: symbol 'p' redeclared with different type (different type sizes):
   lib/raid/raid6/powerpc/altivec1.c:70:12: sparse:    unsigned char [usertype] *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/bitops.h, include/linux/kernel.h, arch/powerpc/include/asm/page.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/bitops.h:181:23: sparse: note: previously declared as:
   arch/powerpc/include/asm/bitops.h:181:23: sparse:    unsigned long *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec1.c:76:14: sparse: sparse: undefined identifier 'disks'
   lib/raid/raid6/powerpc/altivec1.c:77:13: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec1.c:77:9: sparse: sparse: symbol 'p' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec1.c:77:9: sparse:    int [addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec1.c:70:12: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec1.c:70:12: sparse:    unsigned char [usertype] *[addressable] [toplevel] p
   lib/raid/raid6/powerpc/altivec1.c:78:13: sparse: sparse: undefined identifier 'dptr'
   lib/raid/raid6/powerpc/altivec1.c:78:9: sparse: sparse: symbol 'q' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec1.c:78:9: sparse:    int [addressable] [toplevel] q
   lib/raid/raid6/powerpc/altivec1.c:70:16: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec1.c:70:16: sparse:    unsigned char [usertype] *[addressable] [toplevel] q
   lib/raid/raid6/powerpc/altivec1.c:84:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec1.c:85:31: sparse: sparse: undefined identifier 'MASK'
   lib/raid/raid6/powerpc/altivec1.c:86:31: sparse: sparse: undefined identifier 'SHLBYTE'
   lib/raid/raid6/powerpc/altivec1.c:87:31: sparse: sparse: undefined identifier '__builtin_vec_and'
   lib/raid/raid6/powerpc/altivec1.c:87:25: sparse: sparse: symbol 'w20' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec1.c:85)
   lib/raid/raid6/powerpc/altivec1.c:88:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec1.c:88:25: sparse: sparse: symbol 'w10' has multiple initializers (originally initialized at lib/raid/raid6/powerpc/altivec1.c:86)
   lib/raid/raid6/powerpc/altivec1.c:89:31: sparse: sparse: undefined identifier '__builtin_vec_xor'
   lib/raid/raid6/powerpc/altivec1.c:92:17: sparse: sparse: symbol 'unative_t' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec1.c:92:17: sparse:    incomplete type *static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec1.c:74:9: sparse: note: previously declared as:
   lib/raid/raid6/powerpc/altivec1.c:74:9: sparse:    int static [toplevel] unative_t
   lib/raid/raid6/powerpc/altivec1.c:103:9: sparse: sparse: symbol 'disable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec1.c:103:9: sparse:    int static [signed] [toplevel] disable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:62:20: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:62:20: sparse:    void static inline [gnu_inline] [toplevel] [unused] disable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec1.c:112:16: sparse: sparse: undefined identifier 'cpu_has_feature'
   lib/raid/raid6/powerpc/altivec1.c:117:27: sparse: sparse: undefined identifier 'raid6_altivec1_gen_syndrome'

vim +/hw_brk +176 arch/powerpc/include/asm/processor.h

51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  132  
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  133  struct thread_struct {
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  134  	unsigned long	ksp;		/* Kernel stack pointer */
95791988fec645 arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-06-26  135  
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  136  #ifdef CONFIG_PPC64
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  137  	unsigned long	ksp_vsid;
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  138  #endif
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  139  	struct pt_regs	*regs;		/* Pointer to saved register state */
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  140  #ifdef CONFIG_BOOKE
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  141  	/* BookE base exception scratch space; align on cacheline */
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  142  	unsigned long	normsave[8] ____cacheline_aligned;
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  143  #endif
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  144  #ifdef CONFIG_PPC32
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  145  	void		*pgdir;		/* root of page-table tree */
0df977eafc792a arch/powerpc/include/asm/processor.h Christophe Leroy           2019-02-21  146  #ifdef CONFIG_PPC_RTAS
0df977eafc792a arch/powerpc/include/asm/processor.h Christophe Leroy           2019-02-21  147  	unsigned long	rtas_sp;	/* stack pointer for when in RTAS */
0df977eafc792a arch/powerpc/include/asm/processor.h Christophe Leroy           2019-02-21  148  #endif
a68c31fc01ef78 arch/powerpc/include/asm/processor.h Christophe Leroy           2019-03-11  149  #if defined(CONFIG_PPC_BOOK3S_32) && defined(CONFIG_PPC_KUAP)
a68c31fc01ef78 arch/powerpc/include/asm/processor.h Christophe Leroy           2019-03-11  150  	unsigned long	kuap;		/* opened segments for user access */
028474876f472c arch/powerpc/include/asm/processor.h Christophe Leroy           2019-12-21  151  #endif
028474876f472c arch/powerpc/include/asm/processor.h Christophe Leroy           2019-12-21  152  	unsigned long	srr0;
028474876f472c arch/powerpc/include/asm/processor.h Christophe Leroy           2019-12-21  153  	unsigned long	srr1;
028474876f472c arch/powerpc/include/asm/processor.h Christophe Leroy           2019-12-21  154  	unsigned long	dar;
028474876f472c arch/powerpc/include/asm/processor.h Christophe Leroy           2019-12-21  155  	unsigned long	dsisr;
232ca1eecafed8 arch/powerpc/include/asm/processor.h Christophe Leroy           2020-02-15  156  #ifdef CONFIG_PPC_BOOK3S_32
232ca1eecafed8 arch/powerpc/include/asm/processor.h Christophe Leroy           2020-02-15  157  	unsigned long	r0, r3, r4, r5, r6, r8, r9, r11;
232ca1eecafed8 arch/powerpc/include/asm/processor.h Christophe Leroy           2020-02-15  158  	unsigned long	lr, ctr;
70428da94c7ad6 arch/powerpc/include/asm/processor.h Christophe Leroy           2021-10-19  159  	unsigned long	sr0;
232ca1eecafed8 arch/powerpc/include/asm/processor.h Christophe Leroy           2020-02-15  160  #endif
7aa8dd67f15731 arch/powerpc/include/asm/processor.h Christophe Leroy           2021-03-12  161  #endif /* CONFIG_PPC32 */
002b27a51b364a arch/powerpc/include/asm/processor.h Michael Ellerman           2024-06-28  162  #if defined(CONFIG_BOOKE) && defined(CONFIG_PPC_KUAP)
43afcf8f010127 arch/powerpc/include/asm/processor.h Christophe Leroy           2021-10-19  163  	unsigned long	pid;	/* value written in PID reg. at interrupt exit */
43afcf8f010127 arch/powerpc/include/asm/processor.h Christophe Leroy           2021-10-19  164  #endif
95791988fec645 arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-06-26  165  	/* Debug Registers */
51ae8d4a2b9e4a arch/powerpc/include/asm/processor.h Bharat Bhushan             2013-07-04  166  	struct debug_reg debug;
b6254ced4da6cf arch/powerpc/include/asm/processor.h Christophe Leroy           2020-08-18  167  #ifdef CONFIG_PPC_FPU_REGS
de79f7b9f6f92e arch/powerpc/include/asm/processor.h Paul Mackerras             2013-09-10  168  	struct thread_fp_state	fp_state;
18461960cbf50b arch/powerpc/include/asm/processor.h Paul Mackerras             2013-09-10  169  	struct thread_fp_state	*fp_save_area;
b6254ced4da6cf arch/powerpc/include/asm/processor.h Christophe Leroy           2020-08-18  170  #endif
9f04b9e327c495 include/asm-powerpc/processor.h      Paul Mackerras             2005-10-10  171  	int		fpexc_mode;	/* floating-point exception mode */
e9370ae15dc2f8 include/asm-powerpc/processor.h      Paul Mackerras             2006-06-07  172  	unsigned int	align_ctl;	/* alignment handling control */
5aae8a53708025 arch/powerpc/include/asm/processor.h K.Prasad                   2010-06-15  173  #ifdef CONFIG_HAVE_HW_BREAKPOINT
a6ba44e8799230 arch/powerpc/include/asm/processor.h Ravi Bangoria              2020-05-14  174  	struct perf_event *ptrace_bps[HBP_NUM_MAX];
5aae8a53708025 arch/powerpc/include/asm/processor.h K.Prasad                   2010-06-15  175  #endif /* CONFIG_HAVE_HW_BREAKPOINT */
303e6a9ddcdc16 arch/powerpc/include/asm/processor.h Ravi Bangoria              2020-05-14 @176  	struct arch_hw_breakpoint hw_brk[HBP_NUM_MAX]; /* hardware breakpoint info */
41ab5266c36223 arch/powerpc/include/asm/processor.h Ananth N Mavinakayanahalli 2012-08-23  177  	unsigned long	trap_nr;	/* last trap # on this thread */
5434ae74629af5 arch/powerpc/include/asm/processor.h Nicholas Piggin            2018-09-15  178  	u8 load_slb;			/* Ages out SLB preload cache entries */
70fe3d980f5f14 arch/powerpc/include/asm/processor.h Cyril Bur                  2016-02-29  179  	u8 load_fp;
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  180  #ifdef CONFIG_ALTIVEC
70fe3d980f5f14 arch/powerpc/include/asm/processor.h Cyril Bur                  2016-02-29  181  	u8 load_vec;
de79f7b9f6f92e arch/powerpc/include/asm/processor.h Paul Mackerras             2013-09-10  182  	struct thread_vr_state vr_state;
18461960cbf50b arch/powerpc/include/asm/processor.h Paul Mackerras             2013-09-10  183  	struct thread_vr_state *vr_save_area;
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  184  	unsigned long	vrsave;
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  185  	int		used_vr;	/* set if process has used altivec */
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  186  #endif /* CONFIG_ALTIVEC */
c6e6771b87d4e3 include/asm-powerpc/processor.h      Michael Neuling            2008-06-25  187  #ifdef CONFIG_VSX
c6e6771b87d4e3 include/asm-powerpc/processor.h      Michael Neuling            2008-06-25  188  	/* VSR status */
71528d8bd7a8aa arch/powerpc/include/asm/processor.h Simon Guo                  2016-03-25  189  	int		used_vsr;	/* set if process has used VSX */
c6e6771b87d4e3 include/asm-powerpc/processor.h      Michael Neuling            2008-06-25  190  #endif /* CONFIG_VSX */
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  191  #ifdef CONFIG_SPE
62ea67e31981bc arch/powerpc/include/asm/processor.h Kees Cook                  2021-11-18  192  	struct_group(spe,
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  193  		unsigned long	evr[32];	/* upper 32-bits of SPE regs */
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  194  		u64		acc;		/* Accumulator */
62ea67e31981bc arch/powerpc/include/asm/processor.h Kees Cook                  2021-11-18  195  	);
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  196  	unsigned long	spefscr;	/* SPE & eFP status */
640e922501103a arch/powerpc/include/asm/processor.h Joseph Myers               2013-12-10  197  	unsigned long	spefscr_last;	/* SPEFSCR value on last prctl
640e922501103a arch/powerpc/include/asm/processor.h Joseph Myers               2013-12-10  198  					   call or trap return */
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  199  	int		used_spe;	/* set if process has used spe */
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  200  #endif /* CONFIG_SPE */
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  201  #ifdef CONFIG_PPC_TRANSACTIONAL_MEM
5d176f751ee3c6 arch/powerpc/include/asm/processor.h Cyril Bur                  2016-09-14  202  	u8	load_tm;
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  203  	u64		tm_tfhar;	/* Transaction fail handler addr */
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  204  	u64		tm_texasr;	/* Transaction exception & summary */
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  205  	u64		tm_tfiar;	/* Transaction fail instr address reg */
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  206  	struct pt_regs	ckpt_regs;	/* Checkpointed registers */
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  207  
28e61cc466d8da arch/powerpc/include/asm/processor.h Michael Neuling            2013-08-09  208  	unsigned long	tm_tar;
28e61cc466d8da arch/powerpc/include/asm/processor.h Michael Neuling            2013-08-09  209  	unsigned long	tm_ppr;
28e61cc466d8da arch/powerpc/include/asm/processor.h Michael Neuling            2013-08-09  210  	unsigned long	tm_dscr;
d0ffdee8ff01fb arch/powerpc/include/asm/processor.h Gustavo Romero             2020-09-19  211  	unsigned long   tm_amr;
28e61cc466d8da arch/powerpc/include/asm/processor.h Michael Neuling            2013-08-09  212  
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  213  	/*
dc3106690b2030 arch/powerpc/include/asm/processor.h Cyril Bur                  2016-09-23  214  	 * Checkpointed FP and VSX 0-31 register set.
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  215  	 *
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  216  	 * When a transaction is active/signalled/scheduled etc., *regs is the
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  217  	 * most recent set of/speculated GPRs with ckpt_regs being the older
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  218  	 * checkpointed regs to which we roll back if transaction aborts.
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  219  	 *
dc3106690b2030 arch/powerpc/include/asm/processor.h Cyril Bur                  2016-09-23  220  	 * These are analogous to how ckpt_regs and pt_regs work
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  221  	 */
000ec280e3dd5c arch/powerpc/include/asm/processor.h Cyril Bur                  2016-09-23  222  	struct thread_fp_state ckfp_state; /* Checkpointed FP state */
000ec280e3dd5c arch/powerpc/include/asm/processor.h Cyril Bur                  2016-09-23  223  	struct thread_vr_state ckvr_state; /* Checkpointed VR state */
000ec280e3dd5c arch/powerpc/include/asm/processor.h Cyril Bur                  2016-09-23  224  	unsigned long	ckvrsave; /* Checkpointed VRSAVE */
f4c3aff2230bfe arch/powerpc/include/asm/processor.h Michael Neuling            2013-02-13  225  #endif /* CONFIG_PPC_TRANSACTIONAL_MEM */
97e492558f423d arch/powerpc/include/asm/processor.h Alexander Graf             2010-04-16  226  #ifdef CONFIG_KVM_BOOK3S_32_HANDLER
97e492558f423d arch/powerpc/include/asm/processor.h Alexander Graf             2010-04-16  227  	void*		kvm_shadow_vcpu; /* KVM internal data */
97e492558f423d arch/powerpc/include/asm/processor.h Alexander Graf             2010-04-16  228  #endif /* CONFIG_KVM_BOOK3S_32_HANDLER */
d30f6e480055e5 arch/powerpc/include/asm/processor.h Scott Wood                 2011-12-20  229  #if defined(CONFIG_KVM) && defined(CONFIG_BOOKE)
d30f6e480055e5 arch/powerpc/include/asm/processor.h Scott Wood                 2011-12-20  230  	struct kvm_vcpu	*kvm_vcpu;
d30f6e480055e5 arch/powerpc/include/asm/processor.h Scott Wood                 2011-12-20  231  #endif
efcac6589a277c arch/powerpc/include/asm/processor.h Alexey Kardashevskiy       2011-03-02  232  #ifdef CONFIG_PPC64
efcac6589a277c arch/powerpc/include/asm/processor.h Alexey Kardashevskiy       2011-03-02  233  	unsigned long	dscr;
152d523e6307c7 arch/powerpc/include/asm/processor.h Anton Blanchard            2015-10-29  234  	unsigned long	fscr;
d3cb06e0cdc984 arch/powerpc/include/asm/processor.h Anshuman Khandual          2015-05-21  235  	/*
d3cb06e0cdc984 arch/powerpc/include/asm/processor.h Anshuman Khandual          2015-05-21  236  	 * This member element dscr_inherit indicates that the process
d3cb06e0cdc984 arch/powerpc/include/asm/processor.h Anshuman Khandual          2015-05-21  237  	 * has explicitly attempted and changed the DSCR register value
d3cb06e0cdc984 arch/powerpc/include/asm/processor.h Anshuman Khandual          2015-05-21  238  	 * for itself. Hence kernel wont use the default CPU DSCR value
d3cb06e0cdc984 arch/powerpc/include/asm/processor.h Anshuman Khandual          2015-05-21  239  	 * contained in the PACA structure anymore during process context
d3cb06e0cdc984 arch/powerpc/include/asm/processor.h Anshuman Khandual          2015-05-21  240  	 * switch. Once this variable is set, this behaviour will also be
d3cb06e0cdc984 arch/powerpc/include/asm/processor.h Anshuman Khandual          2015-05-21  241  	 * inherited to all the children of this process from that point
d3cb06e0cdc984 arch/powerpc/include/asm/processor.h Anshuman Khandual          2015-05-21  242  	 * onwards.
d3cb06e0cdc984 arch/powerpc/include/asm/processor.h Anshuman Khandual          2015-05-21  243  	 */
efcac6589a277c arch/powerpc/include/asm/processor.h Alexey Kardashevskiy       2011-03-02  244  	int		dscr_inherit;
ec233ede4c8654 arch/powerpc/include/asm/processor.h Sukadev Bhattiprolu        2017-11-07  245  	unsigned long	tidr;
efcac6589a277c arch/powerpc/include/asm/processor.h Alexey Kardashevskiy       2011-03-02  246  #endif
2468dcf641e4f3 arch/powerpc/include/asm/processor.h Ian Munsie                 2013-02-07  247  #ifdef CONFIG_PPC_BOOK3S_64
2468dcf641e4f3 arch/powerpc/include/asm/processor.h Ian Munsie                 2013-02-07  248  	unsigned long	tar;
9353374b8e1585 arch/powerpc/include/asm/processor.h Michael Ellerman           2013-04-30  249  	unsigned long	ebbrr;
9353374b8e1585 arch/powerpc/include/asm/processor.h Michael Ellerman           2013-04-30  250  	unsigned long	ebbhr;
9353374b8e1585 arch/powerpc/include/asm/processor.h Michael Ellerman           2013-04-30  251  	unsigned long	bescr;
59affcd3e460b9 arch/powerpc/include/asm/processor.h Michael Ellerman           2013-05-21  252  	unsigned long	siar;
59affcd3e460b9 arch/powerpc/include/asm/processor.h Michael Ellerman           2013-05-21  253  	unsigned long	sdar;
59affcd3e460b9 arch/powerpc/include/asm/processor.h Michael Ellerman           2013-05-21  254  	unsigned long	sier;
59affcd3e460b9 arch/powerpc/include/asm/processor.h Michael Ellerman           2013-05-21  255  	unsigned long	mmcr2;
330a1eb7775ba8 arch/powerpc/include/asm/processor.h Michael Ellerman           2013-06-28  256  	unsigned 	mmcr0;
9d2a4d71332cfd arch/powerpc/include/asm/processor.h Sukadev Bhattiprolu        2017-11-07  257  
330a1eb7775ba8 arch/powerpc/include/asm/processor.h Michael Ellerman           2013-06-28  258  	unsigned 	used_ebb;
c718547e4a92d7 arch/powerpc/include/asm/processor.h Madhavan Srinivasan        2020-07-17  259  	unsigned long   mmcr3;
c718547e4a92d7 arch/powerpc/include/asm/processor.h Madhavan Srinivasan        2020-07-17  260  	unsigned long   sier2;
c718547e4a92d7 arch/powerpc/include/asm/processor.h Madhavan Srinivasan        2020-07-17  261  	unsigned long   sier3;
be98fcf7c10dea arch/powerpc/include/asm/processor.h Benjamin Gray              2023-06-19  262  	unsigned long	hashkeyr;
75171f06c4507c arch/powerpc/include/asm/processor.h Benjamin Gray              2024-04-17  263  	unsigned long	dexcr;
bbd99922d0f451 arch/powerpc/include/asm/processor.h Benjamin Gray              2024-04-17  264  	unsigned long	dexcr_onexec;	/* Reset value to load on exec */
2468dcf641e4f3 arch/powerpc/include/asm/processor.h Ian Munsie                 2013-02-07  265  #endif
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  266  };
^1da177e4c3f41 include/asm-ppc/processor.h          Linus Torvalds             2005-04-16  267  

:::::: The code at line 176 was first introduced by commit
:::::: 303e6a9ddcdc168e92253c78cdb4bbe1e10d78b3 powerpc/watchpoint: Convert thread_struct->hw_brk to an array

:::::: TO: Ravi Bangoria <ravi.bangoria@linux.ibm.com>
:::::: CC: Michael Ellerman <mpe@ellerman.id.au>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
