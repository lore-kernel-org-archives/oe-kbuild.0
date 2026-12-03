Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324902;
	b=Nzs00F7N0Vvr0oC0MLd2qxUeXK15ooeZ+exMb7JpHuv4zg5EtPIUcnRIVoEp4ZWA3w9N
	 e4NKpKdcCJgkc3noi09u6/1c0I+UnCCZYGX2YSkxjBDD0FAin2WVLnilyUxTNG00VFA38
	 gxOTjpRq8eGNEoTsb44lNf4tzHDfaooQDQGlShKKXS/zWDHzVA0R7lSWvu99hy8vQae65
	 M3GzJhASe1VNOq8JhcOKsflZhntLa4IkyiibAyE2OFBd+3rGpoPFQpBa9jCS7rC6yCOLD
	 YWBf8hzkEmbvxV14s8thSptObjmZMfjObOXAHWf6vcHAZw8Ga3zqvK4D2NOx2F/1DGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324902;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6poYiki8TcXuOxHQL8joKcu/3zLNmwribGAWzLckT34=;
	b=O0UcDtHpT9cpdb8RChPR2mqSrJ1JlV+snVYHnOatUvHx7J2IFz5Fs5AbbWEWpVP7RDkh
	 dZTdKs+7SEk0t7SK8B7twwRsifikJGQp6w9bgm2B48XCVmqbjZeZ+c8YIUAs7hxufiQ7i
	 WA56KEcBn+ecmjjnmEtZCrv/7bCaVDwb65NRlmCHriUHZ2V7IlwwXb2MlA3zuCdVaZTfE
	 WhwB+0Mqxfi5wVi6kx8gv6OwFs0yY5HeDbiwlqvgmk1MP6wbGtxnU/OSp+cQCxkn4XfDZ
	 MX/9zSlEBzb5zPgUtWrj1JcSH/u17FfU7jlDnV5uIUoSWI109JEF1FEwHE9SA3qRbyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nBAz0nYF;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895DC606A330
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 19:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 895DC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nBAz0nYF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796324901; x=1827860901;
  h=date:from:to:cc:subject:message-id;
  bh=SdPSiRXkCdZ49eZ1/VRrpyUAPx+le0Z74Lf5vDKZ22Q=;
  b=nBAz0nYFCrtONYgBIVjYEpz5SoWois5m04BEbDKxWnRFwAxVWuXIRX2T
   t0Mr6nFoC6DXtRr+IMNJrJEbwm+SOWOkY8UmC3h0x8yjn8OxKHxhC6nxF
   wTFxaNhx2accQ8hefp3uApcqOLJoVMmXagiSCMDQgL2b/sjZbhyLCfMsi
   daOV+xoeW/7tz5Go7Bvmpkiak797DmAL4BbSwAubn/3+iJIwVwICNIGOh
   E9Fixcihlvm+91Bo8fqFGUgajt7L2CtM5D8ei+YnQavJ2FUUhSuhgExY0
   LpcVCcMCG1uhKcuvXQmkLir/wTUWYa3y6qo6ExrTO3wx9PWsTE/nc3jMC
   A==;
X-CSE-ConnectionGUID: QWCUQ49vS/qtMl+843roTQ==
X-CSE-MsgGUID: JXgoHDNmQo2soZRqylPUQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="49954"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="49954"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:08:21 -0800
X-CSE-ConnectionGUID: 9PzMmwz/QFG0S98p3qi5Ow==
X-CSE-MsgGUID: 2ldHjbf0Q5SbklZkDg1csg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13954183"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 03 Dec 2026 11:08:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCAE-000000003t0-11Wj;
	Thu, 03 Dec 2026 19:08:18 +0000
Date: Thu, 03 Dec 2026 20:07:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: arch/s390/kernel/uv.c:250:16: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203200205.FXFmmnc7-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Heiko Carstens <hca@linux.ibm.com>
CC: Vasily Gorbik <gor@linux.ibm.com>
CC: Christian Borntraeger <borntraeger@linux.ibm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: aab0734094cef631d611e404c389d89f0b869f5d KVM: s390: pv: Use VM_SPARSE area for guest variable storage area
date:   4 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 4 months ago
config: s390-randconfig-r2304-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203200205.FXFmmnc7-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c81a35549c5c976f799dc394e6eaf41da1ff2f64)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203200205.FXFmmnc7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: aab0734094ce ("KVM: s390: pv: Use VM_SPARSE area for guest variable storage area")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203200205.FXFmmnc7-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/s390/kernel/uv.c:250:16: sparse: sparse: Initializer entry defined twice
   arch/s390/kernel/uv.c:250:16: sparse:   also defined here

vim +250 arch/s390/kernel/uv.c

aab0734094cef6 Heiko Carstens 2026-07-20  244  
aab0734094cef6 Heiko Carstens 2026-07-20  245  static int uv_alloc_range_cb(pte_t *ptep, unsigned long addr, void *data)
aab0734094cef6 Heiko Carstens 2026-07-20  246  {
aab0734094cef6 Heiko Carstens 2026-07-20  247  	struct page *page;
aab0734094cef6 Heiko Carstens 2026-07-20  248  	pte_t pte;
aab0734094cef6 Heiko Carstens 2026-07-20  249  
aab0734094cef6 Heiko Carstens 2026-07-20 @250  	page = alloc_page(GFP_KERNEL_ACCOUNT | __GFP_ZERO);
aab0734094cef6 Heiko Carstens 2026-07-20  251  	if (!page)
aab0734094cef6 Heiko Carstens 2026-07-20  252  		return -ENOMEM;
aab0734094cef6 Heiko Carstens 2026-07-20  253  	pte = __pte(page_to_phys(page) | pgprot_val(PAGE_KERNEL));
aab0734094cef6 Heiko Carstens 2026-07-20  254  	set_pte(ptep, pte);
aab0734094cef6 Heiko Carstens 2026-07-20  255  	return 0;
aab0734094cef6 Heiko Carstens 2026-07-20  256  }
aab0734094cef6 Heiko Carstens 2026-07-20  257  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
