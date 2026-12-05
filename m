Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464564;
	b=vj30Zmfr55RBMRI8v0XRqifL2FeZnKYAvVNAS0gaSi9iFR4oJN7AE4BXwbpkUY47//P9
	 jSUdCbDi0x7upHgoiHbBy7K0dDhZn1PDfHR8XC9Cf84KETJcAw8Y1R08c3gr0MgthTQv4
	 9FW98JzKJ4Jlt+YQH6eBVUj8CVmvcnLPDwxHD376bXnd8Vt+oycTHuo9CDiOznv2tlTAu
	 lSXeyHmSnuz0ZolJZ/eIX0ImpNbO7i5Wus34DZjc0FX/knA0qJNI/Ex+j7GIfSx9JkV/9
	 up+nPzUEMdu23uybyg2+pUJbWWja263RX/CHV6bW33TfoBZ6sJ1qSyxvGdyR41005Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464564;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=3fVwIVFujqIuSLb4FISPBlvUeqOaw+Veorg4a0JZ6vk=;
	b=dENkKexgIqr5GVLPLFaTrYGadaBvtpjZqnUAgBOSFDQFHQ0+9lJ18Q+urgFW/8Xy8Ntr
	 p4WusxunsBaCmiTUlQQHLtefMfeaJjAIM41TNhsgmhlKI7bPuPW/GzOK9BG2uHf4nDkp0
	 bSL42CdhnPacBqkhfxPBUeFGHIMJwlXtB1gRqOt0NGzC6xSLAqqdXSfBKt2rPKyOVCxBU
	 eNFiseCzRITlroVjkkDqXGugL6EDXwU9vqu7UDCb7VlTYkliqz0drK7F1FglgwTkCXpcy
	 N/I0Pe6LIfvJp8RcteFSV3nn3+yvPl4egc9kowFGK0AgB5k0YsbIFfqdktMYmXvDgHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mc0SYDxY;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D995A606A692
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D995A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mc0SYDxY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464563; x=1828000563;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=3fVwIVFujqIuSLb4FISPBlvUeqOaw+Veorg4a0JZ6vk=;
  b=mc0SYDxYlYLu8yOvt9H2z0DylnsgryWKJ0lp00giSoVoZBdc2GifZQbT
   6bL4j6ZB7ORF+RVx4Ikv9LZoQpKlm8rSLlRMAQaDvId2JuYwnFV3pT4T6
   +yc7Oja5u8qhNPTHNl7uOp+rcvtJkushgDqqtOSYKxfFAxsHtEW+nNusk
   S0PJ5rqNIavBDpHRk556lt9Ts4x+ksX2bkYgS+ZCcOsOIHgV1kXFYI11+
   bGM/SyY5GPJXrb3hWh5W1fI3vfaZULF8AobUT77AnPaPBIAEH9aX65WGp
   2uHLy9j7aNiOb5qV/sc4KV1gDpqRIHEyW5WLvI7PAMkuP8pXQP7HpzbcB
   Q==;
X-CSE-ConnectionGUID: xw7A8aMgQL+RrJHbX77mDA==
X-CSE-MsgGUID: IV1bufiOSb6mcJoPoJlJpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457049"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457049"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: gq5102F4TGuHdAWChNzfEA==
X-CSE-MsgGUID: SbCAHlCiSDiaYdrrbXVVcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169173"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m35-2Jgs;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:32 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
Message-ID: <20261205062447.ONb6IVCh-lkp@intel.com>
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
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: powerpc64-randconfig-1001-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205062447.ONb6IVCh-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205062447.ONb6IVCh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205062447.ONb6IVCh-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/powerpc/kernel/systbl.c:34:
   ./arch/powerpc/include/generated/asm/syscall_table_64.h:474:16: error: use of undeclared identifier 'sys_set_robust_list2'
     474 | __SYSCALL(473, sys_set_robust_list2)
         |                ^
>> ./arch/powerpc/include/generated/asm/syscall_table_64.h:475:16: error: use of undeclared identifier 'sys_get_robust_list2'
     475 | __SYSCALL(474, sys_get_robust_list2)
         |                ^
   In file included from arch/powerpc/kernel/systbl.c:44:
   ./arch/powerpc/include/generated/asm/syscall_table_32.h:474:16: error: use of undeclared identifier 'sys_set_robust_list2'
     474 | __SYSCALL(473, sys_set_robust_list2)
         |                ^
>> ./arch/powerpc/include/generated/asm/syscall_table_32.h:475:16: error: use of undeclared identifier 'sys_get_robust_list2'
     475 | __SYSCALL(474, sys_get_robust_list2)
         |                ^
   4 errors generated.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
