Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222533;
	b=ovzA+oCNOG9gqQyAO9ogMSHTqtGsrIUBDSUTpLnwwCWHwGJxCtAD3yNetSmA0djpwOVp
	 TdP26KVJMyGjy9Rvkrru6oU/0PssrO6OIN3nU0BBGdPMmn7qmzjZBADIe0GzLbZMYI0RB
	 gOEsH68KsfVzQARz94F9/j3Kbcb2uq1ySKsLdc8KshFMfUWyK+ugbK3mmOv4CymTUbqHN
	 I+7sYmkE86FzyrrID4HnQZwXCn35RQ8Y84YvaMdtsn5hYnJsnj21pfWJhMW+QCjIJ8jMQ
	 QtsGIdsoiSLzhHNlT8vVv4MHmhMKkhqPP3rUO+Gv7JOk4bLUa1f8M26hw2Gxzx2K+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222533;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Xvn52xbTXEbIfRFM6VUNmrB1sLE66OojqWC6dMbtL6g=;
	b=2/APYyw0pTown2fMm+3jIgIDIHtiDZf7nCvykA8rGD8k8Xm/QK2+EKs4sdCAAsHO+AM9
	 ILvBeXZdr9U1YjDl09v6NXdB3sDJ6ihbSR3z1ROmtuCpKdcuKSmkFqzu3HpJAE2WO+dmo
	 rkt9sG7AdjrPkj6ZKJvUkfeo9EWr1lndrPstuPSjJ8CVpulCDMgdr/ctBY5Mbg+vAdDUV
	 hBJZU1wmCsE7Xc2Kne9Wqo5ojUtI9WnX0HsQqeyFPh6kM4oG+zI18QNAIRSffmxSd94YV
	 WcMu9Oz+E18uJypDBR3BwuQn7O3qoRvDQVaOShiaJJizP0RlHmwoA6tq+8WgGP7VZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UU2hvc80;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C450606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 14:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C450606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UU2hvc80
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796222533; x=1827758533;
  h=date:from:to:cc:subject:message-id;
  bh=Xvn52xbTXEbIfRFM6VUNmrB1sLE66OojqWC6dMbtL6g=;
  b=UU2hvc80rHFdA0DUeJxlwm4teAZN1Yb3Qv66PGWC3SfqhDqCn4Y1bTIG
   xGqgG7jsn2ABrvPo1J680vzXzFZGY4iMP8kWO+U6m/H5VJlf/28ne+5Fj
   CDjVqBkQDctxODgpb9N7BzyAMD+LIHVpzanMMKwOFxN+SNbIMcSVCiD+Z
   GNUHbNYfptbXcc3qnJKh1hDzJbjq6Nnpz/PioKNoA6eMIfwJ5g14/AtdR
   +OSXL5zf6topRrlXfhi4MWKt9meVXYvYuQQaJV9FAPspaX+7QYutSaZlk
   1KCn7mzE3RIne3fWkc9HuzBPLa7a/GSZombkYsJUo+ddSvfk0Fn059Gzs
   w==;
X-CSE-ConnectionGUID: 5SF403lRSriGwbNPmInZuQ==
X-CSE-MsgGUID: QPU0WQDLS2CRlwhevkJ+ZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5058033"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5058033"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 06:42:12 -0800
X-CSE-ConnectionGUID: RtlU3nErS12VSDHZ64E2iQ==
X-CSE-MsgGUID: smtDFUEVQxGQJi0uolT3dw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13478463"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 02 Dec 2026 06:42:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYlX6-0000000032E-1tFK;
	Wed, 02 Dec 2026 14:42:08 +0000
Date: Wed, 02 Dec 2026 15:41:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: arch/x86/kvm/mmu/mmu.c:5596:82: sparse: warning: cast
 truncates bits from constant value (ffff5555 becomes 5555)
