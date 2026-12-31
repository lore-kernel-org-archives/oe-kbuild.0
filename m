Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696377;
	b=HJwsS3FyXqDp1s6y4/HkFtJi+WMrzmoSbjpYjwxYauNgc7QVdoHP7moTYmEhvpg74Eif
	 /KTCn1hbMU+6xQvpyIWy86MI0YOCC4qtfU8TVrQpCK/pP2oP5m4bOiVd0bLShytnPzEDa
	 w4otQmE8D3wnUkloxEhey7kDwsGXEfHYaXMce+6aBxi66xpnwmQn7WbAywoVbnlKFnwNo
	 6tOGjEtNCUFYP62IBkzgdD9WqF3RSAqmTlAHRF9+tlFYLVKRx0wFqy8scxlRtdLdj/2XK
	 K/b9bNqTTcY7lxyZ3t7sPoCCjdrxmZBIiuFJRwUTKHRRXrPNBlnU3ouOdbWPlMSsZpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696377;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pPxEdB48gnNqgD/oSO/qZeRFCTzjj1clC+l2TtDh95w=;
	b=KbYv5+o7bMS/I+aZtOddw25gXQR5HCnANroDQXN2nglN0pqxvwKGF46fqCCQUeNSvhVP
	 MdsHiMaew2ILLqmjZzojoa708i5bNock905htlhSpsiBIBSXjFy3FVRJJLDYWJCeQ+WTd
	 VYVJOj6PpLS6by0TNofKc3ivnmUcB+7h7V9M26BuiNTPnxYLE34tenqDq1tdmFfha40wQ
	 NyPwmZGlaxtdi4OdOI8Sam3W2LEIPqeGzASBBrk6WL8/TJ/XNxj9HDqh4/k+7sFzlfekO
	 rb7naoPU0AAW6E6T3o9UHSk5FQez6QxnwzvyVQTtd17yGgg6M+py4iPECtnUZ3EL97g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRzlh3CH;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B3B606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 05:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRzlh3CH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798696375; x=1830232375;
  h=date:from:to:cc:subject:message-id;
  bh=pPxEdB48gnNqgD/oSO/qZeRFCTzjj1clC+l2TtDh95w=;
  b=NRzlh3CHaHesmKSr9nQzD88wyNTlpgF7jR6nrGPia50EXvtw4ADQ2IxI
   Tmg0mdiwDzOBFzYCiEGsVDDhyIUzrDbRffKe07QVjjB5TvF3MPPjPSMtn
   E4IniYAuIxJ9fd3eK0tWNzzR8KRHzEOliIR+j+TnyCqrOzfmUj1BjYnUq
   Tb2EzFO38xAoMv7+Rdj0sw2ncr7ZKvHG9198zyKe1LObGoBClL0542fT+
   p/5UzKTs7Rx+9w5p7svlr95YfF7OqEq3QL1yNZDRACRvFR+inhJCNG6QV
   EXU49uqK7Z9lGKvqf3+vyfbmpSj8C9G0bh0bxTRHJtRirXK75SSOig1NF
   g==;
X-CSE-ConnectionGUID: T/LWooEDSzmnDnLOoO5sDw==
X-CSE-MsgGUID: DST0iJm1TlKw5o9iQVBo5g==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7526371"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7526371"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 21:52:55 -0800
X-CSE-ConnectionGUID: 2gE2fwYoQF2WChwJbQVgqQ==
X-CSE-MsgGUID: zhPvbL48SmOAGU4yYgm18A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20873935"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 21:52:53 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj95n-000000000IZ-0U5H;
	Thu, 31 Dec 2026 05:52:51 +0000
Date: Thu, 31 Dec 2026 06:51:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [westeri-thunderbolt:wip 44/61] ERROR: modpost:
 __ex_table+0x14dc references non-executable section '.rodata'
Message-ID: <20261231064200.ijxvImfL-lkp@intel.com>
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
:::::: Manual check reason: "riscv arch toolchain issue"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-usb@vger.kernel.org
TO: Mika Westerberg <westeri@kernel.org>

