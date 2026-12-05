Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464563;
	b=HOiNSdxpPbK+90616zfvWUtKTW/xOOzl2qkByUPdEPJRhNSm1UfAq2MBa4nwUCGmXE9r
	 A7h5ASMZyxN5IHSzAht+JiDJMi/eC4G53hQlhd86gScjtxBaE4qTWfJ2+J1BRjwoUPveT
	 dLEXoPEawt87zJExJ2/jbSu4j54gFY5cSqEmwfx4n3zLKsOKxW1D5f0+P5Dy3S55oJc03
	 aRmQLHS9zzGP/8spYvQQKjo79NYG1BBCRXBmBBAkH7sJnuNVZWbAgyrIEGHnW4Nh+rdNq
	 ScY5iUZI1F0A/pL4ffvQ0nLr9p/f+Jz9lgScUCL+LtqP2iXqQvIxqUAPlVr3Iqc1aTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=ZKQI0/CnWa08ZDzbXJTo3JdbBqHYIY2dROlzKgdxcj8=;
	b=o6PHw7KPvSg8tlYzwhqcsHqJYYIxUskkDY8WMdo8IJHWuJuqYqYlM7xoQCkw3a3ltcB1
	 Cv3zVqfkLlLdMgRNm4py90Gz0xXA42jQgWMy9a3d1jXGz8o5FNE1W/EuAefbVNBuLy3Mk
	 MDM6UAMNZqxOxG5l7mQLC+3yy18jdHSXx+XOuWl3GDB47d2K0nj6+yaH+wltJIde95OVm
	 kNKP6Z8O013IDcE6EahroYRoGoD6V6XKYR2UDIFDTSSavPfg7MugeOQUb64c3hagDClfr
	 cqTLArRfoLSclzahk+YsrNqcDydc84M3XBzprsnqJAsma3xLV3hfoqmozcmhcA+NbKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DGVoTQtf;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01B8606A693
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01B8606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DGVoTQtf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464563; x=1828000563;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=ZKQI0/CnWa08ZDzbXJTo3JdbBqHYIY2dROlzKgdxcj8=;
  b=DGVoTQtfA4oyb74z5NZlYr3Z9e5o9OeMROzE3RapTAnSMSFfXu83QuLm
   NNTT262SNOycyyuB6aKQFPTuTvdJSQQcMUDUp90ohiKa0tVQiGNydX37T
   GSnvQ3almn9+a90kGX2XYncR4uTgr1uYF3FLijyeuTqk5uHYdyjXdLbCW
   MIPZcRCSu/DPuw99Uvf9ged3vHtloBzKeONTt+TbgAaxu0WCdRGfGeyfG
   Fx5BcRe/PhvWA2PgHN8EZFzCBl1cZLEzz2Sciqqv2+GWLZUP+n1ftSmzD
   xbGWd5dO3rFWKc6774/EoPtwBHPUojKI0V8iNpydgdR9yIWoJnGGrqLho
   A==;
X-CSE-ConnectionGUID: HatFEPO2RHS3j0ynltg/Eg==
X-CSE-MsgGUID: LGRXrj/pTVCt/U2CW7PjRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457050"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457050"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: +WF9t0vbTluSSPb+WqUP3w==
X-CSE-MsgGUID: 8Ilgqyf5TQiDuzP7MKlVMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169175"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m33-2ErV;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:30 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
Message-ID: <20261205060746.e44gwEuA-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261204-tonyk-robust_futex-v9-12-743d68d488b5@igalia.com>
References: <20261204-tonyk-robust_futex-v9-12-743d68d488b5@igalia.com>
TO: "André Almeida" <andrealmeid@igalia.com>
TO: Ingo Molnar <mingo@redhat.com>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Darren Hart <dvhart@infradead.org>
TO: Davidlohr Bueso <dave@stgolabs.net>
TO: Arnd Bergmann <arnd@arndb.de>
TO: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
TO: Waiman Long <longman@redhat.com>
TO: Ryan Houdek <Sonicadvance1@gmail.com>
TO: Florian Weimer <fweimer@redhat.com>
TO: Thomas Gleixner <tglx@kernel.org>
CC: linux-kernel@vger.kernel.org
CC: linux-kselftest@vger.kernel.org
CC: linux-api@vger.kernel.org
CC: kernel-dev@igalia.com
CC: libc-coord@lists.openwall.com
CC: "André Almeida" <andrealmeid@igalia.com>

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 39cc4e512ebcd2a6d106d710285040a4e43c2dd9]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/futex-Use-explicit-sizes-for-compat_robust_list-structs/20261204-131517
base:   39cc4e512ebcd2a6d106d710285040a4e43c2dd9
patch link:    https://lore.kernel.org/r/20261204-tonyk-robust_futex-v9-12-743d68d488b5%40igalia.com
patch subject: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205060746.e44gwEuA-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205060746.e44gwEuA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205060746.e44gwEuA-lkp@intel.com/

All errors (new ones prefixed by >>):

         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:466:1: note: in expansion of macro '__SYSCALL'
     466 | __SYSCALL(465, sys_listxattrat)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[465]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:466:1: note: in expansion of macro '__SYSCALL'
     466 | __SYSCALL(465, sys_listxattrat)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:467:1: note: in expansion of macro '__SYSCALL'
     467 | __SYSCALL(466, sys_removexattrat)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[466]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:467:1: note: in expansion of macro '__SYSCALL'
     467 | __SYSCALL(466, sys_removexattrat)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:468:1: note: in expansion of macro '__SYSCALL'
     468 | __SYSCALL(467, sys_open_tree_attr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[467]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:468:1: note: in expansion of macro '__SYSCALL'
     468 | __SYSCALL(467, sys_open_tree_attr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:469:1: note: in expansion of macro '__SYSCALL'
     469 | __SYSCALL(468, sys_file_getattr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[468]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:469:1: note: in expansion of macro '__SYSCALL'
     469 | __SYSCALL(468, sys_file_getattr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:470:1: note: in expansion of macro '__SYSCALL'
     470 | __SYSCALL(469, sys_file_setattr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[469]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:470:1: note: in expansion of macro '__SYSCALL'
     470 | __SYSCALL(469, sys_file_setattr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:471:1: note: in expansion of macro '__SYSCALL'
     471 | __SYSCALL(470, sys_listns)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[470]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:471:1: note: in expansion of macro '__SYSCALL'
     471 | __SYSCALL(470, sys_listns)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:472:1: note: in expansion of macro '__SYSCALL'
     472 | __SYSCALL(471, sys_rseq_slice_yield)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[471]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:472:1: note: in expansion of macro '__SYSCALL'
     472 | __SYSCALL(471, sys_rseq_slice_yield)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:473:1: note: in expansion of macro '__SYSCALL'
     473 | __SYSCALL(472, sys_fchroot)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[472]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:473:1: note: in expansion of macro '__SYSCALL'
     473 | __SYSCALL(472, sys_fchroot)
         | ^~~~~~~~~
   ./arch/nios2/include/generated/asm/syscall_table_32.h:474:16: error: 'sys_set_robust_list2' undeclared here (not in a function); did you mean 'sys_set_robust_list'?
     474 | __SYSCALL(473, sys_set_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:37: note: in definition of macro '__SYSCALL'
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                     ^~~~
>> ./arch/nios2/include/generated/asm/syscall_table_32.h:475:16: error: 'sys_get_robust_list2' undeclared here (not in a function); did you mean 'sys_get_robust_list'?
     475 | __SYSCALL(474, sys_get_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:37: note: in definition of macro '__SYSCALL'
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                     ^~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
