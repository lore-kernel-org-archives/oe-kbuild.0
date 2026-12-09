Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845439;
	b=ld9NNCvVAaYWQkLK0RuUnUdvSUGhOBOG4IO8GxO819hIyRP2xOk/cAjMtzBa1bKzPeQU
	 51lbwYWqj8H5xj/7NqwjEAdwT5M96KXMIvtSQQU1KCszHobT17IqDswpr/O+Pxv6gzJNY
	 +H3hljJf9wrCqLwr6xlAtUor6y1K5AworWfpbwJyzQepgRX9ry0Ef9IcYtHr2ZYHkR2G3
	 /LRLERAuAEYsr1g5oH1xu1jOlCNcFK79ZlOZlKVBMoHGzo9YAgZZ6ZpBAu5+1nQc0ehxR
	 8L0gjI1AZz86wXAFyoy8BqUAkedesxer4K9wzJ+3/gjrtQfu8CBF1L1YH4eIuo5fVkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845439;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=19svqh0ZpuKSmnAnHsuye1YJI5bXG+MBB1bfwTRuVcI=;
	b=RmssEqOSiGwruVDbJJdDCsrDp1Up48R38gtn34E9Q5w36FJii9Avw20JUVYhmFAwd6TM
	 9/vUwIn5TVg/IFWMur7zangEutUXMwPAj6QjEAw+iCC/xz5vOPxRs/MkGuaOLsGv6osrT
	 RPJV0DwJLSdsIWvUu1Sc8pNKV5cX5wg8AqxeuNLpbpUByG/Gnx4M+ibGNTzQPLdQa+PpB
	 w+JDvqjc8yi/U3XD0aWHNpdo+xdKHhq+S7SS/6f8PNflGwBXhL3xxETBwNJh4wt+14HWx
	 csp5gCytk5UIoO/YvAzHMMG5s3KpVAUf4BPlfeD8LWINtiaOc9SM8aOE3p9CiBIrMjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nSYoIzfv;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B00606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 19:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nSYoIzfv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796845440; x=1828381440;
  h=date:from:to:cc:subject:message-id;
  bh=19svqh0ZpuKSmnAnHsuye1YJI5bXG+MBB1bfwTRuVcI=;
  b=nSYoIzfvlECw+QP7uwimO0MihFfXsMeXIo8g2NuZttVSyzEkvs26nXgq
   Z3DkZdyP3fKCmmVfKAnCv1darvf+qSBRoy/wd8r5v1H2eYL1PvuwDMk6j
   kd6/vwBNTtx8Y57tIy1DfPn0p4EwaQ2EsTU+YIObzR1J19s/kFL9cWG6/
   mvG+PCJ8wiMXXU3AskePYT183F6gtih2fZ69Bl0RxzSOKz71OlyZlLxne
   pywKKAZ35aX1RMIIGezAQpCu7T+5/Nd18tRKg1xnxXbkHUxCUzTtU25dO
   LSCdBYx4T8hVMBIiGYcF1bXJ2b02ufz+YIy4oW5hRQczf6Yu+Vv/AAfJK
   A==;
X-CSE-ConnectionGUID: t1XZKd2TSdmmcfpiQ0euDA==
X-CSE-MsgGUID: 20yXm0jfQXyKvh9xZwvzZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5832802"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5832802"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 11:43:59 -0800
X-CSE-ConnectionGUID: bK5wEPBDR26FbHQFhcODyA==
X-CSE-MsgGUID: gVx+8IizQsSJCVQpfFQnSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15151424"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 09 Dec 2026 11:43:57 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbNZy-000000001K3-41Hb;
	Wed, 09 Dec 2026 19:43:54 +0000
Date: Wed, 09 Dec 2026 20:43:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [akpm-mm:mm-unstable 531/607] ERROR: modpost:
 __ex_table+0x14ac references non-executable section '.bss.lp8755_probe._key'
