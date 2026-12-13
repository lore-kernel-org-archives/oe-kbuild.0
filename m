Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168088;
	b=QdVtIWabP6e9fUS7OVjvJMIXFRblgW2v1SbgooibqfE28UhsaDK35sjRhJrfbFzyC1Rp
	 Avhb9kwF/zSX0IzZTOlYFvZHTUXFM8qZoKXFACacDs1Oy8pZcuXJ2M9qMIMIMyOKYn+n/
	 eSFDE97l+BUnkG4d29JeK4XYNGzQftXgSN/N2/GRWEh7AH0ZKMDY2pisCgDliuEhej0vZ
	 I0rfpnYkgNqz3ix/J9LxEge9vae+ktJbUHxXStYaV+latNQ0KkSxwCpUgtP0yT9vEL+AV
	 efW8eW5N82Nz/z+rcrZcEqp23P5mJCuIJWKWSZ2vvQohwW0YoNTt0VX47scMM96P5RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168088;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8/lg8mrmRVUGNxyhwfQgi1bm+DJYkIQizRWsGG9GFd0=;
	b=s9Gm2PmduBEEkl2LVkzdY0bjnUbYk3cg4eiOrJvzH5d698Y64D0HXNNxFd6PkBuP1OO6
	 1rXAzCTj62/FzkfzBGulIGlSSF+OZe+9NJrcuGH6NMcpRtQE48ecB7plhhOYtshRae11c
	 6DqHFqf9mUkwTWdP0zRrVMN4Nk70dutdd+4zQC/zJ3LooRpr+vqKLV3oBDXMcIM50LvAm
	 LmzGSZwIgQE3yKItVtcchBASVKLKMiS9arLkmXhnzJLViuEMefjWuELbCJXde2dwkNPZW
	 v4NCKD8HWaM2hbY+vY2yv93YJJgI4wndr9dvhCw5+wJ+BWlLOJVmqJmzVd0CW3U+46A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="k080/KTV";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AA1606A329
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 13:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AA1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k080/KTV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797168087; x=1828704087;
  h=date:from:to:cc:subject:message-id;
  bh=8/lg8mrmRVUGNxyhwfQgi1bm+DJYkIQizRWsGG9GFd0=;
  b=k080/KTVoiiWbohCWhNDfLJSZxhLKIstuXV4Ty8yXtszIVCkib5xHaXa
   HKO0I/BN4htepDeYV/GGfveV3hBU8/3IVrJW8qdS1nvOAcpD2qj+g0NXn
   TDnC68C0lILUYMA1bdSeP97gXCgASTlTJAq4UwCmC6va1b9ezLg3XzSfF
   LR8E+LPxZShzbOZUUpsk02t4KXK3QDR20GIPXjNZ9wUOY0Z8yuhUBFH3W
   LNOpTfOf/eRRpTFZtp/wpDdiWNeydQijesh2qQZ19NopGjBLIgw+lkFub
   bmSr/rouEIS7gT99CCsZKKA8Tu7ehqciyjfDBy8QU913zspO1USLY/Hdd
   g==;
X-CSE-ConnectionGUID: LHnaEZIpRwqXqWEJDl0nWQ==
X-CSE-MsgGUID: yNMvec3sQV+96Xbk6jlYmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6098767"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6098767"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:21:26 -0800
X-CSE-ConnectionGUID: IPCWiKhgSYCOOzsnRGmhkg==
X-CSE-MsgGUID: 6Pt5YOCxREmHl6kyYx5f5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16562408"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 13 Dec 2026 05:21:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcjVz-000000002YF-0MXQ;
	Sun, 13 Dec 2026 13:21:23 +0000
Date: Sun, 13 Dec 2026 14:20:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/spinlock.h:631:1: sparse: sparse: initializer
 for incomplete type
