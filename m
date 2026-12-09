Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791655;
	b=VgzUuN9YRRfJQ40wJLJrYEr7jsrERCRDASANSaBKAoGJ+HzKe46WVplJw0yswunycMyT
	 oAhDkAW/OGwgQmUBA+qsLbb/yVlByv/jK5biEj7DdONChLI29dTrq2YrmLzbIVN1VuJin
	 0nQ9J/3lun8eqlLhP2s0D6Av8+pVevCoRACXOdwgRC4RfB7HcY1xkCJUno3WrAKWWj8Ct
	 H3Rf32TAKDVerLXxGeWZ1D+ZxXskzujut4gv0XqKI0OXQYGk9d4q7wc6t23O0C8vYBHE4
	 5YkTe5K4+FUvGOJXC1UUgRNjj2+L8j4DQdKNcgJ6EX9l9XYywFWlUps2msGgnlImzVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791655;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2gWNNkOo7ivUwMGm0ZvBYS2GD5br6TyJcCpxTPQ0GlE=;
	b=OlyVbkFk523YhgGZvn/DATyxoy6ioxyXpKDrBoqT8xPRBo2XI89rnazPGSCI8cxDarY3
	 tAJN3IA4eHzhyS9xs1QjqNeXNR0AQ1E6jIrA9b/B4lqSvPPUAfm4BJJtIgrS+aGubJZD8
	 uwGnzhKCKAh7EQzDNR0Yyt14hCGzUvaGEFbllREx9QvQPXg4YLmTyoCr1JLEDQDW+lCQQ
	 SGQTaK+UH5+dG26gxzAmd1ZM2MExGCmce0U34Lv/KIJo5WtmnfPMY+35XckF9YwopurKr
	 pwJMxUTg4/8bGxhYwZuvLllgvKs3rIckcNNmiFrl4NyEDpdjG2oDSRsdF/2r76YbcXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIDI2Q3G;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4D9606A31D
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 04:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIDI2Q3G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796791654; x=1828327654;
  h=date:from:to:cc:subject:message-id;
  bh=2gWNNkOo7ivUwMGm0ZvBYS2GD5br6TyJcCpxTPQ0GlE=;
  b=NIDI2Q3GmoJE+MkmQKOZ5xWL2GRRYwl/vFp/81hyc/yTQR56QBUmvaZh
   wHnnGwNkLRW2jD/BC+s1pYNv/Gfe6LTWc/1TsMdCQRYOP6OJUN7NgyHmb
   f1hstaWqJQrhu+jm/iooOXrrqAEt3ZanOaxkkL2YhJBUzkMI1GxzlCw4b
   oaIf2vdxL9Tq9rHUh5qBK8vOY+YcfeJXLAQPoE8T7+S1HkpRnv+sVTzgh
   5nY3RaTWYr+1CQU9sJaz5gZ/v3tIc9QfNwBm6dukMnLyohGkAfU8fT78c
   lUOf2OpA1jsdjYRiaW/sUPFSXDs5PLrCpt+Ki5Wda0s1h4fRAvf9v8cq6
   A==;
X-CSE-ConnectionGUID: 2IQgi0JtSsOY9gQgcWhPFg==
X-CSE-MsgGUID: xg6upBzWSTGHyCyIDauTFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5730661"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5730661"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:47:34 -0800
X-CSE-ConnectionGUID: sgr3Of3DTsqoL+XoW/1Crg==
X-CSE-MsgGUID: Mk8+Ws6wSR+twSUBCSOoGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15669557"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 08 Dec 2026 20:47:33 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb9aV-000000001BD-1vDu;
	Wed, 09 Dec 2026 04:47:31 +0000
Date: Wed, 09 Dec 2026 05:47:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [chrome-os:chromeos-5.4 37/37] make[3]: *** No rule to make
 target 'libbpf.a'.  Stop.
Message-ID: <20261209054522.6vLLQ89z-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "low confidence bisect report"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://chromium.googlesource.com/chromiumos/third_party/kernel chromeos-5.4
head:   f153eb0ad2b2d52b911a72f49ca62c56a72dddad
commit: e9c809ddbf9b90cdd5631b0014146ba77e965056 [37/37] BACKPORT: tools build: Correct bpf fixdep dependencies
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: x86_64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261209/20261209054522.6vLLQ89z-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209054522.6vLLQ89z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209054522.6vLLQ89z-lkp@intel.com/

