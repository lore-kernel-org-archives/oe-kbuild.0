Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409582;
	b=UtAoFBJVtWDfiwrU3XluQbUyxsylGkRgw01FP3WMU32HC++2WccnMsCPIBIGdJd389VY
	 +L8E70fdhd2dE/N3z1SYi9dsn6BH5bLa/AEGnToAC9Ydih6dYQISdhWwNGuTyJFBAnKKN
	 Megvyu3B6Kk8dP9lRDzKhAes/Vif0Iq++/4bSxQ8TDS0xpc9j4ULzRFj86C7xOodruqEx
	 PQDYN57DxCol24ueNled3vfWubP09XUat8oFo3PjDrVonp4u3n/PzGsxe8rW3UZZ3UE6Q
	 S/A4h5JpAfygImV5TWxwsrr0NpQ5UfLNiibejWD8Ka+I0kRR+2qwfwn7vIlBQ3Zk2aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=EhUcTdWgfJtQ3loBgY2fvY6xbnjj5xV0o8Ch5JnvW88=;
	b=xJWIlc0u2IUnICRFWiPTcJeQD5Rn6VZpvMGDt8b9QVtHeA691BEy/iAxPnDJINXc1k8F
	 yxqvrtzTVm54K3uoK81ShIfgqY/YbwyE6tzvBfcXAWnBRTcvhKUPgO4BMfwyDV66Dw29A
	 txsKsA1lNaRlE42qGVzbnWUA/cIGE19TEEP8ACSu1eUHjuaYay0Os88O1fKUKgAr9Wm6Q
	 UBN5ML/ZF7I8IwCV/C05Y/9z4h3Bge0J1gBVzEI0l7aa+iInqQ+LUpFs2OIctiu3IHIrv
	 FBb8QTGrSMXLF7ckJYwYM5kIYkqcyJ/7J+Ybec49XyB+oulSbv/ec9MincqrvpmKBNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S+cjf1MQ;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E40606A31F
	for <oe-kbuild@lists.linux.dev>; Sun, 27 Dec 2026 22:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S+cjf1MQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798409581; x=1829945581;
  h=date:from:to:cc:subject:message-id;
  bh=EhUcTdWgfJtQ3loBgY2fvY6xbnjj5xV0o8Ch5JnvW88=;
  b=S+cjf1MQO6haKO1aaz+hdo1KGrPGtCmqAZzy0eAfM45rg1cwWXgqDPIy
   83gE38QJ3HPze++WKp4mkBMUwngx/AkhF9XRfQAb3XWs16MZJrScqUxdC
   oZkhVAmdzw2bUcVzvuFqKg/DeeSbxLpJvrCpMUGgWHddfcalEj2xJ8QnO
   j1hq2CrPMx2esE/X1ivOSSHq11g0dqSQgKSTNiyz6/6Bpd7qkLOf+wBon
   AIi8FTE3WoB9LL1QnpU7mBjit4MKRnTgG/sGYq7tcIkmbeO9qQkSjPhTU
   cBjCJ7wiNPFbQOaGiZlFAGqqI8aGJ8F4hzvCDcqnhFzdaLkZJ3lBU+/F3
   Q==;
X-CSE-ConnectionGUID: O4DoUcRuQgu8rfphpydorA==
X-CSE-MsgGUID: oQixzLTiTluyy2RXT8qzTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7361189"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7361189"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 14:13:00 -0800
X-CSE-ConnectionGUID: ZPekwuUIR4eqQADPz+lu8w==
X-CSE-MsgGUID: R2oR63v0RvigkZG6YwDqKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20403233"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 27 Dec 2026 14:13:00 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhwU5-000000003Uh-17yL;
	Sun, 27 Dec 2026 22:12:57 +0000
Date: Sun, 27 Dec 2026 23:12:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: arch/arm64/kvm/vgic/vgic-v5.c:621:1-20: vgic_v5_teardown()
 asserts &kvm->arch.config_lock is held but lacks
 __must_hold(&kvm->arch.config_lock) or
 __must_hold_shared(&kvm->arch.config_lock); check prototype
