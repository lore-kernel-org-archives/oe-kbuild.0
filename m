Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593582;
	b=3Qj0lI91+GSDwzvZ2mtrF3Aui3lHlqW/Bx2LXy5KkAndV7IKUxLx3AZ05Q+QBKbBtGbg
	 v126JxiXasPagt+/n3ebHZrnVxP3W9hUJrTa3EOR3WQdyXMPh9OzLN9kq7bNemNLZs1JY
	 iWqilL3tD//VNo3eb2mmi2Y5x1j5Pl7ps6xim32+RG6MDfGv9fuIPYCXAVJOapMFxkMbT
	 17xXrYmxeZ0McU7ddSgWmCsi8WO8fhVjfWyLvprZM4sttdlzdzUP7yC41yM5PTDYIrVC5
	 uxgopcNoOlY3t6VMBrLhF7rpbkZ2SqLtZU/NqI3bTwjsvI72xYrzS8Jh0aXBvm2FmeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ceYZNCeKtpCWMPtqc8wPr+gW2geHjr5wbBz1ZvO5wN8=;
	b=kvJDxEAqi6eygvCJ8ZDkaRRxgeb0ydEb2tCp6uzfWJcu7qCeIYGvt6l/BqDv3vquxVuc
	 2a7MvZKSUDqmnXDYgCqo+baelBP+PCj+vQAS5RVXpETQXNTAek0pZBndJVSWrGLEBFWU6
	 P74/bulk1b8pkdpaItMCWCGe+qh++ef4GrnuCoQfLTJf0fgCCdpjaICMLDc+pk/X4q4oG
	 WjBBmGK6ZN1De6k6lppf2lhl9KGXZ3KM135pLn3vp5vthzy3WLbbexWAoGkVKjfLK51Df
	 GsicXKIZag5vNC/KgPKSLxMq5x5e7wG9UwObfptgRJbhj1s/jk0S0FcFMpLia1gsf+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTbMhgeL;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00153606A335
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 01:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00153606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTbMhgeL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798593582; x=1830129582;
  h=date:from:to:cc:subject:message-id;
  bh=ceYZNCeKtpCWMPtqc8wPr+gW2geHjr5wbBz1ZvO5wN8=;
  b=WTbMhgeLprmnyHVvQoyXPyfbbFmwNxLzodEq/LdSHwwzz3vKwC8x4eEj
   pxGZ7V64CUUEFYErnHz4//tj9oM8mhs+01dq75pdjOvqL9f81nHsWqiZz
   nLc5LxJTG9S0BKF+RmVVfAwCuOA3jUvXAgplpjt1sazAfOofRbXr0onZ3
   G3BrHSqWvr343MzDshBcCmnn4Mo5M+tveE8n7HqbTkKj0jx67C0jQC3/D
   2EClT3RPWjKKaizGycmiF/FrCKsaTYvd6EDaabuXmAzqleHVUozmy7sss
   pNIOV+WDro0FU6P8Z+TePb7W676dmi/AkcrF1Yen5p9FIuNVM2TERJmzB
   A==;
X-CSE-ConnectionGUID: rMb1wB43T4CaNeOha9Nr9w==
X-CSE-MsgGUID: aQFCqlccRri9UH3iIdKszw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7411482"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7411482"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 17:19:42 -0800
X-CSE-ConnectionGUID: BVO/vBZLTUSwXOJgLk/Kiw==
X-CSE-MsgGUID: pCIbidPPTSm47vAf4iiK3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20437941"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 29 Dec 2026 17:19:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiiLp-000000004SH-3OoM;
	Wed, 30 Dec 2026 01:19:37 +0000
Date: Wed, 30 Dec 2026 02:18:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_tlb_inval.c:484:1-20:
 xe_tlb_inval_idle() asserts &tlb_inval->seqno_lock is held but lacks
 __must_hold(&tlb_inval->seqno_lock) or
 __must_hold_shared(&tlb_inval->seqno_lock); check prototype
Message-ID: <20261230020951.mP7OqVty-lkp@intel.com>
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
commit: 6b42b635d6a20fd418ecc7c4c3ad52ef99fe7227 drm/xe: Add xe_tlb_inval_idle helper
date:   12 months ago
:::::: branch date: 31 hours ago
:::::: commit date: 12 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230020951.mP7OqVty-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6b42b635d6a2 ("drm/xe: Add xe_tlb_inval_idle helper")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230020951.mP7OqVty-lkp@intel.com/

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
