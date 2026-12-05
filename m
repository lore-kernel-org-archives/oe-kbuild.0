Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464502;
	b=2RMGOLPrXcXNUb+COFimyb3GYCW1uOkpcR+ABqSqOykKSX8SyLEVIaoB59dbmq+H1vZT
	 48kBA9L09emlAIjXxvWxwztBzJFSarVDSQHZpTeeEjOXDYaW++69DrPSq3AD4glDuOENk
	 dzRZ9+V46N21Sh+1Vrnd1G3Tsj7NJjSZJJpb6sFKtIBvcZ2Fusfyxt1CAyvXx2OwA3zhU
	 CkM3BtCIVolMMPvx26rIpeRKTbAeey8amxucOlNR9vaAXmlgyPN9pxb45b+GDZHLbqa27
	 TlD7L89KWebSUs37FLpboapJaDLG8QY04jykXmrKKiLXOWMDXNwCDtL7CKzzeDEwR7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4yoysxtqmpqiY8pLp54MFLXkbzt/6SXbGdvExr/IKpE=;
	b=vA/gUKxTPEGw568BMJGwJuwWMN3IKeME6RMv1kvhAwVuu+3DK82BKn1SW8lCsg4/GWMe
	 8N8Yfq9CfTyxMcI4I8C/ElKSnOk3Tzt0TDMH0UkFtqtDvYEqZt1TLXV0/upljEPtidOFq
	 dzVtCum5JpCosecwb4lil4eZ6XQdQP30phyEmBM7MU6ab7Yvnixc75VxSJVXVlRDkG0b5
	 c4yyxJkA6SH5oP2NSqCy7aZjvQTtsHfZ5j5tB1olzw4ixgLTN2JVAztFCXtzjRUI9ZL5P
	 gZ6uJDj5yP4XGwISHsRGjJfCwaQgCcPn6dnpspQu7/dDbI8NzmxI2GW5ZPliFNYfWfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AEhh99Gm;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84B6606A335
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D84B6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AEhh99Gm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464502; x=1828000502;
  h=date:from:to:cc:subject:message-id;
  bh=4yoysxtqmpqiY8pLp54MFLXkbzt/6SXbGdvExr/IKpE=;
  b=AEhh99GmibuJI13a14afTQXgXmKem4jPVtLX+LVlfVrEw56L87nE+En1
   ypaNerRFmr6ugEw/tmw/Jo2oRfgeN9DIf04+e30zuUJFfDzzwJh/k23g2
   BbMtXAR+GduNpeQuHr7PpCL5V2ML8QZ0l+5sWnDat9KBMwL3TPMleVFAF
   nQXvS5Etvm8lXeQ3WATr28Lgb0hqbs4gDki7mrqSzzZO96bQzJ/vbcCcG
   8hzXtJVoWyXyjIcDn0BJDEX5vT9R0PQHOyW8pcMss8bvdyooLKpcYovGG
   CwECusEOsidefOUtR0cAFaJfNmJXFjzpHT6NCK9YQ08QJjum/Dt9reOJq
   g==;
X-CSE-ConnectionGUID: 0NP1DDCQQ3aUsKnFMk8BnQ==
X-CSE-MsgGUID: wRPwYz4cT0CcsM1dsu9m+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5378790"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5378790"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:55:00 -0800
X-CSE-ConnectionGUID: jg2gYRz8Qba/KDqUQoGZxw==
X-CSE-MsgGUID: sVI2btw7Q3Cs5GiG3sceuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14700268"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 05 Dec 2026 01:54:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmTo-00000001m13-2g2S;
	Sat, 05 Dec 2026 09:54:56 +0000
Date: Sat, 05 Dec 2026 17:54:55 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [ardb:single-pass-kallsyms 9/9] s390-linux-ld: warning:
 orphan section `.kallsyms_offsets.text' from
 `arch/s390/boot/stackprotector.o' being placed in section
 `.kallsyms_offsets.text'
Message-ID: <20261204201400.g78yGGJr-lkp@intel.com>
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
TO: Ard Biesheuvel <ardb@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git single-pass-kallsyms
head:   02d3ccd09ab6cdb8028b42a5a3d8d58161fbe3e4
commit: 02d3ccd09ab6cdb8028b42a5a3d8d58161fbe3e4 [9/9] kallsyms: Generate the tables from the objects of vmlinux
:::::: branch date: 25 hours ago
:::::: commit date: 25 hours ago
config: s390-alldefconfig (https://download.01.org/0day-ci/archive/20261204/20261204201400.g78yGGJr-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204201400.g78yGGJr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204201400.g78yGGJr-lkp@intel.com/

All warnings (new ones prefixed by >>):

   s390-linux-ld: warning: orphan section `.kallsyms_offsets.head.text' from `arch/s390/boot/head.o' being placed in section `.kallsyms_offsets.head.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/als.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/startup.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/physmem_info.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_parm.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_report.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/vmem.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.noinstr.text' from `arch/s390/boot/string.o' being placed in section `.kallsyms_offsets.noinstr.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/string.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.init.text' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.init.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/sclp_early_core.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/ipl_vmparm.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/cmdline.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/pgm_check.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/alternative.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/uv.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/printk.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/trampoline.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/kaslr.o' being placed in section `.kallsyms_offsets.text'
   s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/decompressor.o' being placed in section `.kallsyms_offsets.text'
>> s390-linux-ld: warning: orphan section `.kallsyms_offsets.text' from `arch/s390/boot/stackprotector.o' being placed in section `.kallsyms_offsets.text'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