All errors (new ones prefixed by >>):

   Warning: Kernel ABI header at 'tools/include/uapi/linux/const.h' differs from latest version at 'include/uapi/linux/const.h'
   Warning: Kernel ABI header at 'tools/include/uapi/drm/drm.h' differs from latest version at 'include/uapi/drm/drm.h'
   Warning: Kernel ABI header at 'tools/include/uapi/drm/i915_drm.h' differs from latest version at 'include/uapi/drm/i915_drm.h'
   Warning: Kernel ABI header at 'tools/include/uapi/linux/fcntl.h' differs from latest version at 'include/uapi/linux/fcntl.h'
   Warning: Kernel ABI header at 'tools/include/uapi/linux/fscrypt.h' differs from latest version at 'include/uapi/linux/fscrypt.h'
   Warning: Kernel ABI header at 'tools/include/uapi/linux/kvm.h' differs from latest version at 'include/uapi/linux/kvm.h'
   Warning: Kernel ABI header at 'tools/include/uapi/linux/in.h' differs from latest version at 'include/uapi/linux/in.h'
   Warning: Kernel ABI header at 'tools/include/uapi/linux/mount.h' differs from latest version at 'include/uapi/linux/mount.h'
   Warning: Kernel ABI header at 'tools/include/uapi/linux/perf_event.h' differs from latest version at 'include/uapi/linux/perf_event.h'
   Warning: Kernel ABI header at 'tools/include/uapi/linux/prctl.h' differs from latest version at 'include/uapi/linux/prctl.h'
   Warning: Kernel ABI header at 'tools/include/uapi/linux/sched.h' differs from latest version at 'include/uapi/linux/sched.h'
   Warning: Kernel ABI header at 'tools/include/uapi/sound/asound.h' differs from latest version at 'include/uapi/sound/asound.h'
   Warning: Kernel ABI header at 'tools/include/linux/bits.h' differs from latest version at 'include/linux/bits.h'
   Warning: Kernel ABI header at 'tools/include/linux/const.h' differs from latest version at 'include/linux/const.h'
   Warning: Kernel ABI header at 'tools/arch/x86/include/asm/disabled-features.h' differs from latest version at 'arch/x86/include/asm/disabled-features.h'
   Warning: Kernel ABI header at 'tools/arch/x86/include/asm/required-features.h' differs from latest version at 'arch/x86/include/asm/required-features.h'
   Warning: Kernel ABI header at 'tools/arch/x86/include/asm/cpufeatures.h' differs from latest version at 'arch/x86/include/asm/cpufeatures.h'
   Warning: Kernel ABI header at 'tools/arch/x86/include/uapi/asm/unistd.h' differs from latest version at 'arch/x86/include/uapi/asm/unistd.h'
   Warning: Kernel ABI header at 'tools/arch/arm/include/uapi/asm/kvm.h' differs from latest version at 'arch/arm/include/uapi/asm/kvm.h'
   Warning: Kernel ABI header at 'tools/arch/arm64/include/uapi/asm/kvm.h' differs from latest version at 'arch/arm64/include/uapi/asm/kvm.h'
   Warning: Kernel ABI header at 'tools/arch/powerpc/include/uapi/asm/errno.h' differs from latest version at 'arch/powerpc/include/uapi/asm/errno.h'
   Warning: Kernel ABI header at 'tools/include/linux/coresight-pmu.h' differs from latest version at 'include/linux/coresight-pmu.h'
   Warning: Kernel ABI header at 'tools/arch/x86/lib/memcpy_64.S' differs from latest version at 'arch/x86/lib/memcpy_64.S'
   Warning: Kernel ABI header at 'tools/arch/x86/lib/memset_64.S' differs from latest version at 'arch/x86/lib/memset_64.S'
   Warning: Kernel ABI header at 'tools/include/uapi/linux/mman.h' differs from latest version at 'include/uapi/linux/mman.h'
   sh: 1: command: Illegal option -c
   Makefile.config:552: No libunwind found. Please install libunwind-dev[el] >= 1.1 and/or set LIBUNWIND_DIR
   Makefile.config:677: GTK2 not found, disables GTK2 support. Please install gtk2-devel or libgtk2.0-dev
   Makefile.config:734: No python interpreter was found: disables Python support - please install python-devel/python-dev
>> make[3]: *** No rule to make target 'libbpf.a'.  Stop.
   make[2]: *** [Makefile.perf:753: tools/lib/bpf/libbpf.a] Error 2
   make[2]: *** Waiting for unfinished jobs....
     PERF_VERSION = 5.4.302.ge9c809ddbf9b
   make[1]: *** [Makefile.perf:217: sub-make] Error 2

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
