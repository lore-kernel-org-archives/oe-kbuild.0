Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464622;
	b=4RstG/OQvZKay6b80kStokMjACuBELP45H9744zfbXGafpNiQ/VMll4PlaFDKRUpLyDp
	 hDV2GVN70FBkwTntmpgvin1l4MHihrEL4Qpi/HmsY2m6XKnh8IcmRdFwRcCfWtR1WAK9n
	 zVarmzACSRQilsHYYrEZnX5z7AvRBz8YEvAwkwGhU4iNKxQFJw6iDhOM/xKP0NKPHOxvx
	 NXER8jr9mGVo4CuFtv+6bFdoThbwI3N/lPjNwVA8lOAF52Kt3MlR4LzsCkgI8P+bEnmv/
	 md66r22YWhuAenZcFout0p2JZzaNypk4QTabNGOwHcJnAb7sXys8EmxNEelZHV1YgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=PaVA+bC/bMJ+lwTa6hAKlKdXQO7fEgWiwAFKenWeBuA=;
	b=i9aBDYoI9vHyismCbARXHreC7R8YzrELXjtSILLx0nmjJWjweMkAwGCTmUIchFrBMeJc
	 QiJSXtN9Xn6k03NwjoFpzVW3BKOkI0AbGKlWvaViDLgPCdXN4s/J+pggxN/J5LVHuLpMW
	 vXe7U8C6S8gv53e7ZqPqHZKrFdC/4AAkEMhJzNucsYZ/TxVZQKy8Hz1Okocg/asP7Ht4u
	 13drEkibPPi6MY//WotQk2YyCvHQKd6EXLvtZmZdDq/mpK7au2CzfiyCtQu8dAybaZ07N
	 yHY5fAjhEvXLj41uuhTJwUkuWC3mrTu/Z+FyCBVqbliFarPKicwCIpsAm6upFR27RAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gi7qb4Pw;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBA0606A332
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBBA0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gi7qb4Pw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464622; x=1828000622;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=PaVA+bC/bMJ+lwTa6hAKlKdXQO7fEgWiwAFKenWeBuA=;
  b=Gi7qb4Pw6jup4IUcCkvvsUZ6ZL8AvyrcDhfs0vbnJT28QCX2XMl/wHmu
   Nv7f4+tIjwv6C2gKmo0HE5RC5NefNcdLrdQqrQXluiJX2cz1Dg2wLS6LI
   C0u+p4ebjbiFLoNbZG6kLURAf4ODh0DYXEKw8rv7nTSYRPziNj00BXn9u
   P5A8itzDuw6qbdXG4ZgCWQJrnlKIwtXjEUiMoBsLgs4YbcVrlsKCdvJ8Y
   ctuY9Eg6zMcAhQFq3T7GTCoGQb0U0flu31nkzbU80PXjvwdTxoVdynvQo
   RwXxFKMe1JkqJpc9AYFu1gS7sQamwQd/Mee4YFQqpGzJXcKcZF9cameZP
   A==;
X-CSE-ConnectionGUID: OnGQroGzQ4uZSzAclXS7iw==
X-CSE-MsgGUID: PkT3Ho46SlKcB3A12NdTdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5357633"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5357633"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:57:01 -0800
X-CSE-ConnectionGUID: eZQd7sTPTj6xXTTWDwC5jQ==
X-CSE-MsgGUID: q8PtbdvERxyZvtxEJHUedQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14059284"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 05 Dec 2026 01:57:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmVl-00000001m4b-3Jxy;
	Sat, 05 Dec 2026 09:56:57 +0000
Date: Sat, 5 Dec 2026 17:56:00 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
Message-ID: <20261205171822.FBpidwBD-lkp@intel.com>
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
:::::: branch date: 17 hours ago
:::::: commit date: 17 hours ago
config: i386-buildonly-randconfig-1002-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205171822.FBpidwBD-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205171822.FBpidwBD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205171822.FBpidwBD-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: arch/x86/entry/syscall_32.o: in function `ia32_sys_call':
>> syscall_32.c:(.text+0xca): undefined reference to `__ia32_sys_get_robust_list2'
>> ld: syscall_32.c:(.text+0xd3): undefined reference to `__ia32_sys_set_robust_list2'
   ld: arch/x86/entry/syscall_32.o:(.rodata+0xee4): undefined reference to `__ia32_sys_set_robust_list2'
>> ld: arch/x86/entry/syscall_32.o:(.rodata+0xee8): undefined reference to `__ia32_sys_get_robust_list2'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
