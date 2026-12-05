Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464565;
	b=nkSgWKV/mUWyZ9/kVR6kTy+VCAyIZOqHT9TLBktr1v2lpRwUciHiBvOAqH0bwLYILzeJ
	 WnJOEXZTKkUvVMZwF4CTk4AiyD+X47npRhXvHUF/ZoEqE6H5MjDb8k4gFU+vWdbkY8krO
	 6y7+ENGcx4+eZjdBBORIfiyS2ixK1lLK6tI4CRZOJyAneT8Mkx1kBgTIX6q5RX8I23d3q
	 z3Sx/1fnnirqUk6x1iJBOH0Clkbu6W3T7qSh14ip96EYuvdH4SaMDCvET9LgRfUMvSk0H
	 49MbkEZD77dRfxDEtdokWJxL+2Ts79YNtU1AOpwuWth6+hH2GSFqC4jHMeB0PJ+wc9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xBBrXBo4lKHM0hb2Xbjs3rdlMUs3z5MVYaTBqijmqF0=;
	b=IcMM0ApOc0oEqiSTWJPQ+DW54q/SAW4ghzGbYL85uY9TkS6TCZFHXxgWgh7Qs6/VbX17
	 +MVecfTR3mEhTciLdfBO47i2AWiKGSFSrN1f5IvbYdTkuUCB6Ja1qPIkUOxpse8MOyijo
	 o3nZksj2yu9w8miWPIruTno6RkG00YBxezE3quwUFJ+Tn0RV7W30P+Om6wEFAl/Gxosc9
	 PvN3Up+/kbFASgPT4N1P/pOCDzTBBniqXXX+b71D35hrg2bOu8FDOmyy4UlKVWir7XUNz
	 Ylz4oqDY1ordRIQB4UZA9jg1t6SRs2ZInaB0SGAfa00gLUENpZsUMDUNvviJiXcoaPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KKjtHt1S;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F79B606A330
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F79B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KKjtHt1S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464565; x=1828000565;
  h=date:from:to:cc:subject:message-id;
  bh=xBBrXBo4lKHM0hb2Xbjs3rdlMUs3z5MVYaTBqijmqF0=;
  b=KKjtHt1SsS5f4DY5WxH4XFxVBlgcpT5ekK5ai8w3ZBRsHd9NhZLWq5xP
   5fGCwZeBDZRzgW1cBiawU+Bbqpe2wdJltK4AUSt/NK8vSGIXrnhCNQ5Sa
   brESckt0rlA68sP6r03qD7nY5S27okHDPzb7GtFyNkOQ6woXkxEIpdfBs
   0WEGCjNaRvgfmavp4vWqcp3O9W5QfDHGtOJqmolWq8FeEGMhJLyZJsq7s
   8nVfodMOJPHG+0EvApUITouPFQu/yuBiuk1eerIBxEh8tD+hFPNKw/TqA
   FxydFxXzhvYjiOszCad+7AZ01Rr0iAoH3pyFDZ/aX0xP7VYu6/L1nAKpd
   w==;
X-CSE-ConnectionGUID: Ik+J6bkVTUK+c7/qQCX0aw==
X-CSE-MsgGUID: ZqT7YKdNRXGj/1DzhQXGuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442071"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442071"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: mlhm9bYpQ2KKP0jw693WIg==
X-CSE-MsgGUID: o2RmOFoXTcS+lknBuWpsGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292238"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m3V-32Qj;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 05 Dec 2026 17:55:44 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: arch/s390/include/asm/sae.h:17:10: fatal error:
 'asm/insn-common-asm-emit.h' file not found
Message-ID: <20261205114616.tSa0Znff-lkp@intel.com>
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
:::::: Manual check reason: "bisect to a FBC not belonging to original linux-review patches: branch: linux-review/Andreas-Grapentin/s390-sae-Prepare-handling-host-interrupts-during-SAE-execution/20261204-130913, commit: 8d179c930eedafe53ca8ec3df46ce473480bd519"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
TO: Steffen Eiden <seiden@linux.ibm.com>
CC: 0day robot <lkp@intel.com>
CC: Andreas Grapentin <gra@linux.ibm.com>

tree:   https://github.com/intel-lab-lkp/linux/commits/Andreas-Grapentin/s390-sae-Prepare-handling-host-interrupts-during-SAE-execution/20261204-130913
head:   83316086b781e627ff1ab402c9f79d59947a3aa8
commit: 8d179c930eedafe53ca8ec3df46ce473480bd519 KVM: s390: arm64: Query Available Arm features
date:   14 hours ago
:::::: branch date: 14 hours ago
:::::: commit date: 14 hours ago
config: s390-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205114616.tSa0Znff-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205114616.tSa0Znff-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205114616.tSa0Znff-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/s390/kernel/aef.c:9:
>> arch/s390/include/asm/sae.h:17:10: fatal error: 'asm/insn-common-asm-emit.h' file not found
      17 | #include <asm/insn-common-asm-emit.h>
         |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +17 arch/s390/include/asm/sae.h

84f1f7fb3eec0d Steffen Eiden 2026-04-02  13  
84f1f7fb3eec0d Steffen Eiden 2026-04-02  14  #include <linux/io.h>
8d179c930eedaf Steffen Eiden 2026-04-15  15  #include <asm/extable.h>
84f1f7fb3eec0d Steffen Eiden 2026-04-02  16  #include <asm/kvm_host_arm64_types.h>
c76dd72f056602 Steffen Eiden 2026-04-15 @17  #include <asm/insn-common-asm-emit.h>
c76dd72f056602 Steffen Eiden 2026-04-15  18  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
