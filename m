Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032980;
	b=BWEgg3b1vpxysBWvpXdt3TMnXQKEZzsgFLUwVpoRyF/JsyPjO35HqLyj+uNP/yKPNUVq
	 fESi9FNnvzKsgzGboKpW2ZypJ3jnEilq9em7C2mjFyXs0W6bRvBxksjA3EOniC/utm/ya
	 3rVktCFM08N+2Go1zgY9MprBFwOFWH/n85u9q9nGDoWW5IOvYCUYgpG5gkTkowD/TsaQc
	 uViYtKRoK2U81erz0IjlZKJb3vOKRgNky6mwIhqbJWsXmycgZd9Bh4ILSloWrmD22keZZ
	 JZBk2BnjEaoA5NIcqcCj5PGG+zd6JQiPhSik/2VDHql64y1JM603/B3QNdCGwl5NJqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032980;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=spUZQA2iNmgLoFtvU33mjy2G1M/OqXg1imgWKtjd/vY=;
	b=ngGM3gKk1L9cV1Il+C7q+64GTbs3a6aYvX694hQn7fh13QtAPp39dRJaUGe7o9ejJEsy
	 on+Qvr6fQc7wn0gkEzNfnN9RHOBwVj9AgHkFiA91Nls96+4yDx/LLFlElDniVJaiAjvCn
	 5XArDgqotTtmc5qojb7LOikrkGd/LUvdemsDIke0I0bK0+sahuUUkzFCJqABbtPY8u57+
	 K7fLSrHVlg0Z6om62oVtIUIRk9nkn+jaPfLac1sn3hHeMUtbB9zQvBJJ5JobFdCtG4VSG
	 I9bqFu+OhBOUMbWqhmLIPYWfTE6ga1LcTd6+IjA/ml8WMYXgJnx44SRm8Jf+Hj5qEXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nl/msBhO";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058D0606A331
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 10:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058D0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nl/msBhO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796032980; x=1827568980;
  h=date:from:to:cc:subject:message-id;
  bh=spUZQA2iNmgLoFtvU33mjy2G1M/OqXg1imgWKtjd/vY=;
  b=nl/msBhOC/DldHhdxFyyjCO9rHQJHS1bG65mipY4mqOjFL6RjPTQVh2X
   /4o+TL4OmiMgTqHfz5rkXv3ltXShesBNEXVvYi8NzNeHRagt4+rUdu9xb
   MQx0EyrBUGcFn4/Cd/rRU5dFE8y2uNpCaFb8pWqs/iy6vEaOi4sF7JlJ2
   6cN7ioBWRjhDCbp+onuMC7VtlFcU480qHxWGGU0U9tfoEXDkhEuOaBYZq
   5lwLZqyyjRFzCPee5fioD272u1RUxF8ESg0DPDFzLV8hS4frYPdBO6jn4
   BDdzb1Qf9uWnaaJSQnR4SPPN2I69u+2k/XBK83FmsWA6YVFTI509m21IE
   Q==;
X-CSE-ConnectionGUID: bWNaKx48TjOO6DEtjTMJ4Q==
X-CSE-MsgGUID: NhlCmFVJRdynYFX8itNrsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4772468"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4772468"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 02:02:05 -0800
X-CSE-ConnectionGUID: C+akkEuoRwuZZoDBmQ5QiA==
X-CSE-MsgGUID: GFAfvt1nRfG1Q6gauv1ROw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12928125"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 30 Nov 2026 02:02:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXyCw-000000001L4-0Ljo;
	Mon, 30 Nov 2026 10:02:02 +0000
Date: Mon, 30 Nov 2026 11:01:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [asahilinux:bits/240-isp 104/104]
 arch/powerpc/include/asm/io.h:697:29: error: implicit declaration of function
 'readq'; did you mean 'readl'?
Message-ID: <20261130105646.QfOkUXkQ-lkp@intel.com>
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
TO: Sofus Forstreuter <sofus.c@icloud.com>
CC: Janne Grunau <j@jannau.net>

