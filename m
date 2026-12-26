Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291766;
	b=PdQhUdEB62VXTYDwGvgl926WsUO3GfWKuV38lX9Eb0pu8YUEqLbNxIO7aWwXfCp0VxBO
	 OKSZFDsiavYerNgVmmz9bxKUI4X40qc4/j9C3vXVw+anxF713rMYR68+ljkcPTsf0RY+O
	 Hk6/8pIQsxmG84cQcjerpdMBlQdVZEGi2aX0FUt+q77ggm+2194X7ReB/bdxxLFNWp4sw
	 1GyG/0Ab/4wPNByJyb6tVgWrQpwrJMM3SaOjziL78NdLW69vLXsevF+h42Ibr0gCKVvvy
	 jNycKjXaMtp1GKfYQ3Iv6ENvngqVRKRkDt/nWNa5xBC8IHnbgSfHAFAqcmiTZJpwLJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291766;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Y4kFnEYO1yBSMSOPzS9RWW42SB18M2CIKmVyS38CKSU=;
	b=Vo9IwhYoaXTOG8dji5DYNQyFNim5En6swhzTuhtTLnoinbSYPJrMJ2Tr2uRitZjG1Bjz
	 r6qyQ23/U7X7Hr/XRZRZ//1ODW/YtS2vsJqTDRQNorTRZA7D182Fgs9Rzl9YPXbIEH6Hv
	 oDyrfCITyDMLdZsgy6ldUuyMgm8//aEpSCO3tFk+lGNVUwzAlszzUirSQ4BRo3SbXtC/r
	 KxTXD2YBHJZg5VuaLYY6kMLgoMPvC2Ty4ZPcqZpoxOe8cg5ewFB9Mcu84VRAJl3IOUDRV
	 7SjYcujHCl7AiqsbSxN9EDH4V7SiJTrhfLnj/qRRnwuhTuCGLq9UYQnoixXsQ0DSnhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PiIWcoRZ;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3370606A322
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 13:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3370606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PiIWcoRZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798291764; x=1829827764;
  h=date:from:to:cc:subject:message-id;
  bh=Y4kFnEYO1yBSMSOPzS9RWW42SB18M2CIKmVyS38CKSU=;
  b=PiIWcoRZUArFTFluc5tK58jmruv3FDTf2Er9/5kcKBVU6opm8TAMNjYI
   j4diwbKgOlR1tU15tmt6DhIUzUiTokY8Y7+OjONsmSRyECFR68nNTEF9P
   OsFvRw7neNvK+1u3CR2VYHVgNxFarT+ToOvAET3HzrL7mLIjvprdy/RZY
   9MX+9wvhcDnmTYuyYYwWyux+MzkpiqBY9R3ISrv7swXzIt20Q08gGeRNL
   jvXHT67dtiz5YOht1B1IC29b5TpNE33fynQQedQ51Z1UrbsBE85XkY9AX
   2Qkc1MVRt9KUqhzM7xOOx1lP6ejFSjdMUQqctosAEOpDF0Sova6FQ5Vyo
   w==;
X-CSE-ConnectionGUID: cR3M5lX/RBuuozG8P0taDA==
X-CSE-MsgGUID: 9LBcCRobQtuhPxR2TcbbLw==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7314900"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7314900"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 05:29:23 -0800
X-CSE-ConnectionGUID: 9GxrWItWTdaewg3WGWuyaQ==
X-CSE-MsgGUID: TgrLl6X5TSShcE+k1Dh05w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="19884375"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 26 Dec 2026 05:29:22 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhRpo-000000002xr-1Qio;
	Sat, 26 Dec 2026 13:29:20 +0000
Date: Sat, 26 Dec 2026 14:28:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_migrate.c:969:19:
 sparse: sparse: incorrect type in assignment (different base types)
Message-ID: <20261226141958.ixlrqTlv-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Alex Hung <alex.hung@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Harry Wentland <harry.wentland@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 43c9f7cba9f9fcd09a5e23686ab4f0f67b62d888 drm/amdgpu: Pack nested ucode_info struct
date:   5 months ago
:::::: branch date: 2 days ago
:::::: commit date: 5 months ago
config: riscv-randconfig-r2305-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226141958.ixlrqTlv-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226141958.ixlrqTlv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 43c9f7cba9f9 ("drm/amdgpu: Pack nested ucode_info struct")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261226141958.ixlrqTlv-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   WARNING: invalid argument to '-march': '_zacas_zabha'
>> drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_migrate.c:969:19: sparse: sparse: incorrect type in assignment (different base types) @@     expected int r @@     got restricted vm_fault_t @@
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_migrate.c:969:19: sparse:     expected int r
   drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_migrate.c:969:19: sparse:     got restricted vm_fault_t

