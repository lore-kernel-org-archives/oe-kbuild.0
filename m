Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464566;
	b=ijZvIs0KvpJ91xCaGDISK4Stl5w5XBxnq6H6PiXJDcVNCLp/tobThzXKTjFWrDDgCHXm
	 D6Nlvkx8L/+4qXlAixXyhiLtcnJLR6OE9a7Sja22W4yfjf2oIODo+kneANNN/Fe7YyckB
	 zZ44U0aoEGlP49RzKAFrqH1bG/KYs5eUC7duofXUft9JDQ32X5aAuzvFDYLl1yzHr+gaB
	 O0Ys0JhZ4gVdMf2qj6jrB8qLwQh9RjEg2JdNxWUknGtzTu4XaUxFRWGZgIcT2I26YQkrg
	 Yj4pN9Z8D+IjralacXFEKeus0gM3ZGHjUw6SGtzNXbhYT5mBzVoxOk+s3okO2wEmvpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464566;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=spG0pLmNiPH4ax9HKHcxGdrT4MtI9e1+i2oFXcLauz8=;
	b=HYLZ9+DhKKnILINOuHPAc/y84G/H/w7bye1bqyaQ/31t/G5ajD/GaMRkOQaSSy7yDmjB
	 WPWK+NJlXLL/iOJVIuAI4Loc/+IMqPytAI4/EAvAZ/J+lR11eta0khIIbj6TJcl7NeCRj
	 eHt+aux4MvrSEzhDEGI7rHJ7ZiCcWj+KWbeS92jaFFy/m7q7+dFKlLt3h1Lz5bWcmWlAK
	 /OIadrNt3YWEUBah0C484MClj6k8sPGJa4cO+Q2QDYq5RsrrQMTfe8OlV6vX1oIXec24/
	 h5qHHtTAcnTkidh0Dg3Y/4eYwdTRIv/hDri1TccBofxqVPuTzApD3M9iMA6QhJM8T7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRChrflG;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E782B60A262B
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E782B60A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRChrflG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464566; x=1828000566;
  h=date:from:to:cc:subject:message-id;
  bh=spG0pLmNiPH4ax9HKHcxGdrT4MtI9e1+i2oFXcLauz8=;
  b=TRChrflGYZOsp8bf2IJzEg6ujTdVFJSBy8zfni8rHzfsqdqPns/s7v0S
   d95Zey8Sbd+fRKzLCy/91RQYgS+TIqVhbYX38Hp2BdcJlQL0upsnukAHP
   U4YB2qKBhlZ/STSmN5hw1W9dXaCKjuiFxH1Lp8Xt0NvYf2BlYFPmIopqR
   e9g2oH/1csbReqPH5bOVo7XY2Z13BRqU123OlFbnFllCioeHJ3exNv8nW
   1dpi21fu4JjVLY2fK8DLQiYH8WVb5pVPmLAseE5uAMuzYg5kJifBB1w4b
   xob+p/sX+YT5XZcKxjH1CA4PJFmdMXSSrp+aE9aWh3Fj3VyL9DzFl3QTd
   w==;
X-CSE-ConnectionGUID: TXhhxd5NQsurUODsv1cqyQ==
X-CSE-MsgGUID: rc7/z+7lTkSftqUtybSSeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442074"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442074"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: 6/ZK8KMVSy2MqNy+ngDQCQ==
X-CSE-MsgGUID: KhIKvLQAQKi/6pKOlFEdxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292244"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m3K-2jhc;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 05 Dec 2026 17:55:09 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kvm:kvm-memprot-v4 33/54] include/linux/kvm_host.h:2640:9:
 error: call to '__compiletime_assert_523' declared with 'error' attribute:
 Need native word sized stores/loads for atomicity.
Message-ID: <20261204232028.UU81TtEG-lkp@intel.com>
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
CC: kvm@vger.kernel.org
CC: Farrah Chen <farrah.chen@intel.com>
TO: Nicolas Saenz Julienne <nsaenz@amazon.com>
CC: Paolo Bonzini <pbonzini@redhat.com>