Message-ID: <20261213141812.UGwwPX2b-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: include/linux/spinlock.h:631:1: sparse: sparse: initializer for incomplete type"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Christoph Hellwig <hch@lst.de>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
commit: 769d603fc44f896e7f61de7f0cdb8b78d46bc8c8 raid6: hide internals
date:   7 months ago
:::::: branch date: 11 hours ago
:::::: commit date: 7 months ago
config: powerpc64-randconfig-r2301-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213141812.UGwwPX2b-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213141812.UGwwPX2b-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 769d603fc44f ("raid6: hide internals")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213141812.UGwwPX2b-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/mutex_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/osq_lock.h:28:8: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/osq_lock.h:28:8: sparse:    int extern static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/mutex_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/osq_lock.h:31:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/osq_lock.h:31:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:209:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:209:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:226:17: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:226:17: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec8.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:238:17: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:238:17: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec8.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:345:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:345:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:370:21: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:370:21: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec8.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:402:8: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:402:8: sparse:    int extern static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/bottom_half.h:39:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bottom_half.h:39:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:73:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/list.h:73:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:114:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/list.h:114:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/bitmap.h:329:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bitmap.h:329:1: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, ...):
   include/linux/nodemask.h:153:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/nodemask.h:153:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/numa.h:10:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/numa.h:10:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/cpumask.h:647:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:647:1: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/cpumask.h:1229:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:1229:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:557:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:578:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:626:1: sparse: sparse: strange non-value function or array
>> include/linux/spinlock.h:631:1: sparse: sparse: initializer for incomplete type
   lib/raid/raid6/powerpc/altivec8.c:176:9: sparse: sparse: symbol 'enable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec8.c:176:9: sparse:    int extern [addressable] [signed] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec8.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse:    void extern [addressable] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:1228:41: sparse: sparse: storage size of 'alloc_lock' isn't known
   include/linux/sched.h:1615:41: sparse: sparse: storage size of 'kretprobe_instances' isn't known
   include/linux/sched.h:1618:41: sparse: sparse: storage size of 'rethooks' isn't known
--
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/mutex_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/osq_lock.h:28:8: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/osq_lock.h:28:8: sparse:    int extern static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/mutex_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/osq_lock.h:31:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/osq_lock.h:31:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:209:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:209:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:226:17: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:226:17: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:238:17: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:238:17: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:345:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:345:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:370:21: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:370:21: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:402:8: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:402:8: sparse:    int extern static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/bottom_half.h:39:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bottom_half.h:39:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:73:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/list.h:73:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:114:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/list.h:114:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/bitmap.h:329:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bitmap.h:329:1: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, ...):
   include/linux/nodemask.h:153:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/nodemask.h:153:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/numa.h:10:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/numa.h:10:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/cpumask.h:647:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:647:1: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/cpumask.h:1229:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:1229:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:557:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:578:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:626:1: sparse: sparse: strange non-value function or array
>> include/linux/spinlock.h:631:1: sparse: sparse: initializer for incomplete type
   lib/raid/raid6/powerpc/altivec1.c:99:9: sparse: sparse: symbol 'enable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec1.c:99:9: sparse:    int extern [addressable] [signed] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse:    void extern [addressable] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:1228:41: sparse: sparse: storage size of 'alloc_lock' isn't known
   include/linux/sched.h:1615:41: sparse: sparse: storage size of 'kretprobe_instances' isn't known
   include/linux/sched.h:1618:41: sparse: sparse: storage size of 'rethooks' isn't known
--
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/mutex_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/osq_lock.h:28:8: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/osq_lock.h:28:8: sparse:    int extern static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/mutex_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/osq_lock.h:31:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/osq_lock.h:31:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:209:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:209:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:226:17: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:226:17: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:238:17: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:238:17: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:345:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:345:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:370:21: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:370:21: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:402:8: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:402:8: sparse:    int extern static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/bottom_half.h:39:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bottom_half.h:39:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:73:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/list.h:73:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:114:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/list.h:114:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/bitmap.h:329:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bitmap.h:329:1: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, ...):
   include/linux/nodemask.h:153:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/nodemask.h:153:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/numa.h:10:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/numa.h:10:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/cpumask.h:647:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:647:1: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/cpumask.h:1229:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:1229:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:557:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:578:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:626:1: sparse: sparse: strange non-value function or array