Message-ID: <20261209204152.TUumyym7-lkp@intel.com>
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
:::::: Manual check reason: "riscv arch toolchain issue"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
CC: David Hildenbrand <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: mm-commits@vger.kernel.org
TO: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Chris Down <chris@chrisdown.name>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   5b558f18661619f4dd9642bfbfedc8a587154260
commit: 30f7410ac330f6b42226dc3fc0c7c7d7096462be [531/607] mm/vmscan: scope freeze writeback skip to the reclaim target
:::::: branch date: 2 hours ago
:::::: commit date: 15 hours ago
config: riscv-randconfig-2003-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209204152.TUumyym7-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c12de2b7f3394fb82adc38a205b5530419883f82)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209204152.TUumyym7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209204152.TUumyym7-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: __ex_table+0x1354 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x135c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x135c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1360 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1360 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1368 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1368 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x136c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x136c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1374 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1374 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1378 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1378 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1380 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1380 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1384 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1384 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x138c (section: __ex_table) -> rz_dmac_prep_dma_memcpy.__UNIQUE_ID_ddebug_415 (section: __dyndbg)
ERROR: modpost: __ex_table+0x138c references non-executable section '__dyndbg'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13a4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13a4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13a8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13a8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13b0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13b0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13b4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13b4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13bc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13bc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13c0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13c0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13c8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13c8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13cc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13cc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13d4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13d4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13d8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13d8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13e0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13e0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13e4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13e4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13ec (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13ec references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13f0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13f0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13f8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13f8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13fc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13fc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1404 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1404 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1408 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1408 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1410 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1410 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1414 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1414 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x141c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x141c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1420 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1420 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1428 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1428 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x142c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x142c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1434 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1434 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1438 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1438 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1440 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1440 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1444 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1444 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x144c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x144c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1450 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1450 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1458 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1458 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x145c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x145c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1464 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1464 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1468 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1468 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1470 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1470 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1474 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1474 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x147c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x147c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1480 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1480 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14a0 (section: __ex_table) -> .L.str.4 (section: .rodata.str1.1)
ERROR: modpost: __ex_table+0x14a0 references non-executable section '.rodata.str1.1'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14a4 (section: __ex_table) -> lp8755_probe._entry_ptr (section: .printk_index)
ERROR: modpost: __ex_table+0x14a4 references non-executable section '.printk_index'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14ac (section: __ex_table) -> lp8755_probe._key (section: .bss.lp8755_probe._key)
>> ERROR: modpost: __ex_table+0x14ac references non-executable section '.bss.lp8755_probe._key'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14b0 (section: __ex_table) -> lp8755_probe._entry_ptr.10 (section: .printk_index)
ERROR: modpost: __ex_table+0x14b0 references non-executable section '.printk_index'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14b8 (section: __ex_table) -> lp8755_probe._entry.11 (section: .rodata.lp8755_probe._entry.11)
>> ERROR: modpost: __ex_table+0x14b8 references non-executable section '.rodata.lp8755_probe._entry.11'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14bc (section: __ex_table) -> lp8755_probe._entry.14 (section: .rodata.lp8755_probe._entry.14)
ERROR: modpost: __ex_table+0x14bc references non-executable section '.rodata.lp8755_probe._entry.14'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14c4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14c4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14c8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14c8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14d0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14d0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14d4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14d4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14dc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14dc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14e0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14e0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14e8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14e8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14ec (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14ec references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14f4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14f4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14f8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14f8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1500 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1500 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1504 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1504 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x150c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x150c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1510 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1510 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1518 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1518 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x151c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x151c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1524 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1524 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1528 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1528 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1530 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1530 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1534 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1534 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x153c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x153c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1540 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1540 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1548 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1548 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x154c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x154c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1554 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1554 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1558 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1558 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1560 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1560 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1564 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1564 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x156c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x156c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1570 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1570 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1578 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1578 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x157c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x157c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1584 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1584 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1588 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1588 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1590 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1590 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1594 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1594 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x159c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x159c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15a0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15a0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15a8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15a8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15ac (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15ac references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15b4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15b4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15b8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15b8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15c0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15c0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15c4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15c4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15cc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15cc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15d0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15d0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15d8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15d8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15dc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15dc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15e4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15e4 references non-executable section '.debug_str'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
