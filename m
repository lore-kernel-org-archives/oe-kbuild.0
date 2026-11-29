Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965622;
	b=RYs+Mvy6m+dT9ET0lAuLaBXNQJZC+DdKD3DyUe0KFQ7FeVa0IbTaboHHGe0pCP0FY3Mq
	 mJh/cw3hGom/C9CKs8RyMVgEIGgV3aJRjlVTfpA4U1WrstH3bnhuvVH1wzAH4XoM3QPR/
	 NlT8xDiu2CeD7Nezey7xHOz7EtJP+SmzHU3XgB+DUZFuCLjx0Nwtuspu4ZLAWhMeVF79L
	 bWZIbBxkF3epx0raQ42osxgRZFbSBeGetgyMqJVBvjjmP4oZmEj0ido9ttzq/K50A+FuE
	 o3OKmFhwAw7Ykb4+yqnwcecuLpOKW7NQ4SrMn044tB+VKPy+m5R2YTQqascBgVq+aPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=iyCT4I24mL/dHrVhLOb7BTnCthVXoz74saiF25sGU5w=;
	b=fnwiD8IPtaI+ip0+LSF5jn+JyYRKDQVFf4HRqjSr7qLjkNmQJX1HVc5G09kFb8xuyzZH
	 +NlOYZYSjryoRfoCX7JRF9YZfDvhxo9W1jIkRmkBDnGQD0mXx5TXpDj+seJ92IlGHwWEL
	 ZmOLLxT9gzH9YvA5kQVz56+RIIF1cGX1xwAn4iR6TpAIiQbIog4WA5UuaRCJIMp/wXeCh
	 21KJ6PlOPWAl/d8FUbnJlNc9JW/Vbjll9haJ0JP11pwCE8betJ8Q1VOYiA+9y6OdUmzgR
	 cCYyEnluIy/FuHHNjR6m9r15AYp2LsH+Pb/G8nieFH1T5jvyyMSciHUwpm0RGwwMTuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KDVe8Nv2;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81033606A31C
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 15:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81033606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KDVe8Nv2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795965623; x=1827501623;
  h=date:from:to:cc:subject:message-id;
  bh=VmYKB+NV+BG9RxQ7HQgniwmO/x4EFgu8/NJ42OqoOCY=;
  b=KDVe8Nv2hexrUeZmd73YjH7ID9zyF6EnVvLjiiRc+lKRJTvTkH7z3NnV
   qVkLrWYiWbAPQBJ5Bdi3pLCGAcRRI8XMzOuKevn9zZqj2aIeiIboeDp08
   Bxl/Iq1H15EYv4A99Pco9WyQIE03Rqkp42zaIf00D4eaBFyoARgh1LntL
   qzbVoRW5Talmf5ga0odHSG0dI3aNWfX1Ls1WjRnRgYOlRmznc+U3RA0k4
   ckqZW2d0DfM8Qy9zyIxQXPTNfkXIKxlrSva8xBnvtqdZTYnkpULzTU0mC
   UxGNz80qYbWdKogBEOrQ55HwG7fgPHnPPeiLhJAX7c1aGOnCj8NWADq9e
   Q==;
X-CSE-ConnectionGUID: xRY8k7jIQwCP/5vGRfsLMA==
X-CSE-MsgGUID: t+zZwUwWS9qEpobnnSxXow==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4691690"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4691690"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 07:20:21 -0800
X-CSE-ConnectionGUID: 0hSIMck8SBiXW2bkjgu/LQ==
X-CSE-MsgGUID: vmc5t9o6QXq1ilOnQWFT6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12783371"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 07:20:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXghN-0000000015Y-28JZ;
	Sun, 29 Nov 2026 15:20:17 +0000
Date: Sun, 29 Nov 2026 16:19:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:reclaim-ext 238/249] zswap.c:(.text+0x3af8):
 relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol
 `memcg_list_lru_alloc'
Message-ID: <20261129161017.K80aUk6m-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   343877146c4c695d103e5a7daf6c2a759a963c3f
commit: d364278c2636a6458ef09d065b1570f4c033e1fb [238/249] mm: Let zswap store a folio in pieces
:::::: branch date: 3 hours ago
:::::: commit date: 15 hours ago
config: openrisc-randconfig-2000-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129161017.K80aUk6m-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129161017.K80aUk6m-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129161017.K80aUk6m-lkp@intel.com/

All errors (new ones prefixed by >>):

   or1k-linux-ld: mm/zswap.o: in function `zswap_store_begin':
   zswap.c:(.text+0x3af8): undefined reference to `memcg_list_lru_alloc'
>> zswap.c:(.text+0x3af8): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `memcg_list_lru_alloc'
   `.exit.text' referenced in section `__jump_table' of fs/fuse/inode.o: defined in discarded section `.exit.text' of fs/fuse/inode.o
   `.exit.text' referenced in section `__jump_table' of fs/fuse/inode.o: defined in discarded section `.exit.text' of fs/fuse/inode.o
   `.exit.text' referenced in section `__jump_table' of drivers/rapidio/rio_cm.o: defined in discarded section `.exit.text' of drivers/rapidio/rio_cm.o
   `.exit.text' referenced in section `__jump_table' of drivers/rapidio/rio_cm.o: defined in discarded section `.exit.text' of drivers/rapidio/rio_cm.o
   `.exit.text' referenced in section `__jump_table' of drivers/rapidio/switches/idt_gen3.o: defined in discarded section `.exit.text' of drivers/rapidio/switches/idt_gen3.o
   `.exit.text' referenced in section `__jump_table' of drivers/rapidio/switches/idt_gen3.o: defined in discarded section `.exit.text' of drivers/rapidio/switches/idt_gen3.o
   `.exit.text' referenced in section `__jump_table' of drivers/rapidio/switches/idt_gen3.o: defined in discarded section `.exit.text' of drivers/rapidio/switches/idt_gen3.o
   `.exit.text' referenced in section `__jump_table' of drivers/rapidio/switches/idt_gen3.o: defined in discarded section `.exit.text' of drivers/rapidio/switches/idt_gen3.o
   `.exit.text' referenced in section `__jump_table' of drivers/target/target_core_configfs.o: defined in discarded section `.exit.text' of drivers/target/target_core_configfs.o
   `.exit.text' referenced in section `__jump_table' of drivers/target/target_core_configfs.o: defined in discarded section `.exit.text' of drivers/target/target_core_configfs.o

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
