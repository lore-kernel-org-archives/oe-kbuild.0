Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464562;
	b=WD6/88y8g6twUYz78OwU85XjrdHtBAgrb/ai8kDjTXsOBlVj8gGtP3PeJ1kltGYAjCjs
	 ppq56u0KNeyO7//eZg4Xc/ubC954QrbF5RxY5WGNVSUvCjodVP90o3QRPDDQPc9QwjQIP
	 Z1GJowtAjenea5ninj6MP25A/6zIIsCtHOFbWuELAhaTApSGB7ssFlXBjOTX/EgAIY5i+
	 J7tE3Ygb03xnZZ7lPXqHzvO8qRwu8NMeUd2yFg67hzD9a+9iFFLpMbkkmIsX/ASNi1lh7
	 u0VygOK0lXizPT6v2N316JF/1RSuXHDdsYOF3clQVDVyBIfwbD+oLqxIMAw3Vzk/ufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464562;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=AIYb7YzLfxV/Hk7MlyXQ/LoJNtyx6Pq6Shxk4A6WTBY=;
	b=07RBb9ZNiO/KFRs1UmkwJGaR0tMmIorTTrHJ4yUPHgN1IN3wf+P5rrhubvN1F7aYWWpn
	 eZ2q8qgvXpzBcpwpdA2mr8gfi1YtcROrjHpruwXFtP5bcqAwhNzBvTCZerPFnz0lq8ZOF
	 6VgS75YG8owna5E9MUothKZoteLuuuv0JSXfQS4J7BjoNuQSbW8/1Anv7fcEfFiQlmzkm
	 3nxlvolRAAf+z60yzlj3CbYTNwJWPojmW1UXWD03WVxlxFcjo8VZwNFaAK00+hgmtAzRM
	 3/HtNQ1HZhSsd+WLi8muwSpWj7TNH1HRbS4qkZQMGdV885sj31blkmaJCmpgyTO8hZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=klfITYpF;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A0D606A334
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A0D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=klfITYpF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464562; x=1828000562;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=AIYb7YzLfxV/Hk7MlyXQ/LoJNtyx6Pq6Shxk4A6WTBY=;
  b=klfITYpFiTY9QuztERjPqCyyo6Tk+ZIhi83Vu179E7tnPnRj6QO8VO10
   S0tLVyIYrbQQ0DGM+z2WFUOnzQXd03e+MxiaNGLChoQakC+9xyrMjdNXY
   s7gWfJQeKUoYb4hOiReGHs5WZKULihGYs++RDJSOaixBDZdA09QF8Sjc9
   Kcns5lPOFk92XOlPopl/tVIHw+gzPIIfU6YBIwcMOOijPW7vxArOafZdR
   1AsJok3jHf6WMmEtfRS581i4HKnnsa1O6CEWjL8Xcx5aji4lbblI4bkfK
   5Ebn/mBqdldijK7VE7L8iZ0d3222Pl+fnUavDqcBn7zkezLSXIQMyJxLq
   w==;
X-CSE-ConnectionGUID: Q01RzbWUQr2SSdLRVLzXwQ==
X-CSE-MsgGUID: h9pEHhfGQcOup5QOYxe3FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457044"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457044"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: TRgQEls4SaiTrt1Zb8iHvQ==
X-CSE-MsgGUID: wjMPuZrISXeMY9VEKMwHhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169167"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2m-1iCb;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:27 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
Message-ID: <20261205053928.TgGPCAqM-lkp@intel.com>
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
In-Reply-To: <20261204-tonyk-robust_futex-v9-11-743d68d488b5@igalia.com>
References: <20261204-tonyk-robust_futex-v9-11-743d68d488b5@igalia.com>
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
patch link:    https://lore.kernel.org/r/20261204-tonyk-robust_futex-v9-11-743d68d488b5%40igalia.com
patch subject: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
:::::: branch date: 5 hours ago
:::::: commit date: 5 hours ago
config: loongarch-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205053928.TgGPCAqM-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205053928.TgGPCAqM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205053928.TgGPCAqM-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/loongarch/kernel/syscall.c:51:
>> ./arch/loongarch/include/generated/asm/syscall_table_64.h:474:16: error: use of undeclared identifier 'sys_set_robust_list2'; did you mean 'sys_set_robust_list'?
     474 | __SYSCALL(473, sys_set_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
         |                sys_set_robust_list
   arch/loongarch/kernel/syscall.c:25:37: note: expanded from macro '__SYSCALL'
      25 | #define __SYSCALL(nr, call)     [nr] = (call),
         |                                         ^
   include/linux/syscalls.h:584:17: note: 'sys_set_robust_list' declared here
     584 | asmlinkage long sys_set_robust_list(struct robust_list_head __user *head,
         |                 ^
   1 error generated.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