>> include/linux/spinlock.h:631:1: sparse: sparse: initializer for incomplete type
   lib/raid/raid6/powerpc/altivec2.c:110:9: sparse: sparse: symbol 'enable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec2.c:110:9: sparse:    int extern [addressable] [signed] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse:    void extern [addressable] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:1228:41: sparse: sparse: storage size of 'alloc_lock' isn't known
   include/linux/sched.h:1615:41: sparse: sparse: storage size of 'kretprobe_instances' isn't known
   include/linux/sched.h:1618:41: sparse: sparse: storage size of 'rethooks' isn't known
--
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/mutex_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/osq_lock.h:28:8: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/osq_lock.h:28:8: sparse:    int extern static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/mutex_types.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/osq_lock.h:31:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/osq_lock.h:31:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:209:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:209:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:226:17: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:226:17: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:238:17: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:238:17: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:345:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:345:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:370:21: sparse: sparse: symbol '__builtin_expect' redeclared with different type (different argument counts):
   arch/powerpc/include/asm/hw_irq.h:370:21: sparse:    int extern [addressable] [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file:
   builtin:0:0: sparse: note: previously declared as:
   builtin:0:0: sparse:    long [signed] [toplevel] __builtin_expect( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/irqflags.h, include/linux/irqflags.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   arch/powerpc/include/asm/hw_irq.h:402:8: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   arch/powerpc/include/asm/hw_irq.h:402:8: sparse:    int extern static [toplevel] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/bottom_half.h:39:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bottom_half.h:39:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:73:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/list.h:73:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/list.h:114:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/list.h:114:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/bitmap.h:329:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/bitmap.h:329:1: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/numa.h, include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, ...):
   include/linux/nodemask.h:153:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/nodemask.h:153:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/cpumask.h, include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, ...):
   include/linux/numa.h:10:15: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/numa.h:10:15: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/cpumask.h:647:1: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:647:1: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/smp.h, include/linux/lockdep.h, include/linux/spinlock.h, include/linux/sched.h, ...):
   include/linux/cpumask.h:1229:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:1229:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/spinlock.h:557:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:578:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:626:1: sparse: sparse: strange non-value function or array
>> include/linux/spinlock.h:631:1: sparse: sparse: initializer for incomplete type
   lib/raid/raid6/powerpc/altivec4.c:132:9: sparse: sparse: symbol 'enable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:132:9: sparse:    int extern [addressable] [signed] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse:    void extern [addressable] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
   include/linux/sched.h:1228:41: sparse: sparse: storage size of 'alloc_lock' isn't known
   include/linux/sched.h:1615:41: sparse: sparse: storage size of 'kretprobe_instances' isn't known
   include/linux/sched.h:1618:41: sparse: sparse: storage size of 'rethooks' isn't known

vim +631 include/linux/spinlock.h

