Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464621;
	b=cFDrjTr6YwSurAo2rRZPxPSfBFeKWmg7zj7c7Nrm/qhUhfVsYwClvq0XExfnfFyhh8/f
	 FyWy8XDao3baNyKc6C/EJBsO7gT2KJbp+xi4/PsRqPLHKAfZhD0GHi0D+Gc7gTBdBbfFR
	 t3Yfs/3Da1CtReCeKyDZUlN/jU31HNLJDf1GVZvnZqa+W8dCd8G7coRkquXySwHVKel9W
	 lacGQsHUpcLY2X1/Mo285qrreozwTx6akzTRh66H6LooZjh6gjvA8AXHTTsPkOrgwzGXp
	 Nq2haBWFlKHoFaMrw5jhMQfvykwPf24wGSYZ+UZmDnzxmBJjuJGbeYjerQT/T9N4s8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464621;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=lPuMIcOXcEvghmw+JRMkxLhARNRuYTPDh3gSfZbg7/k=;
	b=MUQZ1FXv8OFWdK3VU4gv/kSjIpsyAIBWaM/8AVshDq42egwf+AGZLU/HUGJw4FZCsYbx
	 MHSTizrEGCJDHsDMtPSmLVBvQD1dHK4k1A6ocTAzEsRTk1qjsR/6Qatlu/m6QIBg6Y7JX
	 xMLIFJugVtNu2gUZTbVxEmAEON6VtDbL2ushpDlVKgkkZP8YI5yUgJxfwk92ruToUmbyk
	 B/Zh+z5DvAu2BlNXyA5/p0ZkDvizSN1muFNouxkfsniVld1p10d0/CedxESWD2DDOnLCi
	 bLiWtqYa+mb8dl53TQ2MY72Hbz8hm6w0jc13Pw52Vu1aEnjcG/prH2WAb0fJoRewD4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HwDNf0t8;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACDC606A322
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACDC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HwDNf0t8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464621; x=1828000621;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=lPuMIcOXcEvghmw+JRMkxLhARNRuYTPDh3gSfZbg7/k=;
  b=HwDNf0t8xg8wBfrJt9KQPkuy/XPbTVBlKNphtIRxlBAU+EKeNPWP4nqJ
   Uwon1/DWaKPAxFJI/J7+CLAQPMTqmpMGAnUpL+r+QFvICJ1ahwM+vxR38
   AFz93nW1BWD9VDexJfEXT9VVB9pycUnjpNlUbUxSQgXgD/v1+d+P2xwmJ
   C4v4atjFtPfjs0v5wIgzl5n2/RUqsSKfoigbvN/QyS6o5ISBX0R/qyteK
   inGk42GChGljjj4oK8lPFM83196nnSiBg+bVHdknnQny7mh3gvVKwIU0L
   jmk7Yq6kcMAyvETbjgL+0Zm5M40tD7ntg6wNMEubK5x5x/hhdM6BfH+si
   A==;
X-CSE-ConnectionGUID: a55kTAqNT5a+rW4kpj+iRQ==
X-CSE-MsgGUID: 5oce/L0PRHetvLrLuVrbBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5357631"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5357631"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:57:01 -0800
X-CSE-ConnectionGUID: R7PTkklPRoynB6XhigSpsQ==
X-CSE-MsgGUID: /8EFauKyRZC3PGmfZCKvow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14059280"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 05 Dec 2026 01:57:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmVl-00000001m4Z-3EYg;
	Sat, 05 Dec 2026 09:56:57 +0000
Date: Sat, 5 Dec 2026 17:55:57 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
Message-ID: <20261205162943.nodN4U8e-lkp@intel.com>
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
:::::: branch date: 16 hours ago
:::::: commit date: 16 hours ago
config: arm-randconfig-1003-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205162943.nodN4U8e-lkp@intel.com/config)
compiler: clang version 21.1.8 (https://github.com/llvm/llvm-project 2078da43e25a4623cab2d0d60decddf709aaea28)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205162943.nodN4U8e-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205162943.nodN4U8e-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: sys_get_robust_list2
   >>> referenced by arch/arm/kernel/entry-common.o:(sys_call_table) in archive vmlinux.a
   >>> did you mean: sys_get_robust_list
   >>> defined in: vmlinux.a(kernel/sys_ni.o)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