Message-ID: <20261227230703.98VH6ZIU-lkp@intel.com>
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
commit: 5c3966b2ecebcaef1c40f54e2c0b87b1deafb051 KVM: arm64: gic-v5: Set up VMTEs and VPE doorbells
date:   4 months ago
:::::: branch date: 3 days ago
:::::: commit date: 4 months ago
config: arm64-randconfig-r2111-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227230703.98VH6ZIU-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5c3966b2eceb ("KVM: arm64: gic-v5: Set up VMTEs and VPE doorbells")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227230703.98VH6ZIU-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   arch/arm64/kvm/vgic/vgic-v5.c:225:1-20: vgic_v5_irs_write_vm_mmio_reg() asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
   arch/arm64/kvm/vgic/vgic-v5.c:335:1-20: vgic_v5_irs_set_up_vpe() asserts &vgic_v5_irs_lock is held but lacks __must_hold(&vgic_v5_irs_lock) or __must_hold_shared(&vgic_v5_irs_lock)
>> arch/arm64/kvm/vgic/vgic-v5.c:621:1-20: vgic_v5_teardown() asserts &kvm->arch.config_lock is held but lacks __must_hold(&kvm->arch.config_lock) or __must_hold_shared(&kvm->arch.config_lock); check prototype
>> arch/arm64/kvm/vgic/vgic-v5.c:686:1-20: vgic_v5_init() asserts &kvm->arch.config_lock is held but lacks __must_hold(&kvm->arch.config_lock) or __must_hold_shared(&kvm->arch.config_lock); check prototype
   arch/arm64/kvm/vgic/vgic-v5.c:884:1-20: vgic_v5_set_ppi_dvi() asserts &irq->irq_lock is held but lacks __must_hold(&irq->irq_lock) or __must_hold_shared(&irq->irq_lock); check prototype

vim +621 arch/arm64/kvm/vgic/vgic-v5.c

