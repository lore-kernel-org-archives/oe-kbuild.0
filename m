Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876568;
	b=cBdlMHbcCEFwrmRx7XLLaQviad0A2og9m7lUJu+tkqzzWbkfNJzDkuM7oF+V9BQS45oh
	 WF3R/1/Z/GRY3xdRNwTrBfRmJWzgEHmTnzH1sJxB1bLrF/YNx6/soM8y+Ew5Lz6BhxlcI
	 xPtqowMnsUcXn4jdqQmh6mDkW0hC6lVVc0oMjP046hj7CzNX3GjAEMwj8c0Stapw566Zv
	 FInHjzswPlIgCVAQo+i+/dhLdjFCGTEOLjJfryy5k32kCjzZ5VDJbfkgJiCCRamiY4WLF
	 bMjDYWQN+oMAjiFR1UucybpuHKA7XIExFFVKs5n4fTpVvIu9wJiFzM72cGVtP0juotQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876568;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KWecP513DdG5ibNZUJXvzvOW+TM7aS+zYAv4Vfj/32o=;
	b=TPZd32P08yR6E07RVVQ5Fg8Fiv39ZXUPBPrJiI5Kr4DkUwHZykKbqf3G4vzVfkpb44vW
	 VrwZ32U2VVnK8oa0XkmuAMVWGNMi2JM4niic4jDMXQHrKradY/3/yZsjXyYHQM8Ei55vn
	 tALIBunk9nuh5I3aFNQAaaLKyEvmP3hZGdU6aAz6YO6GQ0tYVW690iOSbnW+k8/8JfJsF
	 qZ4bpkejkpjH0JNwlA4A6EFsPDYs6XHXlZ3RcIXyKTYvApKruCiY4grnonekDAi2+mIGb
	 WVciv3i+8u0kVdUkdbsNsJM6UTzmkU+L+ka4sfZk6uQUZd2QzJyOt8XppCQ8T7uE0Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="R/mXDZfQ";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C7E606A684
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 07:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C7E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R/mXDZfQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798876568; x=1830412568;
  h=date:from:to:cc:subject:message-id;
  bh=KWecP513DdG5ibNZUJXvzvOW+TM7aS+zYAv4Vfj/32o=;
  b=R/mXDZfQdA8fhTJe+IPbNlV2Xqn5SC/YwvgcDDeSNUipoxJUkSRGSY1+
   jH8u650IakR7mYlIp2bCkEwjaKiz5Ueru965HZnWzOnFAfcqcoKUCULKj
   c67Jtpbnhi1CS1KXOAI34xpPLWbLxb8UndsIDruTpcGON1lXCn80B+dmE
   htCxjUiV2G3f6YezT5WM5kjgPHnJCMXG5s5KQ2L0Lbd/1l6FBhNnAuOD+
   ibHEJXnIamcJa8PyZOWpbhD4BKT5SqOGiT5euBR13sqxHttyk7wJL6ENT
   3dfz1arfXeeBwMpJlxOp/kFc2iW+VvSDy+DUDRHykI8UGpJnnSZ4k+BJx
   w==;
X-CSE-ConnectionGUID: UkyxecGIQuqdKraCu2/6fg==
X-CSE-MsgGUID: O7EDG87tRCeZ06FUKVbG1w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7657948"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7657948"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:56:07 -0800
X-CSE-ConnectionGUID: c1MV+i/kTn2QFfy4Bj60pA==
X-CSE-MsgGUID: DPLtu2f+QlOken9xva0fjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21036418"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 01 Jan 2027 23:56:06 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjty7-000000001Bt-38Rd;
	Sat, 02 Jan 2027 07:56:03 +0000
Date: Sat, 02 Jan 2027 08:55:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [bvanassche:thread-safety 591/612] mm/mmap_lock.c:261
 vma_start_read() warn: missing unwind goto?
Message-ID: <20270102084931.bScCiKPG-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Bart Van Assche <bvanassche@acm.org>

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 7b991d7a4f5ebcb65f264a32f506f2f47c71b8cc [591/612] mm: Replace __context_unsafe() with context annotations
:::::: branch date: 14 hours ago
:::::: commit date: 14 hours ago
config: microblaze-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102084931.bScCiKPG-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270102084931.bScCiKPG-lkp@intel.com/

smatch warnings:
mm/mmap_lock.c:261 vma_start_read() warn: missing unwind goto?

vim +261 mm/mmap_lock.c

