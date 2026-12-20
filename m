Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779959;
	b=qzHo9M0IZswjZTYfy/bKtS18//9szodPat8WAx+aYVjfoRC0ySSfNhbNVfp1GNb0yVeC
	 HqZTQxfah4na71uNnCwRspnLapGLtx7+cSWyr2piYwNOG9rMnWIwANkmgPcPgufJ1mRgx
	 4FRWX+tXqmWgQ/4xNL8QzedLrWehHNqdNRIyJ2PnDT/5qyQJEYp3goRKIDA/k4kb5JxRP
	 hkxMEEvhzkUPFUv/SR5/9W2C6oJY7pueTDxTkdrPLi0eKKdTq04FEO6+T/tlUnMPouUcA
	 VZpebPGYaJZ5W7RmZJ6PB0AQQwkrWQZ8NkcyKkBMs3OcBiMAaaS6ope4jwml21PSm/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779959;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YYJx6aEs0hZhU6wKKyxAhg8EgJ5P25tVmWntcrgnWfY=;
	b=iXzgC1tFCRmMcEMEFFn4rMfPsGS7x6TkxK+2LTvBZzmiOdWgzz3NU2Zy4Su+MUikA8lQ
	 I4RfW/qFtKeHiYXnq86/hdXsInSsB8k8jbkIsrkOJjjknmoZ20+kp/wUy3WRDtrmqqD9N
	 7WthYMhVEtTW3QIfx8pKmc3P209Tzsb3SG9c5m6X7ZlhqbtYUTcXfr2MGJo5HEq2MeIj3
	 CnXBPPAcSkFtrec60ZhfoXTtWnImvm1abow4OJtQ0gBPhe94zHB+4S8RBfennXBHUluC5
	 OTlH4X3GiSV5ISMSUe4Xyx5FfsAUSPMC4P0GB4WNyWouPVigr26b6qlPn31dcHVpRaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eSU3EP7g;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B08606A32F
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 15:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eSU3EP7g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797779959; x=1829315959;
  h=date:from:to:cc:subject:message-id;
  bh=u9sUYO4kpzb0h4Z9zhBMK0gk0dOlZMrA63gevOlEnOY=;
  b=eSU3EP7gkmqggBh7xBHZS5bYatoNStPqS7O0POTH+66TmUlBFiCmpYRH
   m4a9Vf2IXvCfDsw5SlwPA8+fCLtW8Gchmw+2OPtG057+TWs9y5ryBhU/X
   Rf+6z7LtQpRhdlyDEeX2sOuugrZ0ZKVBfp63EuAj1ezPbz0APMnrw+ZH2
   D3j9yLRvh9edGn95KgMepDat9NeNBExksrIDi40WGTwDUgwNCaV4olaL4
   MGUHBTfvM1AU8pYNjNHCUtDqBJh6sSSZGVrX8vrUfHACKW2M6FoKT34WY
   BHIiWHiCIcLq4cksnmqXksKRf8uVBJM3AuzM9QFKvT+T5GGmLis+AmX72
   w==;
X-CSE-ConnectionGUID: jHBOK+w5QFWV0FdO1FmfXQ==
X-CSE-MsgGUID: akTlGeZYRL+G+K5OB/APNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="1637812"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="1637812"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 07:19:17 -0800
X-CSE-ConnectionGUID: MFzRlncuTkW3ZCmh6mVcbg==
X-CSE-MsgGUID: LpZXybIaQv2uWgs2CxcAYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18687773"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 20 Dec 2026 07:19:16 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfIgr-0000000007f-1ZP7;
	Sun, 20 Dec 2026 15:19:13 +0000
Date: Sun, 20 Dec 2026 16:19:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/asm-generic/io.h:169:(.text+0xe3): dangerous
 relocation: windowed longcall crosses 1GB boundary; return may fail: *UND*
