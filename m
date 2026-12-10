Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885302;
	b=HZnCC4wdVaBJG1LGnez+4ukLcKVNxBVksarbaSEIukl0s5pfHPv+opmrD+HZ9TPnAcCT
	 Udr+TKoAWxuPBay4raOgyu8PXVNRHX5wVIBi/0SX5QyOaANGqkvq2fExJgaJRy/U+VShQ
	 eq91jQGvhJw69zTSCNYxFtb38GRQMzWjt6tMtFQuTXQMccqbcmHrWRwDSzO8nUzSSzrNo
	 7VeOGYymHnKVY+dwCi1Jv7lTl5XFQXE5ia+u3hSPM4cBxqZvgPEreVry2lkhDw8m88SHl
	 geiMGk7TnnP3HDznRQ/BuKu22R9Xa4Wmg0xy0z/3NsSCN9HxaFzsIuICssMcLWWdXGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885302;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cbLUNrsSISYdj5fYc+u2Auz5faqw79yzjk/jNengBh0=;
	b=a69l/FS4Uy1MxHoKvo1bDf0Ndm3jG/PS1DPFaDsjXm8TUbcU+5Jg5ZqJ66zLZOINVy72
	 763p3w3flOqOvm+Ay561VBg30KbmbinLKgCvpntN8urKFM0MSe3Ry/5pnr+v83yhjLve+
	 R/RhHhuzjrMKHzmHZWYtw82mcgaQjC9jnc1J5VaOczbel0kGjvX3nxY7GIgqoQbBtz1Pa
	 hsmSBBN5U+t4tt5AuVO+NzUYwbmFCYr8Wq63AUOyDtGrOcPZ2Rb7IURM0m0goekfGCDT8
	 K0Qo/kBKJfmMyeaHIRnfJgRRX8YzFOp5EFSRiV3lNjW0PvCVkd/2Oy+V0CxWOj77r0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kI/pu/t8";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA28606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 06:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kI/pu/t8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796885302; x=1828421302;
  h=date:from:to:cc:subject:message-id;
  bh=cbLUNrsSISYdj5fYc+u2Auz5faqw79yzjk/jNengBh0=;
  b=kI/pu/t8dODnvEPJB15/WhKYRXjbLdH3UzaUScPrvrxMrbHe0xHqiWuc
   fvg+6brtkteYWeLOIn0NsHZAFMeyM221xOtLmkdjgI4pBsysxyXSUGgxp
   VjpJwnR5kkEsbH04gRVs93kpFN80jflnPwHfHK8KmDGOsv3tqLn7JKeYV
   f9nV+NYCNEApkmskilFLTkltvb1wQtQbw+kPlk7pduAJkAJlJRT0hUvUl
   JcjI4tJ7+uY9Ko9zdxOSAQJqkDS9YOzJIKSTJl14v762oyrUdPHX+DgQZ
   mOfYstkZVRRgoeSQnSRsY2xQQsId+zX85XoaOOjtVtTNPb7ayob5GM39f
   g==;
X-CSE-ConnectionGUID: Nir0D4mUTnOSShcxtcUc3A==
X-CSE-MsgGUID: Ij9NOlR6TDysXcvsHjPoVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5917476"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5917476"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:48:21 -0800
X-CSE-ConnectionGUID: h9F2MZIxT4WS7Lvu2zBPQg==
X-CSE-MsgGUID: hyOl0XkDS7OCO41SpqQvLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15457582"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 09 Dec 2026 22:48:20 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbXwv-000000001Sd-3ZFQ;
	Thu, 10 Dec 2026 06:48:17 +0000
Date: Thu, 10 Dec 2026 07:48:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [akpm-mm:mm-unstable 309/428] cfi_probe.c:(.xiptext+0x137):
 dangerous relocation: windowed longcall crosses 1GB boundary; return may
 fail: __alloc_tag_trace_hit
