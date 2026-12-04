Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362362;
	b=T+eByKAIlLGecRxsoZQvS6dSu+/Qi3dZB7KtAmDdvdNUacWjTji14cwvBFM287LvvAXm
	 3ehPwDUXLYtvAPadWS65Bg6TXgbIw1o50UMBuE4G0HVFkWcc12SedLIipRpmv7/GNnp1J
	 DvZtLA4cdHtlU2/OlSk1Ixoaa8r6VvimzIJcFXENMdsH2DM+wDNhYVTsCxGfEq0ip9cl5
	 TYlyccJSTywkWR1Ofc4qWtqamYtWlWmj0zmmbjVdC/1mrmPf0oh+VjeJX4vDRI37Hk5F6
	 RvS74eNy6ySlxDXtGVAMLJ4h6g/XOGV+y0JoT4dt/Cq2+8NA4KzvPLndSECOHfVJdaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362362;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CpjHIyMpL7uY1G4He3FJPgxqoxX2fu2KivuiV9HV0kk=;
	b=Z8uxgrIYBNWC3yxs3x5KYsPVlAJWEcMOg3bVuXs2gYdDcBwHA5CpTqS8akRNoSKOXIHF
	 BKtQmvpGM7gMLVaAx0+faV1TzoJUgpoGrVrQfoTAziJzdJZiIZBsw42YhtwecxljxziCi
	 TD+grcCTJu4matWUlhErczIV00a6E0F0hkIXjQwlG8iS9d6juFwN6a14dWo92g74nEcn/
	 HzEJtz/5VJpqdh/+7jVwLlJIEQbPyKXVRIiSSaf0yBNwrdxpT8GFiKrIfJB8zEzNYsmFE
	 pi6aXLQxg7ojYwGsm47rLoJHtbIBLGaUdM7rKdi4Waj0b7ePsr+a+NkDEGSI/4MLb0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NLfAW3cv;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D663606A33A
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 05:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D663606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NLfAW3cv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796362362; x=1827898362;
  h=date:from:to:cc:subject:message-id;
  bh=CpjHIyMpL7uY1G4He3FJPgxqoxX2fu2KivuiV9HV0kk=;
  b=NLfAW3cvP2kJvOj8QegcNSAJpslBlltfja0N3XKJeyDJwsfRbZtGpH87
   6x47zP2sHcf/cEz+bFa7YoAaBu56XyEEvc2SnZ2MD86+1wvKyUU34tqKF
   ColOTRcVdln9LC7gIpyFN0eJT0KMJZZptlsLIzIn+RwUaDaWL7qbBO8b/
   gEayU1Fa5q1lRcb9wciseycRYpd8TF8qpPx4inj8Ymcd6nKkmJEpu3lmb
   dYRFwA0np0ccxnYFE1cFPSOjJ67UbG5CsUt6R4dWPqBL5Tv3II/IIoBrp
   v6DscA+X5OfvwNdh/8VbaJp185xhLpxG4F8X78TyefTOTMBk0DbVkCoIR
   A==;
X-CSE-ConnectionGUID: DC3q9jEOQ4iPhDygwJ9H1w==
X-CSE-MsgGUID: ioMomkH7Q/WHDuuEeWiQnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5348164"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5348164"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:32:42 -0800
X-CSE-ConnectionGUID: luf+NS1cQQWm1Hbotr6Z5g==
X-CSE-MsgGUID: MmJ5em/pSKealkuWzd2Ykg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14246321"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 21:32:41 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLuQ-000000004BW-18d1;
	Fri, 04 Dec 2026 05:32:38 +0000