a3ca7cf9b31715a Sascha Bischoff 2026-03-19  612  
b3a40e812322daa Sascha Bischoff 2026-09-04  613  void vgic_v5_teardown(struct kvm *kvm)
b3a40e812322daa Sascha Bischoff 2026-09-04  614  {
5c3966b2ecebcae Sascha Bischoff 2026-09-04  615  	struct vgic_dist *dist = &kvm->arch.vgic;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  616  	struct kvm_vcpu *vcpu, *vcpu0;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  617  	bool release_vm_id = true;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  618  	unsigned long i;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  619  	int rc;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  620  
5c3966b2ecebcae Sascha Bischoff 2026-09-04 @621  	lockdep_assert_held(&kvm->arch.config_lock);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  622  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  623  	/*
5c3966b2ecebcae Sascha Bischoff 2026-09-04  624  	 * If the VM's ID isn't valid, then we either failed init very early or
5c3966b2ecebcae Sascha Bischoff 2026-09-04  625  	 * we've been called a second time. Nothing to do here in either case.
5c3966b2ecebcae Sascha Bischoff 2026-09-04  626  	 */
5c3966b2ecebcae Sascha Bischoff 2026-09-04  627  	if (kvm->arch.vgic.gicv5_vm.vm_id == VGIC_V5_VM_ID_INVAL)
5c3966b2ecebcae Sascha Bischoff 2026-09-04  628  		return;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  629  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  630  	if (kvm->arch.vgic.gicv5_vm.vmte_allocated) {
5c3966b2ecebcae Sascha Bischoff 2026-09-04  631  		/* Make the VM invalid  */
5c3966b2ecebcae Sascha Bischoff 2026-09-04  632  		vcpu0 = kvm_get_vcpu(kvm, 0);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  633  		rc = vgic_v5_send_command(vcpu0, VMTE_MAKE_INVALID);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  634  		if (rc) {
5c3966b2ecebcae Sascha Bischoff 2026-09-04  635  			kvm_err("could not make VMTE invalid\n");
5c3966b2ecebcae Sascha Bischoff 2026-09-04  636  			release_vm_id = false;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  637  			goto out_free_doorbells;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  638  		}
5c3966b2ecebcae Sascha Bischoff 2026-09-04  639  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  640  		kvm_for_each_vcpu(i, vcpu, kvm) {
5c3966b2ecebcae Sascha Bischoff 2026-09-04  641  			if (vgic_v5_vmte_free_vpe(vcpu)) {
5c3966b2ecebcae Sascha Bischoff 2026-09-04  642  				kvm_err("Failed to free VPE\n");
5c3966b2ecebcae Sascha Bischoff 2026-09-04  643  				release_vm_id = false;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  644  				goto out_free_doorbells;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  645  			}
5c3966b2ecebcae Sascha Bischoff 2026-09-04  646  		}
5c3966b2ecebcae Sascha Bischoff 2026-09-04  647  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  648  		if (vgic_v5_vmte_release(kvm)) {
5c3966b2ecebcae Sascha Bischoff 2026-09-04  649  			kvm_err("Failed to release VM 0x%x\n", dist->gicv5_vm.vm_id);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  650  			release_vm_id = false;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  651  		}
5c3966b2ecebcae Sascha Bischoff 2026-09-04  652  	}
5c3966b2ecebcae Sascha Bischoff 2026-09-04  653  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  654  out_free_doorbells:
5c3966b2ecebcae Sascha Bischoff 2026-09-04  655  	vgic_v5_free_doorbells(kvm, atomic_read(&kvm->online_vcpus));
b3a40e812322daa Sascha Bischoff 2026-09-04  656  	vgic_v5_teardown_per_vm_domain(&kvm->arch.vgic.gicv5_vm);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  657  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  658  	/*
5c3966b2ecebcae Sascha Bischoff 2026-09-04  659  	 * We only release the VM ID itself if we didn't fail earlier. It does
5c3966b2ecebcae Sascha Bischoff 2026-09-04  660  	 * mean that we might lose the VM ID (and associated VMTE, etc), but
5c3966b2ecebcae Sascha Bischoff 2026-09-04  661  	 * given that we've failed to tear them down correctly there's no way to
5c3966b2ecebcae Sascha Bischoff 2026-09-04  662  	 * safely reuse them. The VM ID allocating IDA will make sure we don't
5c3966b2ecebcae Sascha Bischoff 2026-09-04  663  	 * accidentally reuse this partially torn down state.
5c3966b2ecebcae Sascha Bischoff 2026-09-04  664  	 */
5c3966b2ecebcae Sascha Bischoff 2026-09-04  665  	if (release_vm_id)
5c3966b2ecebcae Sascha Bischoff 2026-09-04  666  		vgic_v5_release_vm_id(kvm);
b3a40e812322daa Sascha Bischoff 2026-09-04  667  }
b3a40e812322daa Sascha Bischoff 2026-09-04  668  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  669  /*
5c3966b2ecebcae Sascha Bischoff 2026-09-04  670   * Claim and populate a VMTE (optionally making a new L2 VMT valid), create VPE
5c3966b2ecebcae Sascha Bischoff 2026-09-04  671   * doorbells, allocate VPET and populate for each VPE.
5c3966b2ecebcae Sascha Bischoff 2026-09-04  672   *
5c3966b2ecebcae Sascha Bischoff 2026-09-04  673   * Note: We do need to put the cart before the horse here. The VPE doorbells are
5c3966b2ecebcae Sascha Bischoff 2026-09-04  674   * our conduit for communication with the IRS, which means we need to have those
5c3966b2ecebcae Sascha Bischoff 2026-09-04  675   * before making the VMTE valid.
5c3966b2ecebcae Sascha Bischoff 2026-09-04  676   *
5c3966b2ecebcae Sascha Bischoff 2026-09-04  677   * On failure, we clean up in the teardown path (vgic_v5_teardown()).
5c3966b2ecebcae Sascha Bischoff 2026-09-04  678   */
f4d37c7c3576957 Sascha Bischoff 2026-03-19  679  int vgic_v5_init(struct kvm *kvm)
f4d37c7c3576957 Sascha Bischoff 2026-03-19  680  {
5c3966b2ecebcae Sascha Bischoff 2026-09-04  681  	struct kvm_vcpu *vcpu, *vcpu0;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  682  	int nr_vcpus, ret = 0;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  683  	unsigned int db_virq;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  684  	unsigned long i;
f4d37c7c3576957 Sascha Bischoff 2026-03-19  685  
5c3966b2ecebcae Sascha Bischoff 2026-09-04 @686  	lockdep_assert_held(&kvm->arch.config_lock);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  687  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  688  	nr_vcpus = atomic_read(&kvm->online_vcpus);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  689  	if (nr_vcpus == 0)
5c3966b2ecebcae Sascha Bischoff 2026-09-04  690  		return -ENODEV;
f4d37c7c3576957 Sascha Bischoff 2026-03-19  691  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  692  	kvm_for_each_vcpu(i, vcpu, kvm) {
f4d37c7c3576957 Sascha Bischoff 2026-03-19  693  		if (vcpu_has_nv(vcpu)) {
f4d37c7c3576957 Sascha Bischoff 2026-03-19  694  			kvm_err("Nested GICv5 VMs are currently unsupported\n");
f4d37c7c3576957 Sascha Bischoff 2026-03-19  695  			return -EINVAL;
f4d37c7c3576957 Sascha Bischoff 2026-03-19  696  		}
f4d37c7c3576957 Sascha Bischoff 2026-03-19  697  	}
f4d37c7c3576957 Sascha Bischoff 2026-03-19  698  
d51c978b7d3e143 Sascha Bischoff 2026-03-19  699  	/* We only allow userspace to drive the SW_PPI, if it is implemented. */
d51c978b7d3e143 Sascha Bischoff 2026-03-19  700  	bitmap_zero(kvm->arch.vgic.gicv5_vm.userspace_ppis,
d51c978b7d3e143 Sascha Bischoff 2026-03-19  701  		    VGIC_V5_NR_PRIVATE_IRQS);
2295f5eca95d86b Marc Zyngier    2026-05-20  702  	__set_bit(GICV5_ARCH_PPI_SW_PPI, kvm->arch.vgic.gicv5_vm.userspace_ppis);
d51c978b7d3e143 Sascha Bischoff 2026-03-19  703  	bitmap_and(kvm->arch.vgic.gicv5_vm.userspace_ppis,
d51c978b7d3e143 Sascha Bischoff 2026-03-19  704  		   kvm->arch.vgic.gicv5_vm.userspace_ppis,
d51c978b7d3e143 Sascha Bischoff 2026-03-19  705  		   ppi_caps.impl_ppi_mask, VGIC_V5_NR_PRIVATE_IRQS);
d51c978b7d3e143 Sascha Bischoff 2026-03-19  706  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  707  	ret = vgic_v5_allocate_vm_id(kvm);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  708  	if (ret)
5c3966b2ecebcae Sascha Bischoff 2026-09-04  709  		return ret;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  710  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  711  	/*
5c3966b2ecebcae Sascha Bischoff 2026-09-04  712  	 * Stash a backpointer to struct kvm. It is required to resolve the VPE
5c3966b2ecebcae Sascha Bischoff 2026-09-04  713  	 * ID from the doorbell index, which matches the flat vcpu_idx and not
5c3966b2ecebcae Sascha Bischoff 2026-09-04  714  	 * the vcpu_id.
5c3966b2ecebcae Sascha Bischoff 2026-09-04  715  	 */
5c3966b2ecebcae Sascha Bischoff 2026-09-04  716  	kvm->arch.vgic.gicv5_vm.kvm = kvm;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  717  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  718  	ret = vgic_v5_create_per_vm_domain(kvm);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  719  	if (ret)
5c3966b2ecebcae Sascha Bischoff 2026-09-04  720  		goto err;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  721  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  722  	db_virq = kvm->arch.vgic.gicv5_vm.vpe_db_base;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  723  	kvm_for_each_vcpu(i, vcpu, kvm) {
5c3966b2ecebcae Sascha Bischoff 2026-09-04  724  		ret = request_irq(db_virq + i, db_handler, 0, "vcpu", vcpu);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  725  		if (ret)
5c3966b2ecebcae Sascha Bischoff 2026-09-04  726  			goto err;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  727  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  728  		/* Stash it with the VCPU for easy retrieval */
5c3966b2ecebcae Sascha Bischoff 2026-09-04  729  		vcpu->arch.vgic_cpu.vgic_v5.gicv5_vpe.db = db_virq + i;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  730  	}
5c3966b2ecebcae Sascha Bischoff 2026-09-04  731  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  732  	/* Populate VMTE (with VPET and VM descriptor) */
5c3966b2ecebcae Sascha Bischoff 2026-09-04  733  	ret = vgic_v5_vmte_init(kvm);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  734  	if (ret)
5c3966b2ecebcae Sascha Bischoff 2026-09-04  735  		goto err;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  736  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  737  	/* We pick the first vcpu to make the VMTE valid - any would do */
5c3966b2ecebcae Sascha Bischoff 2026-09-04  738  	vcpu0 = kvm_get_vcpu(kvm, 0);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  739  	ret = vgic_v5_send_command(vcpu0, VMTE_MAKE_VALID);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  740  	if (ret)
5c3966b2ecebcae Sascha Bischoff 2026-09-04  741  		goto err;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  742  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  743  	/* Populate the VPETE for each VPE. */
5c3966b2ecebcae Sascha Bischoff 2026-09-04  744  	kvm_for_each_vcpu(i, vcpu, kvm) {
5c3966b2ecebcae Sascha Bischoff 2026-09-04  745  		ret = vgic_v5_vmte_alloc_vpe(vcpu);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  746  		if (ret)
5c3966b2ecebcae Sascha Bischoff 2026-09-04  747  			goto err;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  748  	}
5c3966b2ecebcae Sascha Bischoff 2026-09-04  749  
f4d37c7c3576957 Sascha Bischoff 2026-03-19  750  	return 0;
5c3966b2ecebcae Sascha Bischoff 2026-09-04  751  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  752  err:
5c3966b2ecebcae Sascha Bischoff 2026-09-04  753  	/*
5c3966b2ecebcae Sascha Bischoff 2026-09-04  754  	 * Explicitly tear everything down on failure. The teardown function is
5c3966b2ecebcae Sascha Bischoff 2026-09-04  755  	 * written to handle any partial state we might have, so we don't need
5c3966b2ecebcae Sascha Bischoff 2026-09-04  756  	 * to do any clean-up first. Teardown will be called a second time on VM
5c3966b2ecebcae Sascha Bischoff 2026-09-04  757  	 * destruction, but that's fine - it is better to leave things in a
5c3966b2ecebcae Sascha Bischoff 2026-09-04  758  	 * clean state now, and doubly so because userspace could actually go
5c3966b2ecebcae Sascha Bischoff 2026-09-04  759  	 * and retry init.
5c3966b2ecebcae Sascha Bischoff 2026-09-04  760  	 */
5c3966b2ecebcae Sascha Bischoff 2026-09-04  761  	vgic_v5_teardown(kvm);
5c3966b2ecebcae Sascha Bischoff 2026-09-04  762  
5c3966b2ecebcae Sascha Bischoff 2026-09-04  763  	return ret;
f4d37c7c3576957 Sascha Bischoff 2026-03-19  764  }
f4d37c7c3576957 Sascha Bischoff 2026-03-19  765  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
