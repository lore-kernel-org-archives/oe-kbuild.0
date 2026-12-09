Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855764;
	b=a86mNbXUTVzv4TBiEJKlEEtYXoleW0Dm5BdHZQjhSJ2CbGrEUs3xzbV/6cwOLyxl1k0T
	 82B9O9hBfZ3qhQG5uCEDzVNgx2d81AEyluMQ3OvxlCtbFUklIGXRfuQUlX4/Ii2agA2Xr
	 5UB2rF4Nc7uAbXVI8T0lp+u8zLIlX9XhO5T3+aPZ8ZYxQrCSLAPek55/XxsF7EMyuPh7e
	 tAPgKD++K7YPPuwpXkyQm8YWQ5hW+1YgI/WyeBguGtwTPLoiQoofqs95cm2IEnWRvAKuH
	 IRwBxpVUUyWc8JhAQ/ILmS5IQn80sRV+gh7nzXy2OFiPR2qr5XjrsUdIOR68yGLqD6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GNkN3gDriUaebWcfI0Ft5e/bJ6gk2bpqIcVfImf+Xio=;
	b=3snPh6PbxY1iiMUBr5xcAUDWR2a+jUcNo0QrNjoFfMKBJwETd6nob+50olLdhH7K8knE
	 T8D/SXQ4VPFVLa4/hRFziQPN3jCtKsmSOFVBNfbG0xkSLzQkCX9zRkJbc6gFdwXmbIVtN
	 abHpZqtGavsJgwSWvGvvuQ1wpWBjTvF+w95dus4X72n9b8+PMFsoJd3JfE3PqbHX+J0ah
	 0B6IVFL9y/aq1qoPiSKtpSTykE1KTopOe4l6cHzEzbokunN9PVvULTqY/sPOcw6M1HQ6R
	 2NaSSEBSh8KAdW+a+nPE/wrGR+ItRtg4lsU+YwVdh6ORXPZNKGRnO+5tgrfCTl0cJhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eqpqWLgq;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AA5606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 22:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eqpqWLgq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796855764; x=1828391764;
  h=date:from:to:cc:subject:message-id;
  bh=GNkN3gDriUaebWcfI0Ft5e/bJ6gk2bpqIcVfImf+Xio=;
  b=eqpqWLgqeYr4NE/MsGKdJ0nX7YQsA81TWgnpP7Nv7/9fQl3lOauIr7WE
   H22XEVpPup2VmLtBkhmpa0Htbe9xlgW1DpCbf5EEoQyIpJYTylB737shG
   eD0TIxnDThE05QWzKtWHOCJxzirSOlu32Tqbonqzb4fIHYpQwE/uDxZ2R
   3C2EiVZoEfqVIsU0TjD/vanMnX35SechCMZbMOrRH8c+SokT6oM31Jk+s
   LSJAq7ANp7uTCEaTuyN9yWEqGc8PJZ1XHqtUecI06tmsBd3I3yOgUhyub
   NXV2n5zcNF7K/xUJcl4UQE+Q9ksgZbzPAQ45kV8P9vZ7bfRMIixgREUXE
   g==;
X-CSE-ConnectionGUID: lKuFWr0sSC6daGk2KL1zaw==
X-CSE-MsgGUID: HFYX5sNlScOD3vU4LTgzaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5829938"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5829938"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:36:03 -0800
X-CSE-ConnectionGUID: c+OTMS2MRySxBaPBsdM8WQ==
X-CSE-MsgGUID: jhYVlGZuSvCYlBmquafMOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15826520"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 09 Dec 2026 14:36:02 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbQGV-000000001LJ-26m9;
	Wed, 09 Dec 2026 22:35:59 +0000
Date: Wed, 09 Dec 2026 23:35:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [thesofproject:topic/sof-dev 9288/9294] ERROR: modpost:
 __ex_table+0x1450 references non-executable section
 '.rodata.__mod_device_table__kmod_lp872x__i2c__lp872x_ids'
Message-ID: <20261209233300.VZa9DGEV-lkp@intel.com>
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
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
TO: Mark Brown <broonie@kernel.org>
CC: Bard Liao <yung-chuan.liao@linux.intel.com>

tree:   https://github.com/thesofproject/linux topic/sof-dev
head:   ffc53f9c11fdc6171890caadd2d4d8201e2557ff
commit: b8a7a283fa414e3c552a2b6c2dcc44e5d8e41234 [9288/9294] Merge remote-tracking branch 'regmap/for-next' into sound/upstream-20261203
:::::: branch date: 16 hours ago
:::::: commit date: 7 days ago
config: riscv-randconfig-2003-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209233300.VZa9DGEV-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 3cb38473490d04b67dbc30c247b6a0836bb0682a)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209233300.VZa9DGEV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209233300.VZa9DGEV-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: __ex_table+0x12ac references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12b4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12b4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12b8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12b8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12c0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12c0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12c4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12c4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12cc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12cc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12d0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12d0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12d8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12d8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12dc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12dc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12e4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12e4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12e8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12e8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12f0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12f0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12f4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12f4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x12fc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x12fc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1300 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1300 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1308 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1308 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x130c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x130c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1314 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1314 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1318 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1318 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x135c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x135c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1360 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1360 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1368 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1368 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x136c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x136c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1374 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1374 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1378 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1378 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1380 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1380 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1384 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1384 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x138c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x138c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1390 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1390 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1398 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1398 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x139c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x139c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13a4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13a4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13a8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13a8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13b0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13b0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13b4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13b4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13bc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13bc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13c0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13c0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13c8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13c8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13cc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13cc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13d4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13d4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13d8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13d8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13e0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13e0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13e4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13e4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13ec (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13ec references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13f0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13f0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13f8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13f8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13fc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13fc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1404 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1404 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1408 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1408 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x144c (section: __ex_table) -> __mod_device_table__kmod_lp872x__of__lp872x_dt_ids (section: .rodata.__mod_device_table__kmod_lp872x__of__lp872x_dt_ids)
ERROR: modpost: __ex_table+0x144c references non-executable section '.rodata.__mod_device_table__kmod_lp872x__of__lp872x_dt_ids'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1450 (section: __ex_table) -> __mod_device_table__kmod_lp872x__i2c__lp872x_ids (section: .rodata.__mod_device_table__kmod_lp872x__i2c__lp872x_ids)
>> ERROR: modpost: __ex_table+0x1450 references non-executable section '.rodata.__mod_device_table__kmod_lp872x__i2c__lp872x_ids'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1458 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1458 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x145c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x145c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1464 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1464 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1468 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1468 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1470 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1470 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1474 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1474 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x147c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x147c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1480 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1480 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1488 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1488 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x148c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x148c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1494 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1494 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1498 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1498 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14a0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14a0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14a4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14a4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14ac (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14ac references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14b0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14b0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14b8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14b8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14bc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14bc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14c4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14c4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14c8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14c8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14d0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14d0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14d4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14d4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14dc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14dc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14e0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14e0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14e8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14e8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14ec (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14ec references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14f4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14f4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14f8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14f8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1500 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1500 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1504 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1504 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x150c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x150c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1510 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1510 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1518 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1518 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x151c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x151c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1524 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1524 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1528 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1528 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1530 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1530 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1534 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1534 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x153c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x153c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1540 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1540 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1548 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1548 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x154c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x154c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1554 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1554 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1558 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1558 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1560 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1560 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1564 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1564 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x156c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x156c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1570 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1570 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1578 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1578 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x157c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x157c references non-executable section '.debug_str'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