54da6a0924311c7c Peter Zijlstra    2023-05-26  556  
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17 @557  DEFINE_LOCK_GUARD_1_COND(raw_spinlock_irq, _try, raw_spin_trylock_irq(_T->lock))
f16a802d402d735a Marco Elver       2025-12-19  558  DECLARE_LOCK_GUARD_1_ATTRS(raw_spinlock_irq_try, __acquires(_T), __releases(*(raw_spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  559  #define class_raw_spinlock_irq_try_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(raw_spinlock_irq_try, _T)
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  560  
d6104733178293b4 Christian Marangi 2025-01-14  561  DEFINE_LOCK_GUARD_1(raw_spinlock_bh, raw_spinlock_t,
d6104733178293b4 Christian Marangi 2025-01-14  562  		    raw_spin_lock_bh(_T->lock),
d6104733178293b4 Christian Marangi 2025-01-14  563  		    raw_spin_unlock_bh(_T->lock))
f16a802d402d735a Marco Elver       2025-12-19  564  DECLARE_LOCK_GUARD_1_ATTRS(raw_spinlock_bh, __acquires(_T), __releases(*(raw_spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  565  #define class_raw_spinlock_bh_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(raw_spinlock_bh, _T)
d6104733178293b4 Christian Marangi 2025-01-14  566  
d6104733178293b4 Christian Marangi 2025-01-14  567  DEFINE_LOCK_GUARD_1_COND(raw_spinlock_bh, _try, raw_spin_trylock_bh(_T->lock))
f16a802d402d735a Marco Elver       2025-12-19  568  DECLARE_LOCK_GUARD_1_ATTRS(raw_spinlock_bh_try, __acquires(_T), __releases(*(raw_spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  569  #define class_raw_spinlock_bh_try_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(raw_spinlock_bh_try, _T)
d6104733178293b4 Christian Marangi 2025-01-14  570  
54da6a0924311c7c Peter Zijlstra    2023-05-26  571  DEFINE_LOCK_GUARD_1(raw_spinlock_irqsave, raw_spinlock_t,
54da6a0924311c7c Peter Zijlstra    2023-05-26  572  		    raw_spin_lock_irqsave(_T->lock, _T->flags),
54da6a0924311c7c Peter Zijlstra    2023-05-26  573  		    raw_spin_unlock_irqrestore(_T->lock, _T->flags),
54da6a0924311c7c Peter Zijlstra    2023-05-26  574  		    unsigned long flags)
f16a802d402d735a Marco Elver       2025-12-19  575  DECLARE_LOCK_GUARD_1_ATTRS(raw_spinlock_irqsave, __acquires(_T), __releases(*(raw_spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  576  #define class_raw_spinlock_irqsave_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(raw_spinlock_irqsave, _T)
54da6a0924311c7c Peter Zijlstra    2023-05-26  577  
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  578  DEFINE_LOCK_GUARD_1_COND(raw_spinlock_irqsave, _try,
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  579  			 raw_spin_trylock_irqsave(_T->lock, _T->flags))
f16a802d402d735a Marco Elver       2025-12-19  580  DECLARE_LOCK_GUARD_1_ATTRS(raw_spinlock_irqsave_try, __acquires(_T), __releases(*(raw_spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  581  #define class_raw_spinlock_irqsave_try_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(raw_spinlock_irqsave_try, _T)
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  582  
d084a73714f818ce Marco Elver       2026-01-19  583  DEFINE_LOCK_GUARD_1(raw_spinlock_init, raw_spinlock_t, raw_spin_lock_init(_T->lock), /* */)
d084a73714f818ce Marco Elver       2026-01-19  584  DECLARE_LOCK_GUARD_1_ATTRS(raw_spinlock_init, __acquires(_T), __releases(*(raw_spinlock_t **)_T))
d084a73714f818ce Marco Elver       2026-01-19  585  #define class_raw_spinlock_init_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(raw_spinlock_init, _T)
d084a73714f818ce Marco Elver       2026-01-19  586  
54da6a0924311c7c Peter Zijlstra    2023-05-26  587  DEFINE_LOCK_GUARD_1(spinlock, spinlock_t,
54da6a0924311c7c Peter Zijlstra    2023-05-26  588  		    spin_lock(_T->lock),
54da6a0924311c7c Peter Zijlstra    2023-05-26  589  		    spin_unlock(_T->lock))
f16a802d402d735a Marco Elver       2025-12-19  590  DECLARE_LOCK_GUARD_1_ATTRS(spinlock, __acquires(_T), __releases(*(spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  591  #define class_spinlock_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(spinlock, _T)
54da6a0924311c7c Peter Zijlstra    2023-05-26  592  
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  593  DEFINE_LOCK_GUARD_1_COND(spinlock, _try, spin_trylock(_T->lock))
f16a802d402d735a Marco Elver       2025-12-19  594  DECLARE_LOCK_GUARD_1_ATTRS(spinlock_try, __acquires(_T), __releases(*(spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  595  #define class_spinlock_try_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(spinlock_try, _T)
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  596  
54da6a0924311c7c Peter Zijlstra    2023-05-26  597  DEFINE_LOCK_GUARD_1(spinlock_irq, spinlock_t,
54da6a0924311c7c Peter Zijlstra    2023-05-26  598  		    spin_lock_irq(_T->lock),
54da6a0924311c7c Peter Zijlstra    2023-05-26  599  		    spin_unlock_irq(_T->lock))
f16a802d402d735a Marco Elver       2025-12-19  600  DECLARE_LOCK_GUARD_1_ATTRS(spinlock_irq, __acquires(_T), __releases(*(spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  601  #define class_spinlock_irq_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(spinlock_irq, _T)
54da6a0924311c7c Peter Zijlstra    2023-05-26  602  
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  603  DEFINE_LOCK_GUARD_1_COND(spinlock_irq, _try,
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  604  			 spin_trylock_irq(_T->lock))
f16a802d402d735a Marco Elver       2025-12-19  605  DECLARE_LOCK_GUARD_1_ATTRS(spinlock_irq_try, __acquires(_T), __releases(*(spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  606  #define class_spinlock_irq_try_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(spinlock_irq_try, _T)
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  607  
d6104733178293b4 Christian Marangi 2025-01-14  608  DEFINE_LOCK_GUARD_1(spinlock_bh, spinlock_t,
d6104733178293b4 Christian Marangi 2025-01-14  609  		    spin_lock_bh(_T->lock),
d6104733178293b4 Christian Marangi 2025-01-14  610  		    spin_unlock_bh(_T->lock))
f16a802d402d735a Marco Elver       2025-12-19  611  DECLARE_LOCK_GUARD_1_ATTRS(spinlock_bh, __acquires(_T), __releases(*(spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  612  #define class_spinlock_bh_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(spinlock_bh, _T)
d6104733178293b4 Christian Marangi 2025-01-14  613  
d6104733178293b4 Christian Marangi 2025-01-14  614  DEFINE_LOCK_GUARD_1_COND(spinlock_bh, _try,
d6104733178293b4 Christian Marangi 2025-01-14  615  			 spin_trylock_bh(_T->lock))
f16a802d402d735a Marco Elver       2025-12-19  616  DECLARE_LOCK_GUARD_1_ATTRS(spinlock_bh_try, __acquires(_T), __releases(*(spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  617  #define class_spinlock_bh_try_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(spinlock_bh_try, _T)
d6104733178293b4 Christian Marangi 2025-01-14  618  
54da6a0924311c7c Peter Zijlstra    2023-05-26  619  DEFINE_LOCK_GUARD_1(spinlock_irqsave, spinlock_t,
54da6a0924311c7c Peter Zijlstra    2023-05-26  620  		    spin_lock_irqsave(_T->lock, _T->flags),
54da6a0924311c7c Peter Zijlstra    2023-05-26  621  		    spin_unlock_irqrestore(_T->lock, _T->flags),
54da6a0924311c7c Peter Zijlstra    2023-05-26  622  		    unsigned long flags)
f16a802d402d735a Marco Elver       2025-12-19  623  DECLARE_LOCK_GUARD_1_ATTRS(spinlock_irqsave, __acquires(_T), __releases(*(spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  624  #define class_spinlock_irqsave_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(spinlock_irqsave, _T)
54da6a0924311c7c Peter Zijlstra    2023-05-26  625  
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  626  DEFINE_LOCK_GUARD_1_COND(spinlock_irqsave, _try,
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  627  			 spin_trylock_irqsave(_T->lock, _T->flags))
f16a802d402d735a Marco Elver       2025-12-19  628  DECLARE_LOCK_GUARD_1_ATTRS(spinlock_irqsave_try, __acquires(_T), __releases(*(spinlock_t **)_T))
f16a802d402d735a Marco Elver       2025-12-19  629  #define class_spinlock_irqsave_try_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(spinlock_irqsave_try, _T)
e4ab322fbaaaf84b Peter Zijlstra    2023-09-17  630  
d084a73714f818ce Marco Elver       2026-01-19 @631  DEFINE_LOCK_GUARD_1(spinlock_init, spinlock_t, spin_lock_init(_T->lock), /* */)
d084a73714f818ce Marco Elver       2026-01-19  632  DECLARE_LOCK_GUARD_1_ATTRS(spinlock_init, __acquires(_T), __releases(*(spinlock_t **)_T))
d084a73714f818ce Marco Elver       2026-01-19  633  #define class_spinlock_init_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(spinlock_init, _T)
d084a73714f818ce Marco Elver       2026-01-19  634  

:::::: The code at line 631 was first introduced by commit
:::::: d084a73714f818ce509022e1aa9483cabf797c16 compiler-context-analysis: Introduce scoped init guards

:::::: TO: Marco Elver <elver@google.com>
:::::: CC: Peter Zijlstra <peterz@infradead.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
