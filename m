Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992706;
	b=ZW9EHMBozqt+uvO6k4vytGfHzaSCR3nZPVGt3U1x63zdTsTKwh6UJARabauv1dAYvtwW
	 MTH7Yy54DylM80F2G1XL/PVfCMVs4PfNIrX0mhAT3dPV5GyRMrbsjnnA//kNKSdy4r6WA
	 1bzEix8OnnHrVmQmrOCQMNaERRS4H6L8YsfK80Io549TKXQjga/tndY8tJysfkyRDrxIT
	 IywjjjmoKTa6pf81AzKsbTroWbpE0NMQ4mcusNAXPoizH8CLuEkbi+fUInr8gghC4iBN/
	 BKH1CtQ7Fk7iVk0jlke1aocDOIXtuISTKaNrcS63UaW8QpVY9Fa6mi4hiGlkcyq52Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992706;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=J112iiAfOfBX88+xxExmIgEGXE7UU7094JE5NDUHRdM=;
	b=PtjMFOJexpOrdY6dgfLl0ljdv1zZ+rFAozl5Srsp56gbLveBE9M9EokaperLdJ9FXUa8
	 /GOCneGcTbFi3UAV7pXozyX9EutUyliEitya+r8zBB0elTbjLhIB0d5RRoM79JfqNT3AD
	 048c8xFs1IWJ7LLSpXLAY8h8JhblDFnm9lgF5gK7VRgTgrR4Dct7cdBPXR2zN4kdc8NO6
	 ibxg+TFzyRd99XLZa1ryLcHYfR1Vc3UlaSAXeP3ZID8WeSG0bPZGmoEXLFTs4yn3ei0Al
	 3/3sleHI02kifdcG4BZyETE8db607O0QQENlfY+FPKL+DS+TfrjAP/vRZCWH4keMG+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nnlkmVoW;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5B3606A330
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 12:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B5B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nnlkmVoW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796992702; x=1828528702;
  h=date:from:to:cc:subject:message-id;
  bh=J112iiAfOfBX88+xxExmIgEGXE7UU7094JE5NDUHRdM=;
  b=nnlkmVoWnXTwmJd4FJwCQ0KhJ2ZqC1tHpU65lLv41b1yQSVJBOaTdvuL
   ZNKdbhdvjJOi6FdC8fvy29Kzz4Q4TWGDjmE1f7DDlvfj89M9V9X74dbJs
   6o92ckhsUYKHe5ylN19waEKPxHgkuGf1PXrlU2myP5Z0hm5T2ojhXUUjf
   YL76rDxoFc0NB8ntGEIOH0/i7ICADzjWXe5+vZ2kSQCZBK2DCiMZcpmgi
   3rxs3UBIeYZ1gLKf4FjtrpAfFxw/XV+z5/KdPBhBp0TFmMBLyP4v1cx7Q
   O7uH6kOe1GcxeLQzeExsGxJWa1V4sNVqoJ+2khyRGJhKGZFKu/S1BE7f8
   g==;
X-CSE-ConnectionGUID: cj9pTg3ORryBS11Pidt2EA==
X-CSE-MsgGUID: 9sbgeO7WQ7iKT2mUgwdwGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6060503"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6060503"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:38:17 -0800
X-CSE-ConnectionGUID: k2XuOjeHRrm0HuiHQAIMZw==
X-CSE-MsgGUID: eFhDj7Q7Q+KIZN6IvJL2jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16263654"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 11 Dec 2026 04:38:16 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbzt7-000000001uN-43Rx;
	Fri, 11 Dec 2026 12:38:13 +0000
Date: Fri, 11 Dec 2026 13:37:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: tree-checker.c:(.text+0x102856): dangerous relocation:
 unexpected relocation
Message-ID: <20261211133641.t4lBVYML-lkp@intel.com>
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
head:   b3b75d4f18c4fe2f2be3cb718095483d46330808
commit: b18f0f8334e6d7e4ed4baf1f404658537659cb57 btrfs: tree-checker: validate parent field for inode extref items
date:   3 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 3 months ago
config: xtensa-randconfig-r2104-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211133641.t4lBVYML-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211133641.t4lBVYML-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b18f0f8334e6 ("btrfs: tree-checker: validate parent field for inode extref items")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211133641.t4lBVYML-lkp@intel.com/

All errors (new ones prefixed by >>):

   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x101de5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x101e50): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x101f01): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x101f7a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x101fa8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1020cc): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102238): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10229e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1022de): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1023c1): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10249c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102526): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1025dc): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102612): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102680): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1026b4): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102725): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102804): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1029e6): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102ac0): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102b14): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102be5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102bfc): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102c51): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102d94): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102e02): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102e24): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x102e61): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1030a7): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1030c2): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x103175): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1031e4): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x103220): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x103352): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10357e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x103641): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10370b): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1037d7): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x103974): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10adb5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10af03): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10b020): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10b126): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10ba7f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10baff): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10bf1e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10bfad): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10c264): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10c6d3): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10cc9c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10d56a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10e422): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10e483): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10e62a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10e7e3): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10ed63): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10eddc): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10f5d1): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10f961): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10f98f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x10fdb5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1102ad): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x110346): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x110496): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x110db2): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1112af): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x111740): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x112536): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11263a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x112d87): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11cc80): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11d4a2): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11d4fd): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11d9c8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11db14): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11dc3c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11e36f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11e49e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11e5a7): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11e68a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11f06b): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11f193): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x11f2bf): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x127776): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x127776): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x127847): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x127cf9): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x127fae): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x12802c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1285f7): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x128e37): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x128e6c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x128ee8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x128f92): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x128fdc): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x129071): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x1293af): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x129417): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x12952c): could not decode instruction; possible configuration mismatch
   fs/btrfs/btrfs.o: in function `check_leaf_item':
>> tree-checker.c:(.text+0x102856): dangerous relocation: unexpected relocation

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
