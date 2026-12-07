Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639837;
	b=lMhd5cWjayL9S5ULPYdz57vu+AmqOgp816gsBz6x5ORa2NQPm0FJOGoZMykdaU3aLBRE
	 QB4etljpg+Nyobqpr7JvGxgxpxOnQDw3BviotUpck5OqNE91f0rJDqwDQjdTwe6ZvBZdj
	 wXL+xQW4QGxaE0WsZzVCSvhnPAfMR5uRZWNBfEv4FqR9Vkb4MSNGk7kQOHdkM+vpLKb/J
	 +ePxVHvUaj/7AreVnslpiVSBFBvX3siOBRP1tr2abvESDCX3Ct1s4B5axnDnxCm4yEiXu
	 cR9SK1RBi+rRXlmSWKoprUkTi2ReFymkeXwq3VjX3YxNtWO9p1wHDU7d0V+nCLmIUIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639837;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=tMt6t8zbRubIiAWvbSlJd4k6EXiCT3jZ0zq3TCMpk4o=;
	b=bM5B+cXckax7Gp8secEVfoVdeW4OlTLwwkTfKXpeoFU+I4anQ/VHPXbBc05fi71xPBgN
	 RSapPmHwMJUGRpKdltU+9MkoWIZ6TUMbpzhyF6cJAwN/yg7ty5uplcxhrPm4hf6k/vjQ5
	 mtWiuAcT28mwC7brxaZ7OzWO5Yv7kB1UNAhqpgnEC6Hq+zUF5+lfZkKsTUHcepj3Ap0GS
	 KK875+qBSVYFGraPhzvklQHb9uvCds0shf5qwo565nRiInvU7JYe7SGzjv9Kh7366lMbR
	 XUlQRK1qNKuhDDL4eGOi6HXHDlQ0t9uHyRGfDeux3G9En6KIrx7AJKX4X+kB08KkkbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BqlWTUgm;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41186606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 10:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41186606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BqlWTUgm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796639836; x=1828175836;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=tMt6t8zbRubIiAWvbSlJd4k6EXiCT3jZ0zq3TCMpk4o=;
  b=BqlWTUgmXaaL/BEVFqDnalh8v5lIh+7TwF1FWTnLgzBfwVcshMkpVPk/
   2c6fvc/vO5i7WXTrLO05lNi6WBjIOj3TYzXGrJKmV4QiuywJOokWEfl/A
   hvLU2KJQFwvU1kVRSMpwSR3twFE4TtCG1aHGFnK0G2K0/tYQ9dEMzfTJC
   XimHB7lsNMIZ/ekzR5D3tGKygRFmMxVUzGeDKltbeDVmFiTcKKGevMouA
   WHaPyfCusry9LtvvpA5t9gcL+vu3BWNWOeM3J20sFHNWYYVuqtEiXqlUU
   jJbIAzn2c/mbGopVZPAF/p2qv9B86ccBUVXXvYpbtlbKqOA1nEjrho5i/
   A==;
X-CSE-ConnectionGUID: TQcwkMuVQ+yXBUotnxL8vA==
X-CSE-MsgGUID: GhV5jNhqQ1msOwV7ojW3/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5469852"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5469852"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:37:16 -0800
X-CSE-ConnectionGUID: 9T9c1GtWQMyqdT9M1pkMgw==
X-CSE-MsgGUID: ydtxSNzzTuGqPj6WT/IyMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14686604"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 07 Dec 2026 02:37:15 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaW5o-00000001pQD-3f57;
	Mon, 07 Dec 2026 10:37:12 +0000
Date: Mon, 7 Dec 2026 18:36:57 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [RFC PATCH v1 1/4] mm: introduce VM_VOLATILE and
 MADV_VOLATILE/MADV_NONVOLATILE VMA handling
Message-ID: <20261207183437.v5HtP4vE-lkp@intel.com>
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
:::::: Manual check reason: "linux-review patch is more than 7 days old, verify it wasn't already superseded"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261130083407.2669584-2-hiro@pisnp.net>
References: <20261130083407.2669584-2-hiro@pisnp.net>
TO: Hirotaka Yamagata <hiro@pisnp.net>

Hi Hirotaka,

[This is a private test report for your RFC patch.]
kernel test robot noticed the following build errors:

[auto build test ERROR on cee9395acd8043be0644b25c34bfa86623f2b935]

url:    https://github.com/intel-lab-lkp/linux/commits/Hirotaka-Yamagata/mm-introduce-VM_VOLATILE-and-MADV_VOLATILE-MADV_NONVOLATILE-VMA-handling/20261130-173404
base:   cee9395acd8043be0644b25c34bfa86623f2b935
patch link:    https://lore.kernel.org/r/20261130083407.2669584-2-hiro%40pisnp.net
patch subject: [RFC PATCH v1 1/4] mm: introduce VM_VOLATILE and MADV_VOLATILE/MADV_NONVOLATILE VMA handling
:::::: branch date: 6 days ago
:::::: commit date: 6 days ago
config: alpha-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207183437.v5HtP4vE-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207183437.v5HtP4vE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207183437.v5HtP4vE-lkp@intel.com/

