Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511836;
	b=tVox6SwodTBwexJIgz52O+pBe94abRO9tOoBbSMTdvyAO3JcnaDQIdm44/QDjWPnwQDO
	 R1wKdW50LX0OzJHCT05MTM26Un19rL8rm7jcAfurK5TmyUON6qXqugyMX2+IsKmUOinWu
	 1dC1Twy0ltyiS7ppDzNK6EHqNtBFtSUog2OWVS6Zn9TLwB32C/TXKkZ71X175IYVJ37ZD
	 P6998QiTyMuJ4dBhgYr8y0dWXrdRlefIKoLc822pJVJF78tz2obMGHmCHqpy7uZAAtEe8
	 rY9IDCwviOY5EoFgwJ8XBw+Mh6RKMq1bYXX2f9hMdDB72KzBd2N9Q63WPGj91T0RrYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511836;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=GypkK6dzJ3FSdnlu3zHtbLLc57jvftHGI9e6ENIw1Qo=;
	b=klvVF/Atuz9ZreQqpsSkJqyXSOxH7QWBg+qHeqSPuHCkloXu0H3b/3lRQDOeL2u5Bf1M
	 GKZQbDft604xUTyhVcFgtcLgKhU0SPCOCuWNUp8mUlvh80Mk+Y3DCSdw7cMOiSoypg7Sl
	 4NMdrvcGHVOd5P0aF18THwGbZD+dQu5ehcoNJuQwiQSuy7UsXKUmN7gyVk8wesr/qVmP0
	 UEmS4Qo1bPliJfXBZf86pmrkeaqbaT6wQm1/daEGSe7amjUVbGfIgKHFtMn1Z8ZjNPFBy
	 TH3nAtu/gm9u+bAj86tFyDRs9VH97GcvmuAO3oOcHyP1ZrGvBfA9znXCavWQX8Cu7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nW8Use4x;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F254A606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 23:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F254A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nW8Use4x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796511830; x=1828047830;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=GypkK6dzJ3FSdnlu3zHtbLLc57jvftHGI9e6ENIw1Qo=;
  b=nW8Use4xI4bQj6H2pu9g7WQs1GAjl4dluuYVwqnpVkNNs6I0mda2Cxd5
   TZFRhzpDI7dLrb4lZKaP95NkneCiT0zQjmYgrmdTZobmnov8g1PsM7713
   vcHLK2SnGQ0OlA5E1WXPEASEVdW9w42ufqi8TkFD5rRVB5sGzMTkbHhjG
   7XvvOj36mj68LpZTuGiXMmQ89CUB11CfkjnsOi6NUu6Gbd9Z9waZDhHqI
   W9vMlksfeISG+S3OW9JxxGcpPq+bTEBNiYFzT/C4J8iLeJevv4xvVcjVe
   m0Wbln1Z+7dVOgaGuD0T23pTyqayn3MNrceYbEHf57/OzcTqgof6TLnLU
   A==;
X-CSE-ConnectionGUID: 83dmcS6JRNK+wnhXE7ByAg==
X-CSE-MsgGUID: /u1OKQ7URLya9W0dyfEDcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5562861"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5562861"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 15:03:49 -0800
X-CSE-ConnectionGUID: qnxcwhVJQgicjSGFgrJcbw==
X-CSE-MsgGUID: wOumhu77QWaodKaME/Lq0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14691823"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 05 Dec 2026 15:03:48 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZynB-00000001n85-3Kh3;
	Sat, 05 Dec 2026 23:03:45 +0000
Date: Sun, 6 Dec 2026 07:03:00 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 12/14] futex: Wire up get_robust_list2 syscall
Message-ID: <20261206065728.77AF8YJI-lkp@intel.com>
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
:::::: branch date: 31 hours ago
:::::: commit date: 31 hours ago
config: x86_64-buildonly-randconfig-1005-20261205 (https://download.01.org/0day-ci/archive/20261206/20261206065728.77AF8YJI-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206065728.77AF8YJI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206065728.77AF8YJI-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: arch/x86/entry/syscall_64.o: in function `x64_sys_call':
   ./arch/x86/include/generated/asm/syscalls_64.h:474:(.text+0x74c): undefined reference to `__x64_sys_set_robust_list2'
>> ld: ./arch/x86/include/generated/asm/syscalls_64.h:475:(.text+0x751): undefined reference to `__x64_sys_get_robust_list2'
   ld: arch/x86/entry/syscall_64.o: in function `x32_sys_call':
   ./arch/x86/include/generated/asm/syscalls_x32.h:474:(.text+0xe18): undefined reference to `__x64_sys_set_robust_list2'
>> ld: ./arch/x86/include/generated/asm/syscalls_x32.h:475:(.text+0xe1d): undefined reference to `__x64_sys_get_robust_list2'
   ld: arch/x86/entry/syscall_64.o:(.rodata+0x2ec8): undefined reference to `__x64_sys_set_robust_list2'
>> ld: arch/x86/entry/syscall_64.o:(.rodata+0x2ed0): undefined reference to `__x64_sys_get_robust_list2'
   ld: arch/x86/entry/syscall_32.o: in function `ia32_sys_call':
   ./arch/x86/include/generated/asm/syscalls_32.h:474:(.text+0x8a5): undefined reference to `__ia32_sys_set_robust_list2'
>> ld: ./arch/x86/include/generated/asm/syscalls_32.h:475:(.text+0x8aa): undefined reference to `__ia32_sys_get_robust_list2'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
