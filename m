Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284433;
	b=pxxxm+TEa3+8oPZPpOuzSNV13gPSbW++LuJHn2ogqEojzSFTRa2jfJACf1CEgasKru1P
	 Eh6Vldo9ZZ3l1eABklhL5F+J0cTFN2hck/jB6504P3F1lLoMDt82gjHlbaxAdssif7c3d
	 pD3t69EQOFdZ3yUzJDNBqbOSD4u8zYLEjcb3cgG3thh9u8cdZEWbCGV/MbADNEO26Guzg
	 lysucLxrcA45YnXJi5FRU9I8jRVhBiqoWfhJoqi7SOPMaFsmc8hBi1TbYrLt9KkAlqYSD
	 lJPGJJekM0I8s/X7ACrKWDo4TzPKepzzLFCuxkTi7v/mF6GkpahFxCdmOik32GCqblQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284433;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Qxpf8Hwo2eiAUEdiWyjyLCtgdc5s+Y8Ge7g1bmkN00I=;
	b=ao4L7RYutEyrQcCHcqltJzKwaTdyf2UNtQkrz64G+3R8U5YPANUxqdSQW2TGDctc+biV
	 LzGBhKQ2muy41nF57tw7GSBipFnGTycElGhLZD5lmNoSuesb/GKXFyuMs/ChrvvEJBhoR
	 jCFZpqF+1he5mbzvFlXcsL6Sid90BRwpqonlakGFWPxySmi376zxLZOD25N36fApaO9So
	 5sFALn//aLwwm/yf46Lmb3lJnUeILN4qsUC9pHpzzwD8hSsLOVvmIz4HfU0OgmswaP3eI
	 oTzhI5n2JbExkLWx0P9A2LJCYknW3eq9sZdstdrIBcrwgSl2uxuaL39iA04rNUf/azw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DspZTGcw;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10B2606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 07:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10B2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DspZTGcw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796284432; x=1827820432;
  h=date:from:to:cc:subject:message-id;
  bh=Qxpf8Hwo2eiAUEdiWyjyLCtgdc5s+Y8Ge7g1bmkN00I=;
  b=DspZTGcwak6qx6vwCYe1/Q977rvHvBtVvGgdq0/bn80pqzZhXNhMmaqT
   nqjQeEmvCsLFksKQvvhRCHl8TXq0kyHwlrx2sdlyYv5tey9OvF25mJnAA
   WY6VfGyVsP7VZhEthowdWfYJ/4tPOm+o5kkX8NB+GavaAff+xwfkjIb2q
   Z5z0b5mp3T//bUCn7TjAMtsIUMiwUWY/S9BzEaZgyv/Be9x71ke48rRKd
   y0daswybdQUpECFKd6CxhF/gnabCaXZKbukBQxHJgk+oZTRIeDv1mDlPQ
   j01oI4PI9gE5ly4Mqlfw92A+JvLvsvdUYjTh5dydDxkgj4al1RKw0k4mq
   A==;
X-CSE-ConnectionGUID: rIajtsTFTyqG44Acg9FACQ==
X-CSE-MsgGUID: QUnYe0CoSqyqP/x2nduMgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5239303"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5239303"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:53:52 -0800
X-CSE-ConnectionGUID: 09Tf2kECQ+eByAI1BFjNIA==
X-CSE-MsgGUID: BAZmG2uGRuCGJC9KdU2JBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13989427"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 23:53:51 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1dV-000000003cS-1U7w;
	Thu, 03 Dec 2026 07:53:49 +0000
Date: Thu, 03 Dec 2026 08:53:45 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [ardb:single-pass-kallsyms 8/8] ld.lld: error:
 vmlinux.o:(function test_ww_mutex_exit: .exit.text+0x6): relocation
 R_RISCV_HI20 out of range: 535523 is not in [-524288, 524287]; references
 '.L_MergedGlobals.81'
Message-ID: <20261203084644.3UmUL1bm-lkp@intel.com>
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
CC: llvm@lists.linux.dev
BCC: lkp@intel.com

