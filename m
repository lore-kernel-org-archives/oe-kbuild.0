Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399199;
	b=1UNXIEeZ33Vl34sx5NXiCVjM2QXY1QtdNLOUnwUtiFOKP/JFFN5HfysBB5pONHsZRI2k
	 wI2yqkhhUOfi719UjjmAWDsx4TqKkk6aIAH1vJzPsbEeN228N2QWHTVcab1TV11W4uuP3
	 5eWQxg6hsYa3n0FOAqIKeSVMUw4qOI1i8m7erQD24Bt62uHV+b0leE+OuSzTJMu3t2ESx
	 iRxoqVdTrR5ZgZnz2coLIswEgRIGoM1iKm2C1BW4WZbwRXfKcLVmVBM0Gj/hg1O+kaE5l
	 wC5xfJKzKy4PB5W3DxUkYiGY25mJZynomEON49E3dfgVBXV1xBr3WFmisBcFq2Akhfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399199;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RleElczL4ceFZECmQo8gNVt2GXI9dx2KsZWYLG6u5Zs=;
	b=tNntIAc+6882g0HXFQhePkXqFh44FnlIA7CocOFwcew7dHBNbSE+c2+qh490FjprYBAK
	 NDtqD5mbfoLjNnZ6AmX3yxyaKK+ZqnQSszZME/V+899yvU/0xZnai9d694vG0/1FX7z7W
	 DuoBe4Mm1Rl5hpifK6O96NAcE+nALgGrNvHJQTImruMluzKMy5Jnuc/2szEGeWqiv15W+
	 jugau6Hycya7nfl87Nf5YtIBOoO1167zV6qVhh8Hw3W9jvl0j/DH4trAGlS0S6ph+uOaM
	 25t9sbcmoOHDXahhyevpXICA2PN3p/LK4Xb+8WEXZo5WRXXwUrthP7mpzXEhQZYX1vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bUfMzhF9;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD853606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 19:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD853606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bUfMzhF9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798399199; x=1829935199;
  h=date:from:to:cc:subject:message-id;
  bh=RleElczL4ceFZECmQo8gNVt2GXI9dx2KsZWYLG6u5Zs=;
  b=bUfMzhF9eq3CfoJHEB4yJCBNCgT5HJzjVzcUVWIwXPs4zeaie88H4eZH
   4DRKxIsDGqfXdZoS7vMbeRrNmls96kSunh9674t5EvCj16WZlqnQvMnJw
   brKAEkPkU894M7bmXqOqFbtgyc4cgHWoGTtkQuHZkQmFHLZUKn5QZ0aKw
   kBJ3s9MOysKvnqd+TWMjX3ThJPopHSVDksuUOcLQ1ZxCHibzj0cbyN/8b
   9e0/+jzwys36XL16WsoNaj1mYogg/pB7H+lDY3NmmzCedpCpoOKZ/sGOH
   0Mq1FSwlUcjrJ/C1MVJXniy9SReOFtktb7827xdcr1+g1Dp6JhfQqcxpK
   A==;
X-CSE-ConnectionGUID: kzj9SbmQQmS//r2L5TbPBA==
X-CSE-MsgGUID: 9UQ9z/NCQbuJZTgo9UfNBw==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7219739"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7219739"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 11:19:58 -0800
X-CSE-ConnectionGUID: IAI+M+UHQwqNU+apZHTPmQ==
X-CSE-MsgGUID: myy2OrTqScK5eJhF1zgBYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="17898933"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 27 Dec 2026 11:19:57 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhtmc-000000003T1-2Azl;
	Sun, 27 Dec 2026 19:19:54 +0000
Date: Sun, 27 Dec 2026 20:19:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: arch/arm64/kvm/vgic/vgic-v5.c:240:1-20:
 vgic_v5_set_ppi_dvi() asserts &irq->irq_lock is held but lacks
 __must_hold(&irq->irq_lock) or __must_hold_shared(&irq->irq_lock); check
 prototype
Message-ID: <20261227201010.tWfpiVPp-lkp@intel.com>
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
CC: Jonathan Cameron <jonathan.cameron@huawei.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 9491c63b6cd7bdae97cd29c7c6bf400adbd3578f KVM: arm64: gic-v5: Enlighten arch timer for GICv5
date:   9 months ago
:::::: branch date: 3 days ago
:::::: commit date: 9 months ago
config: arm64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227201010.tWfpiVPp-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9491c63b6cd7 ("KVM: arm64: gic-v5: Enlighten arch timer for GICv5")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227201010.tWfpiVPp-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/arm64/kvm/vgic/vgic-v5.c:240:1-20: vgic_v5_set_ppi_dvi() asserts &irq->irq_lock is held but lacks __must_hold(&irq->irq_lock) or __must_hold_shared(&irq->irq_lock); check prototype

vim +240 arch/arm64/kvm/vgic/vgic-v5.c

4d591252bacb2d0 Sascha Bischoff 2026-03-19  231  
5a98d0e17e59210 Sascha Bischoff 2026-03-19  232  /*
5a98d0e17e59210 Sascha Bischoff 2026-03-19  233   * Sets/clears the corresponding bit in the ICH_PPI_DVIR register.
5a98d0e17e59210 Sascha Bischoff 2026-03-19  234   */
9491c63b6cd7bda Sascha Bischoff 2026-03-19  235  void vgic_v5_set_ppi_dvi(struct kvm_vcpu *vcpu, struct vgic_irq *irq, bool dvi)
5a98d0e17e59210 Sascha Bischoff 2026-03-19  236  {
5a98d0e17e59210 Sascha Bischoff 2026-03-19  237  	struct vgic_v5_cpu_if *cpu_if = &vcpu->arch.vgic_cpu.vgic_v5;
5a98d0e17e59210 Sascha Bischoff 2026-03-19  238  	u32 ppi;
5a98d0e17e59210 Sascha Bischoff 2026-03-19  239  
5a98d0e17e59210 Sascha Bischoff 2026-03-19 @240  	lockdep_assert_held(&irq->irq_lock);
5a98d0e17e59210 Sascha Bischoff 2026-03-19  241  
5a98d0e17e59210 Sascha Bischoff 2026-03-19  242  	ppi = vgic_v5_get_hwirq_id(irq->intid);
5a98d0e17e59210 Sascha Bischoff 2026-03-19  243  	__assign_bit(ppi, cpu_if->vgic_ppi_dvir, dvi);
5a98d0e17e59210 Sascha Bischoff 2026-03-19  244  }
5a98d0e17e59210 Sascha Bischoff 2026-03-19  245  

:::::: The code at line 240 was first introduced by commit
:::::: 5a98d0e17e59210b400734f2359c4453aab3af21 KVM: arm64: gic-v5: Implement direct injection of PPIs

:::::: TO: Sascha Bischoff <Sascha.Bischoff@arm.com>
:::::: CC: Marc Zyngier <maz@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
