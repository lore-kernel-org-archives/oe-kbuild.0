Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556535;
	b=CPB01jADbAkfWTFXJwiIyNE/Dq1oOa2QjO7CuRDx8bqDjEsOjLuBUEZHwoYBFvme5VAt
	 jsW+K6Twk1c5sT25bT4LTdXoDYfEvracwoxKDtLplmMRHIl8o6BQC3m80G7XxZ3kDmpvj
	 Jgt6u8fc2VpYf6kQeIAv/nEOfgXZ7ALpII54UV1WEc83v1X1mDdGmFEP4NQUu1sLRCWkT
	 p/XYkmNAPysfyA58wrYJWkrTwDr2sQmo7nKP5BtZfYxnR+QYnOS4UmD3/Z8ZJFSii1iWL
	 jLaAx+Xgkjh1EmNvIIFcvRiQqwuoMyzDBhr4oTmUu+hMrPS3JOTJAPcQoRPpDlHiscQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556535;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xFEJyfGpkbfFbA1BgFYkdmDtRtDHdk8nIKev24LVN34=;
	b=lwdoc02T1xkuuEFiLy/BOtLsyiR+7QLne8w3F3DPJofWmQpy72PG6VeM7UkzHOxT+Uzo
	 XIrwcMYizDNH8ltB/saTglQAmBfLF029i2Iso0iM4TjTaxYO6+CTK84awph1i/h03G+Li
	 BC/vyMSSM//ua7RKvxw6Yf+t1tA0HIIIarAGTnFcFauA8M/Qpvg/sDTs1lHjsWfstF/G4
	 zupWMRBveMUcoE+9LZFdR9jqQEocWk+XcTfCylGaJWYP9FrT9LEph/yZWjLR7euGrY5mI
	 UT1acmbM+H1canbEb1vUe83Ai/EX5tIsS7AMMczd38bjP68Fl5myJKJ7oikwWM5u4kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f+GAWZNa;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D325606A326
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D325606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f+GAWZNa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556535; x=1828092535;
  h=date:from:to:cc:subject:message-id;
  bh=xFEJyfGpkbfFbA1BgFYkdmDtRtDHdk8nIKev24LVN34=;
  b=f+GAWZNawX8HC1lZFcTOZDFiMDdSGTvRVcS95TbboRyeKwRS9FsNdlx7
   JgxFsYE7I7AnJEj2NQ9JF0Sd/RMwZHseA73+dc1XdvONSF5TNXoQCEPVU
   NAETBfz2pe8Htt2r2vbDNAWhU/Ra8V/KXADPhQ2GhUJAXHqYW3Qx789y5
   +zb5DMcTq6Xzt7993yc+ZiqxfKCh+2caTP8T9XGDQFB8b7Si9GlF2AjQh
   E9bpxXxh+37XWMN1+xCFdfJW0csupwcs5XWg0yxroVc8Tu2zU1XQIWLjt
   NMrVRC5kLMK3CqTwCA4/0+xyWfsbLH3mcf8mC9AOw8YURP31LQU+y0ehQ
   g==;
X-CSE-ConnectionGUID: Uaww1wPKQCCI5YSPgEpAcg==
X-CSE-MsgGUID: SbTIX9iORLWp0ufOUH9hCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498683"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498683"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:54 -0800
X-CSE-ConnectionGUID: w1VMSNUFQq22NeiHw+ChRA==
X-CSE-MsgGUID: agWPJehVQey21mInEBQ4+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804080"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQF-000000004v1-338N;
	Sun, 06 Dec 2026 11:28:51 +0000
Date: Sun, 06 Dec 2026 12:28:05 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android15-6.6 6/6]
 arch/arm64/kvm/hyp/nvhe/mem_protect.c:683 __host_stage2_set_owner_locked()
 warn: impossible condition '((null)) => (0-255 > 255)'
Message-ID: <20261204210937.RBf9ALHN-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   79b0613b1469034890f89c55eca1f22691874e5b
commit: f4599da566fa84dfde4c9174bc2d8e9611c3dba6 [6/6] ANDROID: KVM: arm64: Micro-optimise module_change_host_page_prot
:::::: branch date: 24 hours ago
:::::: commit date: 2 years, 6 months ago
config: arm64-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261204/20261204210937.RBf9ALHN-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261204210937.RBf9ALHN-lkp@intel.com/

