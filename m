Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744364;
	b=QRg+5uvY+GCIFZ1mcTO6S63XAClvTu2pCVkIAfU7v1zJqfz0K9tg5u7wnx8M9M4rM8Su
	 RGKq7w1hqJ6SyEgG9QEjY5hMkJzcUCkLrG3X9fa8pO+yeodDNUUEV6OoUVeendD8zbBl6
	 8EhsBcZwSaDuR3MlVIhi8O2+oM5F+2Nu67NSueEgQeNjKzNUbL3ahyDRwIlAUX65KE3aZ
	 uzZDRo4eH9Hf+hpncWLnOf8NXoU775msyFvhhe5g1brPQoyKCB5FyMAhIaKRbPsaYMAvD
	 Y1vuux6Pz70anIQ1pdzqndjEfvfIykZaAgaR2F79ryNE09ZK+MGaFzvINp/YRyIpKwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744364;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MfATmUg6bp2lRQGpnz6MAyJdtA0nrkj5aDeQ+xTWmq8=;
	b=mbonxIxpU4w4M0QbGugczk9NBma3gE4X5wNWSzpL/Xo/zl+vmX/SZoRNNWf0wD523KKk
	 7MVMZR4/ygcC+Uay4n8H0bF4FTZaeLlDGf0+C6bXUePI0qfXOy/Tq2W5ZotvCakl5Teoe
	 Nr+GdFTX/jddoYAw54h7m9R1GvJBhByvzlTO6Ms488B03LEP+vy01A60J6cg56Ao6z1+b
	 D8tBFgYcVrsqr3l2sdlfgdxKH7vGcf2cwvmRnqI/AjWTfs4J0LWwlMQTvZ26Mv/0diXEp
	 ju+X4GwVEeFaNNBz+GOMtOuUsj5lTQZG5GEv6QCqhiY34kHRhJegSAdyHYlaB1mjZZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LjuCnR45;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B947A606A32F
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 15:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B947A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LjuCnR45
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796744363; x=1828280363;
  h=date:from:to:cc:subject:message-id;
  bh=MfATmUg6bp2lRQGpnz6MAyJdtA0nrkj5aDeQ+xTWmq8=;
  b=LjuCnR45EVPf6gZFIZ3L2YTh+9wD2uFt8KsycVFX3CUGqCIlr/vEGxcT
   VqSd04uNIXpeiZBOaWxX3U7FBcZ2ffWjo/kOD23NRAjm/GujGpsgMJTlf
   tzwJajSS2vIlBXHNBzwjDaeUow6TrOgHVyPMGC8eHBgFcQYCMDPehKRad
   YHw/s0Lz5vnotpANaN1Y9Xvm3+wuLXDT/Pl2EPFSnBkZ7G2ICITlrtzDW
   /tjmc+RrPDZl+xeHsIFF6Xw8jna6ZtH3wGdIyy2MNoIxHn05kCRDJuUYH
   H+BzI8A5hREZ+RxQdyz7tQHNsSZ1xB3T+0/vmWzlpYFw8BPJLWfbzvujt
   w==;
X-CSE-ConnectionGUID: 1wf3cdBuSBSHxujyex0EPg==
X-CSE-MsgGUID: p1zjdfwDTAqQVsTscdCQFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5579913"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5579913"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:39:23 -0800
X-CSE-ConnectionGUID: AvDa0NE1RkmfvI/wlRDdHA==
X-CSE-MsgGUID: OBw2Ayn9TpKA1s3xfIKYyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15221538"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 08 Dec 2026 07:39:22 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaxHj-0000000006p-2X0y;
	Tue, 08 Dec 2026 15:39:19 +0000
Date: Tue, 08 Dec 2026 16:38:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [akpm-mm:mm-unstable 470/583]
 include/linux/alloc_tag.h:156:(.xiptext+0x14c): dangerous relocation:
 windowed longcall crosses 1GB boundary; return may fail:
 __alloc_tag_trace_hit
