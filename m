Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304605;
	b=xHV1PxBfb5BKAAwgoGFkf48CHukvWw2/T7eiqrr4qke6V/SSIZcaSZIipBYbaUBaVnRZ
	 ssSvLmhhDQfEBgZOXviunRu+RTO92mrVAEkyeRgtKqykm9Y0XBMxK+u3bbB0x1mPT+rFu
	 tRTjSGg2P3c57iRvlZLMmG94ilkqBX6PIoHu7IWIdJMpq2i1KIHIvjlWyqpR10Pdr6NTy
	 rjR2W/R6S7vtTAjdlAAlFKjuHtpiTbMm8UEgzuo1AdjbvQRHHOaCoFvqlh4EhuXYlJbRK
	 NYWSaJxgeHTEQ3sCvN8cxek9vE/J/Jry1svhOXHbjWp9AxPNpVk40HsBo7jufPdt0IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304605;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6/z36Te7QapTEyatwXM+8Aw8biUvUnet4W5CMG7E6VE=;
	b=ltRXoa6cPl4la3P8R1FssAil6KoB5OMGhEM9K0L9WsTZ5LpkeNlp/LPtYJlrvEgWN6an
	 RtvnzweFf4+rqpOjNtdcqugg6vCmX/K4XQp8C2GUYJYPxDRwxKbbUJaRafnYH7O6V0H4f
	 DYlARKJ6Laej3foPAva0ZTxtF3Js/RmW8xIpQIqcWBArEmtIW/DHNtYvWUVHReTjpDCb9
	 ZH1YCkLCE8sryJ6OzfOiGoPUxtc+1Bxp+pWR97pqIH4tIxKyt8JbVdUef/eAokyIB9wWh
	 R1/VK0jEIb7O71L7hd4x821JGfCvNvk8dofe+oS7fT/B/HBppVniExJlepk68QbGy7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bjl0X7Re;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC99B606A32D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 13:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC99B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bjl0X7Re
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796304606; x=1827840606;
  h=date:from:to:cc:subject:message-id;
  bh=6/z36Te7QapTEyatwXM+8Aw8biUvUnet4W5CMG7E6VE=;
  b=bjl0X7ReKjnMB6OmyK0V0g0XkTOhaPaCKSCCqv1PZU0hPLmPuaf2ptVT
   HmKHPwnYLbNMVAa508F5yI5dD9nRoHLjd8foCWTINoN6leN7mKwXDfSFd
   dqz5Mvf25nKBsP2pP07CqIF54HLu7aB+OgRPF50rposAla+8chAwn/DmZ
   JZyUP9UQCuJMLQCTO//g6cYvDE2bEDfM9ToV3e53pTLuWyfmYFZnwJ0bE
   lvllcHF3+ne/SAAyecXqhLwHdchIQKSsu2+y6J7Ee9UmwRS1cGS9I1nwX
   imGgd2H16+mqviIGqFKaYYcxPVULO6KfQL+wqbOVNxBLR/3yn9MdGQJF8
   Q==;
X-CSE-ConnectionGUID: FA4zUpNJRT+YmqGmoOfpSA==
X-CSE-MsgGUID: cSC7CY8uTHqo5qMGMaaDEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5170542"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5170542"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:30:05 -0800
X-CSE-ConnectionGUID: DHl1KFfuQouSz8m01Fgg5Q==
X-CSE-MsgGUID: hAuh9yiIQEK7ycZseRdibw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14078800"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 05:30:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ6sr-000000003lQ-1gsh;
	Thu, 03 Dec 2026 13:30:01 +0000
Date: Thu, 03 Dec 2026 14:29:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fs/btrfs/tests/zoned-tests.c:61:21: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203143006.xYFN6mGi-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Naohiro Aota <naohiro.aota@wdc.com>
CC: David Sterba <dsterba@suse.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 1ba19a6ea9f27ea383560d3ead6d8f5b773aff33 btrfs: tests: zoned: add tests cases for zoned code
date:   8 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 8 months ago
config: hexagon-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203143006.xYFN6mGi-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203143006.xYFN6mGi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1ba19a6ea9f2 ("btrfs: tests: zoned: add tests cases for zoned code")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203143006.xYFN6mGi-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> fs/btrfs/tests/zoned-tests.c:61:21: sparse: sparse: Initializer entry defined twice
   fs/btrfs/tests/zoned-tests.c:61:21: sparse:   also defined here

