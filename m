Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790319;
	b=PvrNJlahaocTC4xM33r4vpSp9cSnWk6ok92M/PM3nILbuc4uDClJlGlR7cBTMf8p90KR
	 eciMnt+5wOWFJtEZYvyRBP2tcP0w0w73lI1E2ChJ4EzrxTJjmF0/cW4KIy0RDzBgr6I4+
	 JbGWI/ddeJQUhBgy8x6xDLlK50dkUlEDtluKkEXg4MpiEJcc1CwsEHiVGjiWUjRnGyPEj
	 Wk2XoxLUfPxhZGRjv3flnE+b2mg7PZj/l9BqN7+bLJGIqfg3NJsfndoRMqmLyyEpsyTQW
	 W9Fxz9LpDFZkxnjUDLFYuc2X4gd9X40ApWuDAlFf5GFO7TvCKbiTCzpvo50SiulZqyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790319;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eGj0GU3zQ6SCTPxuWh0ylEGG0wjKW05fBkuVem2/G6A=;
	b=fYcCT4SzLNPL8zetrWKYeup+wqmPt+656/xBqi2i76bJdvRfBshZqClxGISz/+Asoc1z
	 ZV10jqQyQIcsg6txhjPUFs2+Y5v4mfEgQmM+AbGbwhWLaaUVdVUFEGO0Qk3ZmC5zZPpdy
	 LkuLNJfYZ5PFkd06vBdJZmqLKlZbDdacBJ825Z0fXLhGTZTrEVwq6NjSxK/OCkob24Hl2
	 7sooG5VlKG7xcsO6jv/z6BtnwGeBwiRc17oJOKQYOgZ5y2blwM9o7HWL7o8BNLMNRrVHH
	 g40IPPwswHXwY5+VwNtP+EMvEn9IwPwhErsUTF3STCJDwFiBb0A1YBGmJndXWP+pzuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WeWY91BL;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B3A606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 07:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WeWY91BL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798790318; x=1830326318;
  h=date:from:to:cc:subject:message-id;
  bh=eGj0GU3zQ6SCTPxuWh0ylEGG0wjKW05fBkuVem2/G6A=;
  b=WeWY91BLtvl9rl+mPwFQ9W7m8pK5RFMakpTJ8XexHoOFe2ciLvZSY9EY
   W5T5PULLBrvplR5ok6nGv0ZNF5de4LN0HNaB5V2VR//Oa0jQsSaB4zAJM
   j4tLGQsFzSO0sWWzqRNA9SmBUbvTy33E8dgEARq9YN+T0OmGrj0pJrShF
   g+1MRBt1VjYZspcLMQVS2RDRoiL6AVpVmiUDMb1YWoRLT/QCWJP3Dg7GN
   Ci0YoZgbbjijJ4XxduSuK2d8YDAiIN4xE4/oXqSspAy/7+Xb00skCAqjD
   h5AU2PyBYUeLol+C5lXp6sARcb+71HPHFGHp8VNPBj+M/jhtQIzPjYqrR
   g==;
X-CSE-ConnectionGUID: uvbYxeFvRVSrj6COW5ahtA==
X-CSE-MsgGUID: FvNEHqM3STOlkZb+5T3vrA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7584014"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7584014"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:58:38 -0800
X-CSE-ConnectionGUID: RMvKD7k+Qj+l4eep1lahOg==
X-CSE-MsgGUID: iRBaa3dJRhuwveoqjRWxMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21362978"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 31 Dec 2026 23:58:37 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjXX1-000000000r9-02dR;
	Fri, 01 Jan 2027 07:58:35 +0000
Date: Fri, 01 Jan 2027 08:58:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: tree-checker.c:(.text+0xe2abe): dangerous relocation: cannot
 decode instruction format
Message-ID: <20270101085158.WNbyTbJN-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 2a4513ab53361360329b7ad1496d666b7433289e btrfs: tree-checker: validate key offset for inode ref keys
date:   4 months ago
:::::: branch date: 8 hours ago
:::::: commit date: 4 months ago
config: xtensa-randconfig-r2303-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101085158.WNbyTbJN-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101085158.WNbyTbJN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2a4513ab5336 ("btrfs: tree-checker: validate key offset for inode ref keys")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270101085158.WNbyTbJN-lkp@intel.com/

All errors (new ones prefixed by >>):

   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0247): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0320): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0378): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0394): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe048e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0524): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe054e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe057d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe05b4): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe05d9): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe05f8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0705): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe07d8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0830): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0854): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0965): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe09a1): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0a08): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0a21): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0a8d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0aa8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0af9): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0b6d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0bda): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0cf1): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0d26): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0d60): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0d8e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0df8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0e20): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0eb9): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0ed1): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0f0c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0f51): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe0f88): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe116c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe124e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe154e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe15ea): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe160a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1625): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe16a5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1735): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1831): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1880): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1921): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe19fd): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1a5c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1aa8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1b2d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1b60): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1b95): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1c1c): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1cb2): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1ef9): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1f4f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe1f9d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2099): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2105): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2139): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2259): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe23c6): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe242d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe246e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2536): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe25c8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe25f4): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe26bc): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe274e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe282d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2868): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe28dd): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2911): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe297d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2a64): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2c44): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2ce3): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2d2f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2de5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2dfc): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2e46): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe2f98): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe3005): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe302a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe3068): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe3285): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe32a1): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe333b): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe33a0): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe33d3): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe34e6): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe36cd): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe378b): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe383d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe38f8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xe3a48): could not decode instruction; possible configuration mismatch
   fs/btrfs/btrfs.o: in function `check_extent_item':
   tree-checker.c:(.text+0xe0afb): dangerous relocation: movi.n: cannot encode
   fs/btrfs/btrfs.o: in function `check_leaf_item':
   tree-checker.c:(.text+0xe2a70): dangerous relocation: unexpected relocation
>> tree-checker.c:(.text+0xe2abe): dangerous relocation: cannot decode instruction format

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