vim +969 drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_migrate.c

1a3b2b5dca1924f Felix Kuehling 2021-02-24   931  
814ab9930cfd709 Philip Yang    2020-02-07   932  /**
814ab9930cfd709 Philip Yang    2020-02-07   933   * svm_migrate_to_ram - CPU page fault handler
814ab9930cfd709 Philip Yang    2020-02-07   934   * @vmf: CPU vm fault vma, address
814ab9930cfd709 Philip Yang    2020-02-07   935   *
48ff079b28d82db Felix Kuehling 2021-03-17   936   * Context: vm fault handler, caller holds the mmap read lock
814ab9930cfd709 Philip Yang    2020-02-07   937   *
814ab9930cfd709 Philip Yang    2020-02-07   938   * Return:
814ab9930cfd709 Philip Yang    2020-02-07   939   * 0 - OK
814ab9930cfd709 Philip Yang    2020-02-07   940   * VM_FAULT_SIGBUS - notice application to have SIGBUS page fault
814ab9930cfd709 Philip Yang    2020-02-07   941   */
814ab9930cfd709 Philip Yang    2020-02-07   942  static vm_fault_t svm_migrate_to_ram(struct vm_fault *vmf)
814ab9930cfd709 Philip Yang    2020-02-07   943  {
a546a2768440794 Xiaogang Chen  2023-12-01   944  	unsigned long start, last, size;
48ff079b28d82db Felix Kuehling 2021-03-17   945  	unsigned long addr = vmf->address;
e1f84eef313f482 Philip Yang    2022-09-07   946  	struct svm_range_bo *svm_bo;
48ff079b28d82db Felix Kuehling 2021-03-17   947  	struct svm_range *prange;
48ff079b28d82db Felix Kuehling 2021-03-17   948  	struct kfd_process *p;
48ff079b28d82db Felix Kuehling 2021-03-17   949  	struct mm_struct *mm;
48ff079b28d82db Felix Kuehling 2021-03-17   950  	int r = 0;
48ff079b28d82db Felix Kuehling 2021-03-17   951  
e1f84eef313f482 Philip Yang    2022-09-07   952  	svm_bo = vmf->page->zone_device_data;
e1f84eef313f482 Philip Yang    2022-09-07   953  	if (!svm_bo) {
e1f84eef313f482 Philip Yang    2022-09-07   954  		pr_debug("failed get device page at addr 0x%lx\n", addr);
e1f84eef313f482 Philip Yang    2022-09-07   955  		return VM_FAULT_SIGBUS;
e1f84eef313f482 Philip Yang    2022-09-07   956  	}
e1f84eef313f482 Philip Yang    2022-09-07   957  	if (!mmget_not_zero(svm_bo->eviction_fence->mm)) {
e6a7746ef9a6e11 Colin Ian King 2022-09-14   958  		pr_debug("addr 0x%lx of process mm is destroyed\n", addr);
e1f84eef313f482 Philip Yang    2022-09-07   959  		return VM_FAULT_SIGBUS;
e1f84eef313f482 Philip Yang    2022-09-07   960  	}
e1f84eef313f482 Philip Yang    2022-09-07   961  
e1f84eef313f482 Philip Yang    2022-09-07   962  	mm = svm_bo->eviction_fence->mm;
e1f84eef313f482 Philip Yang    2022-09-07   963  	if (mm != vmf->vma->vm_mm)
e1f84eef313f482 Philip Yang    2022-09-07   964  		pr_debug("addr 0x%lx is COW mapping in child process\n", addr);
48ff079b28d82db Felix Kuehling 2021-03-17   965  
e1f84eef313f482 Philip Yang    2022-09-07   966  	p = kfd_lookup_process_by_mm(mm);
48ff079b28d82db Felix Kuehling 2021-03-17   967  	if (!p) {
48ff079b28d82db Felix Kuehling 2021-03-17   968  		pr_debug("failed find process at fault address 0x%lx\n", addr);
e1f84eef313f482 Philip Yang    2022-09-07  @969  		r = VM_FAULT_SIGBUS;
e1f84eef313f482 Philip Yang    2022-09-07   970  		goto out_mmput;
814ab9930cfd709 Philip Yang    2020-02-07   971  	}
a6283010e2907a5 Alex Sierra    2021-10-29   972  	if (READ_ONCE(p->svms.faulting_task) == current) {
a6283010e2907a5 Alex Sierra    2021-10-29   973  		pr_debug("skipping ram migration\n");
e1f84eef313f482 Philip Yang    2022-09-07   974  		r = 0;
e1f84eef313f482 Philip Yang    2022-09-07   975  		goto out_unref_process;
a6283010e2907a5 Alex Sierra    2021-10-29   976  	}
e1f84eef313f482 Philip Yang    2022-09-07   977  
48ff079b28d82db Felix Kuehling 2021-03-17   978  	pr_debug("CPU page fault svms 0x%p address 0x%lx\n", &p->svms, addr);
e1f84eef313f482 Philip Yang    2022-09-07   979  	addr >>= PAGE_SHIFT;
48ff079b28d82db Felix Kuehling 2021-03-17   980  
48ff079b28d82db Felix Kuehling 2021-03-17   981  	mutex_lock(&p->svms.lock);
48ff079b28d82db Felix Kuehling 2021-03-17   982  
a546a2768440794 Xiaogang Chen  2023-12-01   983  	prange = svm_range_from_addr(&p->svms, addr, NULL);
48ff079b28d82db Felix Kuehling 2021-03-17   984  	if (!prange) {
e1f84eef313f482 Philip Yang    2022-09-07   985  		pr_debug("failed get range svms 0x%p addr 0x%lx\n", &p->svms, addr);
48ff079b28d82db Felix Kuehling 2021-03-17   986  		r = -EFAULT;
e1f84eef313f482 Philip Yang    2022-09-07   987  		goto out_unlock_svms;
48ff079b28d82db Felix Kuehling 2021-03-17   988  	}
48ff079b28d82db Felix Kuehling 2021-03-17   989  
a546a2768440794 Xiaogang Chen  2023-12-01   990  	mutex_lock(&prange->migrate_mutex);
48ff079b28d82db Felix Kuehling 2021-03-17   991  
48ff079b28d82db Felix Kuehling 2021-03-17   992  	if (!prange->actual_loc)
48ff079b28d82db Felix Kuehling 2021-03-17   993  		goto out_unlock_prange;
48ff079b28d82db Felix Kuehling 2021-03-17   994  
a546a2768440794 Xiaogang Chen  2023-12-01   995  	/* Align migration range start and size to granularity size */
a546a2768440794 Xiaogang Chen  2023-12-01   996  	size = 1UL << prange->granularity;
a546a2768440794 Xiaogang Chen  2023-12-01   997  	start = max(ALIGN_DOWN(addr, size), prange->start);
a546a2768440794 Xiaogang Chen  2023-12-01   998  	last = min(ALIGN(addr + 1, size) - 1, prange->last);
48ff079b28d82db Felix Kuehling 2021-03-17   999  
a546a2768440794 Xiaogang Chen  2023-12-01  1000  	r = svm_migrate_vram_to_ram(prange, vmf->vma->vm_mm, start, last,
a546a2768440794 Xiaogang Chen  2023-12-01  1001  				    KFD_MIGRATE_TRIGGER_PAGEFAULT_CPU, vmf->page);
48ff079b28d82db Felix Kuehling 2021-03-17  1002  	if (r)
e1f84eef313f482 Philip Yang    2022-09-07  1003  		pr_debug("failed %d migrate svms 0x%p range 0x%p [0x%lx 0x%lx]\n",
a546a2768440794 Xiaogang Chen  2023-12-01  1004  			r, prange->svms, prange, start, last);
48ff079b28d82db Felix Kuehling 2021-03-17  1005  
48ff079b28d82db Felix Kuehling 2021-03-17  1006  out_unlock_prange:
48ff079b28d82db Felix Kuehling 2021-03-17  1007  	mutex_unlock(&prange->migrate_mutex);
e1f84eef313f482 Philip Yang    2022-09-07  1008  out_unlock_svms:
48ff079b28d82db Felix Kuehling 2021-03-17  1009  	mutex_unlock(&p->svms.lock);
e1f84eef313f482 Philip Yang    2022-09-07  1010  out_unref_process:
9682069a03c1ff0 Yang Li        2022-10-26  1011  	pr_debug("CPU fault svms 0x%p address 0x%lx done\n", &p->svms, addr);
48ff079b28d82db Felix Kuehling 2021-03-17  1012  	kfd_unref_process(p);
e1f84eef313f482 Philip Yang    2022-09-07  1013  out_mmput:
e1f84eef313f482 Philip Yang    2022-09-07  1014  	mmput(mm);
48ff079b28d82db Felix Kuehling 2021-03-17  1015  	return r ? VM_FAULT_SIGBUS : 0;
48ff079b28d82db Felix Kuehling 2021-03-17  1016  }
814ab9930cfd709 Philip Yang    2020-02-07  1017  

:::::: The code at line 969 was first introduced by commit
:::::: e1f84eef313f4820cca068a238c645d0a38c6a9b drm/amdkfd: handle CPU fault on COW mapping

:::::: TO: Philip Yang <Philip.Yang@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