tree:   https://git.kernel.org/pub/scm/virt/kvm/kvm.git kvm-memprot-v4
head:   e71c4e83c03926c300f6c43e79b783d47ba8b588
commit: 4764db743fe860556eea711a26ef11c74db647d2 [33/54] KVM: Introduce a generation number for memory attributes
:::::: branch date: 5 weeks ago
:::::: commit date: 5 weeks ago
config: i386-buildonly-randconfig-1002-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204232028.UU81TtEG-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204232028.UU81TtEG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204232028.UU81TtEG-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/x86/kvm/x86.c:20:
>> include/linux/kvm_host.h:2640:9: error: call to '__compiletime_assert_523' declared with 'error' attribute: Need native word sized stores/loads for atomicity.
    2640 |         return smp_load_acquire(&kvm->mem_attrs.generation);
         |                ^
   include/asm-generic/barrier.h:176:29: note: expanded from macro 'smp_load_acquire'
     176 | #define smp_load_acquire(p) __smp_load_acquire(p)
         |                             ^
   arch/x86/include/asm/barrier.h:69:2: note: expanded from macro '__smp_load_acquire'
      69 |         compiletime_assert_atomic_type(*p);                             \
         |         ^
   include/linux/compiler_types.h:705:2: note: expanded from macro 'compiletime_assert_atomic_type'
     705 |         compiletime_assert(__native_word(t),                            \
         |         ^
   note: (skipping 1 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^
   <scratch space>:7:1: note: expanded from here
       7 | __compiletime_assert_523
         | ^
   1 error generated.
--
   In file included from arch/x86/kvm/../../../virt/kvm/kvm_main.c:17:
>> include/linux/kvm_host.h:2640:9: error: call to '__compiletime_assert_523' declared with 'error' attribute: Need native word sized stores/loads for atomicity.
    2640 |         return smp_load_acquire(&kvm->mem_attrs.generation);
         |                ^
   include/asm-generic/barrier.h:176:29: note: expanded from macro 'smp_load_acquire'
     176 | #define smp_load_acquire(p) __smp_load_acquire(p)
         |                             ^
   arch/x86/include/asm/barrier.h:69:2: note: expanded from macro '__smp_load_acquire'
      69 |         compiletime_assert_atomic_type(*p);                             \
         |         ^
   include/linux/compiler_types.h:705:2: note: expanded from macro 'compiletime_assert_atomic_type'
     705 |         compiletime_assert(__native_word(t),                            \
         |         ^
   note: (skipping 1 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^
   <scratch space>:162:1: note: expanded from here
     162 | __compiletime_assert_523
         | ^
   In file included from arch/x86/kvm/../../../virt/kvm/kvm_main.c:17:
>> include/linux/kvm_host.h:2640:9: error: call to '__compiletime_assert_523' declared with 'error' attribute: Need native word sized stores/loads for atomicity.
   include/asm-generic/barrier.h:176:29: note: expanded from macro 'smp_load_acquire'
     176 | #define smp_load_acquire(p) __smp_load_acquire(p)
         |                             ^
   arch/x86/include/asm/barrier.h:69:2: note: expanded from macro '__smp_load_acquire'
      69 |         compiletime_assert_atomic_type(*p);                             \
         |         ^
   include/linux/compiler_types.h:705:2: note: expanded from macro 'compiletime_assert_atomic_type'
     705 |         compiletime_assert(__native_word(t),                            \
         |         ^
   note: (skipping 1 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^
   <scratch space>:162:1: note: expanded from here
     162 | __compiletime_assert_523
         | ^
   arch/x86/kvm/../../../virt/kvm/kvm_main.c:2795:2: error: call to '__compiletime_assert_802' declared with 'error' attribute: BUILD_BUG_ON failed: sizeof(attrs->attributes) != sizeof(unsigned long)
    2795 |         BUILD_BUG_ON(sizeof(attrs->attributes) != sizeof(unsigned long));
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
   <scratch space>:12:1: note: expanded from here
      12 | __compiletime_assert_802
         | ^
   3 errors generated.
--
   In file included from arch/x86/kvm/../../../virt/kvm/pfncache.c:14:
>> include/linux/kvm_host.h:2640:9: error: call to '__compiletime_assert_523' declared with 'error' attribute: Need native word sized stores/loads for atomicity.
    2640 |         return smp_load_acquire(&kvm->mem_attrs.generation);
         |                ^
   include/asm-generic/barrier.h:176:29: note: expanded from macro 'smp_load_acquire'
     176 | #define smp_load_acquire(p) __smp_load_acquire(p)
         |                             ^
   arch/x86/include/asm/barrier.h:69:2: note: expanded from macro '__smp_load_acquire'
      69 |         compiletime_assert_atomic_type(*p);                             \
         |         ^
   include/linux/compiler_types.h:705:2: note: expanded from macro 'compiletime_assert_atomic_type'
     705 |         compiletime_assert(__native_word(t),                            \
         |         ^
   note: (skipping 1 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^
   <scratch space>:7:1: note: expanded from here
       7 | __compiletime_assert_523
         | ^
   In file included from arch/x86/kvm/../../../virt/kvm/pfncache.c:14:
>> include/linux/kvm_host.h:2640:9: error: call to '__compiletime_assert_523' declared with 'error' attribute: Need native word sized stores/loads for atomicity.
   include/asm-generic/barrier.h:176:29: note: expanded from macro 'smp_load_acquire'
     176 | #define smp_load_acquire(p) __smp_load_acquire(p)
         |                             ^
   arch/x86/include/asm/barrier.h:69:2: note: expanded from macro '__smp_load_acquire'
      69 |         compiletime_assert_atomic_type(*p);                             \
         |         ^
   include/linux/compiler_types.h:705:2: note: expanded from macro 'compiletime_assert_atomic_type'
     705 |         compiletime_assert(__native_word(t),                            \
         |         ^
   note: (skipping 1 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/compiler_types.h:690:2: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^
   include/linux/compiler_types.h:683:4: note: expanded from macro '__compiletime_assert'
     683 |                         prefix ## suffix();                             \
         |                         ^
   <scratch space>:7:1: note: expanded from here
       7 | __compiletime_assert_523
         | ^
   2 errors generated.


vim +2640 include/linux/kvm_host.h

4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2628  
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2629  static inline u64 kvm_mem_attributes_generation(struct kvm *kvm)
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2630  {
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2631  	RCU_LOCKDEP_WARN(!lockdep_is_held(&kvm->slots_lock) &&
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2632  				 !srcu_read_lock_held(&kvm->srcu),
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2633  			 "Suspicious memory attribute generation usage\n");
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2634  
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2635  	/*
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2636  	 * The acquire pairs with the release in kvm_vm_set_mem_attributes().
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2637  	 * Memory attributes should only be queried _after_ storing the
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2638  	 * generation number.
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2639  	 */
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18 @2640  	return smp_load_acquire(&kvm->mem_attrs.generation);
4764db743fe8605 Nicolas Saenz Julienne 2026-09-18  2641  }
f1c09df8af45969 Nicolas Saenz Julienne 2026-09-18  2642  #else
f1c09df8af45969 Nicolas Saenz Julienne 2026-09-18  2643  static inline u64 kvm_supported_vm_mem_attributes(struct kvm *kvm)
f1c09df8af45969 Nicolas Saenz Julienne 2026-09-18  2644  {
f1c09df8af45969 Nicolas Saenz Julienne 2026-09-18  2645  	return 0;
f1c09df8af45969 Nicolas Saenz Julienne 2026-09-18  2646  }
4117eb0108b90be Nicolas Saenz Julienne 2026-09-18  2647  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
