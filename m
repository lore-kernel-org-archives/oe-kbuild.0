Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590700;
	b=R53tMmaiZoGXm1HsGHKk4hmFb55bkD2zjIrbIMypuwZtr+unwiIhPusOOG3qtc0bpZdB
	 GpvG0XGlKnf9J9SNE7MngRNmRHpxpiP3Bm3ONLllXiX0WfXc9l31Ty4C9/7YLaunJ2yrT
	 xVHpa/bl9WsXkYmW+LdOZfbwbeoZBy8fPjCFb/DcP7rhEIwJ+OMVcnLW46MOxE/C2Pn0J
	 sZjVRhbcm0ITtji8JjPMyrvmwGoE+GYaYiQFw9tXB6iTjLStW/Kd9hGTmlgZnAQCQBhQ1
	 or3PKCqcOEXPOVnmD9e09oVyvgxgmTnUc8rRCsG84+aKQ/k+XwzwGdrfJYj05xRIVGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590700;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3qvE6yMOaEXY5HJjcJEIw0z2oTmXorwPIC5ZIAToNIY=;
	b=RGhq6SCsjkiH5op6lFRkstKMGEBzli+VRkPvgS8egVYuHIPZEKkr36Lm2jaR+9Po2R+h
	 8S91gKbc17pjo998c5Oyo/aIYrPKUF6lN650UkIL48qrRVWO5eLffGVo/gDon1v1DXbl3
	 U2A0VjEJUtSmBSG5X2LrgV9AP0o7ekeEjKwvcnesabEj8R8Ks2a+tZVSVcYdcTn3/tAks
	 sMLKxJ6FIUx7vpIfMXWzGF8Ti7MCaTbW9D+zOzS5s/Ua/yEKa0NhpgJU0yNpGmrWT5/Fx
	 S+/CRAquNXTP9/bcBip5XE//rEwV3Q37Y7pJhL+gEiw2/7xiTgmgI2uUiyDICMVhGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VE+0xmK8;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5258E606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 10:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5258E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VE+0xmK8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797590699; x=1829126699;
  h=date:from:to:cc:subject:message-id;
  bh=3qvE6yMOaEXY5HJjcJEIw0z2oTmXorwPIC5ZIAToNIY=;
  b=VE+0xmK8AzhPIc8QFUclMX1dYjkcKIQP9XYFpygv4e8Rk3aNPw9rA5fS
   LfdyQpfHkqPxX2/qh4VnAf75psS3CTJ56GQrFuN9rFzrTmvZhiefocvQh
   E8ovlaTw71tkJNh6smyszkgzrDbc5yFpOmPWWi/vdKPk3+IUkeOnPEaCq
   h/gGJPBonjn1zNMMg1P0IKKP+xLnoCAG5Rxr4zHnysOWnP0kh3eIC+Lmh
   fiiKnoSfeVSNZCURVCjXvXONeic68qQIpTJHZ7zyiCDyGqoqYJkBA3Qp4
   Kgx7RVTBlI3R/FwtlATKMHsbAr0+lGBm9yB+ijmYipHZAtb8L3GYxIYnt
   Q==;
X-CSE-ConnectionGUID: RfGqQOsHRhSUPkHctdncZw==
X-CSE-MsgGUID: r82aGticQ2e+8cHyscW3Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6752189"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6752189"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 02:44:59 -0800
X-CSE-ConnectionGUID: 2TfjyBhzSs2PY87olabu7w==
X-CSE-MsgGUID: mKGXyXxsSFqHJiXYjChbIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19600221"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 18 Dec 2026 02:44:58 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeVSJ-000000004ZB-1PdN;
	Fri, 18 Dec 2026 10:44:55 +0000
Date: Fri, 18 Dec 2026 11:44:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/mtd/map.h:332:(.xiptext+0x171c): dangerous
 relocation: windowed longcall crosses 1GB boundary; return may fail:
 dump_stack
