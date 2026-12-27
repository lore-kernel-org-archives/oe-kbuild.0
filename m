Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405922;
	b=s6J2kndvRjA+I9x5Z8JATgWRGMgg5SIwewNxz4PwIE18nuDEKUeGHVPOZgsgBLqCpHiu
	 hT+L11LrN/9VvhXIeT0BngaFlPkD+9tFJXb+gyjLnpIqREYYpnF3K6jBn/jqZNll2W2rY
	 TFfOb4haNGXVZafYmM19C4ftGULgIoWBB66zbOyj3Mzubnqt1fU6Ok+iACXZ2n+Jf/jOU
	 m1D52Z5bGiymSfv7vlqjPAhQKGh5RWc55dSpU54wkkEjmxt5yA9WiWp/WOWeZEo4FozZO
	 N9D0ksqDkJi63scVzwWB3YGzvXmat6JAOhqr27jhr0k2KNr7h5hWSktX/CxTDRc5Epw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405922;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=v8KODOsTtYG0vVsDEycz3VrT8wl0xOMWfB8UYVdIbCE=;
	b=VP0nDtexWXFF5OJCALRsayMrQuKsJOwn7mN6jyuvFVgLMEUxKqIQSdX1yApaQOjvc2k3
	 jX7sn36mogXo87iNxINuMsDKGFDUNnBsHvzl5gczu9LKU6qs/WlrtWFQ1rLd6sp4Om4GB
	 2gcByUlYz5QDx9OYGWr5LIGeA4XJvMeJ7AR4z/0uclX7RpDy2ARt5WXppn9kGYFybzo3z
	 44j4FCesjqKbu9Dqd2/Z/ZsDmsVAqTQi6fpp2Q38wDbU/ucOv0odMDUL3eG6UsTTCiRBL
	 U4Pi9XPn6VW7XlQGMcwsTVkGOm1AscYkYBmak4Yku6jYn5qAEWMRsG+8cIE1CtCsoOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NZ5529kP;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8690D606A31F
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 21:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8690D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NZ5529kP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798405920; x=1829941920;
  h=date:from:to:cc:subject:message-id;
  bh=V2PabiCh+ku481FfPA3LlG0b1RUWyFaFNQY95PF0hU4=;
  b=NZ5529kPwatxE+gvQJEkmzjBe9U4lZ7kGf66tV2cFT7FsriLC8GZL0Nt
   i1L/TC5MYeljqmF7oUa7AMqEM7lSOabThMGFIqgWKP+jvaZc2grDAHU70
   VDuCQECd+RlQ8B2xUBelrZDodz77BLTilmK78s6PAUefEJ+ld0namM2Cl
   jj4ideGRcBEqst8YOmnXDwMF1qJHwcSGDmpE21jVV8ymmLv/MOMFjPftD
   phIzlXoG2chbBjSMAq3nrzC9zPRLSwj8FbG1u+oSjDE6KZj4rGjAk+kpw
   +WpVrArzxKVs2daqurLOnSF4UJKIG1Tu2XnjIQRWJ+7cnfBlHlSWKcpgj
   A==;
X-CSE-ConnectionGUID: GzV5/l8zR8iyoi+2HP7d+w==
X-CSE-MsgGUID: zUKVOR/PTp695IexEZWsGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="2109278"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="2109278"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 13:12:00 -0800
X-CSE-ConnectionGUID: SfyuCihwS+W64v67pOniew==
X-CSE-MsgGUID: 0yC8uLgoSWOVPHfwtUQcOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20039913"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 27 Dec 2026 13:11:59 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhvX2-000000003UL-3lE2;
	Sun, 27 Dec 2026 21:11:56 +0000
Date: Sun, 27 Dec 2026 22:10:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: arch/arm64/kvm/vgic/vgic-v5.c:330:1-20:
 vgic_v5_irs_set_up_vpe() asserts &vgic_v5_irs_lock is held but lacks
 __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
