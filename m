Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170729;
	b=JcIFR3Ze1vHIPaD0GKu8YTmnEIjPsmbXAtlyLUZUYwbmlESeWLxRgYtv8s9Mvc9o7HW3
	 iNbqJIrG45Wo1BSJmGy9JwbjUDd9aQUhdQ+BuFRVrZT1n1sj+KsFOjobnXgMvS5uypYY9
	 Am2c0plqREjyJxcZmMHUGVNus6EeMMJ/u/brFlv8mF2kB+kcqMA4btbfcE9RlDoCpNGWB
	 FbW+8FQd8JbWHhMTy1z1ds7Vyj2zsk2PJuAfZ8TeyOw/QwFwDvR5A5GRfAMj4neYNiJZO
	 9Tpkbg1i/PBIwNLW+ZMMVWKSVmZeSH4aY3zZ5Or77zC7SoqeGe+zEGqHKU+NDl5Vibw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170729;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=gwsKcKuAdaMZ5Zhh+zma74+nyJz9BP4m/ikFUQxnvVc=;
	b=PHHzyagtwcVOJVK97Uvl0ARXTLUpgMZI1A/E31hBkCr8sTIL/Nk/Nvp39AzC7dPNwAUt
	 /r8ELm/YJbAgGbjudF+6w0xPTvSFK6FKG3BxWbcdy3Q/ahs2ReL9rAh0uojIclP9OR4aA
	 T6De3AtnhRiB8zW8DOWCOaOMKMSX3+sePZS2kSI6Ld+NK5nH1+ynr+j8XG9qlvwD+KUsk
	 SeP5orm3zbCZJTZQpYecl9rbU3hLzbCwPyUAxmtiB+vWJ/DBhVOVIIvVCjYZd1LJ5WC0z
	 RosIHSbQCwSqaQNedILYoYuiLQc/Ps/6TBrG0qLSsnDXsmSa4qeFIHVDGkOGLDO8pWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q+NtH71E;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F2F606A31D
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 14:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q+NtH71E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797170730; x=1828706730;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=gwsKcKuAdaMZ5Zhh+zma74+nyJz9BP4m/ikFUQxnvVc=;
  b=Q+NtH71EYDpTamIMrVveyVusOyZfKh5x3PmY207KrHcpqYjPmMb4tQ/0
   +rhWLQkCCHDkLnHaPekW3gD58lA84AQ0ftzUMreykyPMps0BmEkt73Bur
   OlRScaxHdHhuLa+u3fjN1ySREBQE1U1Hf8E3JMFqvpMqXuqetp14YN/mq
   Ry+h4140aq+hu/YZLaTcsXip2vsafwDsJcwNIB5kYFkRAxkH4+WE/3C8+
   N9Ehjn69pl9qcD7jPLcK/0Ivqj9bre1nVMZsQ4X/7dja5cQNmNV3gDAjP
   xUhOtWKJg8mF/Ww175OxPnce4Gd0jrXgMw3Ir9whjNRGo63bxUFJ+7b/z
   A==;
X-CSE-ConnectionGUID: 879Q29kpQH2CYVwlaXUD9Q==
X-CSE-MsgGUID: mcXayKbyRp2mH32Vtx2kwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6127043"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6127043"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:05:29 -0800
X-CSE-ConnectionGUID: Xs0DO5JjQ1qq1M/GS3BHnw==
X-CSE-MsgGUID: ZwRbXB4sTWG6z3/7xEgeZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16391683"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 13 Dec 2026 06:05:28 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xckCb-00000000Ejb-30WX;
	Sun, 13 Dec 2026 14:05:25 +0000
Date: Sun, 13 Dec 2026 22:04:40 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
Message-ID: <20261213215412.Q5vXl1zT-lkp@intel.com>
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
In-Reply-To: <20261209081555.763924-1-luochunsheng@ustc.edu>
References: <20261209081555.763924-1-luochunsheng@ustc.edu>
TO: Chunsheng Luo <luochunsheng@ustc.edu>
TO: Hugh Dickins <hughd@google.com>
TO: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>
CC: linux-kernel@vger.kernel.org
CC: Chunsheng Luo <luffyluo@tencent.com>

Hi Chunsheng,

kernel test robot noticed the following build errors:

