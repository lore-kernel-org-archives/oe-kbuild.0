Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886052;
	b=R0inUa9VPa/NWecrq1RrCCoYK4BThlvbXSvR/4HekwYNScoJ7NqUW9T02drY+BVOWvaf
	 2UtSPrglg89ZnFw89a5SXZt5jGMdV2aICkZVmnAOHbegFsAqvGBCtqu9Zj1oCjBV8oqty
	 0HgOu9at1r4vKR/H1r1/CbsSUls73tp9F9fVcDUrMsihtOseG4KF61lPHcpUss0aele0v
	 rYV0HAR2tPIHSa2q4IC5KrWYRPvqYcIbSh1VZfgmQoGyjkHl35GLEc6paAUOfjly+6gyy
	 vdcAAF1dU1i0P3+Dqum5e2Ki7McXWvQk6eo4vjdnzeZrWTGM76QHBu2QkLFYvuZtEwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886052;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Q3Lf/4fCeLgRnfqCGQcbU+rvh2tg8pVsptSSX0VrxeE=;
	b=s5eBSrjFvgceloJlvrUG0S1qwSMrI7hRcaYqAYQQ8+XpUDVtl/ZvMoiD0kAWqP9mTY8n
	 yTrxf7QCeSEtf/c2lpQdaeBLre5fYYPPMnO3jd9Kcok163K+mqevLHtKcCTSJltyXrUY9
	 M3LfwYV0lzimBx8HtQPv8FqtPQGG7gVYIa1XDyHO2VupRzVT1qdj3hc5Fq1TV6wSmkbL8
	 904HnchMmWR2p+rkit7nGIX/YA2Tk0QlmRnhvicwcU1iiNWKBC7jbGIdcwMWtzUA4+Ax/
	 5hLAuJTywcVaqMi+vHUwAZajAMoxUAKXrQlgOWBIJ+o8hKDSw428OIe8l3EpZnowFeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c90zRKpG;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCED6606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 10:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCED6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c90zRKpG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798886052; x=1830422052;
  h=date:from:to:cc:subject:message-id;
  bh=Q3Lf/4fCeLgRnfqCGQcbU+rvh2tg8pVsptSSX0VrxeE=;
  b=c90zRKpG8/4zfWlGKvkzbeUZcfhnbPHuamynugdIdE5TVlVjzgi6XYG0
   yhSP8Rxig2FbmkRtR2AjjMwFp/8OIY9bCIVEKuE6LhX/6jT2iiRmLcSIk
   H8bLv7PZ+eaVoiABIK2wpPzUm6V/2SKz5oTBPjYahfAQ/YW8i20ak+fcW
   z9ceiOzz+SvJaOmNhuAX0/TyUg/IOd7QQUWeQVNE2FM5SgGyeRMGQTzrI
   9/fUPfMAd3DL95Lkg9UOdnwU+ap8uAR2LCTzzHovdnbg+03TujV52sQ05
   iubDyIRKuMB8KbwkaAx+h45mxWiFWhN/2mREYT8zuslZcloqXO+Appyp8
   A==;
X-CSE-ConnectionGUID: 3grgTYH/TSmhSn3FH1JAvQ==
X-CSE-MsgGUID: t3E/3d8BTdi4/NifpoSeeg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7617134"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7617134"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:34:10 -0800
X-CSE-ConnectionGUID: TiEYHB9KQJmZf81WcuPbhw==
X-CSE-MsgGUID: 9H+uRj5MQ/aCoriTaoHo2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21250929"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 02 Jan 2027 02:34:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjwR4-000000001Ej-1GDA;
	Sat, 02 Jan 2027 10:34:06 +0000
Date: Sat, 02 Jan 2027 11:33:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [bvanassche:thread-safety 401/612]
 arch/x86/kvm/mmu/mmu.c:1726:1-20: kvm_unmap_gfn_range() asserts
 &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock) or
 __must_hold_shared(&kvm->mmu_lock); check prototype
Message-ID: <20270102113242.WejOApRe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Bart Van Assche <bvanassche@acm.org>

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: ecbd36be3d66123fda85a8919a4e075a4f51abf4 [401/612] KVM: Add lock context annotations
:::::: branch date: 16 hours ago
:::::: commit date: 16 hours ago
config: x86_64-randconfig-2105-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102113242.WejOApRe-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102113242.WejOApRe-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   arch/x86/kvm/mmu/mmu.c:976:1-26: kvm_rmap_lock() asserts &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock)
   arch/x86/kvm/mmu/mmu.c:998:1-26: kvm_rmap_unlock() asserts &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock)
   arch/x86/kvm/mmu/mmu.c:1046:1-26: kvm_rmap_lock() asserts &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock)
   arch/x86/kvm/mmu/mmu.c:1060:1-25: kvm_rmap_lock_readonly() asserts &kvm->mmu_lock is held but lacks __must_hold_shared(&kvm->mmu_lock)
