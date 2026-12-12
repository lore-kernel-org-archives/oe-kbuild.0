Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112809;
	b=l75XPcOGOAIYZ1IDa296TmftrS1syFv9kR5Go8LD9zSefdCT8NTLYavEwNB1OPmlPEkX
	 dBSa1T/uQ6disS9s2YGD0X6C6vCerrJXWFZo+ceDKf7aIsBGd0wQlQctnk4YBE8WOPN/1
	 pIgjzPJvnrR2RYVkaRRiLAY/jVH+iHz1Xh3rY70u0UOgppSFSxM811YKM8BFkSKXK8C2k
	 iigmzPuabBr4A7M5geztLBLNNsD4nAUao8v/OHzWkdAmgAm9yvD5/whBeJhBvZXtVidjK
	 PaU8hKJRJCukXLLcNsovJLt9xGYLCQdtSokeR79Xunt1UYL3UI4+G40tBLOwGZkn+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112809;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eEWc3pRyxrervo9mOHg+hTE7PVVCoVZUQCypKlSj5JU=;
	b=QYtukdnfJWbJ4hQUJCYZfb8/kh47xfSewOIfSX+wh0EGnvNpV0ajnL4ikDlFuUsq+2cd
	 IDVcoUorkCai1Gx7NEg8mzqoZVfjtA0KoJJ6yJykRiZ+AkA43/KlMCXQrSfwfJtfGFp89
	 Z5+SbleaNoLrs+GECgaSRf3Co3hnbh3tzuMoy9X/wDY/2IZWJsaSvOCTbkY4fWe9FUmjE
	 jI8y4G+RRsCCFP0EbaFX0nKnJc6q90Pt7spc3+RWe+R3Rm/6XHfz3Tx5obWmwoxCDIKjd
	 w2NweqL5mmNV794IrrQvr3U/Z+btsKOZptC08k+Or+t/2/kaC7Rw5KkPw7wf6Xc5GPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GNs4fEZp;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBA2606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 22:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GNs4fEZp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797112806; x=1828648806;
  h=date:from:to:cc:subject:message-id;
  bh=1NkSrah1be8cobFGLN3qLKT7Rw6onDsAEzJnG8icW4U=;
  b=GNs4fEZpGoEzcRmnSs6Tb0ayQta1FpLsoyEkRE00D5NHM/j+juObAezx
   aHijHbOlOwQ4egZFLZC2ZPq3jFoyeenTrj6NXQ5RP7g9mTUyfghUVg6bd
   8n3QKO7Xrq2dcAC6IuRM3XZN3+ZgYnj+NSut6ho4VelJDohazKdUqXkHw
   39iHJe8kaoB5PppJxqmbgeGtP6Vb+YwTLaE8GM91JT0NLOKg/Uf5uii7b
   OP6PG5Q+kLc+2OwYch02Sg04DKxhs9HqD/JUoMgqBaKiQp+DdjMsA8boE
   eCghb89Dx6IBHW74ACxQy8MAafdg5VdW5QUSGac7nKx96MOHSaF5XKFeM
   g==;
X-CSE-ConnectionGUID: T1PNW4HOQTivSQpxc7X19w==
X-CSE-MsgGUID: D8GEayqOSI+OY4dBz+jnWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="920963"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="920963"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 14:00:05 -0800
X-CSE-ConnectionGUID: +t8h3vQRTHqiFZbvn8nJxw==
X-CSE-MsgGUID: lSgZrnTnSg2nTAaqeCnesA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16235572"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 12 Dec 2026 14:00:04 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcV8M-000000002Ez-1QoN;
	Sat, 12 Dec 2026 22:00:02 +0000
Date: Sat, 12 Dec 2026 22:59:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/spinlock.h:557:1: sparse: sparse: strange
 non-value function or array
Message-ID: <20261212225710.N5iWUjTj-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: include/linux/spinlock.h:557:1: sparse: sparse: strange non-value function or array"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Christoph Hellwig <hch@lst.de>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   368c8aaaef5e76664339c54d364cd65e0a1970b0
commit: 769d603fc44f896e7f61de7f0cdb8b78d46bc8c8 raid6: hide internals
date:   7 months ago
:::::: branch date: 5 hours ago
:::::: commit date: 7 months ago
config: powerpc64-randconfig-r2308-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212225710.N5iWUjTj-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212225710.N5iWUjTj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 769d603fc44f ("raid6: hide internals")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212225710.N5iWUjTj-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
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
   include/linux/cpumask.h:1267:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:1267:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> include/linux/spinlock.h:557:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:578:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:626:1: sparse: sparse: strange non-value function or array
   lib/raid/raid6/powerpc/altivec8.c:176:9: sparse: sparse: symbol 'enable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec8.c:176:9: sparse:    int extern [addressable] [signed] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec8.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse:    void extern [addressable] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
