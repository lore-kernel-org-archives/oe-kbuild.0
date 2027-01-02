Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798852207;
	b=GbwFfTSzm3ggPI2jdvvdVba9ivC1bIclU6W/K6rCfzL/epzWPZryyDzuAd1c2ug/1f1e
	 b4+ibh/n7vhBe/pIMYvXLJycCqtEJU1+s77Mv9VsZy+M0fJzwQfIn7BC7UJVAnydAoFFe
	 AHkK9fMkHe2R4S18pcFQTTVAuK9X7tQBQzZAX2DqGkCK2vwV4hrVav6vxd5dUEgpPoZA/
	 ZH4apRXZygYItQGpwEf4/UpU6ZqiABS/6NvdROtRbZ3X0vw9yZs1RpV9khg0otxE/o7hn
	 snyJ7UWhqY2T9FlVph8QchP4yibYvdz+S39NvyMSd45UuLMkp95W5+Q31j9F47Rnnwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798852207;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=si/aOSaeXLfjvEmRnXfkIRqFm3NohGZxhMGmUgMScTo=;
	b=AK2tO4yHyt0CILonsNyDe6H+iWSP2+OEQltzMxeBCB4/M68BDekx6UqNnZA3zfPRXkHh
	 HKJlSZq2D5/rgpa3ARZ2oOT2rrzAmcQUS+Y/fpnIPv/NqgBrX7tukVo/i1qM1+DryeKM+
	 bHC0mkDkvdeRRFnMmEt+ZfXLLsFMqtESqqrhqSopotyZ+aaDtEHKctW87qHHk22PikHW/
	 ZE5Y/RypyyPrT901ypgoxSvhn2SjBLavKjCXSTYsggXM4GzNAV4NOrIJZ8eP6Yu7HIi/M
	 fODwFz1fCY7G+zWtBcIiElCcZxa14ax8sKnVRVh7nB2cOm+p8Ww8oOex6mGr2qj1EfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PTC7iySt;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1437606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 01:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1437606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PTC7iySt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798852208; x=1830388208;
  h=date:from:to:cc:subject:message-id;
  bh=si/aOSaeXLfjvEmRnXfkIRqFm3NohGZxhMGmUgMScTo=;
  b=PTC7iyStEaU8qrTXIGT3m/1iYY4KfVa0ligaiO6/wmaHs0UpPM1VmIDU
   EXfGnF+y8JyzbSXTBKRP00jTaZTQnGLI7a9t2PDrm70n+j82o21KDpp20
   TMuXHZYmJ6kyPbozoT3TKnTxAAf4bWaJUs5d/LgdADhhYvKD+3akv3N8K
   SU8UvH+Y0yFNxmXxtVxhme0nDC/x0KGae60KTbcUOPEvVHDPnPDOCEP2K
   PgDMfJOBabPuZ1ZrYbR749sp/Q5eg+4+AzKEjKPO+TZwioRKq3q1ZxlJ9
   O8MkIcKm+rMO6AL9K6nAclxAj1jsi0FnhUHDSzWLfC6EDQgB+15pIkzEq
   A==;
X-CSE-ConnectionGUID: 8RajZlebQAuTr1dmiB0JMA==
X-CSE-MsgGUID: +2cDvJv+R5WBXnKECu8e5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7686141"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7686141"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 17:10:03 -0800
X-CSE-ConnectionGUID: ngxwuugsT/iAoqqIB9DS7A==
X-CSE-MsgGUID: CFrL3zQHQamLMnN8kYLXCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21468920"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Jan 2027 17:10:01 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjnd7-0000000016J-0bbn;
	Sat, 02 Jan 2027 01:09:57 +0000
Date: Sat, 02 Jan 2027 02:09:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/btrfs/block-group.c:4758:1-20:
 btrfs_use_block_group_size_class() asserts &bg->lock is held but lacks
 __must_hold(&bg->lock) or __must_hold_shared(&bg->lock); check prototype
