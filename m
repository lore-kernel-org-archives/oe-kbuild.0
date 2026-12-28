Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467867;
	b=Tu0mn7xdCJPj2N5i2G4MOP9QJL0ep4wpkN3b3IkBuF3+sb6EL3g+wMortWVCxP+BY+Nt
	 EaBny/hdBVeoTfBKkBVnvlZdVclcXWRJMjFAOaTcl2zR/rNTvdQA7Th5wq5ZfnIvr8Pw8
	 i6/164xnitjCtZSwwZLhz8lBYG7fr/zDg9MyuCuJkzgbSQbRN4thG89ni+LO+SAQHomxv
	 MXHfhNdjsu5U7yVhr/0CyL2aV95tWdqecG7m49pQpoSJMTMKWq0ps3Kw0/wYjJuinXNcX
	 7FB8qtJz367pCQ2dHKUBnzHIwOASgdDHrNi9KjDp+lkciYNkV/W9+Zz2KN/MEuEJa0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467867;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=a5tHbsCgH1LdHCf+T6vROIc5LOzyICwoyV3CwO7a5Ws=;
	b=Kg8H5JPwH5oyUnHoxPQhHMLpFDebloiHjpy/oF71Bba73877A28a+YSTxv2N3GRKi9ct
	 qV2NMIOZJSc/ezAXhfK4gJLZdV/3IPbhc6VLP5jFoJjqvAcztv8d/4YpbKxq/G0fFhqTz
	 OToszDh1kAw8uNF6RjrFuEtvYSMKy0HofGZL6uvvBz1Gr7jCBpdGGuIo+OUua63cBUHFF
	 RWJCJKh5dC16wCHaQWJ53lsVlQ1BjVCA+8kieVb1HMhqYAzZScb46XTJEvslIGxYIeQZJ
	 lAdNjUmZzwo1Wo+6XnbYnLMTu15OGEGF3b8htEOn817rI8xVSC6d87WpxVNURxf7W2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FcT7I9fd;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF17606A684
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 14:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF17606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FcT7I9fd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798467866; x=1830003866;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=a5tHbsCgH1LdHCf+T6vROIc5LOzyICwoyV3CwO7a5Ws=;
  b=FcT7I9fd4joFpuYUGWTqf3MhnkHfL9A583uCY1TpbX5jx8lNfiH63tZM
   ufTdYKldlh6wr1fM8P8rBSHKBChn+DkX9qW0vU3d9vy9/Ah5Mc9tnx1y+
   VbkYBRjZMUExhoJl19pNEcHnI6huPFOxkhIDa0V52V++omiGMsR//avuz
   xyDuBNzOy/r+/9Za6Pxb1MhOYOiei8HOAr6G6IwkdfH+dm0tjzjJAmm9+
   dD7tFFX8QPk8UPXIKqZzHeTV35YJCKJflcqfKPsq/2NOIDvS/nKOG8LLD
   Ma39HvDXocgwPtuimEJe7QWOOyTSK1WsfrJBVLV8WLMhuERRKB7xntgW8
   g==;
X-CSE-ConnectionGUID: BFM2+2tUR6iZd/Z4bvLG/A==
X-CSE-MsgGUID: WQRDv5reTcG37LQstOlAqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7424950"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7424950"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 06:24:26 -0800
X-CSE-ConnectionGUID: 2eFjGzRdSRKes2KknaClJQ==
X-CSE-MsgGUID: Scv6xfKjS52FzqS9XJq3gw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="21889507"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 28 Dec 2026 06:24:24 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiBeA-000000003kZ-0tHH;
	Mon, 28 Dec 2026 14:24:22 +0000
Date: Mon, 28 Dec 2026 15:24:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v6 10/13] KVM: arm64: Derive the VM hardware dirty mode
 from dirty logging
Message-ID: <20261228152126.z4qIWRHP-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261226080223.1666764-11-zhengtian10@huawei.com>
References: <20261226080223.1666764-11-zhengtian10@huawei.com>
TO: Tian Zheng <zhengtian10@huawei.com>
TO: pbonzini@redhat.com
TO: corbet@lwn.net
TO: catalin.marinas@arm.com
TO: will@kernel.org
TO: maz@kernel.org
TO: oupton@kernel.org
TO: zhengtian10@huawei.com
CC: seanjc@google.com
CC: skhan@linuxfoundation.org
CC: rdunlap@infradead.org
CC: mark.rutland@arm.com
CC: fuad.tabba@linux.dev
CC: joey.gouly@arm.com
CC: seiden@linux.ibm.com
CC: suzuki.poulose@arm.com
CC: yuzenghui@huawei.com
CC: kvm@vger.kernel.org
CC: linux-doc@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: kvmarm@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: linux-kselftest@vger.kernel.org
CC: linuxarm@huawei.com
CC: wangzhou1@hisilicon.com
CC: yangjinqian1@huawei.com
CC: caijian18@h-partners.com
CC: chenxuebin4@huawei.com
CC: tangchengchang@huawei.com
CC: liuyonglong@huawei.com
CC: yezhenyu2@huawei.com