Date: Fri, 04 Dec 2026 06:31:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [ardb:single-pass-kallsyms 9/9] s390-linux-ld: warning:
 orphan section `.kallsyms_offsets.text' from `arch/s390/boot/clz_ctz.o' being
 placed in section `.kallsyms_offsets.text'
Message-ID: <20261204063055.TB1RS2D5-lkp@intel.com>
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
TO: Ard Biesheuvel <ardb@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git single-pass-kallsyms
head:   02d3ccd09ab6cdb8028b42a5a3d8d58161fbe3e4
commit: 02d3ccd09ab6cdb8028b42a5a3d8d58161fbe3e4 [9/9] kallsyms: Generate the tables from the objects of vmlinux
:::::: branch date: 18 hours ago
:::::: commit date: 18 hours ago
config: s390-randconfig-2200-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204063055.TB1RS2D5-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204063055.TB1RS2D5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204063055.TB1RS2D5-lkp@intel.com/

All warnings (new ones prefixed by >>):

   s390-linux-ld: warning: orphan section `.kallsyms_offsets.head.text' from `arch/s390/boot/head.o' being placed in section `.kallsyms_offsets.head.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.MODULES_END' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.MODULES_END'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.MODULES_VADDR' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.MODULES_VADDR'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.VMALLOC_END' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.VMALLOC_END'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.VMALLOC_START' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.VMALLOC_START'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__abs_lowcore' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__abs_lowcore'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__memcpy_real_area' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__memcpy_real_area'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.clock_comparator_max' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.clock_comparator_max'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.max_mappable' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.max_mappable'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.memcpy_real_ptep' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.memcpy_real_ptep'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.oldmem_data' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.oldmem_data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.page_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.page_noexec_mask'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.region_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.region_noexec_mask'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.segment_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.segment_noexec_mask'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.stfle_fac_list[16]' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.stfle_fac_list[16]'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.tod_clock_base' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.tod_clock_base'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.vm_layout' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.vm_layout'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.vmemmap' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.vmemmap'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.vmemmap_size' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.vmemmap_size'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.physmem_info' from `arch/s390/boot/physmem_info.o' being placed in section `.kallsyms_offsets.boot.data.physmem_info'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/physmem_info.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/physmem_info.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.early_command_line' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.data.early_command_line'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__kaslr_enabled' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__kaslr_enabled'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.cmma_flag' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.cmma_flag'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_block' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_block'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_block_valid' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_block_valid'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.zlib_dfltcc_support' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.zlib_dfltcc_support'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.parmarea' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.parmarea'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.early_ipl_comp_list_addr' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.data.early_ipl_comp_list_addr'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.early_ipl_comp_list_size' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.data.early_ipl_comp_list_size'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_addr' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_addr'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_size' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_size'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_secure_flag' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_secure_flag'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.s390_invalid_asce' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.boot.preserved.data.s390_invalid_asce'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.noinstr.text' from `arch/s390/boot/string.o' being placed in section `.kallsyms_offsets.noinstr.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/string.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/ebcdic.o' being placed in section `.kallsyms_offsets.data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/ebcdic.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.sclp_info_sccb' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.boot.data.sclp_info_sccb'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.sclp_info_sccb_valid' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.boot.data.sclp_info_sccb_valid'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.sclp_early_sccb' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.boot.preserved.data.sclp_early_sccb'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.init.text' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.init.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_vmparm.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/cmdline.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/version.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/pgm_check.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/pgm_check.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/ctype.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.ipldata' from `arch/s390/boot/ipl_data.o' being placed in section `.kallsyms_offsets.ipldata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.alt_debug' from `arch/s390/boot/alternative.o' being placed in section `.kallsyms_offsets.boot.preserved.data.alt_debug'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.machine_features[1]' from `arch/s390/boot/alternative.o' being placed in section `.kallsyms_offsets.boot.preserved.data.machine_features[1]'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/alternative.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.prot_virt_guest' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.boot.preserved.data.prot_virt_guest'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.prot_virt_host' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.boot.preserved.data.prot_virt_host'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.uv_info' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.boot.preserved.data.uv_info'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.boot_earlyprintk' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.boot_earlyprintk'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.boot_rb' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.boot_rb'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.boot_rb_off' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.boot_rb_off'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.bootdebug' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.bootdebug'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.boot.data.bootdebug_filter' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.bootdebug_filter'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/trampoline.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data.rel.ro' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.data.rel.ro'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.vmlinux.info' from `arch/s390/boot/info.o' being placed in section `.kallsyms_offsets.vmlinux.info'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/clz_ctz.o' being placed in section `.kallsyms_offsets.text'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