vim +61 fs/btrfs/tests/zoned-tests.c

1ba19a6ea9f27ea Naohiro Aota 2026-02-04   39  
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   40  static int test_load_zone_info(struct btrfs_fs_info *fs_info,
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   41  			       const struct load_zone_info_test_vector *test)
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   42  {
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   43  	struct btrfs_block_group *bg __free(btrfs_free_dummy_block_group) = NULL;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   44  	struct btrfs_chunk_map *map __free(btrfs_free_chunk_map) = NULL;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   45  	struct zone_info AUTO_KFREE(zone_info);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   46  	unsigned long AUTO_KFREE(active);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   47  	int ret;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   48  
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   49  	bg = btrfs_alloc_dummy_block_group(fs_info, test->bg_length);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   50  	if (!bg) {
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   51  		test_std_err(TEST_ALLOC_BLOCK_GROUP);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   52  		return -ENOMEM;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   53  	}
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   54  
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   55  	map = btrfs_alloc_chunk_map(test->num_stripes, GFP_KERNEL);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   56  	if (!map) {
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   57  		test_std_err(TEST_ALLOC_EXTENT_MAP);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   58  		return -ENOMEM;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   59  	}
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   60  
1ba19a6ea9f27ea Naohiro Aota 2026-02-04  @61  	zone_info = kcalloc(test->num_stripes, sizeof(*zone_info), GFP_KERNEL);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   62  	if (!zone_info) {
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   63  		test_err("cannot allocate zone info");
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   64  		return -ENOMEM;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   65  	}
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   66  
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   67  	active = bitmap_zalloc(test->num_stripes, GFP_KERNEL);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   68  	if (!zone_info) {
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   69  		test_err("cannot allocate active bitmap");
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   70  		return -ENOMEM;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   71  	}
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   72  
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   73  	map->type = test->raid_type;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   74  	map->num_stripes = test->num_stripes;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   75  	if (test->raid_type == BTRFS_BLOCK_GROUP_RAID10)
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   76  		map->sub_stripes = 2;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   77  	for (int i = 0; i < test->num_stripes; i++) {
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   78  		zone_info[i].physical = 0;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   79  		zone_info[i].alloc_offset = test->alloc_offsets[i];
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   80  		zone_info[i].capacity = ZONE_SIZE;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   81  		if (zone_info[i].alloc_offset && zone_info[i].alloc_offset < ZONE_SIZE)
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   82  			__set_bit(i, active);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   83  	}
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   84  	if (test->degraded)
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   85  		btrfs_set_opt(fs_info->mount_opt, DEGRADED);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   86  	else
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   87  		btrfs_clear_opt(fs_info->mount_opt, DEGRADED);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   88  
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   89  	ret = btrfs_load_block_group_by_raid_type(bg, map, zone_info, active,
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   90  						  test->last_alloc);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   91  
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   92  	if (ret != test->expected_result) {
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   93  		test_err("unexpected return value: ret %d expected %d", ret,
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   94  			 test->expected_result);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   95  		return -EINVAL;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   96  	}
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   97  
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   98  	if (!ret && bg->alloc_offset != test->expected_alloc_offset) {
1ba19a6ea9f27ea Naohiro Aota 2026-02-04   99  		test_err("unexpected alloc_offset: alloc_offset %llu expected %llu",
1ba19a6ea9f27ea Naohiro Aota 2026-02-04  100  			 bg->alloc_offset, test->expected_alloc_offset);
1ba19a6ea9f27ea Naohiro Aota 2026-02-04  101  		return -EINVAL;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04  102  	}
1ba19a6ea9f27ea Naohiro Aota 2026-02-04  103  
1ba19a6ea9f27ea Naohiro Aota 2026-02-04  104  	return 0;
1ba19a6ea9f27ea Naohiro Aota 2026-02-04  105  }
1ba19a6ea9f27ea Naohiro Aota 2026-02-04  106  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