Message-ID: <20261210074503.2Siohbhw-lkp@intel.com>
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
:::::: Manual check reason: "xtensa: dangerous relocation"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: David Hildenbrand <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: mm-commits@vger.kernel.org
TO: Abhishek Bapat <abhishekbapat@google.com>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   41e8d4e105dd01db81e4dc07183a5be080a366e6
commit: 9fdf0c0f52d3ce2ab0719b943fa24a0e8661a5b0 [309/428] alloc_tag: add trace events for tracing allocations
:::::: branch date: 6 hours ago
:::::: commit date: 13 hours ago
config: xtensa-randconfig-r2308-20261209 (https://download.01.org/0day-ci/archive/20261210/20261210074503.2Siohbhw-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210074503.2Siohbhw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210074503.2Siohbhw-lkp@intel.com/

All errors (new ones prefixed by >>):

   xtensa-linux-ld: section .text VMA [0000000000003000,00000000012297c3] overlaps section .data VMA [0000000000000000,00000000003a567f]
   xtensa-linux-ld: section .init.data VMA [00000000003a5680,00000000003bdc87] overlaps section .text VMA [0000000000003000,00000000012297c3]
   drivers/mtd/chips/cfi_probe.o: in function `cfi_chip_setup':
>> cfi_probe.c:(.xiptext+0x137): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __alloc_tag_trace_hit
   cfi_probe.c:(.xiptext+0x147): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __kmalloc_noprof
   cfi_probe.c:(.xiptext+0x159): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memset
   cfi_probe.c:(.xiptext+0x16f): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_probe.c:(.xiptext+0x17d): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_probe.c:(.xiptext+0x372): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_probe.c:(.xiptext+0x387): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_probe.c:(.xiptext+0x39e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_probe.c:(.xiptext+0x3b4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_probe.c:(.xiptext+0x3be): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x80)
   cfi_probe.c:(.xiptext+0x3ca): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x80)
   cfi_probe.c:(.xiptext+0x3eb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x100)
   cfi_probe.c:(.xiptext+0x3fb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x100)
   cfi_probe.c:(.xiptext+0x468): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_probe.c:(.xiptext+0x48b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __kmalloc_noprof
   drivers/mtd/chips/cfi_probe.o: in function `cfi_probe_chip':
   cfi_probe.c:(.xiptext+0x506): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_probe.c:(.xiptext+0x522): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_probe.c:(.xiptext+0x5f0): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_probe.c:(.xiptext+0x62e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_probe.c:(.xiptext+0x69e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `cfi_intelext_writev':
   cfi_cmdset_0001.c:(.text+0x19ab): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0xed0)
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `cfi_intelext_write_words':
   cfi_cmdset_0001.c:(.text+0x1bce): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0xc44)
   cfi_cmdset_0001.c:(.text+0x1cc6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0xc44)
   cfi_cmdset_0001.c:(.text+0x1e03): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0xc44)
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `cfi_cmdset_0001':
   cfi_cmdset_0001.c:(.text+0x2052): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_read_pri
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `cfi_write_cmd':
   cfi_cmdset_0001.c:(.xiptext+0x17): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x26): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `xip_enable':
   cfi_cmdset_0001.c:(.xiptext+0x63): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x72): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `xip_wait_for_operation':
   cfi_cmdset_0001.c:(.xiptext+0x136): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x1ba): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x1cb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x1ea): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x1fb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x29c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x2ca): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x30b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x320): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x34b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   cfi_cmdset_0001.c:(.xiptext+0x35a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __might_resched
   cfi_cmdset_0001.c:(.xiptext+0x366): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   cfi_cmdset_0001.c:(.xiptext+0x39f): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x3b3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x3cb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x3da): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x432): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: add_wait_queue
   cfi_cmdset_0001.c:(.xiptext+0x43a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   cfi_cmdset_0001.c:(.xiptext+0x440): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: schedule
   cfi_cmdset_0001.c:(.xiptext+0x44a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: remove_wait_queue
   cfi_cmdset_0001.c:(.xiptext+0x454): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `do_getlockstatus_oneblock':
   cfi_cmdset_0001.c:(.xiptext+0x5bb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x5ca): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `do_xxlock_oneblock':
   cfi_cmdset_0001.c:(.xiptext+0x6ce): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   cfi_cmdset_0001.c:(.xiptext+0x6dc): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0xcc0)
   cfi_cmdset_0001.c:(.xiptext+0x71c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x72a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x747): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x756): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x777): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x786): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x7cb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x7da): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x7f7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0x81b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x73c)
   cfi_cmdset_0001.c:(.xiptext+0x826): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   cfi_cmdset_0001.c:(.xiptext+0x8e2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `do_erase_oneblock':
   cfi_cmdset_0001.c:(.xiptext+0x8f2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0xcc0)
   cfi_cmdset_0001.c:(.xiptext+0x93e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x952): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x96b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x97e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x996): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x9a7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x9fe): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0xa0f): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0xa2e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0xa4b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0xa5e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0xaa4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0xade): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0xaff): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0xb16): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x73c)
   cfi_cmdset_0001.c:(.xiptext+0xb1f): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   cfi_cmdset_0001.c:(.xiptext+0xb32): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0xb5a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x73c)
   cfi_cmdset_0001.c:(.xiptext+0xb63): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   cfi_cmdset_0001.c:(.xiptext+0xb92): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0xb98): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_merge_status
   cfi_cmdset_0001.c:(.xiptext+0xbab): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0xbbf): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0xbd7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0xbe6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0xc0e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0xc76): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0xc87): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0xc9a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   cfi_cmdset_0001.c:(.xiptext+0xcae): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0xcc0)
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `do_write_oneword.constprop.13':
   cfi_cmdset_0001.c:(.xiptext+0xcf7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0xd0f): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0xd46): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0xd87): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0xdb2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0xdc7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0xde2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x73c)
   cfi_cmdset_0001.c:(.xiptext+0xdeb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   cfi_cmdset_0001.c:(.xiptext+0xe16): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0xe1c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_merge_status
   cfi_cmdset_0001.c:(.xiptext+0xe2f): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0xe44): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0xe5b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0xe6a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0xf36): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   cfi_cmdset_0001.c:(.xiptext+0xf46): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0xcc0)
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `do_write_buffer':
   cfi_cmdset_0001.c:(.xiptext+0xfdc): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x109e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0x1116): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x11aa): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x11b8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x11d6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x11f6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x123e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x12ae): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0x12f0): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_cmdset_0001.c:(.xiptext+0x131a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0x132f): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0x134a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x73c)
   cfi_cmdset_0001.c:(.xiptext+0x1353): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   cfi_cmdset_0001.c:(.xiptext+0x1382): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x1388): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_merge_status
   cfi_cmdset_0001.c:(.xiptext+0x13dc): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   cfi_cmdset_0001.c:(.xiptext+0x142a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   cfi_cmdset_0001.c:(.xiptext+0x1467): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   drivers/mtd/chips/cfi_util.o: in function `cfi_qry_present':
   cfi_util.c:(.xiptext+0x20): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_util.c:(.xiptext+0x2f): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   cfi_util.c:(.xiptext+0x3e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_util.o: in function `cfi_qry_mode_on':
   cfi_util.c:(.xiptext+0x190): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x1a6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x1ce): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x1e3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x1f8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x21c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x233): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x256): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x26e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x283): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x298): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x2bc): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x2d3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x2e8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x2fe): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_util.o: in function `cfi_qry_mode_off':
   cfi_util.c:(.xiptext+0x360): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x376): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   cfi_util.c:(.xiptext+0x3aa): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_util.o: in function `cfi_read_pri':
   cfi_util.c:(.xiptext+0x436): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
>> cfi_util.c:(.xiptext+0x45e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __alloc_tag_trace_hit
   cfi_util.c:(.xiptext+0x47e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __kmalloc_noprof
   cfi_util.c:(.xiptext+0x49c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __kmalloc_noprof
   drivers/mtd/chips/cfi_cmdset_0020.o: in function `do_write_buffer':
   cfi_cmdset_0020.c:(.text+0x24b7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_read_pri
   drivers/mtd/maps/map_funcs.o: in function `simple_map_copy_to':
   map_funcs.c:(.xiptext+0xf): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy_toio
   drivers/mtd/maps/map_funcs.o: in function `simple_map_write':
   map_funcs.c:(.xiptext+0x56): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   map_funcs.c:(.xiptext+0x8a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy_toio
   drivers/mtd/maps/map_funcs.o: in function `simple_map_copy_from':
   map_funcs.c:(.xiptext+0xd6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy
   map_funcs.c:(.xiptext+0xe4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy_fromio
   drivers/mtd/maps/map_funcs.o: in function `simple_map_read':
   map_funcs.c:(.xiptext+0x133): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy_fromio
   map_funcs.c:(.xiptext+0x146): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memcpy

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
