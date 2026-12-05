Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464566;
	b=QeXRFTeu1HzEL/rfW1mNjdFLeBxajOOaxfdHOac/Ts6RBbIuGBwfYFGAhNLjDh8Hg+se
	 Ye83AC6HRMKpa/ACaPJBZtSqp5nelDzcSmLbKax9o2octvGbCNM9HB76UzQyHByKo9pzG
	 AEFGV+/3+BKMJpD9ehyFJTVySDpfgUfcAjLr4IA68/jT07UAn5cG4pcQ77VxLkUyAuq3B
	 dUWvmb+A0UXE59fzyS5AmGG3cChHGN6khRPtsTJNfbjAWGKyDpXBpm9xOFwGUe92o0wMc
	 OtDUwz782/oHFTweML22mFqck5mM+/MqOa14lcE4R/88wpXh2jDlioEgQp3V7CLo3hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464566;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=X68GteppEmkaAEWHMvhUSN39fRltxiAEc9kd6pxNC8o=;
	b=JSs1l3k4EFEC8HI0h3fBwC9X6CUU2Ki5+7MA1r5bH6NCeXlfGN3LvwVCnCGc6JRqz1Iy
	 C6YED1+KPUxInNlCBaVUsLLJbcWmoGYJE3joYLTtYO6+SN1l2kS4rjA4yJnDSQLJDBmCy
	 UmHVtDmroYf573IlwR/J+RSYIkZCuKbezyZ9fYRlLCG9sokxr4gS3dYkORDKVEDTZpyfj
	 yVXfF6C6tb+LzUvF/2QRZ5a/403bTNIvKgN6AJhb+q1ckSaA/Ah37Xphi53P8/ltOLi7H
	 sfD4hwsYyevLa1bogF9ENWUaVawM/R1jr7IUPofUyCqo9WZZhUfDJHj2lUtimTtbaCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QNCkfVW7;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1782B606A33A
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1782B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QNCkfVW7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464565; x=1828000565;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=X68GteppEmkaAEWHMvhUSN39fRltxiAEc9kd6pxNC8o=;
  b=QNCkfVW7KfEOcUSwVPi8+stm4OVQDyOqToRl6cUEJSzkIO8CJFjHOfP7
   n/PTJk8j8juMPen4gbB2rh/nCP2qP7uiw33o4wcRoiLgh582AJdtsKqUW
   vnrh0SMFFJeD4u8Ibnt2PlLc13EKpgVUoNV8aNbw3+IJZc/sfDkzNE/0u
   +U/toCRwz0Ufww+z49fN76mf1pNHG91yJ/O9wqPef20mdYPIlEWPinTG8
   3QIh6ReYaWXX8mmunYsTCksyAGY3Zbb2UbAn3FlO7aUPHPt1YxVtCDD6F
   ziZrj/9ttFroNfIsPXS8UEpNxcnIgWHojUbw5e/QuwATUsXdnYUNvhQV8
   w==;
X-CSE-ConnectionGUID: +BOsHSIjQGiCfCgeQIlJVA==
X-CSE-MsgGUID: X5ftji1AQ6KhxC+haPfutQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442070"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442070"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: rbbkMp2aTx2gjhzUJ5IeOQ==
X-CSE-MsgGUID: 8jfwGr6TQqur2m3OIVi8og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292237"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m3B-2UcH;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:36 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
Message-ID: <20261205072121.lx1hgTxB-lkp@intel.com>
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
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: loongarch-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205072121.lx1hgTxB-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205072121.lx1hgTxB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205072121.lx1hgTxB-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/loongarch/kernel/syscall.c:51:
   ./arch/loongarch/include/generated/asm/syscall_table_64.h:474:16: error: use of undeclared identifier 'sys_set_robust_list2'; did you mean 'sys_set_robust_list'?
     474 | __SYSCALL(473, sys_set_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
         |                sys_set_robust_list
   arch/loongarch/kernel/syscall.c:25:37: note: expanded from macro '__SYSCALL'
      25 | #define __SYSCALL(nr, call)     [nr] = (call),
         |                                         ^
   include/linux/syscalls.h:584:17: note: 'sys_set_robust_list' declared here
     584 | asmlinkage long sys_set_robust_list(struct robust_list_head __user *head,
         |                 ^
   In file included from arch/loongarch/kernel/syscall.c:51:
>> ./arch/loongarch/include/generated/asm/syscall_table_64.h:475:16: error: use of undeclared identifier 'sys_get_robust_list2'; did you mean 'sys_get_robust_list'?
     475 | __SYSCALL(474, sys_get_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
         |                sys_get_robust_list
   arch/loongarch/kernel/syscall.c:25:37: note: expanded from macro '__SYSCALL'
      25 | #define __SYSCALL(nr, call)     [nr] = (call),
         |                                         ^
   include/linux/syscalls.h:581:17: note: 'sys_get_robust_list' declared here
     581 | asmlinkage long sys_get_robust_list(int pid,
         |                 ^
   2 errors generated.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
