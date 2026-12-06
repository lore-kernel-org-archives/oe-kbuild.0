Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556475;
	b=YUU/fQMCHqDf8k7qt3xCRhRZNeB3UsH1RC4NwW3j4hzLxWm/L6IDBuAiKdctXa/4tkWC
	 4lzPT1Vl05b27tdHvPZXwKQ8ZSFZbFXAllh6t1VGU25gtKFB6fIHkjKn2Z8AmCfEDpVdo
	 bHFpq//kYRLCjUDZMNAkB9+KLwMHFxPT7eDyYYg8kECZjPbIY1/Yb4TDdig6/AGYz5Fnj
	 ZFSCGZcrGLkL8Wd3uLA6zXTm/4lVGFZdxyXdOC7+zuO+WOy/pm5nSumFS+B8bHmlhPB+2
	 K9Q0pqtInh+gUaOha9RwGeBstZMAlNfQhwI00YqY2qu93VHjNRY7ZQm1SxidpGySonw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=krPlgh46hgpIwbfqAEOXwI3IMqjKWDl5rmM2WZThbzo=;
	b=4aSe/GmRO/W015/f3IO2uHHKasO9VpOJYDDnTeW2IhhE3H0O4sghkg3uDjM4l9ekgxzj
	 ZctR8AczTtyQ3IVAeXWPdRQbKg9k9kyzLZNQPFkeV+BCJVBpdF7hGoFmB2L+yDIxFYPhG
	 EzHuWVsbnV80tNae1OTbdC5H85EFGmH+wP0CEoVt7u5Vy+Z9047n4bPiawUBKr1lPL5eu
	 npKyUPeVcZ4F2GQichjFOQnvmjaYl9hjt1kLkLNZVJ1bSZEaJ4wZP9F4BKWeiM0sw58w/
	 C+NjRLoQ3/+ibPap4AKUuX9W6HvcxGAUsQpWc4SknGh7vImanADI0hs5sT7kxxZNqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FK2PBxEc;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09ED606A326
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F09ED606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FK2PBxEc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556475; x=1828092475;
  h=date:from:to:cc:subject:message-id;
  bh=krPlgh46hgpIwbfqAEOXwI3IMqjKWDl5rmM2WZThbzo=;
  b=FK2PBxEcvcO15lozJdLuYJqRS9vtvRAcuE6oF5l/KPMKMos1SQRmmPsN
   Hne2VPObKrbgqeQUiEq09y8KQtRU/0Ub5iXRjYSvQIYgHsqwYu97BBnmz
   XqoyKsIZKxcY71I/UOv8B31Jy9qDRloaSgDVemkuqxEdoHk3L1AD8E169
   XvyMYesqkA7V/G6Qx4G6I5Vxgl1Auvyeqx/0xEJNBVzDzCJ4q13voTLtq
   YnjmEo6aUcVfw5ZDTF5eCWNWyQVfe0ypJfKASK+MGBAgt8fEYJLszwe16
   HoMxCcbUf3RtBvjEqNq23xv4HGF69vaaG2pspF8JbTs6v2Ps/B7k+Adal
   Q==;