Hi Tian,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 19ccdec18fd37b0d8444f1eccf231f2e344450a2]

url:    https://github.com/intel-lab-lkp/linux/commits/Tian-Zheng/KVM-arm64-Add-KVM_PGTABLE_PROT_DIRTY/20261226-160211
base:   19ccdec18fd37b0d8444f1eccf231f2e344450a2
patch link:    https://lore.kernel.org/r/20261226080223.1666764-11-zhengtian10%40huawei.com
patch subject: [PATCH v6 10/13] KVM: arm64: Derive the VM hardware dirty mode from dirty logging
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm64-randconfig-r2108-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228152126.z4qIWRHP-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228152126.z4qIWRHP-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   arch/arm64/kvm/mmu.c:716:1-20: __hyp_alloc_private_va_range() asserts &kvm_hyp_pgd_mutex is held but lacks __must_hold(&kvm_hyp_pgd_mutex) or __must_hold_shared(&kvm_hyp_pgd_mutex)
>> arch/arm64/kvm/mmu.c:2768:1-20: kvm_arch_update_hw_dirty_mode() asserts &kvm->arch.config_lock is held but lacks __must_hold(&kvm->arch.config_lock) or __must_hold_shared(&kvm->arch.config_lock); check prototype
   arch/arm64/kvm/mmu.c:142:1-26: kvm_mmu_split_huge_pages() asserts &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock)
   arch/arm64/kvm/mmu.c:1426:1-26: kvm_arch_mmu_enable_log_dirty_pt_masked() asserts &kvm->mmu_lock is held but lacks __must_hold(&kvm->mmu_lock); check prototype
   arch/arm64/kvm/mmu.c:1394:1-20: kvm_mmu_split_memory_region() asserts &kvm->slots_lock is held but lacks __must_hold(&kvm->slots_lock) or __must_hold_shared(&kvm->slots_lock)

vim +2768 arch/arm64/kvm/mmu.c

df6ce24f2ee485c arch/arm/kvm/mmu.c   Eric Auger 2014-06-06  2762  
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2763  void kvm_arch_update_hw_dirty_mode(struct kvm *kvm)
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2764  {
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2765  	unsigned long cur, target, vtcr;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2766  	bool logging = atomic_read(&kvm->nr_memslots_dirty_logging) != 0;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2767  
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26 @2768  	lockdep_assert_held(&kvm->arch.config_lock);
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2769  
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2770  	if (!kvm_supports_hafdbs())
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2771  		return;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2772  
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2773  	if (logging && kvm_supports_hdbss(kvm))
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2774  		target = VTCR_EL2_HD | VTCR_EL2_HA | VTCR_EL2_HDBSS;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2775  	else
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2776  		target = VTCR_EL2_HA;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2777  
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2778  	vtcr = READ_ONCE(kvm->arch.mmu.vtcr);
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2779  	cur = vtcr & (VTCR_EL2_HD | VTCR_EL2_HA | VTCR_EL2_HDBSS);
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2780  	if (cur == target)
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2781  		return;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2782  
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2783  	if (target & VTCR_EL2_HDBSS) {
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2784  		struct kvm_vcpu *vcpu;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2785  		unsigned long i;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2786  		int err = 0;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2787  
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2788  		kvm_for_each_vcpu(i, vcpu, kvm) {
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2789  			err = kvm_arm_vcpu_alloc_hdbss(vcpu);
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2790  			if (err)
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2791  				break;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2792  		}
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2793  		if (err) {
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2794  			pr_warn_once("kvm: HDBSS buffer allocation failed, falling back to write-protect tracking\n");
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2795  			/*
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2796  			 * VTCR is left unarmed. Let each vCPU drop any
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2797  			 * buffer (new or stale) and disarm in its own reload
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2798  			 * context.
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2799  			 */
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2800  			kvm_make_all_cpus_request(kvm, KVM_REQ_RELOAD_STAGE2);
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2801  			return;
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2802  		}
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2803  	}
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2804  
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2805  	WRITE_ONCE(kvm->arch.mmu.vtcr,
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2806  		   (vtcr & ~(VTCR_EL2_HD | VTCR_EL2_HA | VTCR_EL2_HDBSS)) |
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2807  		   target);
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2808  
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2809  	kvm_make_all_cpus_request(kvm, KVM_REQ_RELOAD_STAGE2);
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2810  
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2811  	/*
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2812  	 * The request only reloads VTCR_EL2; cached translations keep
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2813  	 * the old permissions until invalidated.
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2814  	 */
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2815  	kvm_flush_remote_tlbs(kvm);
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2816  }
46d3420a316aea1 arch/arm64/kvm/mmu.c Tian Zheng 2026-12-26  2817  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