>> include/linux/sched.h:1228:41: sparse: sparse: storage size of 'alloc_lock' isn't known
>> include/linux/sched.h:1615:41: sparse: sparse: storage size of 'kretprobe_instances' isn't known
>> include/linux/sched.h:1618:41: sparse: sparse: storage size of 'rethooks' isn't known
--
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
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
   include/linux/cpumask.h:1267:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:1267:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> include/linux/spinlock.h:557:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:578:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:626:1: sparse: sparse: strange non-value function or array
   lib/raid/raid6/powerpc/altivec1.c:99:9: sparse: sparse: symbol 'enable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec1.c:99:9: sparse:    int extern [addressable] [signed] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse:    void extern [addressable] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
>> include/linux/sched.h:1228:41: sparse: sparse: storage size of 'alloc_lock' isn't known
>> include/linux/sched.h:1615:41: sparse: sparse: storage size of 'kretprobe_instances' isn't known
>> include/linux/sched.h:1618:41: sparse: sparse: storage size of 'rethooks' isn't known
--
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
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
   include/linux/cpumask.h:1267:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:1267:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> include/linux/spinlock.h:557:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:578:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:626:1: sparse: sparse: strange non-value function or array
   lib/raid/raid6/powerpc/altivec2.c:110:9: sparse: sparse: symbol 'enable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec2.c:110:9: sparse:    int extern [addressable] [signed] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse:    void extern [addressable] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
>> include/linux/sched.h:1228:41: sparse: sparse: storage size of 'alloc_lock' isn't known
>> include/linux/sched.h:1615:41: sparse: sparse: storage size of 'kretprobe_instances' isn't known
>> include/linux/sched.h:1618:41: sparse: sparse: storage size of 'rethooks' isn't known
--
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/preempt.h:469:1: sparse: note: previously declared as:
   include/linux/preempt.h:469:1: sparse:    int static const [toplevel] [unused] __bool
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
   include/linux/cpumask.h:1267:24: sparse: sparse: symbol '__bool' redeclared with different type (different modifiers):
   include/linux/cpumask.h:1267:24: sparse:    int static inline [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/spinlock.h, include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
   include/linux/irqflags.h:266:1: sparse: note: previously declared as:
   include/linux/irqflags.h:266:1: sparse:    int static const [toplevel] [unused] __bool
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through include/linux/sched.h, arch/powerpc/include/asm/switch_to.h):
>> include/linux/spinlock.h:557:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:578:1: sparse: sparse: strange non-value function or array
   include/linux/spinlock.h:626:1: sparse: sparse: strange non-value function or array
   lib/raid/raid6/powerpc/altivec4.c:132:9: sparse: sparse: symbol 'enable_kernel_altivec' redeclared with different type (different base types):
   lib/raid/raid6/powerpc/altivec4.c:132:9: sparse:    int extern [addressable] [signed] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse: note: previously declared as:
   arch/powerpc/include/asm/switch_to.h:58:13: sparse:    void extern [addressable] [toplevel] enable_kernel_altivec( ... )
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/switch_to.h):
>> include/linux/sched.h:1228:41: sparse: sparse: storage size of 'alloc_lock' isn't known
>> include/linux/sched.h:1615:41: sparse: sparse: storage size of 'kretprobe_instances' isn't known
>> include/linux/sched.h:1618:41: sparse: sparse: storage size of 'rethooks' isn't known

vim +557 include/linux/spinlock.h

54da6a0924311c Peter Zijlstra 2023-05-26  556  
e4ab322fbaaaf8 Peter Zijlstra 2023-09-17 @557  DEFINE_LOCK_GUARD_1_COND(raw_spinlock_irq, _try, raw_spin_trylock_irq(_T->lock))
f16a802d402d73 Marco Elver    2025-12-19  558  DECLARE_LOCK_GUARD_1_ATTRS(raw_spinlock_irq_try, __acquires(_T), __releases(*(raw_spinlock_t **)_T))
f16a802d402d73 Marco Elver    2025-12-19  559  #define class_raw_spinlock_irq_try_constructor(_T) WITH_LOCK_GUARD_1_ATTRS(raw_spinlock_irq_try, _T)
e4ab322fbaaaf8 Peter Zijlstra 2023-09-17  560  

:::::: The code at line 557 was first introduced by commit
:::::: e4ab322fbaaaf84b23d6cb0e3317a7f68baf36dc cleanup: Add conditional guard support

:::::: TO: Peter Zijlstra <peterz@infradead.org>
:::::: CC: Peter Zijlstra <peterz@infradead.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
