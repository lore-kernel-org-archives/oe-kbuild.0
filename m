Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464565;
	b=TULHGKIL3cfn4FeHnRECKZlru+jn6egcYWUq9D6unGSSdUM2sV6Cjnm5ZkrjktlYpHlx
	 Retwpp895rqJ96NltMwnF6w6I/MmcUM+yqwsTG1rx233oF+/G9ev1vIrk9F8VWDn4bhrc
	 RFumj0K2sWs/sDORhfasCf31i4z86rekufYpvwovm4yb8Q191BHhu9XIPMieWQalYn6rG
	 HtVxrJVN7UoKvrHIW1FBXBpcjxHBqGIbeePTEDRV+stbUrtczv1fv0yXkfWeHBMsksqy6
	 kbhBsEG6FZkbLtUk0rrI8jIMOg+D+40wPpLX/h8HggefcZYverNQKhl/sV7s63ri/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rL4QZFQWMGc+NoaLjvRXTr+dJTv2OLHoL+xNay9HaWw=;
	b=BS6G4WofhSpmDRYA8xCNCjWgrOx83hbredh4JI1BES7j76e3yosmMt1dvJiWYJuSmkvQ
	 q/oS9kJEarExc2WvFmA8teYa+Vcw1ueMsRT0ScWATDMBVgTyEHDVPwhebw+iTU/9j+c1z
	 JM9aE5z81gf4xrvCm94G1robuKlUP94V1JCVWS4khvOWSRWj/X4Ro2goMctgXeSiAAsb7
	 0RVDnaAiNU6BMcin1JyF1YLTwBM7IJzklILDTApofVzP3ALVEd3oju131AOGsc8+EWy63
	 qV/Citz3A29Yeu1sS/BNeYFN78q6+7R8vhq+fAwnVlV0PH75LoOybOS6TbzymmNRXLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nw3b4pGG;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8993960A2602
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8993960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nw3b4pGG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464565; x=1828000565;
  h=date:from:to:cc:subject:message-id;
  bh=rL4QZFQWMGc+NoaLjvRXTr+dJTv2OLHoL+xNay9HaWw=;
  b=Nw3b4pGGDn6bpDshgodySjY9PUj0u0vCa/pF2fvKm4bkWG2wG9PK4Fmp
   AKwp9i7oZsWUFDZQUcaXkR7itSAzUA2IEyTpARKNBT9NwmK4a2hRwzLCZ
   x6EwhcaoMpGalPISTtf0+zCnUEcqtQ4fO5jCffq6nm+SbC8H6j0m7tyo2
   VT0MuCThpv9V3/zgvzjLuc9MYog/8e6jCeNp6C92b+FQNoT2E+YD7x1rr
   KjB/7mwuY/XMhn83Ja09i5aEGuAMTRKE7i9XRd3Ld9Lu0X9M/KhgzqWVP
   g72yw7TbkZFS3ZhDWTG5Db2/9o7oixcYRu+SWlfZPMZikYElkwqo7IuaK
   g==;
X-CSE-ConnectionGUID: fqtysypJSyGarfk/ezHnnQ==
X-CSE-MsgGUID: UgxT0zT6QKy0V7kLE3ld6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442069"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442069"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: GSreeLvlQUurwyRDL72OsA==
X-CSE-MsgGUID: 0lo9xs52Q7+ttA8x7lypzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292234"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m3T-2xCs;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 05 Dec 2026 17:55:56 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: arch/s390/include/asm/sae.h:16:10: fatal error:
 asm/insn-common-asm-emit.h: No such file or directory
Message-ID: <20261205143339.aAEb3JCm-lkp@intel.com>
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
:::::: Manual check reason: "bisect to a FBC not belonging to original linux-review patches: branch: linux-review/Andreas-Grapentin/s390-sae-Prepare-handling-host-interrupts-during-SAE-execution/20261204-130913, commit: c76dd72f0566028c67ef00b0ec126b78e1ce6714"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Steffen Eiden <seiden@linux.ibm.com>
CC: 0day robot <lkp@intel.com>
CC: Andreas Grapentin <gra@linux.ibm.com>

tree:   https://github.com/intel-lab-lkp/linux/commits/Andreas-Grapentin/s390-sae-Prepare-handling-host-interrupts-during-SAE-execution/20261204-130913
head:   83316086b781e627ff1ab402c9f79d59947a3aa8
commit: c76dd72f0566028c67ef00b0ec126b78e1ce6714 s390: Read/write ARM system registers
date:   17 hours ago
:::::: branch date: 17 hours ago
:::::: commit date: 17 hours ago
config: s390-randconfig-1001-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205143339.aAEb3JCm-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205143339.aAEb3JCm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205143339.aAEb3JCm-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/s390/include/asm/kvm_host_arm64.h:16,
                    from arch/s390/include/asm/kvm_host.h:7,
                    from include/linux/kvm_host.h:45,
                    from arch/s390/kvm/arm64/reset.c:3:
>> arch/s390/include/asm/sae.h:16:10: fatal error: asm/insn-common-asm-emit.h: No such file or directory
    #include <asm/insn-common-asm-emit.h>
             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   compilation terminated.


vim +16 arch/s390/include/asm/sae.h

84f1f7fb3eec0d Steffen Eiden 2026-04-02  13  
84f1f7fb3eec0d Steffen Eiden 2026-04-02  14  #include <linux/io.h>
84f1f7fb3eec0d Steffen Eiden 2026-04-02  15  #include <asm/kvm_host_arm64_types.h>
c76dd72f056602 Steffen Eiden 2026-04-15 @16  #include <asm/insn-common-asm-emit.h>
c76dd72f056602 Steffen Eiden 2026-04-15  17  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
