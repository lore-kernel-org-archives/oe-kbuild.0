Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464565;
	b=eIKbqFh8awOOREzQVACITKoVH5cXjtQCUAq3W1aViu9UfjSqXHgRiWS/bZCH0/2ctAUi
	 yy/muRO3CdT3C/L6VoZnPlHkroMVxwgj6GEFuuYdwWY9WY+9SGCOBSmbr+Dfn8ztYmgab
	 RVGqdBLrX2uWonExxRhk0YCFOwiLNq4a2MRnjYzBbCqNXsVfaK/QVxSVyKYGOm+J7Oum0
	 FDQzzZC4/fpfxA6if2g5JzKHRG04eQP9fC13vYqpQDj0XZHV2GXsk3nwtEna3OrNWcx9M
	 ceMZaykFUcWN+kLfi5S81plWXqAFPDgkCtDcsze5b6L/6LYXNV2zDHX76AKypDy2IoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=VDsaxyRfkqNP6VO36IwuZp2ptLZ5aKfV3+osDZbfUvw=;
	b=iudUVvIVgpfGJk19CUuoGNDT0JaK0u1DmbS5qxTvZmhXqTY6KhHo/yyfwYQ5Tw141ubG
	 kDT+jEKXcB+DEv6paF6JiktRdueArOcewWMQUHa/iHtTz6VAmvtOD3jhPS6JFoZybPNlF
	 QOWVbbLYLVjzhQJfr15IwvfM9E8/ZClBP+Eo+mIMe6p69mzvR1YytLnRZEFo8UYbir03y
	 jHnUW0dDfX23ElCBdczRvhRNmhBNtM3ELfhF+UQrF/vBdCZHsU8JymeQxFt+/u+bKE8Y7
	 8P6qwITQD90iAWs7LlfbKjS2or4cJMt4y4ZqNG43j9dHEzwictFEqA9iDS72oFJKZ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lGMWsjj2;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6DF60A260D
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6DF60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lGMWsjj2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464565; x=1828000565;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=VDsaxyRfkqNP6VO36IwuZp2ptLZ5aKfV3+osDZbfUvw=;
  b=lGMWsjj2Fs1mvpAUzbHviEwHjo6bugCmagh+sriGWi4DhDzUXvhUKkYM
   Jpd7OlPXm8MhzTrBKzC+8br1gZMiYMvj4bVciv6B7ROh/YncjopXH+Q+5
   EzzRA6kNfBQ/Md0gSdfBmhVK3SOc6wh3Koug4aMT0UUYtn/WflsCpnJG1
   DaavpgGoxmHFzVT9SFQDzlw+VLEBTFV/Lt7YLnXr/PWnlYNlvJDeYhTRX
   AU3+4TqDsGBok/SnxmyAJ8c1NFpUcX+phuOWzMF41IDBx/gsQxYSOWCTe
   ofv2jfsBGf8G2A60wnMXBiCDKHnJsNZuR5w1njnW9oU4IeJfpInmYfzMJ
   Q==;
X-CSE-ConnectionGUID: Y+XF4eRGSyiIsEON4+t5AQ==
X-CSE-MsgGUID: Bm9wd8kETgqlQP73L3qnbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442072"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442072"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: 1C14GmzCQ9+Lieij+xH+4w==
X-CSE-MsgGUID: Nj8grJ4FQ3Woc24BBXpFwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292240"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m37-2PMP;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:35 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
Message-ID: <20261205064219.yBlWWdrS-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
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
config: csky-defconfig (https://download.01.org/0day-ci/archive/20261205/20261205064219.yBlWWdrS-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205064219.yBlWWdrS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205064219.yBlWWdrS-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[463]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:464:1: note: in expansion of macro '__SYSCALL'
     464 | __SYSCALL(463, sys_setxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:465:1: note: in expansion of macro '__SYSCALL'
     465 | __SYSCALL(464, sys_getxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[464]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:465:1: note: in expansion of macro '__SYSCALL'
     465 | __SYSCALL(464, sys_getxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:466:1: note: in expansion of macro '__SYSCALL'
     466 | __SYSCALL(465, sys_listxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[465]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:466:1: note: in expansion of macro '__SYSCALL'
     466 | __SYSCALL(465, sys_listxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:467:1: note: in expansion of macro '__SYSCALL'
     467 | __SYSCALL(466, sys_removexattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[466]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:467:1: note: in expansion of macro '__SYSCALL'
     467 | __SYSCALL(466, sys_removexattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:468:1: note: in expansion of macro '__SYSCALL'
     468 | __SYSCALL(467, sys_open_tree_attr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[467]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:468:1: note: in expansion of macro '__SYSCALL'
     468 | __SYSCALL(467, sys_open_tree_attr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:469:1: note: in expansion of macro '__SYSCALL'
     469 | __SYSCALL(468, sys_file_getattr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[468]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:469:1: note: in expansion of macro '__SYSCALL'
     469 | __SYSCALL(468, sys_file_getattr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:470:1: note: in expansion of macro '__SYSCALL'
     470 | __SYSCALL(469, sys_file_setattr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[469]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:470:1: note: in expansion of macro '__SYSCALL'
     470 | __SYSCALL(469, sys_file_setattr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:471:1: note: in expansion of macro '__SYSCALL'
     471 | __SYSCALL(470, sys_listns)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[470]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:471:1: note: in expansion of macro '__SYSCALL'
     471 | __SYSCALL(470, sys_listns)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:472:1: note: in expansion of macro '__SYSCALL'
     472 | __SYSCALL(471, sys_rseq_slice_yield)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[471]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:472:1: note: in expansion of macro '__SYSCALL'
     472 | __SYSCALL(471, sys_rseq_slice_yield)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:473:1: note: in expansion of macro '__SYSCALL'
     473 | __SYSCALL(472, sys_fchroot)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[472]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:473:1: note: in expansion of macro '__SYSCALL'
     473 | __SYSCALL(472, sys_fchroot)
         | ^~~~~~~~~
   ./arch/csky/include/generated/asm/syscall_table_32.h:474:16: error: 'sys_set_robust_list2' undeclared here (not in a function); did you mean 'sys_set_robust_list'?
     474 | __SYSCALL(473, sys_set_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:36: note: in definition of macro '__SYSCALL'
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                    ^~~~
>> ./arch/csky/include/generated/asm/syscall_table_32.h:475:16: error: 'sys_get_robust_list2' undeclared here (not in a function); did you mean 'sys_get_robust_list'?
     475 | __SYSCALL(474, sys_get_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:36: note: in definition of macro '__SYSCALL'
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                    ^~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
