Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527172;
	b=1pNSRwssXKJujpnlaz5MP7Z3ypcHcNTSD+cQgy9m239hZS9S1zKYRkSQbSZdkEDOmD01
	 fhw05HazsmZu5rEe5UQpfteG6puhvpJ0THodc7ymcQE2eT7EwykDNxzbVe85ZmosD3/Zr
	 dx39uJKJM6b0RN2X04796ZvOZon6fRiEUI8MdbhEZR41+y1nFL9MJRPdTvAySHK/qKUre
	 KkpQmQMSfwDDrUEEHiBBIKBM+MwGxJOI5svMvag8dZ+X70/hF+do1Je0fq8EuI9Cwy8yA
	 4PZd2LjfJ2YRPN2k0ksjZ2HviX9Qvs2RJUMCokvnuRBROZSQ3BKuYJ6WIiV67EDb3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527172;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=W3aK06R66pJ0C5LV9NV8oFz9yTgctqa4FOp2zTSDmY0=;
	b=GbWtCYJTnXdPwWvh4SCbiFSDeK1ATfulZ2TtgsCkV6WoxztCrRNBfYQEUOF8iWUo+8+k
	 eZpNKUZEIFgeiC4K1/PnctHwclJJEGLE5qoUhOJ1AKYnyMvqNXMLDSVhCBn9LmL1ARjSm
	 AyUJQQXMbGyHK4Szaq52bhaEvp9EZl45lcy4+HY76C2jI7126nOdsOTSF2oTBs/UNNTS+
	 JCepAg15X+wy6qNh2YKrOmHfEHEHVQRL+yJWlejVg5SKxI3p5gJAOC1AFuWTiycCGJxlD
	 5hrVq9uHa/Unko+zGDn65KfwXCYMGdjqn5nPnwWDWUtDYLdcP/CwjPIxaTDLf8e92Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IWxNI8yp;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25228606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 06:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25228606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IWxNI8yp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798527172; x=1830063172;
  h=date:from:to:cc:subject:message-id;
  bh=JX4rXLbMeLfguIa5/BB9cU3bAYKKHPDumSkBHGFArG8=;
  b=IWxNI8ypznLpEbU14O0GEyUYjwLwtxIviyqksRbdQWzqRAcAK8me/NAU
   X73W+Vuxj1CZXppnuhhdTS8aVLDw2PqSBoscBt/7X3N4+oZjT9DZUnmxY
   e5XxUPUSePDc5JwI1INYrvzATzU9PQ3q+NI5myyXHIQN3yjtp+JyMZBgU
   v9lIuO70KN0MLCo3euKSL8HJ+OA3wcaZfaM5GGB/h1nJbo1fxtqPv+xcq
   hAjb16hpaYDvEZmKnL1jX+dyMr5IMPnQcpHXpzaTBp3i9Bzb7J1WftYvB
   /pUC3UnfaAidz7uSfmzeG9RVQj0Lqcr1E/T2KRHPdT61gT5DuaMHvvlKU
   g==;
X-CSE-ConnectionGUID: mLs8H1cnR7ibIt57rj6bBg==
X-CSE-MsgGUID: 5LOpI4jfTi+n6e+YmOA5bg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="1152092"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="1152092"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:52:51 -0800
X-CSE-ConnectionGUID: zb8frl38QOClnH7lLEY49Q==
X-CSE-MsgGUID: eGqeV+9qS1+DTgY9/9nszQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20259162"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 28 Dec 2026 22:52:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiR4h-0000000046N-3cJJ;
	Tue, 29 Dec 2026 06:52:47 +0000
Date: Tue, 29 Dec 2026 07:52:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android15-6.6]
 arch/x86/kvm/svm/nested.c:507:6: error: call to undeclared function
 'to_hv_vcpu'; ISO C99 and later do not support implicit function declarations
Message-ID: <20261229074645.fVeTK5RT-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   1092b628660d0cd8e07be46d474e6a9e0fd7bc16
commit: 51383f32fe9e2aca55583dd03859613c59f2ee57 KVM: x86: Make Hyper-V emulation optional
date:   5 weeks ago
:::::: branch date: 9 hours ago
:::::: commit date: 5 weeks ago
config: x86_64-randconfig-2004-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229074645.fVeTK5RT-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229074645.fVeTK5RT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261229074645.fVeTK5RT-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/x86/kvm/svm/nested.c:507:6: error: call to undeclared function 'to_hv_vcpu'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     507 |         if (to_hv_vcpu(vcpu) && npt_enabled)
         |             ^
