Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738843;
	b=WOb8iVmUSo8/48x75Q2KNztEGmlN0p5cwXZ4WF1FwapMhyBNY1Poe1uAuYVuP1z5pgmS
	 KgEagxg+qPyNJ096nVQaNmJnZ4MXtoYvmLbmwm9UjYMoBSWu6pSTstnQsPuOiThI43m0E
	 hZVdnAwl7GDCgkR2I62LlFquTA3ytPHnFP74y5jd0zZkr0Vq7y2tvQLUGKVDWwCRNVxgU
	 zVV9ogLsOXP6Zo0TnRAG8vN02TRb19CtHfobsa+ae2P4nWMp8JGxJVHo2A3ldSfSW4qKY
	 tS8humOYsxdqbtzEXY1hil4ncwjSdkOMRoPebZzGby4XfbNH8k6+RSjzykDW0i2Flfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A1oUsHI3x2bkrI0N1SVkrUwn7CluErpwNJ/y0xedg8c=;
	b=nzGnrCAJkUtWXR2AdwkYvSsrPvzFne2xQAP/0rbGKSOZXg8+voDCMkgUUKsLzYp7IB/Z
	 kG95/a+62qZS1olHz92uSkfL/2WVvH2z7AfIsSJaxJEb+9wjD3/gfVt8MoCNPubK2pbg4
	 hfwXl7d1cWOeFvl3LJ15MDc3rttDeXxjYv2wWWuENiPvzBxWdp70jpW4y4Z7x00IDnMVZ
	 MMer7Q/TnIPYYlLK2NUqRHjFRl+n8NrRUShxAVz5VfHabeV35dz5IJqpoRgGmX5d21pt9
	 BzU5brdC7CTYXK1f7JlVvUu+dgbfg9KI/ZdzThlOKjuTU1wKpkbH45ry2VNfRPmYdUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=juqly4Sd;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DB4606A68E
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 14:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01DB4606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=juqly4Sd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796738840; x=1828274840;
  h=date:from:to:cc:subject:message-id;
  bh=aqqVHQBUj5ix9tQCmGXLVpMgAocCKqvPkxNNEu+hkUw=;
  b=juqly4Sdvrl46b+HBKWOU9YIs5LGN6PaFjIlP8vxfhXp6ZftKcjgYzzC
   mSyqnWWnkHsrvvbKd0oyXRCeyHQw9R1d2GH/nI5nJXh7aNAr/ulfR0x8B
   cYyLByZG0oR3wf7sYvqm3DtctWgbEQDUUp3XzTEjhQCC7QDwktF3vSb31
   YibQpy2zwhV8p/iNg8Nl9drMYLuHqmNBpBzf6Kp88Sya/uVPY8q4bUFve
   E+1NfuAz8gM4SUE49wa0p8xxqLRrxVSwuPp9mJuG8Ek1D2izrrqo6ql/l
   7n3+gu1j5+p59Wnoslxsa8sQjbe/PoU4EjwlhZglgrBU2XhZO9Iu3KxHG
   A==;
X-CSE-ConnectionGUID: Rp2Kn8JGR3uuUJ1g3fM1ew==
X-CSE-MsgGUID: R2D7E4uyTvS+jsRlNfvvdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="435344"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="435344"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:07:19 -0800
X-CSE-ConnectionGUID: gnEqmk4TSROYF9JrXNrR7w==
X-CSE-MsgGUID: lUjrWf0nTkKhh8EZBq0x5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15294285"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 08 Dec 2026 06:07:18 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xavqe-0000000002p-1gdz;
	Tue, 08 Dec 2026 14:07:16 +0000
Date: Tue, 08 Dec 2026 15:06:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android-mainline-riscv64 1/1]
 drivers/soc/fsl/qe/gpio.c:43:34: sparse: sparse: incorrect type in assignment
 (different base types)
Message-ID: <20261208145935.JIDwcIK7-lkp@intel.com>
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
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android-mainline-riscv64
head:   3c4e2c4e6905fbf081c03a2c4de2bb4480057cda
commit: 21d055109b2352542ac293872ca9113b42b6c55e [1/1] powerpc: Move CONFIG_QE_GPIO to SoC
:::::: branch date: 14 hours ago
:::::: commit date: 4 months ago
config: arm-randconfig-r2309-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208145935.JIDwcIK7-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208145935.JIDwcIK7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 21d055109b23 ("powerpc: Move CONFIG_QE_GPIO to SoC")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208145935.JIDwcIK7-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/soc/fsl/qe/gpio.c:42:34: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __be32 [usertype] cpdata @@     got unsigned int [usertype] cpdata @@
   drivers/soc/fsl/qe/gpio.c:42:34: sparse:     expected restricted __be32 [usertype] cpdata
   drivers/soc/fsl/qe/gpio.c:42:34: sparse:     got unsigned int [usertype] cpdata
>> drivers/soc/fsl/qe/gpio.c:43:34: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __be32 [usertype] cpdir1 @@     got unsigned int [usertype] __v @@
   drivers/soc/fsl/qe/gpio.c:43:34: sparse:     expected restricted __be32 [usertype] cpdir1
   drivers/soc/fsl/qe/gpio.c:43:34: sparse:     got unsigned int [usertype] __v