tree:   https://github.com/AsahiLinux/linux bits/240-isp
head:   a8d695c590dce32e51a585ee96711819849e01be
commit: a8d695c590dce32e51a585ee96711819849e01be [104/104] media: apple: msr: add piodma
:::::: branch date: 19 hours ago
:::::: commit date: 19 hours ago
config: powerpc-randconfig-r2311-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130105646.QfOkUXkQ-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130105646.QfOkUXkQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130105646.QfOkUXkQ-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/io.h:12,
                    from include/linux/irq.h:20,
                    from arch/powerpc/include/asm/hardirq.h:6,
                    from include/linux/hardirq.h:11,
                    from include/linux/interrupt.h:11,
                    from drivers/media/platform/apple/msr/piodma.c:9:
   drivers/media/platform/apple/msr/piodma.c: In function 'dbg_registers':
>> arch/powerpc/include/asm/io.h:697:29: error: implicit declaration of function 'readq'; did you mean 'readl'? [-Werror=implicit-function-declaration]
    #define readq_relaxed(addr) readq(addr)
                                ^~~~~
   include/linux/printk.h:483:19: note: in expansion of macro 'readq_relaxed'
      _p_func(_fmt, ##__VA_ARGS__);    \
                      ^~~~~~~~~~~
   include/linux/printk.h:511:26: note: in expansion of macro 'printk_index_wrap'
    #define printk(fmt, ...) printk_index_wrap(_printk, fmt, ##__VA_ARGS__)
                             ^~~~~~~~~~~~~~~~~
   include/linux/printk.h:584:2: note: in expansion of macro 'printk'
     printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
     ^~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:3: note: in expansion of macro 'pr_info'
      pr_info("piodma: " fmt, ##args); \
      ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c:141:2: note: in expansion of macro 'pio_dbg'
     pio_dbg(2, "MEM_RD_ADDR: %#llx\n",
     ^~~~~~~
   In file included from include/asm-generic/bug.h:31,
                    from arch/powerpc/include/asm/bug.h:116,
                    from include/linux/bug.h:5,
                    from include/linux/thread_info.h:13,
                    from arch/powerpc/include/asm/processor.h:41,
                    from include/linux/sched.h:13,
                    from include/linux/ratelimit.h:6,
                    from drivers/media/platform/apple/msr/piodma.c:8:
   include/linux/kern_levels.h:5:18: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 2 has type 'int' [-Wformat=]
    #define KERN_SOH "\001"  /* ASCII Start Of Header */
                     ^~~~~~
   include/linux/printk.h:483:11: note: in definition of macro 'printk_index_wrap'
      _p_func(_fmt, ##__VA_ARGS__);    \
              ^~~~
   include/linux/printk.h:584:2: note: in expansion of macro 'printk'
     printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
     ^~~~~~
   include/linux/kern_levels.h:14:19: note: in expansion of macro 'KERN_SOH'
    #define KERN_INFO KERN_SOH "6" /* informational */
                      ^~~~~~~~
   include/linux/printk.h:584:9: note: in expansion of macro 'KERN_INFO'
     printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
            ^~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:3: note: in expansion of macro 'pr_info'
      pr_info("piodma: " fmt, ##args); \
      ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c:141:2: note: in expansion of macro 'pio_dbg'
     pio_dbg(2, "MEM_RD_ADDR: %#llx\n",
     ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c:141:31: note: format string is defined here
     pio_dbg(2, "MEM_RD_ADDR: %#llx\n",
                              ~~~~^
                              %#x
   In file included from include/asm-generic/bug.h:31,
                    from arch/powerpc/include/asm/bug.h:116,
                    from include/linux/bug.h:5,
                    from include/linux/thread_info.h:13,
                    from arch/powerpc/include/asm/processor.h:41,
                    from include/linux/sched.h:13,
                    from include/linux/ratelimit.h:6,
                    from drivers/media/platform/apple/msr/piodma.c:8:
   include/linux/kern_levels.h:5:18: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 2 has type 'int' [-Wformat=]
    #define KERN_SOH "\001"  /* ASCII Start Of Header */
                     ^~~~~~
   include/linux/printk.h:483:11: note: in definition of macro 'printk_index_wrap'
      _p_func(_fmt, ##__VA_ARGS__);    \
              ^~~~
   include/linux/printk.h:584:2: note: in expansion of macro 'printk'
     printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
     ^~~~~~
   include/linux/kern_levels.h:14:19: note: in expansion of macro 'KERN_SOH'
    #define KERN_INFO KERN_SOH "6" /* informational */
                      ^~~~~~~~
   include/linux/printk.h:584:9: note: in expansion of macro 'KERN_INFO'
     printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
            ^~~~~~~~~
   drivers/media/platform/apple/msr/piodma.c:90:3: note: in expansion of macro 'pr_info'
      pr_info("piodma: " fmt, ##args); \
      ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c:143:2: note: in expansion of macro 'pio_dbg'
     pio_dbg(2, "MEM_WR_ADDR: %#llx\n",
     ^~~~~~~
   drivers/media/platform/apple/msr/piodma.c:143:31: note: format string is defined here
     pio_dbg(2, "MEM_WR_ADDR: %#llx\n",
                              ~~~~^
                              %#x
   In file included from include/asm-generic/bug.h:31,
                    from arch/powerpc/include/asm/bug.h:116,
                    from include/linux/bug.h:5,
                    from include/linux/thread_info.h:13,
                    from arch/powerpc/include/asm/processor.h:41,
                    from include/linux/sched.h:13,
                    from include/linux/ratelimit.h:6,
                    from drivers/media/platform/apple/msr/piodma.c:8:
   include/linux/kern_levels.h:5:18: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 2 has type 'int' [-Wformat=]
    #define KERN_SOH "\001"  /* ASCII Start Of Header */
                     ^~~~~~
   include/linux/printk.h:483:11: note: in definition of macro 'printk_index_wrap'
      _p_func(_fmt, ##__VA_ARGS__);    \
              ^~~~
   include/linux/printk.h:584:2: note: in expansion of macro 'printk'
     printk(KERN_INFO pr_fmt(fmt), ##__VA_ARGS__)
     ^~~~~~


vim +697 arch/powerpc/include/asm/io.h

68a64357d15ae4 include/asm-powerpc/io.h      Benjamin Herrenschmidt 2006-11-13  690  
4cb3cee03d558f include/asm-powerpc/io.h      Benjamin Herrenschmidt 2006-11-11  691  /*
4cb3cee03d558f include/asm-powerpc/io.h      Benjamin Herrenschmidt 2006-11-11  692   * We don't do relaxed operations yet, at least not with this semantic
4cb3cee03d558f include/asm-powerpc/io.h      Benjamin Herrenschmidt 2006-11-11  693   */
^1da177e4c3f41 include/asm-ppc64/io.h        Linus Torvalds         2005-04-16  694  #define readb_relaxed(addr)	readb(addr)
^1da177e4c3f41 include/asm-ppc64/io.h        Linus Torvalds         2005-04-16  695  #define readw_relaxed(addr)	readw(addr)
^1da177e4c3f41 include/asm-ppc64/io.h        Linus Torvalds         2005-04-16  696  #define readl_relaxed(addr)	readl(addr)
^1da177e4c3f41 include/asm-ppc64/io.h        Linus Torvalds         2005-04-16 @697  #define readq_relaxed(addr)	readq(addr)
5da590574cbc39 arch/powerpc/include/asm/io.h Will Deacon            2013-09-04  698  #define writeb_relaxed(v, addr)	writeb(v, addr)
5da590574cbc39 arch/powerpc/include/asm/io.h Will Deacon            2013-09-04  699  #define writew_relaxed(v, addr)	writew(v, addr)
5da590574cbc39 arch/powerpc/include/asm/io.h Will Deacon            2013-09-04  700  #define writel_relaxed(v, addr)	writel(v, addr)
5da590574cbc39 arch/powerpc/include/asm/io.h Will Deacon            2013-09-04  701  #define writeq_relaxed(v, addr)	writeq(v, addr)
^1da177e4c3f41 include/asm-ppc64/io.h        Linus Torvalds         2005-04-16  702  

:::::: The code at line 697 was first introduced by commit
:::::: 1da177e4c3f41524e886b7f1b8a0c1fc7321cac2 Linux-2.6.12-rc2

:::::: TO: Linus Torvalds <torvalds@ppc970.osdl.org>
:::::: CC: Linus Torvalds <torvalds@ppc970.osdl.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