>> arch/x86/kvm/svm/nested.c:1560:7: error: call to undeclared function 'nested_svm_is_l2_tlb_flush_hcall'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1560 |                 if (nested_svm_is_l2_tlb_flush_hcall(vcpu))
         |                     ^
   arch/x86/kvm/svm/nested.c:1560:7: note: did you mean 'nested_svm_l2_tlb_flush_enabled'?
   arch/x86/kvm/svm/hyperv.h:54:20: note: 'nested_svm_l2_tlb_flush_enabled' declared here
      54 | static inline bool nested_svm_l2_tlb_flush_enabled(struct kvm_vcpu *vcpu)
         |                    ^
   2 errors generated.
--
>> arch/x86/kvm/x86.c:12473:8: error: call to undeclared function 'to_kvm_hv'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    12473 |         kfree(to_kvm_hv(kvm)->hv_pa_pg);
          |               ^
>> arch/x86/kvm/x86.c:12473:24: error: member reference type 'int' is not a pointer
    12473 |         kfree(to_kvm_hv(kvm)->hv_pa_pg);
          |               ~~~~~~~~~~~~~~  ^
   2 errors generated.
--
>> arch/x86/kvm/svm/svm.c:3343:30: error: call to undeclared function 'nested_svm_is_l2_tlb_flush_hcall'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3343 |         if (is_guest_mode(vcpu) && !nested_svm_is_l2_tlb_flush_hcall(vcpu)) {
         |                                     ^
   arch/x86/kvm/svm/svm.c:3343:30: note: did you mean 'nested_svm_l2_tlb_flush_enabled'?
   arch/x86/kvm/svm/hyperv.h:54:20: note: 'nested_svm_l2_tlb_flush_enabled' declared here
      54 | static inline bool nested_svm_l2_tlb_flush_enabled(struct kvm_vcpu *vcpu)
         |                    ^
   1 error generated.
--
>> arch/x86/kvm/lapic.c:1492:6: error: call to undeclared function 'to_hv_vcpu'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1492 |         if (to_hv_vcpu(apic->vcpu) &&
         |             ^
>> arch/x86/kvm/lapic.c:1493:23: error: call to undeclared function 'to_hv_synic'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                              ^
>> arch/x86/kvm/lapic.c:1493:48: error: member reference type 'int' is not a pointer
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                              ~~~~~~~~~~~~~~~~~~~~~~~  ^
   include/linux/bitops.h:62:50: note: expanded from macro 'test_bit'
      62 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:51:37: note: expanded from macro 'bitop'
      51 |           __builtin_constant_p((uintptr_t)(addr) != (uintptr_t)NULL) && \
         |                                            ^~~~
>> arch/x86/kvm/lapic.c:1493:48: error: member reference type 'int' is not a pointer
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                              ~~~~~~~~~~~~~~~~~~~~~~~  ^
   include/linux/bitops.h:62:50: note: expanded from macro 'test_bit'
      62 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:52:16: note: expanded from macro 'bitop'
      52 |           (uintptr_t)(addr) != (uintptr_t)NULL &&                       \
         |                       ^~~~
>> arch/x86/kvm/lapic.c:1493:48: error: member reference type 'int' is not a pointer
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                              ~~~~~~~~~~~~~~~~~~~~~~~  ^
   include/linux/bitops.h:62:50: note: expanded from macro 'test_bit'
      62 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:53:50: note: expanded from macro 'bitop'
      53 |           __builtin_constant_p(*(const unsigned long *)(addr))) ?       \
         |                                                         ^~~~
>> arch/x86/kvm/lapic.c:1493:48: error: member reference type 'int' is not a pointer
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                              ~~~~~~~~~~~~~~~~~~~~~~~  ^
   include/linux/bitops.h:62:50: note: expanded from macro 'test_bit'
      62 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:54:17: note: expanded from macro 'bitop'
      54 |          const##op(nr, addr) : op(nr, addr))
         |                        ^~~~
>> arch/x86/kvm/lapic.c:1493:48: error: member reference type 'int' is not a pointer
    1493 |             test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
         |                              ~~~~~~~~~~~~~~~~~~~~~~~  ^
   include/linux/bitops.h:62:50: note: expanded from macro 'test_bit'
      62 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:54:32: note: expanded from macro 'bitop'
      54 |          const##op(nr, addr) : op(nr, addr))
         |                                       ^~~~
   arch/x86/kvm/lapic.c:2985:6: error: call to undeclared function 'to_hv_vcpu'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |             ^
   arch/x86/kvm/lapic.c:2985:43: error: call to undeclared function 'to_hv_synic'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                  ^
   arch/x86/kvm/lapic.c:2985:62: error: member reference type 'int' is not a pointer
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                  ~~~~~~~~~~~~~~~~~  ^
   include/linux/bitops.h:62:50: note: expanded from macro 'test_bit'
      62 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:51:37: note: expanded from macro 'bitop'
      51 |           __builtin_constant_p((uintptr_t)(addr) != (uintptr_t)NULL) && \
         |                                            ^~~~
   arch/x86/kvm/lapic.c:2985:62: error: member reference type 'int' is not a pointer
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                  ~~~~~~~~~~~~~~~~~  ^
   include/linux/bitops.h:62:50: note: expanded from macro 'test_bit'
      62 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:52:16: note: expanded from macro 'bitop'
      52 |           (uintptr_t)(addr) != (uintptr_t)NULL &&                       \
         |                       ^~~~
   arch/x86/kvm/lapic.c:2985:62: error: member reference type 'int' is not a pointer
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                  ~~~~~~~~~~~~~~~~~  ^
   include/linux/bitops.h:62:50: note: expanded from macro 'test_bit'
      62 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:53:50: note: expanded from macro 'bitop'
      53 |           __builtin_constant_p(*(const unsigned long *)(addr))) ?       \
         |                                                         ^~~~
   arch/x86/kvm/lapic.c:2985:62: error: member reference type 'int' is not a pointer
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                  ~~~~~~~~~~~~~~~~~  ^
   include/linux/bitops.h:62:50: note: expanded from macro 'test_bit'
      62 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:54:17: note: expanded from macro 'bitop'
      54 |          const##op(nr, addr) : op(nr, addr))
         |                        ^~~~
   arch/x86/kvm/lapic.c:2985:62: error: member reference type 'int' is not a pointer
    2985 |         if (to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->auto_eoi_bitmap)) {
         |                                                  ~~~~~~~~~~~~~~~~~  ^
   include/linux/bitops.h:62:50: note: expanded from macro 'test_bit'
      62 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:54:32: note: expanded from macro 'bitop'
      54 |          const##op(nr, addr) : op(nr, addr))
         |                                       ^~~~
   14 errors generated.
--
>> arch/x86/kvm/svm/svm_onhyperv.c:22:5: error: call to undeclared function 'to_kvm_hv'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      22 |                         &to_kvm_hv(vcpu->kvm)->hv_pa_pg;
         |                          ^
   arch/x86/kvm/svm/svm_onhyperv.c:22:5: note: did you mean 'to_kvm_svm'?
   arch/x86/kvm/svm/svm.h:320:40: note: 'to_kvm_svm' declared here
     320 | static __always_inline struct kvm_svm *to_kvm_svm(struct kvm *kvm)
         |                                        ^
>> arch/x86/kvm/svm/svm_onhyperv.c:22:27: error: member reference type 'int' is not a pointer
      22 |                         &to_kvm_hv(vcpu->kvm)->hv_pa_pg;
         |                          ~~~~~~~~~~~~~~~~~~~~  ^
   2 errors generated.
--
>> arch/x86/kvm/vmx/nested.c:1185:6: error: call to undeclared function 'to_hv_vcpu'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1185 |         if (to_hv_vcpu(vcpu) && enable_ept)
         |             ^
   1 error generated.
--
>> arch/x86/kvm/vmx/vmx.c:542:5: error: call to undeclared function 'to_kvm_hv'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     542 |                         &to_kvm_hv(vcpu->kvm)->hv_pa_pg;
         |                          ^
   arch/x86/kvm/vmx/vmx.c:542:5: note: did you mean 'to_kvm_vmx'?
   arch/x86/kvm/vmx/vmx.h:673:40: note: 'to_kvm_vmx' declared here
     673 | static __always_inline struct kvm_vmx *to_kvm_vmx(struct kvm *kvm)
         |                                        ^
>> arch/x86/kvm/vmx/vmx.c:542:27: error: member reference type 'int' is not a pointer
     542 |                         &to_kvm_hv(vcpu->kvm)->hv_pa_pg;
         |                          ~~~~~~~~~~~~~~~~~~~~  ^
   2 errors generated.


vim +/to_hv_vcpu +507 arch/x86/kvm/svm/nested.c

36e2e98363e6c1 Paolo Bonzini       2020-05-22  498  
d2e5601907bd29 Sean Christopherson 2021-06-09  499  static void nested_svm_transition_tlb_flush(struct kvm_vcpu *vcpu)
d2e5601907bd29 Sean Christopherson 2021-06-09  500  {
3f4a812edf5cb0 Vitaly Kuznetsov    2022-11-01  501  	/*
3f4a812edf5cb0 Vitaly Kuznetsov    2022-11-01  502  	 * KVM_REQ_HV_TLB_FLUSH flushes entries from either L1's VP_ID or
3f4a812edf5cb0 Vitaly Kuznetsov    2022-11-01  503  	 * L2's VP_ID upon request from the guest. Make sure we check for
3f4a812edf5cb0 Vitaly Kuznetsov    2022-11-01  504  	 * pending entries in the right FIFO upon L1/L2 transition as these
3f4a812edf5cb0 Vitaly Kuznetsov    2022-11-01  505  	 * requests are put by other vCPUs asynchronously.
3f4a812edf5cb0 Vitaly Kuznetsov    2022-11-01  506  	 */
3f4a812edf5cb0 Vitaly Kuznetsov    2022-11-01 @507  	if (to_hv_vcpu(vcpu) && npt_enabled)
3f4a812edf5cb0 Vitaly Kuznetsov    2022-11-01  508  		kvm_make_request(KVM_REQ_HV_TLB_FLUSH, vcpu);
3f4a812edf5cb0 Vitaly Kuznetsov    2022-11-01  509  
d2e5601907bd29 Sean Christopherson 2021-06-09  510  	/*
d2e5601907bd29 Sean Christopherson 2021-06-09  511  	 * TODO: optimize unconditional TLB flush/MMU sync.  A partial list of
d2e5601907bd29 Sean Christopherson 2021-06-09  512  	 * things to fix before this can be conditional:
d2e5601907bd29 Sean Christopherson 2021-06-09  513  	 *
d2e5601907bd29 Sean Christopherson 2021-06-09  514  	 *  - Flush TLBs for both L1 and L2 remote TLB flush
d2e5601907bd29 Sean Christopherson 2021-06-09  515  	 *  - Honor L1's request to flush an ASID on nested VMRUN
d2e5601907bd29 Sean Christopherson 2021-06-09  516  	 *  - Sync nested NPT MMU on VMRUN that flushes L2's ASID[*]
d2e5601907bd29 Sean Christopherson 2021-06-09  517  	 *  - Don't crush a pending TLB flush in vmcb02 on nested VMRUN
d2e5601907bd29 Sean Christopherson 2021-06-09  518  	 *  - Flush L1's ASID on KVM_REQ_TLB_FLUSH_GUEST
d2e5601907bd29 Sean Christopherson 2021-06-09  519  	 *
d2e5601907bd29 Sean Christopherson 2021-06-09  520  	 * [*] Unlike nested EPT, SVM's ASID management can invalidate nested
d2e5601907bd29 Sean Christopherson 2021-06-09  521  	 *     NPT guest-physical mappings on VMRUN.
d2e5601907bd29 Sean Christopherson 2021-06-09  522  	 */
d2e5601907bd29 Sean Christopherson 2021-06-09  523  	kvm_make_request(KVM_REQ_MMU_SYNC, vcpu);
d2e5601907bd29 Sean Christopherson 2021-06-09  524  	kvm_make_request(KVM_REQ_TLB_FLUSH_CURRENT, vcpu);
d2e5601907bd29 Sean Christopherson 2021-06-09  525  }
d2e5601907bd29 Sean Christopherson 2021-06-09  526  

:::::: The code at line 507 was first introduced by commit
:::::: 3f4a812edf5cb0a50e65fbdfafdb3e688da18f16 KVM: nSVM: hyper-v: Enable L2 TLB flush

:::::: TO: Vitaly Kuznetsov <vkuznets@redhat.com>
:::::: CC: Paolo Bonzini <pbonzini@redhat.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
