Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464564;
	b=5cok14XFU0Rd6NDURxC5TAXHFdBPUmX2fOA7vD3F9XCs9f8BZv7LdHypUheoUHOIE6db
	 wrK60UTJ7W9VJ/836uK2uzpR0lqErxPGep8vQ6qs7ObHpg1h7qJ/KVHwFXP4hmmJLkO9h
	 FWawfzJ4ru/iqGTMMgf/LLgKe5WP2BKDb0Nt+fzxEw4Xo8oPnlNLCZqDuzarp/BgjpGoJ
	 P0z4Bv3bvZmdCBo4yBYreSifGQH4jettlkVcHeZG1124erho7mBKNPjIJBYPuseILgwj0
	 P8Tp1+pfL2PUW/AhEJdt7Mk7862SzFQJq+WOLeUw8nDGylN746Uijnd5sssY+0zzPIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464564;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=Ijyz2+11132B7JFI34eNCCLHpExtBi8CpaumPyPnpzY=;
	b=G5nfX3FJ7BOFzOYXM1xjS7f0aiIymjOp6tS2IBEJ2z6xIA9cF6SFc9obRhbRzZgh6ANQ
	 I9u7nwYOh6BUPg7ytFjszD9h+SJRtyWzCCJj49wPozZx67y9i/Py8uYzCf+l+uTEZ05yp
	 oXh4EZVXW0xSwWcY3zJkmquhC2OR3WdwpvHXAk3N3m34tjP0dRsOYpwBo1f8d83lmumY+
	 /AhGivKDdJFezRvEV7jK9AFXjewYxY85i7FlkhwSgibyb9upIXU5I8pw8xUdNWer3sNw8
	 T6W/TC4PHtVEUdpwwYMRXXhBCzJ/wiObsyPayWJcVE4JRokxS4ra97CdkU7cZbWco3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XaLQJIQ4;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E323D606A69C
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E323D606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XaLQJIQ4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464564; x=1828000564;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Ijyz2+11132B7JFI34eNCCLHpExtBi8CpaumPyPnpzY=;
  b=XaLQJIQ4CykE1cAjyDC/763yzz1pKhR/6+5tg/RLOCAF4+8RVm0mhCx6
   Wyxs9jhWxU3wZFgZ06wlR/6vdw/WJoILqtOXc6SjXawj+txVfq8rDXOFJ
   SyyGQnUJYrMo/oEAjBBLGqod4WztBFe0T+7L8sUalcPJSzEB/wP2bfG+1
   IURQUupGa1tUY3J1IfKt94+0vwlIF7xULEQo+vu8c3F3+r/hWfH4vq50T
   GLJLihLwc9XxLkrX1ij1632rv6uSqRcHrng9PMbv95iHi4J+oi+0yAPNF
   lRy6zgS/x4L5599kSDFVjbQQae76evjOopPJ9/DQZvxYAlRXKY+QxFfuU
   Q==;
X-CSE-ConnectionGUID: GlHuJh/7TVGmbMiNUhVZoQ==
X-CSE-MsgGUID: s1ozGv2VSJ2yvV06fPpcuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442066"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442066"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: QkAmAjL5Rb2G+DyL+4ZL/A==
X-CSE-MsgGUID: OH4Gtu5yQFiwXaF1rKrV7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292227"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2c-1FEi;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:55 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 05/14] futex: Create exit_robust_lists() for
 multi-robust list
Message-ID: <20261205133947.C1FYsKQx-lkp@intel.com>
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
In-Reply-To: <20261204-tonyk-robust_futex-v9-5-743d68d488b5@igalia.com>
References: <20261204-tonyk-robust_futex-v9-5-743d68d488b5@igalia.com>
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
patch link:    https://lore.kernel.org/r/20261204-tonyk-robust_futex-v9-5-743d68d488b5%40igalia.com
patch subject: [PATCH v9 05/14] futex: Create exit_robust_lists() for multi-robust list
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: m68k-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205133947.C1FYsKQx-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205133947.C1FYsKQx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205133947.C1FYsKQx-lkp@intel.com/

All errors (new ones prefixed by >>):

   kernel/futex/core.c: In function 'exit_robust_lists':
>> kernel/futex/core.c:1500:25: error: implicit declaration of function 'exit_robust_list32'; did you mean 'exit_robust_lists'? [-Wimplicit-function-declaration]
    1500 |                         exit_robust_list32(tsk, head);
         |                         ^~~~~~~~~~~~~~~~~~
         |                         exit_robust_lists


vim +1500 kernel/futex/core.c

7010c39d8fc506 Thomas Gleixner 2026-06-02  1479  
53323289ae9622 André Almeida   2026-12-04  1480  static void exit_robust_lists(struct task_struct *tsk)
53323289ae9622 André Almeida   2026-12-04  1481  {
53323289ae9622 André Almeida   2026-12-04  1482  	uintptr_t *rl = tsk->futex.robust_lists;
53323289ae9622 André Almeida   2026-12-04  1483  	unsigned int idx;
53323289ae9622 André Almeida   2026-12-04  1484  
53323289ae9622 André Almeida   2026-12-04  1485  	if (!rl)
53323289ae9622 André Almeida   2026-12-04  1486  		return;
53323289ae9622 André Almeida   2026-12-04  1487  
53323289ae9622 André Almeida   2026-12-04  1488  	tsk->futex.robust_lists = NULL;
53323289ae9622 André Almeida   2026-12-04  1489  
53323289ae9622 André Almeida   2026-12-04  1490  	for (idx = 0; idx < FUTEX_ROBUST_LIST2_MAX_IDX; idx++) {
53323289ae9622 André Almeida   2026-12-04  1491  		uintptr_t entry = rl[idx] & FUTEX_ROBUST_LIST2_ENTRY_MASK;
53323289ae9622 André Almeida   2026-12-04  1492  
53323289ae9622 André Almeida   2026-12-04  1493  		if (!entry)
53323289ae9622 André Almeida   2026-12-04  1494  			continue;
53323289ae9622 André Almeida   2026-12-04  1495  
53323289ae9622 André Almeida   2026-12-04  1496  		if (IS_ENABLED(CONFIG_64BIT) && (rl[idx] & FUTEX_ROBUST_LIST2_ENTRY_32BIT)) {
53323289ae9622 André Almeida   2026-12-04  1497  			struct robust_list_head32 __user *head;
53323289ae9622 André Almeida   2026-12-04  1498  
53323289ae9622 André Almeida   2026-12-04  1499  			head = (__force struct robust_list_head32 __user *)entry;
53323289ae9622 André Almeida   2026-12-04 @1500  			exit_robust_list32(tsk, head);
53323289ae9622 André Almeida   2026-12-04  1501  		} else {
53323289ae9622 André Almeida   2026-12-04  1502  			struct robust_list_head __user *head;
53323289ae9622 André Almeida   2026-12-04  1503  
53323289ae9622 André Almeida   2026-12-04  1504  			head = (__force struct robust_list_head __user *)entry;
53323289ae9622 André Almeida   2026-12-04  1505  			exit_robust_list(tsk, head);
53323289ae9622 André Almeida   2026-12-04  1506  		}
53323289ae9622 André Almeida   2026-12-04  1507  	}
53323289ae9622 André Almeida   2026-12-04  1508  
53323289ae9622 André Almeida   2026-12-04  1509  	kfree(rl);
53323289ae9622 André Almeida   2026-12-04  1510  }
53323289ae9622 André Almeida   2026-12-04  1511  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
