Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464566;
	b=D+nzjeZ96gEwvRetQtkBeHzIhtM4vCMBUhLyraqT7zr/xgLcVFSEwgoxFP4JJ0tvGGCN
	 Hx789AQxYkiDp8NYFPAP1Mma77ye3iedX6Yuq+CrZ6zriJt09afXysZcfNREeDSGonxs5
	 CWziITgFmV3Y5/fwz2U9vnQzW7+NJJ3hAMQKx8hcFUYsWciVfe8Bql0Z7Xn+t9HxmcMb2
	 86jZx+vXMxYeeL6NGhAdMfT7CdnCUAT0RSpVYNdFfnT3aEwHcsfez5EICONac5EiMalGu
	 OTJHRwKsQCEdvoPJrRL97S/yfDeMgQwCo0gFuBCO/7Cr+ktDwfoNnYLBJ++V39qHWlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464566;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=3ibr2A2h16NMC/SSvQ45y1RzeiRY3jXUsxdlb6/N80I=;
	b=Dx9QKG1FHvjAtXsbuj/TijrbSu+hTHwUzOPzTTtILb//b7zG8CkooZ34nI4Ce42nWBVf
	 afkeeGfihd3ND4S6L6NVVAXTp9qdVestgsZjRyUrKsrckAgduSsBh7XiOhCohPqIn3nn4
	 JWUTEPNe4+OgZ0LcTo79pUZLiZ1KNb9TRRXZlBuT4sx55S0TSHK1fGp5nCNwWuylofZuE
	 2BpCu0zwxjgq8+ElCP/QeEP/JzWJAJfYfTtIy7zmUJBykYnGeLPlSZ5w6nJKIVYOR/mJd
	 FNDJUse+PerAfM40RGf8X+Xj3kVymnSm+AHCGJoCVUNnTehSleslNnz78S6xxocsUBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JQjkapPC;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993BD60A2624
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 993BD60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JQjkapPC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464566; x=1828000566;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=3ibr2A2h16NMC/SSvQ45y1RzeiRY3jXUsxdlb6/N80I=;
  b=JQjkapPCA+GKknLD9j/+ujCEBJpRTHsRPOKo7Uog224w33gh2wCmiuRT
   Sf035cBIvrSU2n9WIi1WsONsVzmGwP2+JLYaS5I5QtYC8kZK/+hH0OVfh
   Eq9BLvYyLTk4m1tKXt7CGIWnaFmmbzAYOj6sEtvzbeut1LcGBvDj6vsoL
   lh3DallI/st4rOSJXVp1iTjCstJkh0XKhTevLXsrEC7/MBZ49jkZmEU+q
   8I5QLJG1MqJitGzZhYzi81fspZFnj8SjlvjGtfMilmUhWZYk0Bvjg3O2L
   NcuSQAjvjunpdf7MxMXTbBpw/KFoQyxqR9YmVmvJCMbv6Hew39xXZgaBA
   g==;
X-CSE-ConnectionGUID: bdQ/C6ZCRO27a+tOGI8j0g==
X-CSE-MsgGUID: kHciPcQ+TAWIRwhnBodYug==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442073"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442073"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: QSbSF5eWSX6Cq3k4NvMbTg==
X-CSE-MsgGUID: n7HgMludQGCVPmPoHRT9KQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292242"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m3D-2ZbZ;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:53 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
Message-ID: <20261205132605.Sgj1RWMV-lkp@intel.com>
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
CC: llvm@lists.linux.dev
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
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: hexagon-defconfig (https://download.01.org/0day-ci/archive/20261205/20261205132605.Sgj1RWMV-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205132605.Sgj1RWMV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205132605.Sgj1RWMV-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/hexagon/kernel/syscalltab.c:29:
   ./arch/hexagon/include/generated/asm/syscall_table_32.h:474:16: error: use of undeclared identifier 'sys_set_robust_list2'; did you mean 'sys_set_robust_list'?
     474 | __SYSCALL(473, sys_set_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
         |                sys_set_robust_list
   arch/hexagon/kernel/syscalltab.c:14:37: note: expanded from macro '__SYSCALL'
      14 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                     ^~~~
   include/linux/syscalls.h:584:17: note: 'sys_set_robust_list' declared here
     584 | asmlinkage long sys_set_robust_list(struct robust_list_head __user *head,
         |                 ^
   In file included from arch/hexagon/kernel/syscalltab.c:29:
>> ./arch/hexagon/include/generated/asm/syscall_table_32.h:475:16: error: use of undeclared identifier 'sys_get_robust_list2'; did you mean 'sys_get_robust_list'?
     475 | __SYSCALL(474, sys_get_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
         |                sys_get_robust_list
   arch/hexagon/kernel/syscalltab.c:14:37: note: expanded from macro '__SYSCALL'
      14 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                     ^~~~
   include/linux/syscalls.h:581:17: note: 'sys_get_robust_list' declared here
     581 | asmlinkage long sys_get_robust_list(int pid,
         |                 ^
   2 errors generated.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
