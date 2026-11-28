Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795886028;
	b=TwBXXp5dARf2PuJ9CT7JHGmt0sNuegt9B+jC+UFKnDI2We7wtb4yjUYKYiu9LJMXu77U
	 YoriQY0Zq08MeT+ca4Z+upVZpyDlFqBZWw6bEQ5CMIMLqQOHtfJAsWlmdqbpENC81WPQh
	 dJJNDwd6RfbgPFn6P8C8kZ8zvsgiXVjVTf0d10jEAjWCfU5ngsPldF3obQTwMzeKHFtNu
	 VeBlxMhNELMU6nCGe+lK8eE0OFskomOPBQWCNvdDoCBCC3ml78Tbqi92jTnaW0vuufKdt
	 zaPyQlkhA7Z6XTB1BtX59fhktLA2lnI8pQfxgrQ8B6O8+lrwmuCF9cMJPIPVe+DNfpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795886028;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DMQhAo1ovLEMkXifb8M7ab9hXpoQpyY5koNWId2wiwI=;
	b=n90q+dGri0EYezZe+RJvGToBMoBxIfxDPd6PykswgjW73X+s3Q54c4hTqM706e3ql5gg
	 7tcBUogAgzYqTV/lEF1ANyx3W72ciKhzlcFpXOKt/ivO2QzoowIHL3cfYgTLg+Nkm0gNa
	 omg1abxzwbkAILmxG39wu/Io8zUFt3CYtd2k1t/y1ZK1DBWJJUCsRXrKuJVu/koPOw+0n
	 zgAfBxLaBN7Kc4PJXD+fnNDBUnzW4cauo/Qwy5U1fuZ/0/PQsC2CQenclNQV5//MhugT3
	 GCUIpKYOuFGNoxAtQkJuldWryjLtWvR78qSEurFMwpp11zyPbyrzomt/2aTsmsF/N7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bzH9mmQu;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB35606A31C
	for <oe-kbuild@lists.linux.dev>; Sat, 28 Nov 2026 17:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB35606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bzH9mmQu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795886028; x=1827422028;
  h=date:from:to:cc:subject:message-id;
  bh=uPJ8b8L3oljopzy9IIlZykCvG+t10tYlBQIsmaWfZb0=;
  b=bzH9mmQu2Mswcpz8ldVOzZH1In7H3H5FIcNy1uGOJz4zRodgjDGzJNWm
   o7BiLAdH3N2/tlfsPWzE+KUtZihdLxFTq9EaILeSXcUh/FxfUhvRYpSgh
   jzhWe/MM9vVyeYAqJ4HeI+ge/wEFGvYzuu8vXsq6330BfmoOwFJtAoTmC
   UGHPAQjix/YVErBucPtdxEA9eEoAIsWroToc5r5aGCH+6DAadMHqp1jUX
   ElextXHH5O4uVJZJzbmHh13sUCMLGu4KvXAeJzmJRx+TGcaT6akMlZ0tQ
   cg5Ly7eXHPhZkjZI4v1551uEKfytwCxHrwxYAtSzAo5VxW1aSXUxlvD3v
   w==;
X-CSE-ConnectionGUID: 89ObaEIJSoylfdb5GyjBtA==
X-CSE-MsgGUID: PQ3s8Xv3QVuoUvqzOKP2Ig==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4607206"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4607206"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 09:13:47 -0800
X-CSE-ConnectionGUID: ugeOy+IKRjanSXcF3TlDWg==
X-CSE-MsgGUID: Wk7S+xUdRLmj+pV913EwJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12998062"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 28 Nov 2026 09:13:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXLzb-000000000kg-2Q4M;
	Sat, 28 Nov 2026 17:13:43 +0000
Date: Sat, 28 Nov 2026 18:13:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: tree-checker.c:(.text+0x108842): dangerous relocation:
 cannot decode instruction format
Message-ID: <20261128180741.yRDiHb7C-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Filipe Manana <fdmanana@suse.com>
CC: David Sterba <dsterba@suse.com>
CC: Boris Burkov <boris@bur.io>
CC: Qu Wenruo <wqu@suse.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
commit: b18f0f8334e6d7e4ed4baf1f404658537659cb57 btrfs: tree-checker: validate parent field for inode extref items
date:   3 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 3 months ago
config: xtensa-randconfig-r2307-20261128 (https://download.01.org/0day-ci/archive/20261128/20261128180741.yRDiHb7C-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261128/20261128180741.yRDiHb7C-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b18f0f8334e6 ("btrfs: tree-checker: validate parent field for inode extref items")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261128180741.yRDiHb7C-lkp@intel.com/

All errors (new ones prefixed by >>):

   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108488): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10851a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108602): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108670): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1086a5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108711): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1087f0): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1089c7): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108ac4): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108b11): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108be5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108bfd): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108c49): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108d84): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108dfa): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108e1c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x108e58): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1090d4): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1090f0): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10919a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10920e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x109240): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x109362): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10956f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10963a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10970a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1097d8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10995a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11088e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11092d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x110eb1): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x110fff): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x111116): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x111145): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11121a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x111637): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x111c76): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x111cde): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1120fe): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x112561): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11279c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x113126): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x113f5f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x113fbe): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x114130): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1142cf): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x114742): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x114857): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1148cb): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x114a92): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x114fd9): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11516c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11550a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x115537): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x115911): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x115dee): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x115e8b): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x115f65): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x116003): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1169fa): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x116f12): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1172b1): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x117311): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x117fb6): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x118026): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1180a6): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x118148): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1181c6): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11870a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x119101): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x124473): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x124bf7): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x124c79): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1251c0): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x125308): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x125437): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x125b2f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x125c34): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x125d33): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x125df7): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x12685c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1269bc): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x126aeb): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1301da): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1301da): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x130285): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x130735): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x130a74): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x130aa8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x13110f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x13112c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x13193c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1319c5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x131a71): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x131ad4): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x131b55): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x131e67): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x131ec7): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x131fb4): could not decode instruction; possible configuration mismatch
   fs/btrfs/btrfs.o: in function `check_leaf_item':
>> tree-checker.c:(.text+0x108842): dangerous relocation: cannot decode instruction format

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