X-CSE-ConnectionGUID: mFb4aqWuRLaNaa2o+b9hGw==
X-CSE-MsgGUID: LFxuQr8/Rl2cbt7s4iiREw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498625"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498625"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: OGHaFU/TQBC+R0/bXtx0Xw==
X-CSE-MsgGUID: O2ue9Q5BRQqfi2g+Ye08cA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14803984"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004sx-1k9q;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [ardb:single-pass-kallsyms 9/9] s390x-linux-gnu-ld: warning:
 orphan section `.kallsyms_offsets.head.text' from `arch/s390/boot/head.o'
 being placed in section `.kallsyms_offsets.head.text'
Message-ID: <20261204074155.zv1BioRr-lkp@intel.com>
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
:::::: Manual check reason: "low confidence bisect report"
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Ard Biesheuvel <ardb@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git single-pass-kallsyms
head:   02d3ccd09ab6cdb8028b42a5a3d8d58161fbe3e4
commit: 02d3ccd09ab6cdb8028b42a5a3d8d58161fbe3e4 [9/9] kallsyms: Generate the tables from the objects of vmlinux
:::::: branch date: 19 hours ago
:::::: commit date: 19 hours ago
config: s390-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261204/20261204074155.zv1BioRr-lkp@intel.com/config)
compiler: s390x-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204074155.zv1BioRr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204074155.zv1BioRr-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.head.text' from `arch/s390/boot/head.o' being placed in section `.kallsyms_offsets.head.text'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.data'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.text'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.MODULES_END' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.MODULES_END'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.MODULES_VADDR' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.MODULES_VADDR'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.VMALLOC_END' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.VMALLOC_END'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.VMALLOC_START' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.VMALLOC_START'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__abs_lowcore' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__abs_lowcore'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__memcpy_real_area' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__memcpy_real_area'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.clock_comparator_max' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.clock_comparator_max'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.max_mappable' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.max_mappable'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.memcpy_real_ptep' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.memcpy_real_ptep'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.oldmem_data' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.oldmem_data'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.page_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.page_noexec_mask'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.region_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.region_noexec_mask'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.segment_noexec_mask' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.segment_noexec_mask'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.stfle_fac_list[16]' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.stfle_fac_list[16]'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.tod_clock_base' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.tod_clock_base'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.vm_layout' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.vm_layout'
>> s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.vmemmap' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.vmemmap'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.vmemmap_size' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.boot.preserved.data.vmemmap_size'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.bss'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.rodata'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.physmem_info' from `arch/s390/boot/physmem_info.o' being placed in section `.kallsyms_offsets.boot.data.physmem_info'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/physmem_info.o' being placed in section `.kallsyms_offsets.bss'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/physmem_info.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.early_command_line' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.data.early_command_line'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.__kaslr_enabled' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.__kaslr_enabled'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.cmma_flag' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.cmma_flag'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_block' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_block'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_block_valid' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_block_valid'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.zlib_dfltcc_support' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.boot.preserved.data.zlib_dfltcc_support'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.bss'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.data'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.parmarea' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.parmarea'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.early_ipl_comp_list_addr' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.data.early_ipl_comp_list_addr'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.early_ipl_comp_list_size' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.data.early_ipl_comp_list_size'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_addr' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_addr'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_size' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_cert_list_size'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.ipl_secure_flag' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.boot.preserved.data.ipl_secure_flag'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.bss'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.direct_pages_count[PG_DIRECT_MAP_MAX]' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.boot.preserved.data.direct_pages_count[PG_DIRECT_MAP_MAX]'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.s390_invalid_asce' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.boot.preserved.data.s390_invalid_asce'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.bss'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.noinstr.text' from `arch/s390/boot/string.o' being placed in section `.kallsyms_offsets.noinstr.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/string.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/ebcdic.o' being placed in section `.kallsyms_offsets.data'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/ebcdic.o' being placed in section `.kallsyms_offsets.rodata'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.sclp_info_sccb' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.boot.data.sclp_info_sccb'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.sclp_info_sccb_valid' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.boot.data.sclp_info_sccb_valid'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.sclp_early_sccb' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.boot.preserved.data.sclp_early_sccb'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.bss'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.init.text' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.init.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_vmparm.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/cmdline.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/version.o' being placed in section `.kallsyms_offsets.rodata'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/pgm_check.o' being placed in section `.kallsyms_offsets.rodata'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/pgm_check.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/ctype.o' being placed in section `.kallsyms_offsets.rodata'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.ipldata' from `arch/s390/boot/ipl_data.o' being placed in section `.kallsyms_offsets.ipldata'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.alt_debug' from `arch/s390/boot/alternative.o' being placed in section `.kallsyms_offsets.boot.preserved.data.alt_debug'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.machine_features[1]' from `arch/s390/boot/alternative.o' being placed in section `.kallsyms_offsets.boot.preserved.data.machine_features[1]'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/alternative.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.prot_virt_guest' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.boot.preserved.data.prot_virt_guest'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.prot_virt_host' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.boot.preserved.data.prot_virt_host'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.preserved.data.uv_info' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.boot.preserved.data.uv_info'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.boot_earlyprintk' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.boot_earlyprintk'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.boot_rb' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.boot_rb'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.boot_rb_off' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.boot_rb_off'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.bootdebug' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.bootdebug'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.boot.data.bootdebug_filter' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.boot.data.bootdebug_filter'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.bss'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.data'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.rodata'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/trampoline.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.bss'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.data.rel.ro' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.data.rel.ro'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.rodata'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.text'
   s390x-linux-gnu-ld: warning: orphan section `.kallsyms_offsets.vmlinux.info' from `arch/s390/boot/info.o' being placed in section `.kallsyms_offsets.vmlinux.info'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