All errors (new ones prefixed by >>):

   mm/mvolatile.c: In function 'check_volatile_range':
>> mm/mvolatile.c:27:42: error: 'MADV_VOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
      27 |         bool make_volatile = behavior == MADV_VOLATILE;
         |                                          ^~~~~~~~~~~~~
         |                                          VMA_VOLATILE
   mm/mvolatile.c:27:42: note: each undeclared identifier is reported only once for each function it appears in
   mm/mvolatile.c: In function 'madvise_volatile':
   mm/mvolatile.c:112:33: error: 'MADV_VOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
     112 |                 if (behavior == MADV_VOLATILE) {
         |                                 ^~~~~~~~~~~~~
         |                                 VMA_VOLATILE
--
   mm/madvise.c: In function 'madvise_behavior_valid':
>> mm/madvise.c:1552:14: error: 'MADV_VOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
    1552 |         case MADV_VOLATILE:
         |              ^~~~~~~~~~~~~
         |              VMA_VOLATILE
   mm/madvise.c:1552:14: note: each undeclared identifier is reported only once for each function it appears in
>> mm/madvise.c:1553:14: error: 'MADV_NONVOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
    1553 |         case MADV_NONVOLATILE:
         |              ^~~~~~~~~~~~~~~~
         |              VMA_VOLATILE
   mm/madvise.c: In function 'do_madvise':
   mm/madvise.c:2016:25: error: 'MADV_VOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
    2016 |         if (behavior == MADV_VOLATILE || behavior == MADV_NONVOLATILE) {
         |                         ^~~~~~~~~~~~~
         |                         VMA_VOLATILE
   mm/madvise.c:2016:54: error: 'MADV_NONVOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
    2016 |         if (behavior == MADV_VOLATILE || behavior == MADV_NONVOLATILE) {
         |                                                      ^~~~~~~~~~~~~~~~
         |                                                      VMA_VOLATILE
   mm/madvise.c: In function 'vector_madvise':
   mm/madvise.c:2057:25: error: 'MADV_VOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
    2057 |         if (behavior == MADV_VOLATILE || behavior == MADV_NONVOLATILE)
         |                         ^~~~~~~~~~~~~
         |                         VMA_VOLATILE
   mm/madvise.c:2057:54: error: 'MADV_NONVOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
    2057 |         if (behavior == MADV_VOLATILE || behavior == MADV_NONVOLATILE)
         |                                                      ^~~~~~~~~~~~~~~~
         |                                                      VMA_VOLATILE


vim +27 mm/mvolatile.c

1be515983aedbf2 Hirotaka Yamagata 2026-11-30  20  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  21  static int check_volatile_range(struct mm_struct *mm, unsigned long start,
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  22  				unsigned long end, int behavior)
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  23  {
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  24  	VMA_ITERATOR(vmi, mm, start);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  25  	unsigned long prev_end = start;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  26  	struct vm_area_struct *vma;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30 @27  	bool make_volatile = behavior == MADV_VOLATILE;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  28  	int splits = 0;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  29  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  30  	for_each_vma_range(vmi, vma, end) {
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  31  		if (vma->vm_start > prev_end)
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  32  			return -ENOMEM;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  33  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  34  		if (vma_test_any_mask(vma, VMA_SPECIAL_FLAGS) ||
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  35  		    vma_test_any(vma, VMA_MIXEDMAP_BIT, VMA_HUGETLB_BIT))
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  36  			return -EINVAL;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  37  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  38  		if (vma->vm_file)
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  39  			return -EINVAL;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  40  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  41  		/*
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  42  		 * Mlocked memory is not purged and sealed memory must not be
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  43  		 * discarded, so neither may become volatile. MADV_NONVOLATILE
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  44  		 * stays allowed.
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  45  		 */
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  46  		if (make_volatile && vma_test(vma, VMA_LOCKED_BIT))
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  47  			return -EINVAL;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  48  		if (make_volatile && vma_is_sealed(vma))
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  49  			return -EPERM;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  50  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  51  		/* Only the first and last VMA can need a split. */
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  52  		if (vma_is_volatile(vma) != make_volatile)
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  53  			splits += (vma->vm_start < start) + (vma->vm_end > end);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  54  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  55  		prev_end = vma->vm_end;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  56  	}
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  57  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  58  	if (prev_end < end)
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  59  		return -ENOMEM;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  60  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  61  	/*
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  62  	 * Fail before changing any VMA if the splits would exceed
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  63  	 * max_map_count, rather than in split_vma() after earlier VMAs have
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  64  	 * been changed.
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  65  	 */
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  66  	if (splits && mm->map_count + splits > get_sysctl_max_map_count())
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  67  		return -ENOMEM;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  68  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  69  	return 0;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  70  }
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  71  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