TO: Ard Biesheuvel <ardb@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git single-pass-kallsyms
head:   d44ac1c961133ee48e858699c94d13fbee643b76
commit: d44ac1c961133ee48e858699c94d13fbee643b76 [8/8] kallsyms: Generate the tables from vmlinux.o
:::::: branch date: 18 hours ago
:::::: commit date: 18 hours ago
config: riscv-randconfig-2002-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203084644.3UmUL1bm-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203084644.3UmUL1bm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203084644.3UmUL1bm-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: vmlinux.o:(function test_ww_mutex_exit: .exit.text+0x6): relocation R_RISCV_HI20 out of range: 535523 is not in [-524288, 524287]; references '.L_MergedGlobals.81'
   >>> referenced by test-ww_mutex.c:768 (kernel/locking/test-ww_mutex.c:768)
   >>> defined in vmlinux.o
--
>> ld.lld: error: vmlinux.o:(function run_init_process: .text.unlikely.+0xe): relocation R_RISCV_HI20 out of range: 531586 is not in [-524288, 524287]; references '.L_MergedGlobals'
   >>> referenced by main.c:1533 (init/main.c:1533)
   >>> defined in vmlinux.o
--
>> ld.lld: error: vmlinux.o:(function debug_kernel: .init.text+0x44): relocation R_RISCV_HI20 out of range: 531721 is not in [-524288, 524287]; references 'console_printk'
   >>> referenced by tishift.o
   >>> defined in vmlinux.o
--
>> ld.lld: error: vmlinux.o:(function quiet_kernel: .init.text+0x84): relocation R_RISCV_HI20 out of range: 531721 is not in [-524288, 524287]; references 'console_printk'
   >>> referenced by tishift.o
   >>> defined in vmlinux.o
--
>> ld.lld: error: vmlinux.o:(function loglevel: .init.text+0xe2): relocation R_RISCV_HI20 out of range: 531721 is not in [-524288, 524287]; references 'console_printk'
   >>> referenced by tishift.o
   >>> defined in vmlinux.o
--
>> ld.lld: error: vmlinux.o:(function ring_buffer_benchmark_exit: .exit.text+0x46): relocation R_RISCV_HI20 out of range: 535576 is not in [-524288, 524287]; references '.L_MergedGlobals.87'
   >>> referenced by test-ww_mutex.c:769 (kernel/locking/test-ww_mutex.c:769)
   >>> defined in vmlinux.o
--
>> ld.lld: error: vmlinux.o:(function exit_misc_binfmt: .exit.text+0x86): relocation R_RISCV_HI20 out of range: 531822 is not in [-524288, 524287]; references '.L_MergedGlobals'
   >>> referenced by ring_buffer_benchmark.c:488 (kernel/trace/ring_buffer_benchmark.c:488)
   >>> defined in vmlinux.o
--
>> ld.lld: error: vmlinux.o:(function exit_script_binfmt: .exit.text+0xc0): relocation R_RISCV_HI20 out of range: 531822 is not in [-524288, 524287]; references 'script_format'
   >>> referenced by ring_buffer_benchmark.c:488 (kernel/trace/ring_buffer_benchmark.c:488)
   >>> defined in vmlinux.o
--
>> ld.lld: error: vmlinux.o:(function exit_elf_fdpic_binfmt: .exit.text+0x100): relocation R_RISCV_HI20 out of range: 531822 is not in [-524288, 524287]; references 'elf_fdpic_format'
   >>> referenced by ring_buffer_benchmark.c:489 (kernel/trace/ring_buffer_benchmark.c:489)
   >>> defined in vmlinux.o
--
>> ld.lld: error: vmlinux.o:(function configfs_exit: .exit.text+0x146): relocation R_RISCV_HI20 out of range: 531824 is not in [-524288, 524287]; references 'configfs_fs_type'
   >>> referenced by ring_buffer_benchmark.c:489 (kernel/trace/ring_buffer_benchmark.c:489)
   >>> defined in vmlinux.o
--
>> ld.lld: error: vmlinux.o:(function configfs_exit: .exit.text+0x156): relocation R_RISCV_HI20 out of range: 536550 is not in [-524288, 524287]; references 'configfs_dir_cachep'
   >>> referenced by ring_buffer_benchmark.c:489 (kernel/trace/ring_buffer_benchmark.c:489)
   >>> defined in vmlinux.o
..

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