Message-ID: <20261202153332.LLx12H5C-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: arch/x86/kvm/mmu/mmu.c:5596:82: sparse: warning: cast truncates bits from constant value (ffff5555 becomes 5555)"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Paolo Bonzini <pbonzini@redhat.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: a8827c19614629ee51f2355ceeea36b96d77eb60 KVM: x86/mmu: introduce ACC_READ_MASK
date:   7 months ago
:::::: branch date: 22 hours ago
:::::: commit date: 7 months ago
config: i386-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202153332.LLx12H5C-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202153332.LLx12H5C-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a8827c196146 ("KVM: x86/mmu: introduce ACC_READ_MASK")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202153332.LLx12H5C-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/x86/kvm/mmu/mmu.c: note: in included file:
   arch/x86/kvm/mmu/paging_tmpl.h:106:24: sparse: warning: cast truncates bits from constant value (ffffffffff000 becomes fffff000)
   arch/x86/kvm/mmu/paging_tmpl.h:440:24: sparse: warning: cast truncates bits from constant value (ffffffffff000 becomes fffff000)
>> arch/x86/kvm/mmu/mmu.c:5596:82: sparse: warning: cast truncates bits from constant value (ffff5555 becomes 5555)
>> arch/x86/kvm/mmu/mmu.c:5598:59: sparse: warning: cast truncates bits from constant value (ffff3333 becomes 3333)
>> arch/x86/kvm/mmu/mmu.c:5607:63: sparse: warning: cast truncates bits from constant value (ffff00ff becomes ff)
>> arch/x86/kvm/mmu/mmu.c:5614:62: sparse: warning: cast truncates bits from constant value (ffff0f0f becomes f0f)
   arch/x86/kvm/mmu/mmu.c:5617:72: sparse: warning: cast truncates bits from constant value (ffff00ff becomes ff)

vim +5596 arch/x86/kvm/mmu/mmu.c