Message-ID: <20261208162945.8x8Xa6IM-lkp@intel.com>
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
:::::: Manual check reason: "xtensa: dangerous relocation"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: David Hildenbrand <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: mm-commits@vger.kernel.org
TO: Abhishek Bapat <abhishekbapat@google.com>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   6e088131615932d9434d443b97ec29084b5e96c5
commit: ef57bad6d21e141a82c9c3b684e2064a244eaffa [470/583] alloc_tag: add trace events for tracing allocations
:::::: branch date: 9 hours ago
:::::: commit date: 3 days ago
config: xtensa-randconfig-r2302-20261205 (https://download.01.org/0day-ci/archive/20261208/20261208162945.8x8Xa6IM-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208162945.8x8Xa6IM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208162945.8x8Xa6IM-lkp@intel.com/

All errors (new ones prefixed by >>):

   xtensa-linux-ld: section .text VMA [00003000,01b760f3] overlaps section .data VMA [00000000,0053723b]
   xtensa-linux-ld: section .init.data VMA [00537240,00551043] overlaps section .text VMA [00003000,01b760f3]
   `.exit.text' referenced in section `.init.literal' of fs/nfs/blocklayout/blocklayout.o: defined in discarded section `.exit.text' of fs/nfs/blocklayout/blocklayout.o
   `.exit.text' referenced in section `.init.text' of fs/nfs/blocklayout/blocklayout.o: defined in discarded section `.exit.text' of fs/nfs/blocklayout/blocklayout.o
   drivers/mtd/chips/cfi_probe.o: in function `cfi_chip_setup':
   drivers/mtd/chips/cfi_probe.c:204:(.xiptext+0x121): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_on
   drivers/mtd/chips/cfi_probe.o: in function `alloc_tag_trace_hit':
>> include/linux/alloc_tag.h:156:(.xiptext+0x14c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __alloc_tag_trace_hit
   drivers/mtd/chips/cfi_probe.o: in function `_kmalloc_noprof':
   include/linux/slab.h:995:(.xiptext+0x168): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __kmalloc_noprof
   include/linux/slab.h:995:(.xiptext+0x17b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __kmalloc_noprof
   drivers/mtd/chips/cfi_probe.o: in function `cfi_chip_setup':
   drivers/mtd/chips/cfi_probe.c:215:(.xiptext+0x18a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: memset
   drivers/mtd/chips/cfi_probe.c:219:(.xiptext+0x19c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_probe.c:222:(.xiptext+0x1af): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_off
   drivers/mtd/chips/cfi_probe.c:263:(.xiptext+0x38b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_probe.c:264:(.xiptext+0x3a0): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_probe.c:265:(.xiptext+0x3b4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_probe.c:266:(.xiptext+0x3ca): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_probe.c:277:(.xiptext+0x5a5): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_on
   drivers/mtd/chips/cfi_probe.o: in function `cfi_early_fixup':
   drivers/mtd/chips/cfi_probe.c:86:(.xiptext+0x5c2): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text.unlikely+0x8)
   drivers/mtd/chips/cfi_probe.o: in function `cfi_chip_setup':
   drivers/mtd/chips/cfi_probe.c:281:(.xiptext+0x5e3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_probe.o: in function `cfi_probe_chip':
   drivers/mtd/chips/cfi_probe.c:102:(.xiptext+0x69a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_probe.c:108:(.xiptext+0x6b3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_probe.c:114:(.xiptext+0x6cc): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_off
   drivers/mtd/chips/cfi_probe.c:116:(.xiptext+0x6f8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_on
   drivers/mtd/chips/cfi_probe.c:155:(.xiptext+0x798): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_on
   drivers/mtd/chips/cfi_probe.c:156:(.xiptext+0x7aa): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_probe.o: in function `instrument_atomic_check_alignment':
   include/linux/instrumented.h:67:(.xiptext+0x7db): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: warn_slowpath_fmt
   drivers/mtd/chips/cfi_probe.o: in function `cfi_probe_chip':
   drivers/mtd/chips/cfi_probe.c:170:(.xiptext+0x81c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_on
   drivers/mtd/chips/cfi_probe.c:172:(.xiptext+0x838): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `cfi_amdstd_panic_wait':
   drivers/mtd/chips/cfi_cmdset_0002.c:2203:(.text+0xba7): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x108)
   drivers/mtd/chips/cfi_cmdset_0002.c:2220:(.text+0xbda): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x108)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_panic_write_oneword':
   drivers/mtd/chips/cfi_cmdset_0002.c:2284:(.text+0xd5c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x108)
   drivers/mtd/chips/cfi_cmdset_0002.c:2290:(.text+0xd92): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x108)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `get_chip':
   drivers/mtd/chips/cfi_cmdset_0002.c:903:(.text+0x109a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x108)
   drivers/mtd/chips/cfi_cmdset_0002.c:942:(.text+0x115b): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x108)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_ppb_xxlock':
   drivers/mtd/chips/cfi_cmdset_0002.c:2781:(.text+0x1922): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x108)
   drivers/mtd/chips/cfi_cmdset_0002.c:2790:(.text+0x1952): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x240)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `cfi_cmdset_0002':
   drivers/mtd/chips/cfi_cmdset_0002.c:657:(.text+0x250e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_read_pri
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `cfi_amdstd_write_words':
   drivers/mtd/chips/cfi_cmdset_0002.c:1873:(.text+0x29be): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0xac8)
   drivers/mtd/chips/cfi_cmdset_0002.c:1897:(.text+0x2a62): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0xac8)
   drivers/mtd/chips/cfi_cmdset_0002.c:1940:(.text+0x2b7e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0xac8)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `cfi_amdstd_write_buffers':
   drivers/mtd/chips/cfi_cmdset_0002.c:2152:(.text+0x2cb6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0xbb8)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_otp_write':
   drivers/mtd/chips/cfi_cmdset_0002.c:1419:(.text+0x2ecb): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0xac8)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `cfi_amdstd_erase_chip':
   drivers/mtd/chips/cfi_cmdset_0002.c:2642:(.text+0x2f27): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x11dc)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_otp_lock':
   drivers/mtd/chips/cfi_cmdset_0002.c:1473:(.text+0x32df): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x108)
   drivers/mtd/chips/cfi_cmdset_0002.c:1481:(.text+0x330c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.xiptext+0x240)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `cfi_amdstd_otp_walk':
   drivers/mtd/chips/cfi_cmdset_0002.c:1531:(.text+0x3457): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_qry_mode_on
   drivers/mtd/chips/cfi_cmdset_0002.c:1533:(.text+0x34cf): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_qry_mode_off
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_buffer_reset':
   drivers/mtd/chips/cfi_cmdset_0002.c:2019:(.xiptext+0x20): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2021:(.xiptext+0x34): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:2023:(.xiptext+0x4a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `xip_enable':
   drivers/mtd/chips/cfi_cmdset_0002.c:1050:(.xiptext+0xa0): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1055:(.xiptext+0xc0): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_on
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `chip_ready':
   drivers/mtd/chips/cfi_cmdset_0002.c:854:(.xiptext+0x133): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:859:(.xiptext+0x150): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `xip_udelay':
   drivers/mtd/chips/cfi_cmdset_0002.c:1076:(.xiptext+0x257): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1095:(.xiptext+0x2b8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1113:(.xiptext+0x30a): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1117:(.xiptext+0x33e): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_build_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1120:(.xiptext+0x358): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_on
   drivers/mtd/chips/cfi_cmdset_0002.c:1121:(.xiptext+0x366): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `_cond_resched':
   include/linux/sched.h:2149:(.xiptext+0x36c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __cond_resched
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `xip_udelay':
   drivers/mtd/chips/cfi_cmdset_0002.c:1131:(.xiptext+0x378): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:1134:(.xiptext+0x3bf): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __trace_set_current_state
   drivers/mtd/chips/cfi_cmdset_0002.c:1135:(.xiptext+0x3d6): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: add_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:1136:(.xiptext+0x3de): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.c:1137:(.xiptext+0x3e4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: schedule
   drivers/mtd/chips/cfi_cmdset_0002.c:1138:(.xiptext+0x3ee): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: remove_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:1139:(.xiptext+0x3f8): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:1142:(.xiptext+0x417): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_off
   drivers/mtd/chips/cfi_cmdset_0002.c:1145:(.xiptext+0x423): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: (.text+0xe84)
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `do_write_oneword_once':
   drivers/mtd/chips/cfi_cmdset_0002.c:1677:(.xiptext+0x50c): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1678:(.xiptext+0x520): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1679:(.xiptext+0x536): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: cfi_send_gen_cmd
   drivers/mtd/chips/cfi_cmdset_0002.c:1694:(.xiptext+0x587): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: __trace_set_current_state
   drivers/mtd/chips/cfi_cmdset_0002.c:1695:(.xiptext+0x5a3): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: add_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:1696:(.xiptext+0x5ae): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_unlock
   drivers/mtd/chips/cfi_cmdset_0002.c:1697:(.xiptext+0x5b4): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: schedule
   drivers/mtd/chips/cfi_cmdset_0002.c:1698:(.xiptext+0x5bf): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: remove_wait_queue
   drivers/mtd/chips/cfi_cmdset_0002.c:1700:(.xiptext+0x5ce): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: mutex_lock_nested
   drivers/mtd/chips/cfi_cmdset_0002.c:1711:(.xiptext+0x606): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: _printk
   drivers/mtd/chips/cfi_cmdset_0002.o: in function `xip_disable':
   drivers/mtd/chips/cfi_cmdset_0002.c:1041:(.xiptext+0x620): dangerous relocation: windowed longcall crosses 1GB boundary; return may fail: trace_hardirqs_off


vim +156 include/linux/alloc_tag.h

ef57bad6d21e14 Abhishek Bapat 2026-11-04  152  
ef57bad6d21e14 Abhishek Bapat 2026-11-04  153  static __always_inline void alloc_tag_trace_hit(struct alloc_tag *tag)
ef57bad6d21e14 Abhishek Bapat 2026-11-04  154  {
ef57bad6d21e14 Abhishek Bapat 2026-11-04  155  	if (alloc_tag_trace_enabled())
ef57bad6d21e14 Abhishek Bapat 2026-11-04 @156  		__alloc_tag_trace_hit(tag);
ef57bad6d21e14 Abhishek Bapat 2026-11-04  157  }
ef57bad6d21e14 Abhishek Bapat 2026-11-04  158  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