smatch warnings:
arch/arm64/kvm/hyp/nvhe/mem_protect.c:683 __host_stage2_set_owner_locked() warn: impossible condition '((null)) => (0-255 > 255)'

vim +683 arch/arm64/kvm/hyp/nvhe/mem_protect.c

d64dc87cc064c65 Quentin Perret 2024-02-21  675  
f4599da566fa84d Quentin Perret 2024-04-24  676  static int __host_stage2_set_owner_locked(phys_addr_t addr, u64 size, u8 owner_id, bool is_memory,
f4599da566fa84d Quentin Perret 2024-04-24  677  					  enum pkvm_page_state nopage_state)
39257da0e04e5cd Quentin Perret 2021-08-09  678  {
c3599e25a18f021 Marc Zyngier   2021-06-21  679  	kvm_pte_t annotation;
6947416889fdba0 David Brazdil  2022-02-14  680  	enum kvm_pgtable_prot prot;
d64dc87cc064c65 Quentin Perret 2024-02-21  681  	int ret;
c3599e25a18f021 Marc Zyngier   2021-06-21  682  
c3599e25a18f021 Marc Zyngier   2021-06-21 @683  	if (owner_id > KVM_MAX_OWNER_ID)
c3599e25a18f021 Marc Zyngier   2021-06-21  684  		return -EINVAL;
c3599e25a18f021 Marc Zyngier   2021-06-21  685  
e6f69387b3a4372 Keir Fraser    2024-04-18  686  	if (owner_id == PKVM_ID_HOST) {
e6f69387b3a4372 Keir Fraser    2024-04-18  687  		prot = default_host_prot(addr_is_memory(addr));
e6f69387b3a4372 Keir Fraser    2024-04-18  688  		ret = host_stage2_idmap_locked(addr, size, prot, false);
e6f69387b3a4372 Keir Fraser    2024-04-18  689  	} else {
c3599e25a18f021 Marc Zyngier   2021-06-21  690  		annotation = kvm_init_invalid_leaf_owner(owner_id);
e6f69387b3a4372 Keir Fraser    2024-04-18  691  		ret = host_stage2_try(kvm_pgtable_stage2_annotate,
e6f69387b3a4372 Keir Fraser    2024-04-18  692  				      &host_mmu.pgt,
c3599e25a18f021 Marc Zyngier   2021-06-21  693  				      addr, size, &host_s2_pool, annotation);
e6f69387b3a4372 Keir Fraser    2024-04-18  694  	}
f4599da566fa84d Quentin Perret 2024-04-24  695  	if (ret || !is_memory)
d64dc87cc064c65 Quentin Perret 2024-02-21  696  		return ret;
d64dc87cc064c65 Quentin Perret 2024-02-21  697  
d64dc87cc064c65 Quentin Perret 2024-02-21  698  	/* Don't forget to update the vmemmap tracking for the host */
d64dc87cc064c65 Quentin Perret 2024-02-21  699  	if (owner_id == PKVM_ID_HOST)
d64dc87cc064c65 Quentin Perret 2024-02-21  700  		__host_update_page_state(addr, size, PKVM_PAGE_OWNED);
d64dc87cc064c65 Quentin Perret 2024-02-21  701  	else
f4599da566fa84d Quentin Perret 2024-04-24  702  		__host_update_page_state(addr, size, PKVM_NOPAGE | nopage_state);
d64dc87cc064c65 Quentin Perret 2024-02-21  703  
6947416889fdba0 David Brazdil  2022-02-14  704  	prot = owner_id == PKVM_ID_HOST ? PKVM_HOST_MEM_PROT : 0;
6947416889fdba0 David Brazdil  2022-02-14  705  	kvm_iommu_host_stage2_idmap(addr, addr + size, prot);
6947416889fdba0 David Brazdil  2022-02-14  706  
d64dc87cc064c65 Quentin Perret 2024-02-21  707  	return 0;
39257da0e04e5cd Quentin Perret 2021-08-09  708  }
39257da0e04e5cd Quentin Perret 2021-08-09  709  

:::::: The code at line 683 was first introduced by commit
:::::: c3599e25a18f0213444859bedffc8f93110d9fc8 ANDROID: KVM: arm64: Turn kvm_pgtable_stage2_set_owner into kvm_pgtable_stage2_annotate

:::::: TO: Marc Zyngier <maz@kernel.org>
:::::: CC: Fuad Tabba <tabba@google.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