Message-ID: <20261220161012.zvR3F6ks-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: Manual check reason: "xtensa: dangerous relocation"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Luca Leonardo Scorcia <l.scorcia@gmail.com>
CC: Daniel Lezcano <daniel.lezcano@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   1e61db4fe7c354e8414e0ea90424301678ab0d41
commit: 7a097aba725501c399b5e93d0199aa3a2f6e9c88 clocksource/drivers/timer-mediatek: Convert to OF probing
date:   10 weeks ago
:::::: branch date: 13 hours ago
:::::: commit date: 10 weeks ago
config: xtensa-randconfig-r2111-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220161012.zvR3F6ks-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220161012.zvR3F6ks-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7a097aba7255 ("clocksource/drivers/timer-mediatek: Convert to OF probing")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220161012.zvR3F6ks-lkp@intel.com/

All errors (new ones prefixed by >>):

   `.exit.text' referenced in section `__jump_table' of drivers/rapidio/rio_cm.o: defined in discarded section `.exit.text' of drivers/rapidio/rio_cm.o
   `.exit.text' referenced in section `__jump_table' of drivers/rapidio/rio_cm.o: defined in discarded section `.exit.text' of drivers/rapidio/rio_cm.o
   `.exit.text' referenced in section `__jump_table' of drivers/target/target_core_configfs.o: defined in discarded section `.exit.text' of drivers/target/target_core_configfs.o
   `.exit.text' referenced in section `__jump_table' of drivers/target/target_core_configfs.o: defined in discarded section `.exit.text' of drivers/target/target_core_configfs.o
   `.exit.text' referenced in section `__jump_table' of drivers/usb/gadget/legacy/inode.o: defined in discarded section `.exit.text' of drivers/usb/gadget/legacy/inode.o
   `.exit.text' referenced in section `__jump_table' of drivers/usb/gadget/legacy/inode.o: defined in discarded section `.exit.text' of drivers/usb/gadget/legacy/inode.o
   `.exit.text' referenced in section `__jump_table' of lib/test_dynamic_debug.o: defined in discarded section `.exit.text' of lib/test_dynamic_debug.o
   `.exit.text' referenced in section `__jump_table' of lib/test_dynamic_debug.o: defined in discarded section `.exit.text' of lib/test_dynamic_debug.o
   `.exit.text' referenced in section `__jump_table' of drivers/misc/phantom.o: defined in discarded section `.exit.text' of drivers/misc/phantom.o
   `.exit.text' referenced in section `__jump_table' of drivers/misc/phantom.o: defined in discarded section `.exit.text' of drivers/misc/phantom.o
   `.exit.text' referenced in section `__jump_table' of drivers/media/common/siano/smscoreapi.o: defined in discarded section `.exit.text' of drivers/media/common/siano/smscoreapi.o
   `.exit.text' referenced in section `__jump_table' of drivers/media/common/siano/smscoreapi.o: defined in discarded section `.exit.text' of drivers/media/common/siano/smscoreapi.o
   drivers/clocksource/timer-mediatek.o: in function `__raw_writel':
>> include/asm-generic/io.h:169:(.text+0xe3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: *UND*


vim +169 include/asm-generic/io.h

3f7e212df82ca0 Arnd Bergmann  2009-05-13  164  
35dbc0e020c658 Mike Frysinger 2010-10-18  165  #ifndef __raw_writel
9216efafc52ff9 Thierry Reding 2014-10-01  166  #define __raw_writel __raw_writel
9216efafc52ff9 Thierry Reding 2014-10-01  167  static inline void __raw_writel(u32 value, volatile void __iomem *addr)
3f7e212df82ca0 Arnd Bergmann  2009-05-13  168  {
9216efafc52ff9 Thierry Reding 2014-10-01 @169  	*(volatile u32 __force *)addr = value;
3f7e212df82ca0 Arnd Bergmann  2009-05-13  170  }
35dbc0e020c658 Mike Frysinger 2010-10-18  171  #endif
3f7e212df82ca0 Arnd Bergmann  2009-05-13  172  

:::::: The code at line 169 was first introduced by commit
:::::: 9216efafc52ff99e9351ef60de5fcafc2bc8adb6 asm-generic/io.h: Reconcile I/O accessor overrides

:::::: TO: Thierry Reding <treding@nvidia.com>
:::::: CC: Thierry Reding <treding@nvidia.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