Message-ID: <20270102020634.PkDaDwBv-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Filipe Manana <fdmanana@suse.com>
CC: David Sterba <dsterba@suse.com>
CC: Johannes Thumshirn <johannes.thumshirn@wdc.com>
CC: Qu Wenruo <wqu@suse.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 954f3217f60277ea035d747275df0ec5c68ad65c btrfs: assert block group is locked in btrfs_use_block_group_size_class()
date:   11 months ago
:::::: branch date: 26 hours ago
:::::: commit date: 11 months ago
config: riscv-randconfig-r2100-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102020634.PkDaDwBv-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 954f3217f602 ("btrfs: assert block group is locked in btrfs_use_block_group_size_class()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102020634.PkDaDwBv-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/btrfs/block-group.c:4758:1-20: btrfs_use_block_group_size_class() asserts &bg->lock is held but lacks __must_hold(&bg->lock) or __must_hold_shared(&bg->lock); check prototype
   fs/btrfs/block-group.c:695:1-20: load_block_group_size_class() asserts &caching_ctl->mutex is held but lacks __must_hold(&caching_ctl->mutex) or __must_hold_shared(&caching_ctl->mutex)

vim +4758 fs/btrfs/block-group.c

52bb7a2166af490 Boris Burkov  2022-12-15  4734  
52bb7a2166af490 Boris Burkov  2022-12-15  4735  /*
52bb7a2166af490 Boris Burkov  2022-12-15  4736   * Handle a block group allocating an extent in a size class
52bb7a2166af490 Boris Burkov  2022-12-15  4737   *
52bb7a2166af490 Boris Burkov  2022-12-15  4738   * @bg:				The block group we allocated in.
52bb7a2166af490 Boris Burkov  2022-12-15  4739   * @size_class:			The size class of the allocation.
52bb7a2166af490 Boris Burkov  2022-12-15  4740   * @force_wrong_size_class:	Whether we are desperate enough to allow
52bb7a2166af490 Boris Burkov  2022-12-15  4741   *				mismatched size classes.
52bb7a2166af490 Boris Burkov  2022-12-15  4742   *
52bb7a2166af490 Boris Burkov  2022-12-15  4743   * Returns: 0 if the size class was valid for this block_group, -EAGAIN in the
52bb7a2166af490 Boris Burkov  2022-12-15  4744   * case of a race that leads to the wrong size class without
52bb7a2166af490 Boris Burkov  2022-12-15  4745   * force_wrong_size_class set.
52bb7a2166af490 Boris Burkov  2022-12-15  4746   *
52bb7a2166af490 Boris Burkov  2022-12-15  4747   * find_free_extent will skip block groups with a mismatched size class until
52bb7a2166af490 Boris Burkov  2022-12-15  4748   * it really needs to avoid ENOSPC. In that case it will set
52bb7a2166af490 Boris Burkov  2022-12-15  4749   * force_wrong_size_class. However, if a block group is newly allocated and
52bb7a2166af490 Boris Burkov  2022-12-15  4750   * doesn't yet have a size class, then it is possible for two allocations of
52bb7a2166af490 Boris Burkov  2022-12-15  4751   * different sizes to race and both try to use it. The loser is caught here and
52bb7a2166af490 Boris Burkov  2022-12-15  4752   * has to retry.
52bb7a2166af490 Boris Burkov  2022-12-15  4753   */
52bb7a2166af490 Boris Burkov  2022-12-15  4754  int btrfs_use_block_group_size_class(struct btrfs_block_group *bg,
52bb7a2166af490 Boris Burkov  2022-12-15  4755  				     enum btrfs_block_group_size_class size_class,
52bb7a2166af490 Boris Burkov  2022-12-15  4756  				     bool force_wrong_size_class)
52bb7a2166af490 Boris Burkov  2022-12-15  4757  {
954f3217f60277e Filipe Manana 2026-01-20 @4758  	lockdep_assert_held(&bg->lock);
52bb7a2166af490 Boris Burkov  2022-12-15  4759  	ASSERT(size_class != BTRFS_BG_SZ_NONE);
52bb7a2166af490 Boris Burkov  2022-12-15  4760  
52bb7a2166af490 Boris Burkov  2022-12-15  4761  	/* The new allocation is in the right size class, do nothing */
52bb7a2166af490 Boris Burkov  2022-12-15  4762  	if (bg->size_class == size_class)
52bb7a2166af490 Boris Burkov  2022-12-15  4763  		return 0;
52bb7a2166af490 Boris Burkov  2022-12-15  4764  	/*
52bb7a2166af490 Boris Burkov  2022-12-15  4765  	 * The new allocation is in a mismatched size class.
52bb7a2166af490 Boris Burkov  2022-12-15  4766  	 * This means one of two things:
52bb7a2166af490 Boris Burkov  2022-12-15  4767  	 *
52bb7a2166af490 Boris Burkov  2022-12-15  4768  	 * 1. Two tasks in find_free_extent for different size_classes raced
52bb7a2166af490 Boris Burkov  2022-12-15  4769  	 *    and hit the same empty block_group. Make the loser try again.
52bb7a2166af490 Boris Burkov  2022-12-15  4770  	 * 2. A call to find_free_extent got desperate enough to set
52bb7a2166af490 Boris Burkov  2022-12-15  4771  	 *    'force_wrong_slab'. Don't change the size_class, but allow the
52bb7a2166af490 Boris Burkov  2022-12-15  4772  	 *    allocation.
52bb7a2166af490 Boris Burkov  2022-12-15  4773  	 */
52bb7a2166af490 Boris Burkov  2022-12-15  4774  	if (bg->size_class != BTRFS_BG_SZ_NONE) {
52bb7a2166af490 Boris Burkov  2022-12-15  4775  		if (force_wrong_size_class)
52bb7a2166af490 Boris Burkov  2022-12-15  4776  			return 0;
52bb7a2166af490 Boris Burkov  2022-12-15  4777  		return -EAGAIN;
52bb7a2166af490 Boris Burkov  2022-12-15  4778  	}
52bb7a2166af490 Boris Burkov  2022-12-15  4779  	/*
52bb7a2166af490 Boris Burkov  2022-12-15  4780  	 * The happy new block group case: the new allocation is the first
52bb7a2166af490 Boris Burkov  2022-12-15  4781  	 * one in the block_group so we set size_class.
52bb7a2166af490 Boris Burkov  2022-12-15  4782  	 */
52bb7a2166af490 Boris Burkov  2022-12-15  4783  	bg->size_class = size_class;
52bb7a2166af490 Boris Burkov  2022-12-15  4784  
52bb7a2166af490 Boris Burkov  2022-12-15  4785  	return 0;
52bb7a2166af490 Boris Burkov  2022-12-15  4786  }
cb0922f264643f0 Boris Burkov  2022-12-15  4787  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
