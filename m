Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589261;
	b=q/GO85uIFCkH3SS1RzjK2SwhyZPDsGwx8LXshAJf8EhVEieMHVNjUmtChIMXCxjW4Z3U
	 kqqapA7SDxlSFh2zw6WR9cU8p0NKk2bbZOye+bJIGfLKNAFZJRA+dchbPjC1Pgau8uIs3
	 Rc/3wUMRe1JerAXpmY8+HlGLaR2i87e7D9CGJ+pT8tyIH7RdtWaB7y16kMZxBWMELyIVN
	 6+XHxuB+1Iyq9EcSNvso/NmEi8GOVswLbp2EKAfpOfFw9Ti7Lvqvt/CTz6AGm/6jsmD2a
	 3JNagt6OWhPx8jjcEVQTVBgLTdLhDME9bitqFkRM3g9HrL8WuujHtOpwMD69OOvJ9zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mcUj4/sfaKeFHi8uMeCSFn6rnm0pcFBfT7iABO/Z15A=;
	b=EP9HB+EdSPklNR+lHTdgn3IOqmhvL0FmOkEOit13WmP2GdUwNJBpU4UubaQwP3wsGUgC
	 PdgHCIDKcFrWjkHFdPVax/m0pWMR8akAte4PIBIxjtywYsEx/koPPRBH0VAfoLt0kDBp1
	 vcglM7bxYrJR29C3VpNeaCcbmKnURh1zJNUj1iDG51zghuHpunYtG3WH0PYE7RsT9wYHd
	 qjbyhxQt3SEbaFmi494vkdbpzLFI7WiuG/+s3pKCd3Mo+PxmAocK57P0Y9mdYPptthXZv
	 QFquvxqNKClMAupQ4/xp07VMdTxtLwekZccG1LkX5uZ+aj9OnhjRVSFMTnDjiQJ2iow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SpKmketL;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA0C606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 00:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SpKmketL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798589261; x=1830125261;
  h=date:from:to:cc:subject:message-id;
  bh=mcUj4/sfaKeFHi8uMeCSFn6rnm0pcFBfT7iABO/Z15A=;
  b=SpKmketLCeE/hzci7hB5Cao27wW68WHdxYcGO8jLnMBGaz+qefSwsFMc
   1TkC1qTqNY2evNOPq1bI83W7NqwYkdAwtQrJB9QSWTpWmqYYwlLBOszfw
   R0+/tRnihEjK3P8xClbeHRlWRQ1SsxWFvUH5YPV2igIFUik1mXQFv2+qF
   AU2xZnp1RQMoHT+uJmA7jfjDRYtgzxAc3nn0eKPm40BWYp7/NmhiujdWm
   lRC98qeuX/f7AafsphOs157V7rro6UTfjufoanGMY5qlUJVAsjSOlU+dM
   P9tdFOXjSNTZH7b14CeoYjDciRbfL6SJXtLMfOwou4sdThlZ93YVWHoAG
   Q==;
X-CSE-ConnectionGUID: flPmvm5oR2Kop1Aa8DA9jQ==
X-CSE-MsgGUID: Wv0CZuJ8Sk+AAHg5sdAKfg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7507490"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7507490"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 16:07:40 -0800
X-CSE-ConnectionGUID: XE6FsjrlRm2hWlp0PYYrhw==
X-CSE-MsgGUID: gohAkjcJQsOcu/ruzGhtuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="18378325"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 29 Dec 2026 16:07:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xihE8-000000004RD-3bN9;
	Wed, 30 Dec 2026 00:07:36 +0000
Date: Wed, 30 Dec 2026 01:06:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_guc_tlb_inval.c:195:1-20:
 send_tlb_inval_asid_ppgtt() asserts &tlb_inval->seqno_lock is held but lacks
 __must_hold(&tlb_inval->seqno_lock) or
 __must_hold_shared(&tlb_inval->seqno_lock)
Message-ID: <20261230010214.UjiDlTgl-lkp@intel.com>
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
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 2d93d5d53024257e686b3aa839e148cde776e35e drm/xe: Add send_tlb_inval_ppgtt helper
date:   12 months ago
:::::: branch date: 30 hours ago
:::::: commit date: 12 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230010214.UjiDlTgl-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2d93d5d53024 ("drm/xe: Add send_tlb_inval_ppgtt helper")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230010214.UjiDlTgl-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_guc_tlb_inval.c:195:1-20: send_tlb_inval_asid_ppgtt() asserts &tlb_inval->seqno_lock is held but lacks __must_hold(&tlb_inval->seqno_lock) or __must_hold_shared(&tlb_inval->seqno_lock)

vim +195 drivers/gpu/drm/xe/xe_guc_tlb_inval.c

db16f9d90c1d97a Matthew Brost 2025-08-26  188  
2d93d5d53024257 Matthew Brost 2026-01-16  189  static int send_tlb_inval_asid_ppgtt(struct xe_tlb_inval *tlb_inval, u32 seqno,
2d93d5d53024257 Matthew Brost 2026-01-16  190  				     u64 start, u64 end, u32 asid,
2d93d5d53024257 Matthew Brost 2026-01-16  191  				     struct drm_suballoc *prl_sa)
2d93d5d53024257 Matthew Brost 2026-01-16  192  {
2d93d5d53024257 Matthew Brost 2026-01-16  193  	struct xe_guc *guc = tlb_inval->private;
2d93d5d53024257 Matthew Brost 2026-01-16  194  
2d93d5d53024257 Matthew Brost 2026-01-16 @195  	lockdep_assert_held(&tlb_inval->seqno_lock);
2d93d5d53024257 Matthew Brost 2026-01-16  196  
2d93d5d53024257 Matthew Brost 2026-01-16  197  	if (guc_to_xe(guc)->info.force_execlist)
2d93d5d53024257 Matthew Brost 2026-01-16  198  		return -ECANCELED;
2d93d5d53024257 Matthew Brost 2026-01-16  199  
2d93d5d53024257 Matthew Brost 2026-01-16  200  	return send_tlb_inval_ppgtt(guc, seqno, start, end, asid,
2d93d5d53024257 Matthew Brost 2026-01-16  201  				    XE_GUC_TLB_INVAL_PAGE_SELECTIVE, prl_sa);
2d93d5d53024257 Matthew Brost 2026-01-16  202  }
2d93d5d53024257 Matthew Brost 2026-01-16  203  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
