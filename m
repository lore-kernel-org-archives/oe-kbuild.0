Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887372;
	b=jrlOXwohIGCmSvPsPHvZddxoCB0bLbdtHHKCDJ2AywkOQY75GmQ/LqqCGw3FzjySXrAZ
	 /P300W4iPR2f30QMcrBkGf1Sy5QFND30xzLgWCV3JrTb7VQXXpj1+gBmY9/HJ8GHRy2l3
	 LL3TFInQut1AeZKpnVanDzRg7HJNSpVjkaIzoUfuCgvkhvZEtqTbGbvrD0WADTqj0Jj5v
	 8ZdZph+1/DfsplmMlgmQRbtzw+lhUTaPmPfaV7hcv9Dt8XlumLZQ6qhytLT/Z8q2b64s0
	 myHoSXWUrQsUN9OnXu51VW5vbU9cn7Rbj6Wq1DJoZYHVbuipUyAoncpCAk711YbSVOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rDdncRKtDI+mvEakrPbM8xQJ3GJ3YO2YUW/FH8/ylx4=;
	b=ts2+k4MCS6VAkd6ObUiOSNoQA3v2RtvV60HtKMKS97kKzmnsWma0hxiVV/AYOt2X5J1P
	 +cTbuPQKBNz5QnNiKSwn2Z60mTPKGO1Aq+FchzupIXYcwved16iu+JrcZs1fUYk1HS5S5
	 1psVZbwnkQ2DtY5juTVWSJpfZrsgELr4xwi2KBT7C+O9g+7zTsdgi/+RMLBpmuPi0+1jW
	 JgP65xDIgVtmyo1zjy5121m9IxTgbk4wLBleqwueaCC79xwHcKFony6dMqTQUeMvBGOF9
	 0PuUb395i+Twa8x/2T21U6yo85EWeVCoODbMU7Q0JqdcftnT654zUK7HNjQ8eHJYpbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hJuv1WWB;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BDE606A684
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 10:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BDE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hJuv1WWB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798887372; x=1830423372;
  h=date:from:to:cc:subject:message-id;
  bh=rDdncRKtDI+mvEakrPbM8xQJ3GJ3YO2YUW/FH8/ylx4=;
  b=hJuv1WWB0dMtVAz/IYjAEq2uJiTr4bY0ASBfRxHw+7V78lQT7fPHY/4F
   2sMLyNUcMg8WUYDvM/pL+k29xviNB17lD8sYjODT/XRYfduDeLu2ZQ6w/
   bRN9oOA+NzcPrMDM9w5JfaZYErPhKCyx9Tj0wn4ILTE1Le3nDlKZ7iqoH
   r6q/Fhk15gM34ohPJoQ+9No3IPJx750CcyV2xrKk/VGA5U/wxMvUEoTgr
   EBPWnF86Ay8LawKkSygJaUOZ6DF65EAZXTtgJ4/2zzt/52T7Kk1eKgpLX
   AkoeJYV2oI8FjQ/iB1RkUoabKO+XdsbjcHJDuDiDUC16x5T3NzaT8IZ2R
   Q==;
X-CSE-ConnectionGUID: aBAirmbdSjuePr66+yWIhA==
X-CSE-MsgGUID: bpw7PT9YRTqlF5iezXRtPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7642032"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7642032"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:56:09 -0800
X-CSE-ConnectionGUID: BWjOyi/CRuu9Db+F7A3rAg==
X-CSE-MsgGUID: LhpFq4p/Q+Cfx2Q4jTqncQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21061740"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 02 Jan 2027 02:56:09 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjwmM-000000001FF-35EH;
	Sat, 02 Jan 2027 10:56:06 +0000
Date: Sat, 02 Jan 2027 11:55:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [bvanassche:thread-safety 591/612] mm/userfaultfd.c:789
 mfill_hugetlb_get_vma() warn: bitwise AND condition is false here
Message-ID: <20270102115107.r4klodBh-lkp@intel.com>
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
:::::: branch date: 17 hours ago
:::::: commit date: 17 hours ago
config: powerpc64-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102115107.r4klodBh-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270102115107.r4klodBh-lkp@intel.com/

New smatch warnings:
mm/userfaultfd.c:789 mfill_hugetlb_get_vma() warn: bitwise AND condition is false here
mm/hugetlb.c:6631 hugetlb_fault() warn: inconsistent returns 'fault_mutex'.

Old smatch warnings:
arch/powerpc/include/asm/book3s/64/pgtable.h:678 pte_swp_soft_dirty() warn: bitwise AND condition is false here
arch/powerpc/include/asm/book3s/64/pgtable.h:678 pte_swp_soft_dirty() warn: bitwise AND condition is false here

vim +789 mm/userfaultfd.c

fc71884a5f599a6 Axel Rasmussen  2023-07-07  763  
60d4d2d2b40e44c Mike Kravetz    2017-02-22  764  #ifdef CONFIG_HUGETLB_PAGE
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  765  static int mfill_hugetlb_get_vma(struct userfaultfd_ctx *ctx,
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  766  				 struct mm_struct *dst_mm,
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  767  				 unsigned long dst_start, unsigned long len,
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  768  				 unsigned long vma_hpagesize,
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  769  				 uffd_flags_t flags,
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  770  				 struct vm_area_struct **dst_vmap)
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  771  	__cond_acquires_shared(0, &ctx->map_changing_lock)
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  772  {
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  773  	struct vm_area_struct *dst_vma;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  774  	int err;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  775  
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  776  	dst_vma = uffd_mfill_lock(dst_mm, dst_start, len);
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  777  	if (IS_ERR(dst_vma))
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  778  		return PTR_ERR(dst_vma);
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  779  
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  780  	err = -ENOENT;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  781  	if (!vma_is_hugetlb(dst_vma))
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  782  		goto out_unlock_vma;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  783  
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  784  	err = -EINVAL;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  785  	if (vma_hpagesize != vma_kernel_pagesize(dst_vma))
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  786  		goto out_unlock_vma;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  787  
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  788  	/* The range may have been re-registered without WP meanwhile. */
7b991d7a4f5ebcb Bart Van Assche 2026-12-29 @789  	if ((flags & MFILL_ATOMIC_WP) && !(dst_vma->vm_flags & VM_UFFD_WP))
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  790  		goto out_unlock_vma;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  791  
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  792  	/*
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  793  	 * If memory mappings are changing because of non-cooperative
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  794  	 * operation (e.g. mremap) running in parallel, bail out and
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  795  	 * request the user to retry later
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  796  	 */
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  797  	down_read(&ctx->map_changing_lock);
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  798  	if (atomic_read(&ctx->mmap_changing)) {
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  799  		up_read(&ctx->map_changing_lock);
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  800  		err = -EAGAIN;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  801  		goto out_unlock_vma;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  802  	}
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  803  
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  804  	*dst_vmap = dst_vma;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  805  	return 0;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  806  
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  807  out_unlock_vma:
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  808  	uffd_mfill_unlock(dst_vma);
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  809  	return err;
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  810  }
7b991d7a4f5ebcb Bart Van Assche 2026-12-29  811  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