Message-ID: <20261218114148.qsOQ9z79-lkp@intel.com>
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
TO: Ye Bin <yebin10@huawei.com>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
commit: 6c2e6e2c1af1809d1d9cdbd50ac80f54f5995bdb dynamic_debug: add support for print stack
date:   1 year, 1 month ago
:::::: branch date: 6 hours ago
:::::: commit date: 1 year, 1 month ago
config: xtensa-randconfig-r2301-20261217 (https://download.01.org/0day-ci/archive/20261218/20261218114148.qsOQ9z79-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218114148.qsOQ9z79-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6c2e6e2c1af1 ("dynamic_debug: add support for print stack")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218114148.qsOQ9z79-lkp@intel.com/

All errors (new ones prefixed by >>):

   include/linux/mtd/map.h:408:(.xiptext+0x1e7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `xip_enable':
   drivers/mtd/chips/cfi_cmdset_0002.c:1040:(.xiptext+0x1ed): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_on
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `otp_exit':
   drivers/mtd/chips/cfi_cmdset_0002.c:1295:(.xiptext+0x27e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1297:(.xiptext+0x292): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1299:(.xiptext+0x2a7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1301:(.xiptext+0x2bb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_oneword_done':
   drivers/mtd/chips/cfi_cmdset_0002.c:1744:(.xiptext+0x31e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1c54)
   drivers/mtd/chips/cfi_cmdset_0002.c:1746:(.xiptext+0x327): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `chip_ready':
   drivers/mtd/chips/cfi_cmdset_0002.c:839:(.xiptext+0x3c2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:844:(.xiptext+0x3db): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `inline_map_read':
   include/linux/mtd/map.h:408:(.xiptext+0x4d6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   include/linux/mtd/map.h:408:(.xiptext+0x4df): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_oneword_start':
   drivers/mtd/chips/cfi_cmdset_0002.c:1721:(.xiptext+0x5e2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:1723:(.xiptext+0x5f0): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1e0c)
   drivers/mtd/chips/cfi_cmdset_0002.c:1725:(.xiptext+0x607): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `otp_enter':
   drivers/mtd/chips/cfi_cmdset_0002.c:1280:(.xiptext+0x63a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1282:(.xiptext+0x64e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1284:(.xiptext+0x663): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `xip_udelay':
   drivers/mtd/chips/cfi_cmdset_0002.c:1061:(.xiptext+0x76a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1080:(.xiptext+0x7ee): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `inline_map_read':
   include/linux/mtd/map.h:408:(.xiptext+0x9fd): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   include/linux/mtd/map.h:408:(.xiptext+0xa06): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `xip_udelay':
   drivers/mtd/chips/cfi_cmdset_0002.c:1098:(.xiptext+0xa9b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1102:(.xiptext+0xafe): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1105:(.xiptext+0xbe7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_on
   drivers/mtd/chips/cfi_cmdset_0002.c:1106:(.xiptext+0xbf8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `_cond_resched':
   include/linux/sched.h:2092:(.xiptext+0xbfe): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __cond_resched
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `xip_udelay':
   drivers/mtd/chips/cfi_cmdset_0002.c:1116:(.xiptext+0xc0a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:1119:(.xiptext+0xc7e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __trace_set_current_state
   drivers/mtd/chips/cfi_cmdset_0002.c:1120:(.xiptext+0xcaa): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: add_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:1121:(.xiptext+0xcb2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.c:1122:(.xiptext+0xcb8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: schedule
   drivers/mtd/chips/cfi_cmdset_0002.c:1123:(.xiptext+0xcc2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: remove_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:1124:(.xiptext+0xccc): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:1127:(.xiptext+0xd0a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_off
   drivers/mtd/chips/cfi_cmdset_0002.c:1130:(.xiptext+0xd38): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1b4c)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `inline_map_read':
   include/linux/mtd/map.h:408:(.xiptext+0xe5e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   include/linux/mtd/map.h:408:(.xiptext+0xe67): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_erase_chip':
   drivers/mtd/chips/cfi_cmdset_0002.c:2414:(.xiptext+0xfc4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `map_word_ff':
   include/linux/mtd/map.h:381:(.xiptext+0xfd2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1e0c)
   include/linux/mtd/map.h:383:(.xiptext+0xfe7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_erase_chip':
   drivers/mtd/chips/cfi_cmdset_0002.c:2422:(.xiptext+0x100b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: ftrace_likely_update
   drivers/mtd/chips/cfi_cmdset_0002.c:2423:(.xiptext+0x1026): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __dynamic_pr_debug
   drivers/mtd/chips/cfi_cmdset_0002.c:2423:(.xiptext+0x104a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: dump_stack
   drivers/mtd/chips/cfi_cmdset_0002.c:2431:(.xiptext+0x10a6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1a4c)
   drivers/mtd/chips/cfi_cmdset_0002.c:2432:(.xiptext+0x10cb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2433:(.xiptext+0x10e3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2436:(.xiptext+0x10fa): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2436:(.xiptext+0x110f): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2437:(.xiptext+0x1123): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2438:(.xiptext+0x1137): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2448:(.xiptext+0x11b2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __trace_set_current_state
   drivers/mtd/chips/cfi_cmdset_0002.c:2465:(.xiptext+0x11dc): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: add_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:2465:(.xiptext+0x11e4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.c:2457:(.xiptext+0x11ea): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: schedule
   drivers/mtd/chips/cfi_cmdset_0002.c:2457:(.xiptext+0x11f8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: remove_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:2457:(.xiptext+0x1202): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:2468:(.xiptext+0x1252): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x35e8)
   drivers/mtd/chips/cfi_cmdset_0002.c:2473:(.xiptext+0x12a3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.c:2473:(.xiptext+0x12ca): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `inline_map_write':
   include/linux/mtd/map.h:418:(.xiptext+0x133e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `__raw_writew':
   include/asm-generic/io.h:161:(.xiptext+0x1347): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_erase_chip':
   drivers/mtd/chips/cfi_cmdset_0002.c:2494:(.xiptext+0x13a6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1c54)
   drivers/mtd/chips/cfi_cmdset_0002.c:2494:(.xiptext+0x13ae): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.c:2507:(.xiptext+0x142c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __usecs_to_jiffies
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_buffer_wait':
   drivers/mtd/chips/cfi_cmdset_0002.c:1955:(.xiptext+0x149a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __trace_set_current_state
   drivers/mtd/chips/cfi_cmdset_0002.c:1953:(.xiptext+0x14c2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: add_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:1957:(.xiptext+0x14cf): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.c:1957:(.xiptext+0x14d5): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: schedule
   drivers/mtd/chips/cfi_cmdset_0002.c:1957:(.xiptext+0x14e2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: remove_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:1958:(.xiptext+0x14fa): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:1961:(.xiptext+0x1520): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.c:1971:(.xiptext+0x154f): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x35e8)
   drivers/mtd/chips/cfi_cmdset_0002.c:1990:(.xiptext+0x1616): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:1990:(.xiptext+0x1624): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1e0c)
   drivers/mtd/chips/cfi_cmdset_0002.c:1990:(.xiptext+0x163a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_buffer':
   drivers/mtd/chips/cfi_cmdset_0002.c:2032:(.xiptext+0x16cb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: ftrace_likely_update
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `map_word_load':
   include/linux/mtd/map.h:330:(.xiptext+0x16ef): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __dynamic_pr_debug
>> include/linux/mtd/map.h:332:(.xiptext+0x171c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: dump_stack
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_buffer':
   drivers/mtd/chips/cfi_cmdset_0002.c:2039:(.xiptext+0x1780): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1a4c)
   drivers/mtd/chips/cfi_cmdset_0002.c:2039:(.xiptext+0x179b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2042:(.xiptext+0x17b3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2042:(.xiptext+0x17bf): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2050:(.xiptext+0x183a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.c:2050:(.xiptext+0x1843): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `__raw_writeb':
   include/asm-generic/io.h:153:(.xiptext+0x1862): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `map_word_load':
   include/linux/mtd/map.h:331:(.xiptext+0x19d6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `inline_map_write':
   include/linux/mtd/map.h:420:(.xiptext+0x1aaa): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1c54)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `__raw_writel':
>> include/asm-generic/io.h:169:(.xiptext+0x1ab2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_buffer':
   drivers/mtd/chips/cfi_cmdset_0002.c:2090:(.xiptext+0x1b52): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2090:(.xiptext+0x1b6a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1648:(.xiptext+0x1b82): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_oneword_once':
   drivers/mtd/chips/cfi_cmdset_0002.c:1664:(.xiptext+0x1c02): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.c:1648:(.xiptext+0x1c0b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `inline_map_write':
   include/linux/mtd/map.h:428:(.xiptext+0x1c8a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __trace_set_current_state
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_oneword_once':
   drivers/mtd/chips/cfi_cmdset_0002.c:1677:(.xiptext+0x1cb6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: add_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:1677:(.xiptext+0x1cc4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.c:1677:(.xiptext+0x1cca): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: schedule
   drivers/mtd/chips/cfi_cmdset_0002.c:1677:(.xiptext+0x1cd8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: remove_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:1693:(.xiptext+0x1cef): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:1679:(.xiptext+0x1d1b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.c:1679:(.xiptext+0x1d26): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1a4c)
   drivers/mtd/chips/cfi_cmdset_0002.c:1683:(.xiptext+0x1d56): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x35e8)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `inline_map_read':
   include/linux/mtd/map.h:397:(.xiptext+0x1ed7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: ftrace_likely_update
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `__raw_readl':
   include/asm-generic/io.h:135:(.xiptext+0x1ef2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __dynamic_pr_debug
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_oneword_retry':
   drivers/mtd/chips/cfi_cmdset_0002.c:1766:(.xiptext+0x1f1e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: dump_stack
   drivers/mtd/chips/cfi_cmdset_0002.c:1767:(.xiptext+0x1f7a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1a4c)
   drivers/mtd/chips/cfi_cmdset_0002.c:1767:(.xiptext+0x1fa6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1777:(.xiptext+0x201a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.c:1779:(.xiptext+0x2023): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `inline_map_write':
   include/linux/mtd/map.h:428:(.xiptext+0x20a6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: ftrace_likely_update
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_oneword_retry':
   drivers/mtd/chips/cfi_cmdset_0002.c:1782:(.xiptext+0x20c6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __dynamic_pr_debug
   drivers/mtd/chips/cfi_cmdset_0002.c:1788:(.xiptext+0x20ef): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: dump_stack
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_oneword':
   drivers/mtd/chips/cfi_cmdset_0002.c:2511:(.xiptext+0x2248): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:2511:(.xiptext+0x2257): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1e0c)
   drivers/mtd/chips/cfi_cmdset_0002.c:2511:(.xiptext+0x226e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.c:2511:(.xiptext+0x2292): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: ftrace_likely_update
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_erase_oneblock':
   drivers/mtd/chips/cfi_cmdset_0002.c:2511:(.xiptext+0x22ae): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __dynamic_pr_debug
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `map_word_ff':
   include/linux/mtd/map.h:381:(.xiptext+0x22d6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: dump_stack
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_erase_oneblock':
   drivers/mtd/chips/cfi_cmdset_0002.c:2523:(.xiptext+0x233a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1a4c)
   drivers/mtd/chips/cfi_cmdset_0002.c:2528:(.xiptext+0x2360): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2528:(.xiptext+0x2376): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2528:(.xiptext+0x238b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2528:(.xiptext+0x23a0): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2531:(.xiptext+0x23b4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `__raw_writeb':
   include/asm-generic/io.h:153:(.xiptext+0x249a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __trace_set_current_state
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `inline_map_write':
   include/linux/mtd/map.h:417:(.xiptext+0x24c4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: add_wait_queue
   include/linux/mtd/map.h:419:(.xiptext+0x24cc): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   include/linux/mtd/map.h:420:(.xiptext+0x24d2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: schedule
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_erase_oneblock':
   drivers/mtd/chips/cfi_cmdset_0002.c:2544:(.xiptext+0x24e0): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: remove_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:2544:(.xiptext+0x24ea): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:2555:(.xiptext+0x2532): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x35e8)
   drivers/mtd/chips/cfi_cmdset_0002.c:2558:(.xiptext+0x2587): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.c:2562:(.xiptext+0x25ae): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2578:(.xiptext+0x2622): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.c:2578:(.xiptext+0x262b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `__raw_writeb':
   include/asm-generic/io.h:153:(.xiptext+0x268e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1c54)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `inline_map_write':
   include/linux/mtd/map.h:415:(.xiptext+0x2696): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `read_pri_intelext':
   drivers/mtd/chips/cfi_cmdset_0001.c:401:(.text+0x140c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_read_pri
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `cfi_intelext_otp_walk':
   drivers/mtd/chips/cfi_cmdset_0001.c:2395:(.text+0x3958): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x3ec)
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `cfi_intelext_writev':
   drivers/mtd/chips/cfi_cmdset_0001.c:1916:(.text+0x3df2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x101c)
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `cfi_intelext_write_words':
   drivers/mtd/chips/cfi_cmdset_0001.c:1666:(.text+0x3ffe): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x1d88)
   drivers/mtd/chips/cfi_cmdset_0001.c:1687:(.text+0x4136): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x1d88)
   drivers/mtd/chips/cfi_cmdset_0001.c:1711:(.text+0x4242): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x1d88)
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `do_otp_lock':
   drivers/mtd/chips/cfi_cmdset_0001.c:2313:(.text+0x42f6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x1d88)
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `do_otp_write':
   drivers/mtd/chips/cfi_cmdset_0001.c:2288:(.text+0x43db): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x1d88)
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `xip_enable':
   drivers/mtd/chips/cfi_cmdset_0001.c:1137:(.xiptext+0x6e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `inline_map_read':
   include/linux/mtd/map.h:408:(.xiptext+0x15e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   include/linux/mtd/map.h:408:(.xiptext+0x167): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `xip_enable':
   drivers/mtd/chips/cfi_cmdset_0001.c:1142:(.xiptext+0x16d): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_on
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `do_getlockstatus_oneblock':
   drivers/mtd/chips/cfi_cmdset_0001.c:2098:(.xiptext+0x1eb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1e8c)
   drivers/mtd/chips/cfi_cmdset_0001.c:2099:(.xiptext+0x1f8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `inline_map_read':
   include/linux/mtd/map.h:408:(.xiptext+0x2ea): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   include/linux/mtd/map.h:408:(.xiptext+0x2f3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: panic
   drivers/mtd/chips/cfi_cmdset_0001.o: in function `do_otp_read':
   drivers/mtd/chips/cfi_cmdset_0001.c:2249:(.xiptext+0x3fa): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0001.c:2250:(.xiptext+0x408): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x2948)
   drivers/mtd/chips/cfi_cmdset_0001.c:2252:(.xiptext+0x41e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0001.c:2259:(.xiptext+0x45b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0x1e8c)
   drivers/mtd/chips/cfi_cmdset_0001.c:2261:(.xiptext+0x476): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd


vim +332 include/linux/mtd/map.h

^1da177e4c3f415 Linus Torvalds   2005-04-16  322  
^1da177e4c3f415 Linus Torvalds   2005-04-16  323  static inline map_word map_word_load(struct map_info *map, const void *ptr)
^1da177e4c3f415 Linus Torvalds   2005-04-16  324  {
24dea0c9feccf69 Dmitry Baryshkov 2013-01-31  325  	map_word r;
^1da177e4c3f415 Linus Torvalds   2005-04-16  326  
^1da177e4c3f415 Linus Torvalds   2005-04-16  327  	if (map_bankwidth_is_1(map))
^1da177e4c3f415 Linus Torvalds   2005-04-16  328  		r.x[0] = *(unsigned char *)ptr;
^1da177e4c3f415 Linus Torvalds   2005-04-16  329  	else if (map_bankwidth_is_2(map))
^1da177e4c3f415 Linus Torvalds   2005-04-16  330  		r.x[0] = get_unaligned((uint16_t *)ptr);
^1da177e4c3f415 Linus Torvalds   2005-04-16  331  	else if (map_bankwidth_is_4(map))
^1da177e4c3f415 Linus Torvalds   2005-04-16 @332  		r.x[0] = get_unaligned((uint32_t *)ptr);
^1da177e4c3f415 Linus Torvalds   2005-04-16  333  #if BITS_PER_LONG >= 64
^1da177e4c3f415 Linus Torvalds   2005-04-16  334  	else if (map_bankwidth_is_8(map))
^1da177e4c3f415 Linus Torvalds   2005-04-16  335  		r.x[0] = get_unaligned((uint64_t *)ptr);
^1da177e4c3f415 Linus Torvalds   2005-04-16  336  #endif
^1da177e4c3f415 Linus Torvalds   2005-04-16  337  	else if (map_bankwidth_is_large(map))
^1da177e4c3f415 Linus Torvalds   2005-04-16  338  		memcpy(r.x, ptr, map->bankwidth);
24dea0c9feccf69 Dmitry Baryshkov 2013-01-31  339  	else
24dea0c9feccf69 Dmitry Baryshkov 2013-01-31  340  		BUG();
^1da177e4c3f415 Linus Torvalds   2005-04-16  341  
^1da177e4c3f415 Linus Torvalds   2005-04-16  342  	return r;
^1da177e4c3f415 Linus Torvalds   2005-04-16  343  }
^1da177e4c3f415 Linus Torvalds   2005-04-16  344  

:::::: The code at line 332 was first introduced by commit
:::::: 1da177e4c3f41524e886b7f1b8a0c1fc7321cac2 Linux-2.6.12-rc2

:::::: TO: Linus Torvalds <torvalds@ppc970.osdl.org>
:::::: CC: Linus Torvalds <torvalds@ppc970.osdl.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
