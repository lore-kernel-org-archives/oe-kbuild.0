Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402862;
	b=mYHNesGiixUm8tleqm0ggJXzX/MkCbrIvguHVFBrPCQtOaLFkKHrIzkeW5qhjWx6YMCH
	 e84iYITE3Smp9rGvVAQv3bgWgXXxhUdT7NtHh9daEbqUzrhsmvpQL57dRqSZKAeVGtEJx
	 E2+xT49aXiXHTTzozJM1PPy4anfYA3m3xgG2y/DbAhIVv28b58cP426dVHhJBMljpiOpI
	 BvS85Z9t0RVcAF7iRvFmuDOPsVC7xsVW+XQ8BeDhh21ZvcnfHBTrg/WDtC2ha1fNKpliM
	 b+2z2zM0WAHMKWFd6xNXc9E16/xPjWiIsmEffmYxtR2EV5Gcu3MhhlxI1BQ3VMzwmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402862;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=R0vzelY+GMAEP1Yv49DgBHzV0x/KLfuif4a20uYSsJ8=;
	b=hHllnNuYBle0GjYUXgoGDx4wVt2GWn0PtGnPLq0gGoX0hQcgRiqufqlRcrlkO6GWokYx
	 8ECXw+ncDcLeny+BzvA1Ebq2hIvztBnKqQrpcoOUD/O9P3CW7px9oNGWaJaMrLC2oNkTJ
	 NCn0Nf0/iGOc0kz4inStoreZdvNMAIgjw383hb/tDxurN/kSsGY4BX4UNsUnTM1D4vNud
	 F1b2rHa8SpLCMSw9koSdW6GUbAAkmukKWBA0wIJT7Q6QAiEaApK32Bo4zLfLTOpeFVnc3
	 0jmb/vMp2oU9e+q9kwNPygqlRZmbGrvPJtDsplMj0d08mcoa3RYZFbLuNj9Qt48r7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z3Y6Nwph;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C50606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 20:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z3Y6Nwph
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798402861; x=1829938861;
  h=date:from:to:cc:subject:message-id;
  bh=R0vzelY+GMAEP1Yv49DgBHzV0x/KLfuif4a20uYSsJ8=;
  b=Z3Y6Nwph0Egk5Iel5BSzfFsMPN4+hYMJsaAAcYuzEG0s+NiR7yY1/Li5
   bM5RsxbmOnyv+P+6Tir7cMMmM6gmvBSuKSADxEAILUwNEe4f8UBqIKWgV
   MjLeGOlV1re1m7VQqi9/iERQrU0VDDYxhQM9z6IzcQYORQ9LpXdKnJ5Hw
   wKdzV/PZOaKNMdB1cMxt7sVHogILximuSNlhCIwRjO+wLtnD6hjpytMJu
   Wjv8hMvSmo+TWnzJACJVL7ybU76uEVKh2U0+Fziy/RJ3J6futML1NUeP5
   qkqWbfI/CmvuRUiR+2pqjP8z6CZiOjDvndMmdknO+j3y1G4BO5N4ClzUY
   A==;
X-CSE-ConnectionGUID: J80MRvHPT5SStOWsWI7nnw==
X-CSE-MsgGUID: 1/o3qa9GQ2CQ2++CsRpBRw==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7380868"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7380868"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 12:21:00 -0800
X-CSE-ConnectionGUID: GE8BEjv4T42XVAHtQxSzcA==
X-CSE-MsgGUID: RQTuyeE5TE2tbDAsFDErSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="19965637"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 27 Dec 2026 12:20:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhujg-000000003Tn-1WR4;
	Sun, 27 Dec 2026 20:20:56 +0000
Date: Sun, 27 Dec 2026 21:20:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: arch/arm64/kvm/vgic/vgic-v5.c:206:1-20:
 vgic_v5_irs_write_vm_mmio_reg() asserts &vgic_v5_irs_lock is held but lacks
 __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
Message-ID: <20261227210957.DvwVGn57-lkp@intel.com>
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
commit: 884d518cef62c5f4beb940709bf1920021b773b8 KVM: arm64: gic-v5: Implement VMT/vIST IRS MMIO Ops
date:   3 months ago
:::::: branch date: 3 days ago
:::::: commit date: 3 months ago
config: arm64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227210957.DvwVGn57-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 884d518cef62 ("KVM: arm64: gic-v5: Implement VMT/vIST IRS MMIO Ops")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227210957.DvwVGn57-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/arm64/kvm/vgic/vgic-v5.c:206:1-20: vgic_v5_irs_write_vm_mmio_reg() asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
   arch/arm64/kvm/vgic/vgic-v5.c:635:1-20: vgic_v5_set_ppi_dvi() asserts &irq->irq_lock is held but lacks __must_hold(&irq->irq_lock) or __must_hold_shared(&irq->irq_lock); check prototype

vim +206 arch/arm64/kvm/vgic/vgic-v5.c

884d518cef62c5f Sascha Bischoff 2026-09-04  201  
884d518cef62c5f Sascha Bischoff 2026-09-04  202  static int vgic_v5_irs_write_vm_mmio_reg(u64 val, u32 offset)
884d518cef62c5f Sascha Bischoff 2026-09-04  203  {
884d518cef62c5f Sascha Bischoff 2026-09-04  204  	int ret;
884d518cef62c5f Sascha Bischoff 2026-09-04  205  
884d518cef62c5f Sascha Bischoff 2026-09-04 @206  	lockdep_assert_held(&vgic_v5_irs_lock);
884d518cef62c5f Sascha Bischoff 2026-09-04  207  
884d518cef62c5f Sascha Bischoff 2026-09-04  208  	/* Make sure that we are idle to begin with */
884d518cef62c5f Sascha Bischoff 2026-09-04  209  	ret = vgic_v5_irs_wait_for_vm_op();
884d518cef62c5f Sascha Bischoff 2026-09-04  210  	if (ret)
884d518cef62c5f Sascha Bischoff 2026-09-04  211  		return ret;
884d518cef62c5f Sascha Bischoff 2026-09-04  212  
884d518cef62c5f Sascha Bischoff 2026-09-04  213  	irs_writeq_relaxed(val, offset);
884d518cef62c5f Sascha Bischoff 2026-09-04  214  
884d518cef62c5f Sascha Bischoff 2026-09-04  215  	return vgic_v5_irs_wait_for_vm_op();
884d518cef62c5f Sascha Bischoff 2026-09-04  216  }
884d518cef62c5f Sascha Bischoff 2026-09-04  217  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