c258b62b264fdc4 arch/x86/kvm/mmu.c     Xiao Guangrong      2015-08-05  5531  
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5532  /*
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5533   * Build a mask with all combinations of PTE access rights that
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5534   * include the given access bit.  The mask can be queried with
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5535   * "mask & (1 << access)", where access is a combination of
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5536   * ACC_* bits.
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5537   *
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5538   * By mixing and matching multiple masks returned by ACC_BITS_MASK,
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5539   * update_permission_bitmask() builds what is effectively a
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5540   * two-dimensional array of bools.  The second dimension is
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5541   * provided by individual bits of permissions[pfec >> 1], and
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5542   * logical &, | and ~ operations operate on all the 16 possible
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5543   * combinations of ACC_* bits.
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5544   */
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5545  #define ACC_BITS_MASK(access) \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5546  	((1 & (access) ? 1 << 1 : 0) | \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5547  	 (2 & (access) ? 1 << 2 : 0) | \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5548  	 (3 & (access) ? 1 << 3 : 0) | \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5549  	 (4 & (access) ? 1 << 4 : 0) | \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5550  	 (5 & (access) ? 1 << 5 : 0) | \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5551  	 (6 & (access) ? 1 << 6 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5552  	 (7 & (access) ? 1 << 7 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5553  	 (8 & (access) ? 1 << 8 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5554  	 (9 & (access) ? 1 << 9 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5555  	 (10 & (access) ? 1 << 10 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5556  	 (11 & (access) ? 1 << 11 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5557  	 (12 & (access) ? 1 << 12 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5558  	 (13 & (access) ? 1 << 13 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5559  	 (14 & (access) ? 1 << 14 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5560  	 (15 & (access) ? 1 << 15 : 0))
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5561  
c596f1470ab7adb arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-06-22  5562  static void update_permission_bitmask(struct kvm_mmu *mmu, bool ept)
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5563  {
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5564  	unsigned index;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5565  
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5566  	const u16 x = ACC_BITS_MASK(ACC_EXEC_MASK);
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5567  	const u16 w = ACC_BITS_MASK(ACC_WRITE_MASK);
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5568  	const u16 r = ACC_BITS_MASK(ACC_READ_MASK);
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5569  
c596f1470ab7adb arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-06-22  5570  	bool cr4_smep = is_cr4_smep(mmu);
c596f1470ab7adb arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-06-22  5571  	bool cr4_smap = is_cr4_smap(mmu);
c596f1470ab7adb arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-06-22  5572  	bool cr0_wp = is_cr0_wp(mmu);
90599c280123618 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-06-22  5573  	bool efer_nx = is_efer_nx(mmu);
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5574  
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5575  	/*
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5576  	 * In hardware, page fault error codes are generated (as the name
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5577  	 * suggests) on any kind of page fault.  permission_fault() and
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5578  	 * paging_tmpl.h already use the same bits after a successful page
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5579  	 * table walk, to indicate the kind of access being performed.
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5580  	 *
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5581  	 * However, PFERR_PRESENT_MASK and PFERR_RSVD_MASK are never set here,
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5582  	 * exactly because the page walk is successful.  PFERR_PRESENT_MASK is
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5583  	 * removed by the shift, while PFERR_RSVD_MASK is repurposed in
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5584  	 * permission_fault() to indicate accesses that are *not* subject to
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5585  	 * SMAP restrictions.
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5586  	 */
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5587  	for (index = 0; index < ARRAY_SIZE(mmu->permissions); ++index) {
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5588  		unsigned pfec = index << 1;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5589  
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5590  		/*
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5591  		 * Each "*f" variable has a 1 bit for each ACC_* combo
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5592  		 * that causes a fault with the given PFEC.
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5593  		 */
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5594  
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5595  		/* Faults from reads to non-readable pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08 @5596  		u16 rf = (pfec & (PFERR_WRITE_MASK|PFERR_FETCH_MASK)) ? 0 : (u16)~r;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5597  		/* Faults from writes to non-writable pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08 @5598  		u16 wf = (pfec & PFERR_WRITE_MASK) ? (u16)~w : 0;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5599  		/* Faults from user mode accesses to supervisor pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5600  		u16 uf = 0;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5601  		/* Faults from fetches of non-executable pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5602  		u16 ff = 0;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5603  		/* Faults from kernel mode accesses of user pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5604  		u16 smapf = 0;
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5605  
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5606  		if (ept) {
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08 @5607  			ff = (pfec & PFERR_FETCH_MASK) ? (u16)~x : 0;
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5608  		} else {
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5609  			const u16 u = ACC_BITS_MASK(ACC_USER_MASK);
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5610  
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5611  			/* Faults from kernel mode accesses to user pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5612  			u16 kf = (pfec & PFERR_USER_MASK) ? 0 : u;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5613  
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08 @5614  			uf = (pfec & PFERR_USER_MASK) ? (u16)~u : 0;
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5615  
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5616  			if (efer_nx)
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5617  				ff |= (pfec & PFERR_FETCH_MASK) ? (u16)~x : 0;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5618  
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5619  			/* Allow supervisor writes if !cr0.wp */
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5620  			if (!cr0_wp)
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5621  				wf = (pfec & PFERR_USER_MASK) ? wf : 0;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5622  
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5623  			/* Disallow supervisor fetches of user code if cr4.smep */
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5624  			if (cr4_smep)
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5625  				ff |= (pfec & PFERR_FETCH_MASK) ? kf : 0;
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5626  
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5627  			/*
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5628  			 * SMAP:kernel-mode data accesses from user-mode
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5629  			 * mappings should fault. A fault is considered
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5630  			 * as a SMAP violation if all of the following
39337ad1a783b8f arch/x86/kvm/mmu.c     Peng Hao            2018-10-04  5631  			 * conditions are true:
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5632  			 *   - X86_CR4_SMAP is set in CR4
9332ef9dbd172d4 arch/x86/kvm/mmu.c     Masahiro Yamada     2017-02-27  5633  			 *   - A user page is accessed
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5634  			 *   - The access is not a fetch
4f4aa80e3b882cb arch/x86/kvm/mmu/mmu.c Lai Jiangshan       2022-03-11  5635  			 *   - The access is supervisor mode
4f4aa80e3b882cb arch/x86/kvm/mmu/mmu.c Lai Jiangshan       2022-03-11  5636  			 *   - If implicit supervisor access or X86_EFLAGS_AC is clear
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5637  			 *
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5638  			 * Here, we cover the first four conditions.  The fifth
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5639  			 * is computed dynamically in permission_fault() and
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5640  			 * communicated by setting PFERR_RSVD_MASK.
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5641  			 */
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5642  			if (cr4_smap)
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5643  				smapf = (pfec & (PFERR_RSVD_MASK|PFERR_FETCH_MASK)) ? 0 : kf;
d95c55687e11feb arch/x86/kvm/mmu.c     Bandan Das          2016-07-12  5644  		}
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5645  
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5646  		mmu->permissions[index] = ff | uf | wf | rf | smapf;
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5647  	}
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5648  }
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5649  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