Message-ID: <20261227220657.2XuULUJ3-lkp@intel.com>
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
TO: Sascha Bischoff <Sascha.Bischoff@arm.com>
CC: Marc Zyngier <maz@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: d749533c006d4e6bd4413a8c99768cdd4f4e706d KVM: arm64: gic-v5: Implement VPE IRS MMIO Ops
date:   3 months ago
:::::: branch date: 3 days ago
:::::: commit date: 3 months ago
config: arm64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227220657.2XuULUJ3-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d749533c006d ("KVM: arm64: gic-v5: Implement VPE IRS MMIO Ops")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227220657.2XuULUJ3-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   arch/arm64/kvm/vgic/vgic-v5.c:220:1-20: vgic_v5_irs_write_vm_mmio_reg() asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
>> arch/arm64/kvm/vgic/vgic-v5.c:330:1-20: vgic_v5_irs_set_up_vpe() asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
   arch/arm64/kvm/vgic/vgic-v5.c:721:1-20: vgic_v5_set_ppi_dvi() asserts &irq->irq_lock is held but lacks __must_hold(&irq->irq_lock) or __must_hold_shared(&irq->irq_lock); check prototype

vim +330 arch/arm64/kvm/vgic/vgic-v5.c

884d518cef62c5f Sascha Bischoff 2026-09-04  322  
d749533c006d4e6 Sascha Bischoff 2026-09-04  323  static int vgic_v5_irs_set_up_vpe(u16 vm_id, u16 vpe_id,
d749533c006d4e6 Sascha Bischoff 2026-09-04  324  				  irq_hw_number_t db_hwirq)
d749533c006d4e6 Sascha Bischoff 2026-09-04  325  {
d749533c006d4e6 Sascha Bischoff 2026-09-04  326  	u64 vmap_vper, dbr, selr;
d749533c006d4e6 Sascha Bischoff 2026-09-04  327  	u32 statusr, cr0;
d749533c006d4e6 Sascha Bischoff 2026-09-04  328  	int ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  329  
d749533c006d4e6 Sascha Bischoff 2026-09-04 @330  	lockdep_assert_held(&vgic_v5_irs_lock);
d749533c006d4e6 Sascha Bischoff 2026-09-04  331  
d749533c006d4e6 Sascha Bischoff 2026-09-04  332  	/* Make sure that we are idle to begin with */
d749533c006d4e6 Sascha Bischoff 2026-09-04  333  	ret = vgic_v5_irs_wait_for_vm_op();
d749533c006d4e6 Sascha Bischoff 2026-09-04  334  	if (ret)
d749533c006d4e6 Sascha Bischoff 2026-09-04  335  		return ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  336  
d749533c006d4e6 Sascha Bischoff 2026-09-04  337  	/* Mark the VPE as valid */
d749533c006d4e6 Sascha Bischoff 2026-09-04  338  	vmap_vper = FIELD_PREP(GICV5_IRS_VMAP_VPER_VPE_ID, vpe_id) |
d749533c006d4e6 Sascha Bischoff 2026-09-04  339  		    FIELD_PREP(GICV5_IRS_VMAP_VPER_VM_ID, vm_id) |
d749533c006d4e6 Sascha Bischoff 2026-09-04  340  		    GICV5_IRS_VMAP_VPER_M;
d749533c006d4e6 Sascha Bischoff 2026-09-04  341  	irs_writeq_relaxed(vmap_vper, GICV5_IRS_VMAP_VPER);
d749533c006d4e6 Sascha Bischoff 2026-09-04  342  
d749533c006d4e6 Sascha Bischoff 2026-09-04  343  	/* Wait for the VPE to be marked valid in the VPET */
d749533c006d4e6 Sascha Bischoff 2026-09-04  344  	ret = vgic_v5_irs_wait_for_vm_op();
d749533c006d4e6 Sascha Bischoff 2026-09-04  345  	if (ret)
d749533c006d4e6 Sascha Bischoff 2026-09-04  346  		return ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  347  
d749533c006d4e6 Sascha Bischoff 2026-09-04  348  	selr = FIELD_PREP(GICV5_IRS_VPE_SELR_VPE_ID, vpe_id) |
d749533c006d4e6 Sascha Bischoff 2026-09-04  349  	       FIELD_PREP(GICV5_IRS_VPE_SELR_VM_ID, vm_id) |
d749533c006d4e6 Sascha Bischoff 2026-09-04  350  	       GICV5_IRS_VPE_SELR_S;
d749533c006d4e6 Sascha Bischoff 2026-09-04  351  	irs_writeq_relaxed(selr, GICV5_IRS_VPE_SELR);
d749533c006d4e6 Sascha Bischoff 2026-09-04  352  
d749533c006d4e6 Sascha Bischoff 2026-09-04  353  	ret = vgic_v5_irs_wait_for_vpe_op();
d749533c006d4e6 Sascha Bischoff 2026-09-04  354  	if (ret)
d749533c006d4e6 Sascha Bischoff 2026-09-04  355  		return ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  356  
d749533c006d4e6 Sascha Bischoff 2026-09-04  357  	statusr = irs_readl_relaxed(GICV5_IRS_VPE_STATUSR);
d749533c006d4e6 Sascha Bischoff 2026-09-04  358  	if (!FIELD_GET(GICV5_IRS_VPE_STATUSR_V, statusr))
d749533c006d4e6 Sascha Bischoff 2026-09-04  359  		return -EINVAL;
d749533c006d4e6 Sascha Bischoff 2026-09-04  360  
d749533c006d4e6 Sascha Bischoff 2026-09-04  361  	/* Set targeted only routing (disable 1ofN vPE selection) */
d749533c006d4e6 Sascha Bischoff 2026-09-04  362  	cr0 = GICV5_IRS_VPE_CR0_DPS;
d749533c006d4e6 Sascha Bischoff 2026-09-04  363  	irs_writel_relaxed(cr0, GICV5_IRS_VPE_CR0);
d749533c006d4e6 Sascha Bischoff 2026-09-04  364  
d749533c006d4e6 Sascha Bischoff 2026-09-04  365  	ret = vgic_v5_irs_wait_for_vpe_op();
d749533c006d4e6 Sascha Bischoff 2026-09-04  366  	if (ret)
d749533c006d4e6 Sascha Bischoff 2026-09-04  367  		return ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  368  
d749533c006d4e6 Sascha Bischoff 2026-09-04  369  	/*
d749533c006d4e6 Sascha Bischoff 2026-09-04  370  	 * The VPE has not yet run. Therefore, make sure that all interrupts
d749533c006d4e6 Sascha Bischoff 2026-09-04  371  	 * will generate a doorbell.
d749533c006d4e6 Sascha Bischoff 2026-09-04  372  	 */
d749533c006d4e6 Sascha Bischoff 2026-09-04  373  	dbr = FIELD_PREP(GICV5_IRS_VPE_DBR_INTID, db_hwirq) |
d749533c006d4e6 Sascha Bischoff 2026-09-04  374  	      GICV5_IRS_VPE_DBR_DBV;
d749533c006d4e6 Sascha Bischoff 2026-09-04  375  	irs_writeq_relaxed(dbr, GICV5_IRS_VPE_DBR);
d749533c006d4e6 Sascha Bischoff 2026-09-04  376  
d749533c006d4e6 Sascha Bischoff 2026-09-04  377  	ret = vgic_v5_irs_wait_for_vpe_op();
d749533c006d4e6 Sascha Bischoff 2026-09-04  378  	if (ret)
d749533c006d4e6 Sascha Bischoff 2026-09-04  379  		return ret;
d749533c006d4e6 Sascha Bischoff 2026-09-04  380  
d749533c006d4e6 Sascha Bischoff 2026-09-04  381  	return 0;
d749533c006d4e6 Sascha Bischoff 2026-09-04  382  }
d749533c006d4e6 Sascha Bischoff 2026-09-04  383  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