>> arch/x86/kvm/mmu/mmu.c:1726:1-20: kvm_unmap_gfn_range() asserts &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock) or __must_hold_shared(&kvm->mmu_lock); check prototype
   arch/x86/kvm/mmu/mmu.c:2101:1-20: kvm_get_mmu_page_hash() asserts &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock) or __must_hold_shared(&kvm->mmu_lock)
   arch/x86/kvm/mmu/mmu.c:2848:1-26: __kvm_mmu_prepare_zap_page() asserts &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock)
   arch/x86/kvm/mmu/mmu.c:3529:1-20: kvm_mmu_max_mapping_level() asserts &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock) or __must_hold_shared(&kvm->mmu_lock); check prototype
   arch/x86/kvm/mmu/mmu.c:8429:1-26: kvm_arch_post_set_vm_memory_attributes() asserts &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock); check prototype
   arch/x86/kvm/mmu/mmu.c:7186:1-20: __kvm_mmu_zap_all_fast_back_half() asserts &kvm->slots_lock is held but lacks __must_hold(&kvm->slots_lock) or __must_hold_shared(&kvm->slots_lock)
   arch/x86/kvm/mmu/mmu.c:7392:1-20: topup_split_caches() asserts &kvm->slots_lock is held but lacks __must_hold(&kvm->slots_lock) or __must_hold_shared(&kvm->slots_lock)
   arch/x86/kvm/mmu/mmu.c:8430:1-20: kvm_arch_post_set_vm_memory_attributes() asserts &kvm->slots_lock is held but lacks __must_hold(&kvm->slots_lock) or __must_hold_shared(&kvm->slots_lock); check prototype

vim +1726 arch/x86/kvm/mmu/mmu.c

e930bffe95e1e88 arch/x86/kvm/mmu.c     Andrea Arcangeli    2008-07-25  1711  
3039bcc744980af arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-04-01  1712  bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
b3ae2096974b12c arch/x86/kvm/mmu.c     Takuya Yoshikawa    2012-07-02  1713  {
e2209710ccc5d28 arch/x86/kvm/mmu/mmu.c Ben Gardon          2021-05-18  1714  	bool flush = false;
063afacd8730be3 arch/x86/kvm/mmu/mmu.c Ben Gardon          2020-10-14  1715  
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1716  	/*
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1717  	 * To prevent races with vCPUs faulting in a gfn using stale data,
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1718  	 * zapping a gfn range must be protected by mmu_invalidate_in_progress
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1719  	 * (and mmu_invalidate_seq).  The only exception is memslot deletion;
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1720  	 * in that case, SRCU synchronization ensures that SPTEs are zapped
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1721  	 * after all vCPUs have unlocked SRCU, guaranteeing that vCPUs see the
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1722  	 * invalid slot.
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1723  	 */
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1724  	lockdep_assert_once(kvm->mmu_invalidate_in_progress ||
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1725  			    lockdep_is_held(&kvm->slots_lock));
ecbd36be3d66123 arch/x86/kvm/mmu/mmu.c Bart Van Assche     2026-01-21 @1726  	lockdep_assert_held(&kvm->mmu_lock);
28cf4978810791b arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-10-09  1727  
e2209710ccc5d28 arch/x86/kvm/mmu/mmu.c Ben Gardon          2021-05-18  1728  	if (kvm_memslots_have_rmaps(kvm))
548f87f667a38ff arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-08-09  1729  		flush = __kvm_rmap_zap_gfn_range(kvm, range->slot,
548f87f667a38ff arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-08-09  1730  						 range->start, range->end,
548f87f667a38ff arch/x86/kvm/mmu/mmu.c Sean Christopherson 2024-08-09  1731  						 range->may_block, flush);
063afacd8730be3 arch/x86/kvm/mmu/mmu.c Ben Gardon          2020-10-14  1732  
1f98f2bd8ec4df3 arch/x86/kvm/mmu/mmu.c David Matlack       2022-09-21  1733  	if (tdp_mmu_enabled)
c7785d85b6c6cc9 arch/x86/kvm/mmu/mmu.c Hou Wenlong         2021-11-17  1734  		flush = kvm_tdp_mmu_unmap_gfn_range(kvm, range, flush);
063afacd8730be3 arch/x86/kvm/mmu/mmu.c Ben Gardon          2020-10-14  1735  
0a3869e14d4a5e1 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2023-06-01  1736  	if (kvm_x86_ops.set_apic_access_page_addr &&
0a3869e14d4a5e1 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2023-06-01  1737  	    range->slot->id == APIC_ACCESS_PAGE_PRIVATE_MEMSLOT)
0a8a5f2c8c266e9 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2023-06-01  1738  		kvm_make_all_cpus_request(kvm, KVM_REQ_APIC_PAGE_RELOAD);
0a8a5f2c8c266e9 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2023-06-01  1739  
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1740  	/*
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1741  	 * Immediately flush TLBs if a *future* invocation of the current unmap
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1742  	 * operation may block, in which case the pending flush will be dropped
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1743  	 * due to starting with "flush = false" above.
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1744  	 *
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1745  	 * TODO: Plumb @flush around common KVM so that pending flushes can be
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1746  	 *       processed if and only if KVM actually yields, and so that this
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1747  	 *       code doesn't rely on may_block being constant for the entirety
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1748  	 *       of an unmap operation.
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1749  	 */
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1750  	if (flush && range->may_block) {
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1751  		kvm_flush_remote_tlbs(kvm);
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1752  		return false;
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1753  	}
27e2443f180a769 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2026-11-19  1754  
3039bcc744980af arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-04-01  1755  	return flush;
b3ae2096974b12c arch/x86/kvm/mmu.c     Takuya Yoshikawa    2012-07-02  1756  }
b3ae2096974b12c arch/x86/kvm/mmu.c     Takuya Yoshikawa    2012-07-02  1757  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
