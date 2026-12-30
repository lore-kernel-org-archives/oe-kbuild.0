Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624312;
	b=sllo8/z5fS5ZoHKBh/R3ZxTxJ04RJyuC5JKVmyDSEfA4ZswC5/CkJo1C/ocZKHb5dpaW
	 NUbVO5AHOcB7GbZH4N6fQ3ipTQNZEy+vB5LZuAIjdQoy5Fi9RMKjdVmJtAGesiSz4uHdz
	 Y7ATf/4ZFQgc8T4hmuP0kObbGpmm4A/KyGwg91n+63q8NAI8DP2eSs+FaJwit7PHESmcm
	 CTo3P1+N9kJAEJYDpv+4i3qFZO+DTX98Ti6rhHirpO/UdygWenciOP72I0kJYa99kWlu7
	 dgQ+XOxxx+qLA4zlmisyLlEnAFGiVtFzIPPpql/Z5I8TxfEN+XUUKAm7CehRgyk6R4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624312;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=W2JQ0eNjaaXb18Gb+cxzRhVIxm8aMuER6AOQCDHbUyA=;
	b=g2SFJvyyJ5XcpFjwCPLSkl6IcLbERWpTmeXv3CSOcnM/ZRg4Q1aEjfc1UGAQHz8H9L/+
	 2gFCc0dSNgCZEt0ar0RRS9F0rIiCTjfeH9PHSRQHFFAF8y4cweoIMFX5B1hlEJUbywBZX
	 3bLc2Q26/eOoOvML3+0OTmC8gDa7zbOIXhjvmAyieP1KG/JEBZz6aBanOBT5OTB0AVTA+
	 z2vePWd1+ax5YaTzHrctDpexcU+zUpvnWCDGeitBJ0pb+acvSurVLwdrIEueRb1cZWiLV
	 sFqy9bV9kxQF+M1584bTu5LkI4t57IM+EyBvXD/0FOTumHD39LrX4JSJY7fphsThN8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iyZ2fOvw;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73802606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 09:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73802606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iyZ2fOvw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798624313; x=1830160313;
  h=date:from:to:cc:subject:message-id;
  bh=W2JQ0eNjaaXb18Gb+cxzRhVIxm8aMuER6AOQCDHbUyA=;
  b=iyZ2fOvwrh5t1P8TOudZ8zhMWO3dP6sJzaiKl+qqHklPcTv7OkTj9UTp
   vdTDBPpGeDApKRzPXiNypZ+2zm8c8NFXtKO0bEsu38xXAtOe2BIZmCOBk
   ugVxgJ5IvejMkk3SIYZ0EtvDlHxaJ4S2LRfqJ7AJoByYOy4htpyJpCCOz
   7Iqu+yY1vqsUrY1eFyhyyBsxdBS56tjayVxFuEWut9IVB50LeqATVkSKj
   spmSnpIfpor0qhqlnGsu11S/+X6u2+6bbllWwFXUz7JoHjN9ePOTmUlTs
   RQi9FgG5dVCCZjDrnfVZZUPPI6wJQyZkVyPyY406qcrbYasXU98Dv2u2B
   w==;
X-CSE-ConnectionGUID: YEMa6T91R2G6E9iH2SGJxQ==
X-CSE-MsgGUID: WHSxnCKTQX2wHvCrmgUBkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7438877"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7438877"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 01:51:53 -0800
X-CSE-ConnectionGUID: Nt4gnlM/TJyiIzELcJJuJw==
X-CSE-MsgGUID: RKEI3lh9TFKWzECzrLg1iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17459635"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 30 Dec 2026 01:51:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiqLV-000000004Zl-0uo6;
	Wed, 30 Dec 2026 09:51:49 +0000
Date: Wed, 30 Dec 2026 10:50:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_tlb_inval.c:484:1-20:
 xe_tlb_inval_idle() asserts &tlb_inval->seqno_lock is held but lacks
 __must_hold(&tlb_inval->seqno_lock) or
 __must_hold_shared(&tlb_inval->seqno_lock); check prototype
Message-ID: <20261230104944.A9KqKHnl-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Matthew Brost <matthew.brost@intel.com>
CC: Stuart Summers <stuart.summers@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 6b42b635d6a20fd418ecc7c4c3ad52ef99fe7227 drm/xe: Add xe_tlb_inval_idle helper
date:   12 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 12 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230104944.A9KqKHnl-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6b42b635d6a2 ("drm/xe: Add xe_tlb_inval_idle helper")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230104944.A9KqKHnl-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_tlb_inval.c:226:1-20: xe_tlb_inval_reset_timeout() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
   drivers/gpu/drm/xe/xe_tlb_inval.c:236:1-20: xe_tlb_inval_seqno_past() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
>> drivers/gpu/drm/xe/xe_tlb_inval.c:484:1-20: xe_tlb_inval_idle() asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock) or __must_hold_shared(&tlb_inval->seqno_lock); check prototype
   drivers/gpu/drm/xe/xe_tlb_inval.c:47:1-20: xe_tlb_inval_fence_signal() asserts &fence->tlb_inval->pending_lock is held but lacks __must_hold(&fence->tlb_inval->pending_lock) or __must_hold_shared(&fence->tlb_inval->pending_lock)

vim +484 drivers/gpu/drm/xe/xe_tlb_inval.c

6b42b635d6a20fd Matthew Brost 2026-01-16  471  
6b42b635d6a20fd Matthew Brost 2026-01-16  472  /**
6b42b635d6a20fd Matthew Brost 2026-01-16  473   * xe_tlb_inval_idle() - Initialize TLB invalidation is idle
6b42b635d6a20fd Matthew Brost 2026-01-16  474   * @tlb_inval: TLB invalidation client
6b42b635d6a20fd Matthew Brost 2026-01-16  475   *
6b42b635d6a20fd Matthew Brost 2026-01-16  476   * Check the TLB invalidation seqno to determine if it is idle (i.e., no TLB
6b42b635d6a20fd Matthew Brost 2026-01-16  477   * invalidations are in flight). Expected to be called in the backend after the
6b42b635d6a20fd Matthew Brost 2026-01-16  478   * fence has been added to the pending list, and takes this into account.
6b42b635d6a20fd Matthew Brost 2026-01-16  479   *
6b42b635d6a20fd Matthew Brost 2026-01-16  480   * Return: True if TLB invalidation client is idle, False otherwise
6b42b635d6a20fd Matthew Brost 2026-01-16  481   */
6b42b635d6a20fd Matthew Brost 2026-01-16  482  bool xe_tlb_inval_idle(struct xe_tlb_inval *tlb_inval)
6b42b635d6a20fd Matthew Brost 2026-01-16  483  {
6b42b635d6a20fd Matthew Brost 2026-01-16 @484  	lockdep_assert_held(&tlb_inval->seqno_lock);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