7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  213) 
cc483b328881bb Suren Baghdasaryan    2025-08-04  214  /*
cc483b328881bb Suren Baghdasaryan    2025-08-04  215   * Try to read-lock a vma. The function is allowed to occasionally yield false
cc483b328881bb Suren Baghdasaryan    2025-08-04  216   * locked result to avoid performance overhead, in which case we fall back to
cc483b328881bb Suren Baghdasaryan    2025-08-04  217   * using mmap_lock. The function should never yield false unlocked result.
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  218)  * False locked result is possible if vma gets reused and attached to a
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  219)  * different mm before we lock it.
7b991d7a4f5ebc Bart Van Assche       2026-12-29  220   * Returns 0 on success, -EBUSY on failure to lock and -EAGAIN if vma got
cc483b328881bb Suren Baghdasaryan    2025-08-04  221   * detached.
cc483b328881bb Suren Baghdasaryan    2025-08-04  222   *
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  223   * IMPORTANT: RCU lock must be held upon entering the function, but upon error
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  224   *            IT IS RELEASED. The caller must handle this correctly.
cc483b328881bb Suren Baghdasaryan    2025-08-04  225   */
7b991d7a4f5ebc Bart Van Assche       2026-12-29  226  static int vma_start_read(struct mm_struct *mm, struct vm_area_struct *vma)
7b991d7a4f5ebc Bart Van Assche       2026-12-29  227  	__releases_shared(RCU)
7b991d7a4f5ebc Bart Van Assche       2026-12-29  228  	__cond_acquires_shared(0, RCU)
cc483b328881bb Suren Baghdasaryan    2025-08-04  229  {
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  230) 	unsigned int vma_seq;
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  231) 	unsigned int mm_seq;
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  232  	struct mm_struct *other_mm;
cc483b328881bb Suren Baghdasaryan    2025-08-04  233  	int oldcnt;
cc483b328881bb Suren Baghdasaryan    2025-08-04  234  
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  235  	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu lock held");
cc483b328881bb Suren Baghdasaryan    2025-08-04  236  	/*
cc483b328881bb Suren Baghdasaryan    2025-08-04  237  	 * Check before locking. A race might cause false locked result.
cc483b328881bb Suren Baghdasaryan    2025-08-04  238  	 * We can use READ_ONCE() for the mm_lock_seq here, and don't need
cc483b328881bb Suren Baghdasaryan    2025-08-04  239  	 * ACQUIRE semantics, because this is just a lockless check whose result
cc483b328881bb Suren Baghdasaryan    2025-08-04  240  	 * we don't rely on for anything - the mm_lock_seq read against which we
cc483b328881bb Suren Baghdasaryan    2025-08-04  241  	 * need ordering is below.
cc483b328881bb Suren Baghdasaryan    2025-08-04  242  	 */
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  243) 	vma_seq = READ_ONCE(vma->vm_lock_seq);
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  244) 	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
7b991d7a4f5ebc Bart Van Assche       2026-12-29  245  	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  246  		goto err;
cc483b328881bb Suren Baghdasaryan    2025-08-04  247  
cc483b328881bb Suren Baghdasaryan    2025-08-04  248  	/*
25faccd69977d9 Lorenzo Stoakes       2026-01-23  249  	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
25faccd69977d9 Lorenzo Stoakes       2026-01-23  250  	 * __refcount_inc_not_zero_limited_acquire() will fail because
25faccd69977d9 Lorenzo Stoakes       2026-01-23  251  	 * VM_REFCNT_LIMIT is less than VM_REFCNT_EXCLUDE_READERS_FLAG.
25faccd69977d9 Lorenzo Stoakes       2026-01-23  252  	 *
cc483b328881bb Suren Baghdasaryan    2025-08-04  253  	 * Acquire fence is required here to avoid reordering against later
cc483b328881bb Suren Baghdasaryan    2025-08-04  254  	 * vm_lock_seq check and checks inside lock_vma_under_rcu().
cc483b328881bb Suren Baghdasaryan    2025-08-04  255  	 */
cc483b328881bb Suren Baghdasaryan    2025-08-04  256  	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
25faccd69977d9 Lorenzo Stoakes       2026-01-23  257  							      VM_REFCNT_LIMIT))) {
7b991d7a4f5ebc Bart Van Assche       2026-12-29  258  		/* return -EAGAIN if vma got detached from under us */
7b991d7a4f5ebc Bart Van Assche       2026-12-29  259  		if (!oldcnt) {
7b991d7a4f5ebc Bart Van Assche       2026-12-29  260  			rcu_read_unlock();
7b991d7a4f5ebc Bart Van Assche       2026-12-29 @261  			return -EAGAIN;
7b991d7a4f5ebc Bart Van Assche       2026-12-29  262  		}
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  263  		goto err;
cc483b328881bb Suren Baghdasaryan    2025-08-04  264  	}
cc483b328881bb Suren Baghdasaryan    2025-08-04  265  
1f2e7efc3ee9b3 Lorenzo Stoakes       2026-01-23  266  	__vma_lockdep_acquire_read(vma);
cc483b328881bb Suren Baghdasaryan    2025-08-04  267  
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  268  	if (unlikely(vma->vm_mm != mm))
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  269  		goto err_unstable;
cc483b328881bb Suren Baghdasaryan    2025-08-04  270  
cc483b328881bb Suren Baghdasaryan    2025-08-04  271  	/*
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  272) 	 * False unlocked result is impossible because a write lock sets
cc483b328881bb Suren Baghdasaryan    2025-08-04  273  	 * vma->vm_lock_seq under vma->vm_refcnt protection and mm->mm_lock_seq
cc483b328881bb Suren Baghdasaryan    2025-08-04  274  	 * modification invalidates all existing locks.
cc483b328881bb Suren Baghdasaryan    2025-08-04  275  	 *
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  276) 	 * ACQUIRE semantics are required for both reads.
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  277) 	 *
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  278) 	 * __mm_reset_vma_seqcounts() might reset vma->vm_lock_seq to zero
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  279) 	 * after an overflow. A reader observing that zero must also observe
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  280) 	 * the VMA modifications made under the write lock which just ended, so
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  281) 	 * the ACQUIRE pairs with the smp_wmb() in do_raw_write_seqcount_end()
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  282) 	 * that precedes the reset stores.
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  283) 	 *
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  284) 	 * The ACQUIRE semantics for the mm_lock_seq read is required so that,
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  285) 	 * if we are racing with vma_end_write_all(), we only start reading from
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  286) 	 * the VMA after it has been unlocked. This pairs with the RELEASE
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  287) 	 * semantics in vma_end_write_all().
cc483b328881bb Suren Baghdasaryan    2025-08-04  288  	 */
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  289) 	vma_seq = smp_load_acquire(&vma->vm_lock_seq);
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  290) 	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
7135a05838e858 Lorenzo Stoakes (ARM  2026-10-16  291) 	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
cc483b328881bb Suren Baghdasaryan    2025-08-04  292  		vma_refcount_put(vma);
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  293  		goto err;
cc483b328881bb Suren Baghdasaryan    2025-08-04  294  	}
cc483b328881bb Suren Baghdasaryan    2025-08-04  295  
7b991d7a4f5ebc Bart Van Assche       2026-12-29  296  	return 0;
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  297  err:
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  298  	rcu_read_unlock();
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  299  
7b991d7a4f5ebc Bart Van Assche       2026-12-29  300  	return -EBUSY;
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  301  err_unstable:
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  302  	/*
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  303  	 * If vma got attached to another mm from under us, that mm is not
44926897b6c21a Lorenzo Stoakes (ARM  2026-11-24  304) 	 * stable and can be reused in the narrow window after vma->vm_refcnt
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  305  	 * is dropped and before rcuwait_wake_up(mm) is called. Grab it before
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  306  	 * releasing vma->vm_refcnt.
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  307  	 */
44926897b6c21a Lorenzo Stoakes (ARM  2026-11-24  308) 	other_mm = vma->vm_mm; /* use a copy as vma can be reused after we drop vm_refcnt */
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  309  
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  310  	mmgrab(other_mm);
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  311  	vma_refcount_put(vma);
44926897b6c21a Lorenzo Stoakes (ARM  2026-11-24  312) 	mmdrop_async(other_mm);
44926897b6c21a Lorenzo Stoakes (ARM  2026-11-24  313) 	rcu_read_unlock();
0b16f8bed19c6a Suren Baghdasaryan    2025-08-04  314  
7b991d7a4f5ebc Bart Van Assche       2026-12-29  315  	return -EBUSY;
cc483b328881bb Suren Baghdasaryan    2025-08-04  316  }
cc483b328881bb Suren Baghdasaryan    2025-08-04  317  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