[auto build test ERROR on mm-core/for-next]
[also build test ERROR on akpm-mm/mm-everything linus/master v7.4-rc6 next-20261211]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Chunsheng-Luo/shmem-avoid-materializing-holes-in-private-shmem-mappings/20261209-161555
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
patch link:    https://lore.kernel.org/r/20261209081555.763924-1-luochunsheng%40ustc.edu
patch subject: [PATCH] shmem: avoid materializing holes in private shmem mappings
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: i386-allnoconfig (https://download.01.org/0day-ci/archive/20261213/20261213215412.Q5vXl1zT-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213215412.Q5vXl1zT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213215412.Q5vXl1zT-lkp@intel.com/

All errors (new ones prefixed by >>):

   mm/shmem.c: In function 'shmem_fault_zeropage':
   mm/shmem.c:3082:39: error: implicit declaration of function 'my_zero_pfn'; did you mean 'is_zero_pfn'? [-Wimplicit-function-declaration]
    3082 |         entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
         |                                       ^~~~~~~~~~~
         |                                       is_zero_pfn
   In file included from include/linux/export.h:5,
                    from include/linux/linkage.h:7,
                    from arch/x86/include/asm/cache.h:5,
                    from include/vdso/cache.h:5,
                    from include/linux/cache.h:6,
                    from include/linux/time.h:5,
                    from include/linux/stat.h:19,
                    from include/linux/fs_dirent.h:5,
                    from include/linux/fs/super_types.h:5,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
   mm/shmem.c:3095:45: error: passing argument 2 of 'const_test_bit' from incompatible pointer type [-Wincompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
         |                                             |
         |                                             mm_flags_t *
   include/linux/compiler.h:77:45: note: in definition of macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/linux/bitops.h:60:41: note: in expansion of macro 'bitop'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                         ^~~~~
   mm/shmem.c:3095:22: note: in expansion of macro 'test_bit'
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                      ^~~~~~~~
   In file included from include/linux/bitops.h:28,
                    from include/linux/log2.h:12,
                    from arch/x86/include/asm/div64.h:8,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6:
   include/asm-generic/bitops/generic-non-atomic.h:166:64: note: expected 'const volatile long unsigned int *' but argument is of type 'mm_flags_t *'
     166 | const_test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
>> mm/shmem.c:3095:45: error: passing argument 2 of '_test_bit' from incompatible pointer type [-Wincompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
         |                                             |
         |                                             mm_flags_t *
   include/linux/compiler.h:77:45: note: in definition of macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/linux/bitops.h:60:41: note: in expansion of macro 'bitop'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                         ^~~~~
   mm/shmem.c:3095:22: note: in expansion of macro 'test_bit'
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                      ^~~~~~~~
   In file included from arch/x86/include/asm/bitops.h:424,
                    from include/linux/bitops.h:67:
   include/asm-generic/bitops/instrumented-non-atomic.h:139:59: note: expected 'const volatile long unsigned int *' but argument is of type 'mm_flags_t *'
     139 | _test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
   mm/shmem.c:3107:13: error: implicit declaration of function 'pte_marker_uffd_wp' [-Wimplicit-function-declaration]
    3107 |             pte_marker_uffd_wp(vmf->orig_pte))
         |             ^~~~~~~~~~~~~~~~~~
   mm/shmem.c:3108:25: error: implicit declaration of function 'pte_mkuffd_wp'; did you mean 'pte_mkuffd'? [-Wimplicit-function-declaration]
    3108 |                 entry = pte_mkuffd_wp(entry);
         |                         ^~~~~~~~~~~~~
         |                         pte_mkuffd
   mm/shmem.c:3108:25: error: incompatible types when assigning to type 'pte_t' from type 'int'


vim +/_test_bit +3095 mm/shmem.c

f0a9ad1d4d9ba3c Hugh Dickins  2023-09-29  3064  
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3065  /*
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3066   * Map the shared zero page read-only for a private read fault on a hole.
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3067   * This mirrors the zero-page path in do_anonymous_page(): a hole in a
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3068   * private mapping is logically all-zeroes and must not be materialized
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3069   * into the page cache.
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3070   */
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3071  static vm_fault_t shmem_fault_zeropage(struct vm_fault *vmf)
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3072  {
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3073  	struct vm_area_struct *vma = vmf->vma;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3074  	struct mm_struct *mm = vma->vm_mm;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3075  	unsigned long addr = vmf->address;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3076  	pte_t entry;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3077  	vm_fault_t ret = 0;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3078  
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3079  	if (pte_alloc(mm, vmf->pmd))
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3080  		return VM_FAULT_OOM;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3081  
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3082  	entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3083  
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3084  	vmf->pte = pte_offset_map_lock(mm, vmf->pmd, addr, &vmf->ptl);
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3085  	if (!vmf->pte)
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3086  		return VM_FAULT_NOPAGE;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3087  
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3088  	if ((vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) ?
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3089  	    !pte_same(ptep_get(vmf->pte), vmf->orig_pte) :
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3090  	    !pte_none(ptep_get(vmf->pte))) {
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3091  		update_mmu_tlb(vma, addr, vmf->pte);
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3092  		goto unlock;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3093  	}
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3094  
a24567bbe8e91e9 Chunsheng Luo 2026-12-09 @3095  	if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3096  		ret = VM_FAULT_SIGBUS;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3097  	if (ret)
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3098  		goto unlock;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3099  
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3100  	if (userfaultfd_missing(vma)) {
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3101  		pte_unmap_unlock(vmf->pte, vmf->ptl);
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3102  		return handle_userfault(vmf, VM_UFFD_MISSING);
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3103  	}
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3104  
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3105  	if (userfaultfd_wp(vma) &&
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3106  	    (vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) &&
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3107  	    pte_marker_uffd_wp(vmf->orig_pte))
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3108  		entry = pte_mkuffd_wp(entry);
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3109  
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3110  	set_ptes(mm, addr, vmf->pte, entry, 1);
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3111  	update_mmu_cache_range(vmf, vma, addr, vmf->pte, 1);
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3112  	ret = VM_FAULT_NOPAGE;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3113  unlock:
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3114  	pte_unmap_unlock(vmf->pte, vmf->ptl);
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3115  	return ret;
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3116  }
a24567bbe8e91e9 Chunsheng Luo 2026-12-09  3117  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
