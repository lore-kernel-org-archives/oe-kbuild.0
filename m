Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644807;
	b=WkLEe7TCR2HemadqCXqRVU2QxPnjho/q2qbAIKTGzuO9xAk78Q3DDuhc5w63QRDwhD5P
	 Ej8zButHQrG8UDqsImChLnrJ559Ln2x4s881RN06KKqlmYl9cL8FMJYimh2ybojVbbUdO
	 tMa/6+f+3eM5J/pSx55Xm+dGyqqbAZvXmBjFZThj59H0KhN05RxjOCefBTuidHGOu29jg
	 LOAb499VlplFdtVxSfNq0tCWGEWbv8qtmKmXU9ehvwaNKKDoH3gg2frolLt1E1hg5Zfi3
	 mhNiK97NuWv5MyYLSl8h+O3MEir9ic524MIjgKNs3Lnie99qwUz3qtyZSHBjgBXO0AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644807;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=yWbvE6YkGh7k1HezMNlX8P+HKjJcQdNboKP9iqNhc7M=;
	b=IUovbAAI44vSAWX9bP4gHbhyVv7kND1o9GyGLnf6XFuovNbFBgW3l6QIxkZz1idCIAnt
	 LHp081ovKpqV1f2IaGaH7GkIh5nX17CqcWZrA6Iy8GkzTDWXzeYfJ8RsAQ4oVY1BygAVt
	 qWnRhn18diCcL9AMufhLcUPrISfDRf5zj+7Bkhyrd/09G2/iiEE3jUKeDmI4/UDEy3hNS
	 lVKWJ8A5/38/fFSNB1NEXCm89WMppNby1gWaicVdeC2ZBR9a4hFWX00yj+NKt4jwT3iU4
	 iqMnhMOgMFohhuzteI5KbYr5E+01yPuaGGv5FaaXEdzgGcrhtmHRzs9KZGKqS25qrFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xa5kjQ8q;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830D1606D9A1
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 12:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830D1606D9A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xa5kjQ8q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796644807; x=1828180807;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=yWbvE6YkGh7k1HezMNlX8P+HKjJcQdNboKP9iqNhc7M=;
  b=Xa5kjQ8q+sIYNc/ICwMX+4v30pIIiWDWK3USBkJ45aJqJjKapjEwP1m2
   y2RK3xvMsTJ3s9Bxy393eYG301nxesLIzE4Bnqz08nR6KqTZ3MUbrvun2
   dSUd/P+7zHp7XIuSArNxQeLmsk0UqFHk3kM45Eh/p2KHWrGIjiKY/mtxG
   xHAXlNiTHx0rHpz2AGF3yTgYLqp18IvSFDFe6WX1d7ux7mtS0HO5LiywY
   6AK3qfOdGej4gBHAV1Y/pO5uvfQYJlrxxipZFL0t8CUkYtfUWfnzzHaw9
   X3Ga4JDBW9ZFhCMjJc5H4JeCZr1qV1/TSBXSQw5VM2zkJ2JLWqygUWl+8
   g==;
X-CSE-ConnectionGUID: RAUbW7V1TdeJQkroLrIS0g==
X-CSE-MsgGUID: EhCkervsTwi4Fj0wNuAsBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5562565"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5562565"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:58:20 -0800
X-CSE-ConnectionGUID: mq6288QTRrC5GgOcUN5tCQ==
X-CSE-MsgGUID: wVQ4FzZESK6WEOdHmEaf4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14948514"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 03:58:19 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaXMG-00000001pWf-33YX;
	Mon, 07 Dec 2026 11:58:16 +0000
Date: Mon, 7 Dec 2026 19:57:40 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [RFC PATCH v1 3/4] mm/volatile: purge volatile anonymous folios
 during reclaim
Message-ID: <20261207195551.E5JbbMYe-lkp@intel.com>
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
In-Reply-To: <20261130083407.2669584-4-hiro@pisnp.net>
References: <20261130083407.2669584-4-hiro@pisnp.net>
TO: Hirotaka Yamagata <hiro@pisnp.net>

Hi Hirotaka,

[This is a private test report for your RFC patch.]
kernel test robot noticed the following build errors:

[auto build test ERROR on cee9395acd8043be0644b25c34bfa86623f2b935]

url:    https://github.com/intel-lab-lkp/linux/commits/Hirotaka-Yamagata/mm-introduce-VM_VOLATILE-and-MADV_VOLATILE-MADV_NONVOLATILE-VMA-handling/20261130-173404
base:   cee9395acd8043be0644b25c34bfa86623f2b935
patch link:    https://lore.kernel.org/r/20261130083407.2669584-4-hiro%40pisnp.net
patch subject: [RFC PATCH v1 3/4] mm/volatile: purge volatile anonymous folios during reclaim
:::::: branch date: 6 days ago
:::::: commit date: 6 days ago
config: alpha-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207195551.E5JbbMYe-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207195551.E5JbbMYe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207195551.E5JbbMYe-lkp@intel.com/

