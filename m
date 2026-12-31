Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755385;
	b=4/Tjv52QDesb2GmVyDzONdDhp9WsSCT2kd3T5fysoiTCzrGRTSxoIcUksjOzFBEOGI++
	 7dMWlcDAH355ORuhT43qLu0dxnJYf1MhKGgZODAQugc4j6khz0A6wizJmP0+StNaR/MgV
	 VBh/N/4aYx3cjB5JvUpCkmrES6Tqm8X9D6MMIYeV1bNVUUqHI8QQ5MOlKyXcAoKA1QpA0
	 BBUy8hPaNthCNe4Y7Ill3O+uqbU7HISPg4umffVz2M1RY0U/8O8z3W1G6CULT+NWyLdFp
	 btwQShC/6+bnTS0Y2pIibi50n6lRfCktjr8CM/DLfRE2Z7vAzU2iWPAufUWl6mYmfLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755385;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=QG/nj4Jv0Hzxv7pESCDCGmgCDaMkaj9NjJ1ToI1gINs=;
	b=4oUTyBC3Qlcr0uIHA2CwKdtt3VAUKd2D2yz96uUbX+OvRPZ2R0sZAh9GpaQUcJFWW00S
	 ZCeLQkSuWDcHT0HqVgi6giNdgoYb2TW/RcxlFL1FBKHbMvhA9G1DSm9fXBhq5Mk1AWnlv
	 FUzw65w0dO6YfRj0JUbK3Li5r1lx8qNqe0uzqBiTcIp4LXvpQQKenj/mXNB2cCpuuP/Aa
	 PjOV0he/RlLu/2G/29Xs8H047NbYB6t9wcOnu84O9J1gffNztKlkVcVM5CMzFbxg4b5Sp
	 fBYYMHLYb2LqLNHwFXriBWZ4p+++JFDLAbFWY4NdzJnOONYgkXYXDeT1Gd/2OcndClw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c+j9kZ6+;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA997606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 22:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA997606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c+j9kZ6+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798755385; x=1830291385;
  h=date:from:to:cc:subject:message-id;
  bh=QG/nj4Jv0Hzxv7pESCDCGmgCDaMkaj9NjJ1ToI1gINs=;
  b=c+j9kZ6+h/iGAgngaxB/wqInPFr/K+DmBW+b3gcsy/GMP06G2bpXRN9V
   qFMwExaDnywqMssugurWGby5h2YagAbilvcJoCY+8JGnQRAJ5ifHzmSSg
   wMyndH1G/yfaI2vmkcXItCzpS6ofgMsx8RHs+eACyioluzoze/UHTniXj
   kP/KrdNhZe+qi0Fy+ypUDMjIJu2bf/Kzp8dwrT7dAYHHJvhVBUqTkxsCw
   /1lVDIrS5O3txByBT87vOLBFGkNaoPYP0MEVt7jJWCb26xcXiOLln2ndW
   wiBe+4Y7d46LFBhui89WMzJI+HaEzjz3L1TNsmg5qrEj6NL2KHg27AUTe
   Q==;
X-CSE-ConnectionGUID: 94RA5juyS8uEecMtqOL4cQ==
X-CSE-MsgGUID: r56+mQhVTIiov7iKNq9o3w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7569073"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7569073"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 14:16:24 -0800
X-CSE-ConnectionGUID: dbW8SrE/REO+V3f3pWS0SQ==
X-CSE-MsgGUID: lG7+/9LBRYWhSuZYsZL7KQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21012813"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 14:16:23 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjORZ-000000000dP-0HEi;
	Thu, 31 Dec 2026 22:16:21 +0000
Date: Thu, 31 Dec 2026 23:15:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/btrfs/block-group.c:4758:1-20:
 btrfs_use_block_group_size_class() asserts &bg->lock is held but lacks
 __must_hold(&bg->lock) or __must_hold_shared(&bg->lock); check prototype
Message-ID: <20261231230548.3iNzFrGQ-lkp@intel.com>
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
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: 954f3217f60277ea035d747275df0ec5c68ad65c btrfs: assert block group is locked in btrfs_use_block_group_size_class()
date:   11 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 11 months ago
config: riscv-randconfig-r2100-20261230 (https://download.01.org/0day-ci/archive/20261231/20261231230548.3iNzFrGQ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 954f3217f602 ("btrfs: assert block group is locked in btrfs_use_block_group_size_class()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231230548.3iNzFrGQ-lkp@intel.com/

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