Hi Mika,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/westeri/thunderbolt.git wip
head:   ab5d63025d4b0f82baec4062aacb952f792f88c5
commit: be573afa4a869d9339c859c8eff335a787581c30 [44/61] thunderbolt: Fix deadlock when USB4 port is removed
:::::: branch date: 9 hours ago
:::::: commit date: 2 days ago
config: riscv-randconfig-2004-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231064200.ijxvImfL-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231064200.ijxvImfL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231064200.ijxvImfL-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

   ERROR: modpost: __ex_table+0x1398 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x139c (section: __ex_table) -> .LASF551 (section: .debug_str)
   ERROR: modpost: __ex_table+0x139c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13a4 (section: __ex_table) -> .LASF2468 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13a4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13a8 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13a8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13b0 (section: __ex_table) -> .LASF2472 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13b0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13b4 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13b4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13bc (section: __ex_table) -> .LASF2475 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13bc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13c0 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13c0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13c8 (section: __ex_table) -> .LASF2478 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13c8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13cc (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13cc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13d4 (section: __ex_table) -> .LASF2481 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13d4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13d8 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13d8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13e0 (section: __ex_table) -> .LASF2484 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13e0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13e4 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13e4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13ec (section: __ex_table) -> .LASF2487 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13ec references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13f0 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13f0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13f8 (section: __ex_table) -> .LASF2490 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13f8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13fc (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13fc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1404 (section: __ex_table) -> .LASF2493 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1404 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1408 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1408 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1410 (section: __ex_table) -> .LASF2496 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1410 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1414 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1414 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x141c (section: __ex_table) -> .LASF2499 (section: .debug_str)
   ERROR: modpost: __ex_table+0x141c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1420 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1420 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1428 (section: __ex_table) -> .LASF2502 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1428 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x142c (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x142c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1434 (section: __ex_table) -> .LASF2505 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1434 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1438 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1438 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1440 (section: __ex_table) -> .LASF2508 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1440 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1444 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1444 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x144c (section: __ex_table) -> .LASF2511 (section: .debug_str)
   ERROR: modpost: __ex_table+0x144c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1450 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1450 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1458 (section: __ex_table) -> .LASF2514 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1458 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x145c (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x145c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1464 (section: __ex_table) -> .LASF2517 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1464 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1468 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1468 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1470 (section: __ex_table) -> .LASF2519 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1470 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1474 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1474 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x147c (section: __ex_table) -> .LASF2522 (section: .debug_str)
   ERROR: modpost: __ex_table+0x147c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1480 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1480 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x148c (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x148c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1498 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1498 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14a4 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14a4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14ac (section: __ex_table) -> .LLST4 (section: .debug_loc)
   ERROR: modpost: __ex_table+0x14ac references non-executable section '.debug_loc'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14b0 (section: __ex_table) -> .LASF2470 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14b0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14bc (section: __ex_table) -> .LASF2526 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14bc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14c4 (section: __ex_table) -> .LLST2 (section: .debug_loc)
   ERROR: modpost: __ex_table+0x14c4 references non-executable section '.debug_loc'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14c8 (section: __ex_table) -> .LASF2526 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14c8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14d0 (section: __ex_table) -> .LASF2528 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14d0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14d4 (section: __ex_table) -> .LASF2526 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14d4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14dc (section: __ex_table) -> u2c_78 (section: .rodata)
>> ERROR: modpost: __ex_table+0x14dc references non-executable section '.rodata'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14e0 (section: __ex_table) -> u2c_79 (section: .rodata)
>> ERROR: modpost: __ex_table+0x14e0 references non-executable section '.rodata'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14e8 (section: __ex_table) -> u2c_75 (section: .rodata)
>> ERROR: modpost: __ex_table+0x14e8 references non-executable section '.rodata'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14ec (section: __ex_table) -> u2c_73 (section: .rodata)
>> ERROR: modpost: __ex_table+0x14ec references non-executable section '.rodata'
   WARNING: modpost: vmlinux: section mismatch in reference: xe_guc_g2g_test_suite+0x110 (section: .data.rel) -> .L2166 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: xe_guc_g2g_tests+0x0 (section: .data.rel) -> .L919 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: xe_guc_g2g_tests+0x24 (section: .data.rel) -> .L976 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: ltc2947_driver+0x10 (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: adl_pci7x3x_pci_driver+0x0 (section: .data.rel) -> init_defrootdomain (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: adl_pci8164_pci_driver+0x4 (section: .data.rel) -> .LVL1169 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: adl_pci8164_pci_driver+0x8 (section: .data.rel) -> membarrier_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: adl_pci8164_driver+0x14 (section: .data.rel) -> .LVL1167 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: iio_const_attr_in_magn_scale_available+0x0 (section: .data.rel) -> setup_zone_pageset (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: iio_const_attr_in_magn_scale_available+0x4 (section: .data.rel) -> setup_per_cpu_pageset (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: iio_const_attr_in_accel_scale_available+0x0 (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: iio_const_attr_in_accel_scale_available+0x4 (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: st_uvis25_driver+0x4 (section: .data.rel) -> .L68 (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
