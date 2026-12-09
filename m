Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848207;
	b=ielHx5z3jSv+dDhQGnTZWcQNJwH6A/U0Rq5aYeCMwzSVKo5y9TS/Ao4Nx59D4Y6nO7Uz
	 8/gdRuntPk1mC/DLoH7KwHaEqKtDUCHJDTnMAtGRW5gfoQG427Oq4IcuxqT4ugXziIMqf
	 A3x7tY7RmdZts6jt4PFRSOXzifnFDkkNbl2V9k31vtLZ+ZYFUOUSZEl8xR1RKHQdrzdX9
	 y3YesLovXV46is4vOZWixuWU6n2JpjpmLgobbZkoU2y00F8Dm4c6YMKjEpf94mfllU5xR
	 CFYiwPXo2x7i83Phdl4dW2/LJm67pDaOU6pH26q/XWrwipxe3EnJbVsrl6AAlVCfYvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848207;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=SN9LCySluuY7kgX+d1wgAavPcx5JUmSYUNneloPrgI0=;
	b=jozsTQg1xjMtNEB/MzXxIgVGLAz0Wh/piDx+mluw1jjTOTALaWMzGA40Si85ARXWKnR3
	 3TFk8fdsJwvJ9+AtgqPrxYi5ztiP23CgPNakQ0dU3z6duYw7PKNBfc4U9VahA2mVDX+KT
	 ZqVQQYoV6YbxrqO3WiSWIRsc47pou3sR6cyuiX0+L5OD0oDGwVwkRuFhnPAetZC9R81FP
	 RIrMa861rMlz3AdQTLEykNB/cEn4y5uGN4QWP1swDmvajAbE6WDZrYz1i5hWPAD8LhiC/
	 YmWMFD9xVQ5Ew2V8+1Kk5GbF72fnHejhAyGTNqE19su+7la6ybn4qxb4ONVmIPm+23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BkTnr3T0;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05EA6606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 20:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05EA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BkTnr3T0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796848206; x=1828384206;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=sH/6P0lxWsIXLb7O/fHPMcPTOeIsuswFp37TCITubDw=;
  b=BkTnr3T0yhozXobXyBfRNBca1gCW4A9EbNMmepXjppTPSzBgM6qnboyv
   MPmDEiBrnY9i4BeU85OeGbSXp3sn35XBWYN4kodAISCjGZSS7LaQJdb+s
   HYTE+/FipqeN60DgsXI0puqJxSN/sVMlOLShNd/epAMRVEqoWGpR0zX+M
   Lkr1yLgDFzvrmaxIUOK440XwsXSlgMd8NTul+Ez0IsCNHDBNpz5MWziCW
   mlVQ4uY1JuhCd2Lc/rBSZd5ITdBL15FuBr3uw4HfW0xDhLjR/7AR9ota7
   suS4PwlYnuVjdI/MA2oJYpd2dWgIwgTB2ZtiepNqYM3fjkkH3VW2HAi2a
   w==;
X-CSE-ConnectionGUID: oMezt/VuQwK2cGQll/OUsQ==
X-CSE-MsgGUID: kSVjEfSTRWKHZ8YNDUrcGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="590890"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="590890"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 12:30:06 -0800
X-CSE-ConnectionGUID: tN1/SaiBT5qsccc3KgKOzQ==
X-CSE-MsgGUID: fNeIolpgR9ueL7/ggumtUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15200689"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 09 Dec 2026 12:30:04 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbOIc-000000003sp-0bbJ;
	Wed, 09 Dec 2026 20:30:02 +0000
Date: Thu, 10 Dec 2026 04:29:59 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
Message-ID: <20261210042344.6tadtkhu-lkp@intel.com>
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
CC: llvm@lists.linux.dev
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
[also build test ERROR on akpm-mm/mm-everything linus/master v7.4-rc6 next-20261209]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Chunsheng-Luo/shmem-avoid-materializing-holes-in-private-shmem-mappings/20261209-161555
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
patch link:    https://lore.kernel.org/r/20261209081555.763924-1-luochunsheng%40ustc.edu
patch subject: [PATCH] shmem: avoid materializing holes in private shmem mappings
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: s390-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210042344.6tadtkhu-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 0523313935e4b381b0fe9b4243c204f002073083)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210042344.6tadtkhu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210042344.6tadtkhu-lkp@intel.com/

All errors (new ones prefixed by >>):

>> mm/shmem.c:3082:32: error: call to undeclared function 'my_zero_pfn'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3082 |         entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
         |                                       ^
   mm/shmem.c:3082:32: note: did you mean 'is_zero_pfn'?
   include/linux/pgtable.h:2069:19: note: 'is_zero_pfn' declared here
    2069 | static inline int is_zero_pfn(unsigned long pfn)
         |                   ^
>> mm/shmem.c:3095:38: error: incompatible pointer types passing 'mm_flags_t *' to parameter of type 'const volatile unsigned long *' [-Wincompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
   include/linux/bitops.h:60:50: note: expanded from macro 'test_bit'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:47:17: note: expanded from macro 'bitop'
      47 |          const##op(nr, addr) : op(nr, addr))
         |                        ^~~~
   include/linux/compiler.h:77:42: note: expanded from macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/asm-generic/bitops/generic-non-atomic.h:166:64: note: passing argument to parameter 'addr' here
     166 | const_test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                                                                ^
>> mm/shmem.c:3095:38: error: incompatible pointer types passing 'mm_flags_t *' to parameter of type 'const volatile unsigned long *' [-Wincompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
   include/linux/bitops.h:60:50: note: expanded from macro 'test_bit'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:47:32: note: expanded from macro 'bitop'
      47 |          const##op(nr, addr) : op(nr, addr))
         |                                       ^~~~
   include/linux/compiler.h:77:42: note: expanded from macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   arch/s390/include/asm/bitops.h:49:91: note: passing argument to parameter 'ptr' here
      49 | static __always_inline bool arch_test_bit(unsigned long nr, const volatile unsigned long *ptr)
         |                                                                                           ^
>> mm/shmem.c:3107:6: error: call to undeclared function 'pte_marker_uffd_wp'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3107 |             pte_marker_uffd_wp(vmf->orig_pte))
         |             ^
>> mm/shmem.c:3108:11: error: call to undeclared function 'pte_mkuffd_wp'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3108 |                 entry = pte_mkuffd_wp(entry);
         |                         ^
   mm/shmem.c:3108:11: note: did you mean 'pte_mkuffd'?
   include/asm-generic/pgtable_uffd.h:32:30: note: 'pte_mkuffd' declared here
      32 | static __always_inline pte_t pte_mkuffd(pte_t pte)
         |                              ^
   5 errors generated.


vim +/my_zero_pfn +3082 mm/shmem.c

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
a24567bbe8e91e9 Chunsheng Luo 2026-12-09 @3082  	entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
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
a24567bbe8e91e9 Chunsheng Luo 2026-12-09 @3107  	    pte_marker_uffd_wp(vmf->orig_pte))
a24567bbe8e91e9 Chunsheng Luo 2026-12-09 @3108  		entry = pte_mkuffd_wp(entry);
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
