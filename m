Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354320;
	b=fqKgx7Ry6W0rec5Rt9N122DrlGAnvVIzTSUd2L8HfercETcbLFstjIhe9GtNoVXj+3iM
	 mAlry4RmiXiiFQ/vSg9NCEfZASFIF1rmjQAm10XfHTZUWH8Gotsz1r39Ak0sdi5lHm/3B
	 l6ra/cLjKiaKyXwFVISzaRcrCA9cCAewSTVBKnKM5BnHlYZC55Ze8Bx3ujF0ZYyPRd6ds
	 a4nm/li63pW+mBUj12sgObPryNltmoFSATixIybEO3QN3IA504WcVhuY8los0rGHWS0zR
	 Cuj5/g1XeXfahggiOBLcJSltqrvARcS3A3JF8EAEw/0NlZtpw0Ct2ur1ptMn4VvwV0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354320;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gXH67aN2aTPKf+26BrvhNS1F0VEbLfEaAVxjuS0a7h8=;
	b=vppCoFRZSq7xlaB+4Hm3/xHAehMqwXrFVdjd4iYWSocwZPDpPw0CwPHi587lJFYog/wp
	 N4Zie48MnRs5GhLbvJkc7Wv77CgCQYrhLq1Z4b0r7Ivo28aT0eMUge2Si6YqC8KybjWas
	 divlvMhO78ykCjpIiHUhu4NJIbWbIpVd5LqcfUQ6y2pJgumnb4kqn4FDHVX6qUQdFd+eb
	 fSeMD1CZsTcfUCpRpEtAXPMcO+SOZdtlSMJajKm8OVcAAkGONEfpboC/MVdW7NGgfH+rw
	 Zqg8Ro9dA/z9sPdejIpustS4YO7exkcOkMSGSdjaazzrGMjDZ0joazC/gJNvDydsu/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nZV8ew6X;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638B2606A335
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 03:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638B2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nZV8ew6X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796354319; x=1827890319;
  h=date:from:to:cc:subject:message-id;
  bh=gXH67aN2aTPKf+26BrvhNS1F0VEbLfEaAVxjuS0a7h8=;
  b=nZV8ew6XetfSI0cO8tgp99RPo9BUWPpTFwMeqvQuXl3+nuvSD9hYq4wj
   XW/ambZtFeKGOiofm1Z9tPjWIBTCF20UdZ1KUUvu3SpFIsAP8XMQ41loA
   rehFdMxlEG7BVTkjmJcPR/jfNfddom48L7rAVAoIIS0NGdSaCRLM67/PM
   Ol3169TpakE3sOSg+sWvaD2hyniHVqXBCxxCXS6e9/+gLfjl9+U/+gs5x
   fC89CdzXRH03DqFToiWSlM1YK5Ypxm/2AZAPrv40Ht6cn/s+cOlY5+Kpx
   5e2qfvexqSNK2AdakEq+DlkDfl/2azOkDkCxY5pGJjJwmAlEa8EB2YWFY
   Q==;
X-CSE-ConnectionGUID: PqrFV7/6Qze5StFBkbMZ9Q==
X-CSE-MsgGUID: bxIvAt+0QnSFI6dLj0xihw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5242575"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5242575"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 19:18:39 -0800
X-CSE-ConnectionGUID: paYSK3unQVadTp0DgTCjZQ==
X-CSE-MsgGUID: BQuRDHMrSNi/uKPBKZBkxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13968896"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 03 Dec 2026 19:18:38 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZJoh-0000000049u-3xs2;
	Fri, 04 Dec 2026 03:18:35 +0000
Date: Fri, 04 Dec 2026 04:17:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [ardb:single-pass-kallsyms 9/9] s390-linux-ld: warning:
 orphan section `.kallsyms_lds_offsets' from `arch/s390/boot/decompressor.o'
 being placed in section `.kallsyms_lds_offsets'
Message-ID: <20261204041735.Nf0lZQ6D-lkp@intel.com>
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
:::::: branch date: 16 hours ago
:::::: commit date: 16 hours ago
config: s390-randconfig-2001-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204041735.Nf0lZQ6D-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204041735.Nf0lZQ6D-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204041735.Nf0lZQ6D-lkp@intel.com/

All warnings (new ones prefixed by >>):

   s390-linux-ld: warning: orphan section `.kallsyms_offsets.head.text' from `arch/s390/boot/head.o' being placed in section `.kallsyms_offsets.head.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.data'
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
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.data'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/trampoline.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.bss' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.bss'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.data.rel.ro' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.data.rel.ro'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.rodata' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.rodata'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.text'
>> s390-linux-ld: warning: orphan section `.kallsyms_lds_offsets' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_lds_offsets'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.vmlinux.info' from `arch/s390/boot/info.o' being placed in section `.kallsyms_offsets.vmlinux.info'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/clz_ctz.o' being placed in section `.kallsyms_offsets.text'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