>> drivers/soc/fsl/qe/gpio.c:44:34: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __be32 [usertype] cpdir2 @@     got unsigned int [usertype] __v @@
   drivers/soc/fsl/qe/gpio.c:44:34: sparse:     expected restricted __be32 [usertype] cpdir2
   drivers/soc/fsl/qe/gpio.c:44:34: sparse:     got unsigned int [usertype] __v
>> drivers/soc/fsl/qe/gpio.c:45:34: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __be32 [usertype] cppar1 @@     got unsigned int [usertype] __v @@
   drivers/soc/fsl/qe/gpio.c:45:34: sparse:     expected restricted __be32 [usertype] cppar1
   drivers/soc/fsl/qe/gpio.c:45:34: sparse:     got unsigned int [usertype] __v
>> drivers/soc/fsl/qe/gpio.c:46:34: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __be32 [usertype] cppar2 @@     got unsigned int [usertype] __v @@
   drivers/soc/fsl/qe/gpio.c:46:34: sparse:     expected restricted __be32 [usertype] cppar2
   drivers/soc/fsl/qe/gpio.c:46:34: sparse:     got unsigned int [usertype] __v
>> drivers/soc/fsl/qe/gpio.c:47:33: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __be32 [usertype] cpodr @@     got unsigned int [usertype] __v @@
   drivers/soc/fsl/qe/gpio.c:47:33: sparse:     expected restricted __be32 [usertype] cpodr
   drivers/soc/fsl/qe/gpio.c:47:33: sparse:     got unsigned int [usertype] __v
   drivers/soc/fsl/qe/gpio.c:248:17: sparse: sparse: restricted __be32 degrades to integer
   drivers/soc/fsl/qe/gpio.c:250:17: sparse: sparse: restricted __be32 degrades to integer
   drivers/soc/fsl/qe/gpio.c:253:17: sparse: sparse: restricted __be32 degrades to integer
   drivers/soc/fsl/qe/gpio.c:255:17: sparse: sparse: restricted __be32 degrades to integer
   drivers/soc/fsl/qe/gpio.c:259:18: sparse: sparse: restricted __be32 degrades to integer
   drivers/soc/fsl/qe/gpio.c:265:9: sparse: sparse: restricted __be32 degrades to integer
   drivers/soc/fsl/qe/gpio.c:331:9: sparse: sparse: Initializer entry defined twice
   drivers/soc/fsl/qe/gpio.c:334:9: sparse:   also defined here

vim +43 drivers/soc/fsl/qe/gpio.c

32def337aafee0 arch/powerpc/sysdev/qe_lib/gpio.c Anton Vorontsov  2008-05-19  36  
e9713655b29a47 drivers/soc/fsl/qe/gpio.c         Christophe Leroy 2025-09-18  37  static void qe_gpio_save_regs(struct qe_gpio_chip *qe_gc)
32def337aafee0 arch/powerpc/sysdev/qe_lib/gpio.c Anton Vorontsov  2008-05-19  38  {
e9713655b29a47 drivers/soc/fsl/qe/gpio.c         Christophe Leroy 2025-09-18  39  	struct qe_pio_regs __iomem *regs = qe_gc->regs;
32def337aafee0 arch/powerpc/sysdev/qe_lib/gpio.c Anton Vorontsov  2008-05-19  40  
3f39f38ea91dc2 drivers/soc/fsl/qe/gpio.c         Christophe Leroy 2021-03-06  41  	qe_gc->cpdata = ioread32be(&regs->cpdata);
1b9e89046c31fd arch/powerpc/sysdev/qe_lib/gpio.c Anton Vorontsov  2008-12-03  42  	qe_gc->saved_regs.cpdata = qe_gc->cpdata;
3f39f38ea91dc2 drivers/soc/fsl/qe/gpio.c         Christophe Leroy 2021-03-06 @43  	qe_gc->saved_regs.cpdir1 = ioread32be(&regs->cpdir1);
3f39f38ea91dc2 drivers/soc/fsl/qe/gpio.c         Christophe Leroy 2021-03-06 @44  	qe_gc->saved_regs.cpdir2 = ioread32be(&regs->cpdir2);
3f39f38ea91dc2 drivers/soc/fsl/qe/gpio.c         Christophe Leroy 2021-03-06 @45  	qe_gc->saved_regs.cppar1 = ioread32be(&regs->cppar1);
3f39f38ea91dc2 drivers/soc/fsl/qe/gpio.c         Christophe Leroy 2021-03-06 @46  	qe_gc->saved_regs.cppar2 = ioread32be(&regs->cppar2);
3f39f38ea91dc2 drivers/soc/fsl/qe/gpio.c         Christophe Leroy 2021-03-06 @47  	qe_gc->saved_regs.cpodr = ioread32be(&regs->cpodr);
32def337aafee0 arch/powerpc/sysdev/qe_lib/gpio.c Anton Vorontsov  2008-05-19  48  }
32def337aafee0 arch/powerpc/sysdev/qe_lib/gpio.c Anton Vorontsov  2008-05-19  49  

:::::: The code at line 43 was first introduced by commit
:::::: 3f39f38ea91dc2603dcb7dc8a16ee3dbe10bd34b soc: fsl: qe: replace qe_io{read,write}* wrappers by generic io{read,write}*

:::::: TO: Christophe Leroy <christophe.leroy@csgroup.eu>
:::::: CC: Li Yang <leoyang.li@nxp.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