All errors (new ones prefixed by >>):

   mm/mvolatile.c: In function 'check_volatile_range':
   mm/mvolatile.c:67:42: error: 'MADV_VOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
      67 |         bool make_volatile = behavior == MADV_VOLATILE;
         |                                          ^~~~~~~~~~~~~
         |                                          VMA_VOLATILE
   mm/mvolatile.c:67:42: note: each undeclared identifier is reported only once for each function it appears in
   mm/mvolatile.c: In function 'madvise_volatile':
   mm/mvolatile.c:156:33: error: 'MADV_VOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
     156 |                 if (behavior == MADV_VOLATILE) {
         |                                 ^~~~~~~~~~~~~
         |                                 VMA_VOLATILE
>> mm/mvolatile.c:184:25: error: 'MADV_NONVOLATILE' undeclared (first use in this function); did you mean 'VMA_VOLATILE'?
     184 |         if (behavior == MADV_NONVOLATILE)
         |                         ^~~~~~~~~~~~~~~~
         |                         VMA_VOLATILE


vim +184 mm/mvolatile.c

1be515983aedbf2 Hirotaka Yamagata 2026-11-30  111  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  112  /**
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  113   * madvise_volatile() - Mark or unmark the VMAs in [start, end) volatile
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  114   * @mm: target mm_struct
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  115   * @start: start address, page aligned
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  116   * @end: end address (exclusive), page aligned
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  117   * @behavior: %MADV_VOLATILE or %MADV_NONVOLATILE
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  118   *
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  119   * The whole range is checked before any VMA is changed, so unmapped holes,
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  120   * unsupported VMAs and VMA splits beyond max_map_count fail with nothing
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  121   * changed. Only an allocation failure while splitting or merging a VMA can
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  122   * leave a prefix of the range changed; %MADV_NONVOLATILE then returns the
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  123   * error without consuming purged pages, so that a retry reports them.
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  124   *
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  125   * Return: 0 on success, 1 if %MADV_NONVOLATILE found purged pages in the
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  126   * range, or a negative errno.
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  127   */
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  128  int madvise_volatile(struct mm_struct *mm, unsigned long start, unsigned long end, int behavior)
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  129  {
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  130  	VMA_ITERATOR(vmi, mm, start);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  131  	struct vm_area_struct *vma, *prev;
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  132  	bool validated = false;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  133  	int ret = 0;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  134  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  135  	if (start >= TASK_SIZE || end > TASK_SIZE)
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  136  		return -EINVAL;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  137  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  138  	if (mmap_write_lock_killable(mm))
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  139  		return -EINTR;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  140  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  141  	ret = check_volatile_range(mm, start, end, behavior);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  142  	if (ret)
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  143  		goto out;
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  144  	validated = true;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  145  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  146  	vma = vma_iter_load(&vmi);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  147  	prev = vma_prev(&vmi);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  148  	if (start > vma->vm_start)
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  149  		prev = vma;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  150  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  151  	for_each_vma_range(vmi, vma, end) {
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  152  		const unsigned long curr_start = max(vma->vm_start, start);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  153  		const unsigned long curr_end = min(vma->vm_end, end);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  154  		vma_flags_t vma_flags = vma->flags;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  155  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  156  		if (behavior == MADV_VOLATILE) {
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  157  			if (!vma_is_volatile(vma)) {
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  158  				vma_flags_set(&vma_flags, VMA_VOLATILE_BIT);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  159  				vma = vma_modify_flags(&vmi, prev, vma, curr_start,
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  160  						       curr_end, &vma_flags);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  161  				if (IS_ERR(vma)) {
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  162  					ret = PTR_ERR(vma);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  163  					goto out;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  164  				}
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  165  				vma_start_write(vma);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  166  				vma_set_flags(vma, VMA_VOLATILE_BIT);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  167  			}
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  168  		} else { /* MADV_NONVOLATILE */
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  169  			if (vma_is_volatile(vma)) {
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  170  				vma_flags_clear(&vma_flags, VMA_VOLATILE_BIT);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  171  				vma = vma_modify_flags(&vmi, prev, vma, curr_start,
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  172  						       curr_end, &vma_flags);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  173  				if (IS_ERR(vma)) {
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  174  					ret = PTR_ERR(vma);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  175  					goto out;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  176  				}
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  177  				vma_start_write(vma);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  178  				vma_clear_flags(vma, VMA_VOLATILE_BIT);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  179  			}
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  180  		}
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  181  		prev = vma;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  182  	}
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  183  
b84d4965e847e3c Hirotaka Yamagata 2026-11-30 @184  	if (behavior == MADV_NONVOLATILE)
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  185  		ret = mvolatile_check_purged(mm, start, end);
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  186  
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  187  out:
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  188  	mmap_write_unlock(mm);
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  189  	/* Outside mmap_lock: static_branch_enable() takes cpus_read_lock(). */
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  190  	if (validated && behavior == MADV_VOLATILE &&
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  191  	    !static_key_enabled(&volatile_ranges_key))
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  192  		static_branch_enable(&volatile_ranges_key);
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  193  	return ret;
1be515983aedbf2 Hirotaka Yamagata 2026-11-30  194  }
b84d4965e847e3c Hirotaka Yamagata 2026-11-30  195  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
