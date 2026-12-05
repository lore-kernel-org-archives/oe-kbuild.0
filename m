Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479759;
	b=WNpvpZiyyd4VJ9yN3wpC/nFAZFW1uK698RDW//+0Y0S/jwbyxfyyqh83wYBU9pe1Q/qq
	 5DMUl+ECYhkFv3XdSuAZb2VuuWv8IwLx3V/I7STvjkuNzLzDxHA5G/idGkNI5u+SNsYPz
	 +K75ixbivZ/xRpxdxy300nff93mMzp6bgWSykmKoFVMq4OnDwhKb01ELbDMvA9TS7moZY
	 NkHkKuDwQLkYwLhp7mJJVFJoK9UFfc0Xx/9+Z2DSWnuxPD3ADgdApVd6WdZNWOmBY746O
	 iEiYuOi16noF8vm3/6CYOQNepJGMdGwDFSD4PXyjBBKbewrLadn73mQv/hRWLYrw23A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479759;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=eR9Cl6T66RDPmxl/afM+osvW871PTrdFFbelFMxShLg=;
	b=Tdnb9u3wKEq6Gwxj7pg5wCyiua+1wHGaNuoNPsEmzcDbQthbsIj/uehIFkqnDL3MtDcr
	 gnXnektz0WmMwrhh49dF1zfDHHZqTact0cNd+k2ozruDItVwP4y3vR+3DbO9rSliiUz1B
	 24QN7VQUJE1Hbm/MXvd79tyEvG9snZ4Zqod61Zu1Sqiu2mPGi3PszuBkfVt1QT/YSuuyI
	 JtLxQf3aAmpjc01WyH1XzUHsUtk8kESzLTZ/biyU/NQLNQ2y3p2loeZEhYfn8GdehEeJ3
	 Gq1Ew5g6KnlF6aVdg6taHXEDXD5i8baFtORwii00aFUaUuc/WXsWA0mhNjzHrOGUang==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yx7ptfx4;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0CE606A322
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 14:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yx7ptfx4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796479758; x=1828015758;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=eR9Cl6T66RDPmxl/afM+osvW871PTrdFFbelFMxShLg=;
  b=Yx7ptfx4me7dk1IPoZvS/QTUquOHyBYGrKy6hm0Y9aY8bGGDPURrjKbE
   eI/msDX786Cs+0WFacT0JZmrIoE4DiUNODDHOl9DB+eyYWzLgWn/YhcPc
   vJjulB/WCxlN3Ak8WnfMtk2dkX5Je5Ls92ly9c6wsKVnWKO/Z0CNqiPDc
   bU/4i7rm4RjmNkbILVodCpIctK3VIpsvNL0Sm3DnS87Lzfr7xsNLp/R+8
   mRYrdIrqRVjyGmejavVYb3Pvt9NOp7dEO5nqpEZlc34sX+t9HMi2L6Yrn
   Nlm10OQWySG1Mff/4F5VI33hucKIjbP1nqd4DUFRcwch1wuTVnm4QwEtj
   Q==;
X-CSE-ConnectionGUID: UFI4y8AATSG1SFXRseRJQQ==
X-CSE-MsgGUID: YZ2SDBbsTm2egPKqWMJxlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5521772"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5521772"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 06:09:17 -0800
X-CSE-ConnectionGUID: MjDKkDCGRSqTJZCK8QPTJw==
X-CSE-MsgGUID: mR6hE7vyR6KvkupJ0n9Wmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14119047"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 05 Dec 2026 06:09:15 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZqRt-00000001mO9-2OT6;
	Sat, 05 Dec 2026 14:09:13 +0000
Date: Sat, 5 Dec 2026 22:08:18 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
Message-ID: <20261205215857.VCebxTZy-lkp@intel.com>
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
:::::: branch date: 22 hours ago
:::::: commit date: 22 hours ago
config: x86_64-buildonly-randconfig-1005-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205215857.VCebxTZy-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205215857.VCebxTZy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205215857.VCebxTZy-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: arch/x86/entry/syscall_64.o: in function `x64_sys_call':
>> ./arch/x86/include/generated/asm/syscalls_64.h:474:(.text+0x74c): undefined reference to `__x64_sys_set_robust_list2'
   ld: arch/x86/entry/syscall_64.o: in function `x32_sys_call':
>> ./arch/x86/include/generated/asm/syscalls_x32.h:474:(.text+0xe18): undefined reference to `__x64_sys_set_robust_list2'
>> ld: arch/x86/entry/syscall_64.o:(.rodata+0x2ea8): undefined reference to `__x64_sys_set_robust_list2'
   ld: arch/x86/entry/syscall_32.o: in function `ia32_sys_call':
>> ./arch/x86/include/generated/asm/syscalls_32.h:474:(.text+0x8a5): undefined reference to `__ia32_sys_set_robust_list2'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
