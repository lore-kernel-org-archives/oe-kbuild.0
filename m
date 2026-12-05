Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464564;
	b=GFIb8pYIvG9Ta4SGQcJS6zt0v6YVR934hg4YBcjcyYY3PH4AvG9lenv6vNy6db5OFcHg
	 dHyMILTmXOF0GZfo8KXmmhCZXCFAh4QJP9GNGGzLDKeGd3aISd/crmpLM6KH3GTiGDGrp
	 ob2vAn4j1nsuYrzYhQt0kIzq4/K+zz6bK4GROVSaWsTrHaSPP6nrylQKya+NAXfmGIyC9
	 Us69Pt006FvhOcHLugJz4PBw8wc7Hwh3oRczb1z1uX9/4oNWUo4OuGzhXBKWiUkg+isEU
	 cvqONgF1guOd5lfmziQ4Ai/ptj9zHnsYQKg7EV5pDiO/17H7meHqX7ydCOiGt1W57+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464564;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=A76dx/KMQ7ppjekswW2ghWdDYKZOIBEC8RJ+a6xglVg=;
	b=OTSXYiROgYnFZL2zJ71965RZCT5gDARi+gSLMqagvRsmJSCBRVCm8KXEISmB1TRO9EUS
	 PTdle2Xs/pBVQvrSqWyQ/OVfk1tWYMr8TJYu4+0ECHt+b5k3IqkEvxBG+1XGJhd8n1JMj
	 kmCMGyTxTAqkyC7iuYbnw8PoEWt0lfIGqjgKLJpghTNBn/tZJBHARZ1/UN+LyTwOR8mqS
	 YW1WJ5EO02PJU58Q4pdn42Gz1K++VpmNVtY/fLtRPzJKo2TOcYFPDh9pd08EFv1pJU5ZQ
	 Q7PXLqDUlUBtIzKLPcS1i6O+t98WTFQybquW2+IIb3Oal7CYa7vjNvsnSnYWIo/WMRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ts8IxgJw;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140E0606A69A
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140E0606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ts8IxgJw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464563; x=1828000563;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=A76dx/KMQ7ppjekswW2ghWdDYKZOIBEC8RJ+a6xglVg=;
  b=Ts8IxgJwzYqcDme9xw8yNwWQLsz5f8T/n82eKIDhbyn6rLZ7em6ISV5f
   CCXQKmFd/MsKa7T8f2oQrQWfhsrPIw1xuuZ+kugm1/ON2yvqNqHvwFubB
   Kb80Bd1nmREbvY9kwf95pKxt+PnjmNKe9uoDLNkJO01kdFl/ChZIqQlUq
   ZeJAR3Csp/wlTEWrArr5QUCxId1Azj/X+jVhqlw//o4Jv6QDoEZrKuf6e
   ooOSAgrwYlbkI0PAQZp6Kmzagis8QMdSg2dDIkgEh7JKJ+dMyisLdtNIU
   bZSIMlyXhBTeq3IjSKSDtT71KNLBNVjpDnbtO1zl1UKci/YwgDQvY4dDY
   g==;
X-CSE-ConnectionGUID: LKUBvQGYTryERcNw0EMYMw==
X-CSE-MsgGUID: udqsEV4nRqy5Df+VmkmW3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442063"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442063"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: TvdiOyptSTCopfxF2KxMXA==
X-CSE-MsgGUID: QVZqOIfeSLuWhW7mHuEygA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292221"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2q-1tGs;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:45 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
Message-ID: <20261205115549.qKiLhVQj-lkp@intel.com>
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
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: m68k-m5407c3_defconfig (https://download.01.org/0day-ci/archive/20261205/20261205115549.qKiLhVQj-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205115549.qKiLhVQj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205115549.qKiLhVQj-lkp@intel.com/

All errors (new ones prefixed by >>):

   m68k-linux-ld: arch/m68k/kernel/syscalltable.o: in function `sys_call_table':
>> (.rodata+0x764): undefined reference to `sys_set_robust_list2'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
