Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599042;
	b=J07ZcTi26aJrfS8Zjg/88+89HUa41YaEXA7yKJD9evt75RzFj4Xt/CZe4AWYmB48fVEU
	 aCgxa9hghioRyAYcWT4ZPcEwgAKkeg6kG8ALgczKYdaBDTk2wAAE0m/tPPIi/bdPgYVRC
	 ybTK4i+YYW0zp67rZfn1rkcRhxP97R9Qvozfu1yeFEtVyykX47lRKwpvngzH1ngUhUOqv
	 4oUQl98dR2Kyi0ow+zk6NlXkuu8Bma4qHX7ZEKhWTA6wNB3J1px5D1bVg2o7HZd+rhN3E
	 nUUFxukiA35imQMh/h3QjNcDKlNFxgo/r1xnUbhyyIMSC2JiysxM/d4/CPO/guCBGYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4CTxP1V0nPhPdKfuIn2RlWI7RCH5IRJlM9LoVFKjlOk=;
	b=iX82IY68sX5h20H8YdzUD7w1dyaqbuN95lK47NGez2m+JlSNxnrFPVK0sPHMZaxEyw0F
	 Meh0cykZFf6fD1rVUncLSUPFToI4zPNE/hznyeKZcFGB0YfA9K7WDAfkqrmIqI75fwW13
	 GdH4YMkhBv4vsc6osfif0kT9ywADK5pCq3FxKkcJYq44XRM4hZi008r6Y0mQuU7OfeWx3
	 HYq08k2OL/Vowv48No9GPyEMPQ7RlI039IA9M9CvspC/XDyWVr4o9QGqGBwO1EIVlpJqu
	 hvB+ee7E1orq7y1iPB9erBOPGfSZ6MFf2TvOsG9Tg0Hv58g6ID79eNcAgC6x71dOLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DMmic2C0;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51FD606A326
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 23:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51FD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DMmic2C0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796599041; x=1828135041;
  h=date:from:to:cc:subject:message-id;
  bh=4CTxP1V0nPhPdKfuIn2RlWI7RCH5IRJlM9LoVFKjlOk=;
  b=DMmic2C0oJGmxhqrIvebnVmN1CDpUOlGAx76Kkq/bOp6sacZVbMA9F49
   iwWhC6T1pGC+38Dyo7kcEipYojUlG3rO+m0AwXtJcHVf39AYn9hDjS2X1
   7LoFw48UH8lGXFw7f6QajJh/AA+sHN5BRMErdWxEecDQsMOTq3UKyXHDO
   ++TOh3enEjxTql77x1KoEPMV1KXkrWDTyjyGee/KkKLVYjeAQFjMUpj0E
   bqgINMCqzaawT17YBTcMWK3cuGOdupmP0D+j3xGY2l6jw4xtPrPcXli6r
   dkRyHr3Tb8mHurmOpepmsRFJ1lZQMHM3X9cbHEgoYDfBQ9eccANCR36Vu
   g==;
X-CSE-ConnectionGUID: kuChcHXIQNq5OiEoAHNMbQ==
X-CSE-MsgGUID: PIcBs6DxTN2pOXU/52lyGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5521377"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5521377"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 15:17:21 -0800
X-CSE-ConnectionGUID: KIPodRPTRTaw7RijNCz+zg==
X-CSE-MsgGUID: R0aZuKJaTpKlX0E5EFP9TA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14850832"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 06 Dec 2026 15:17:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaLTp-000000005Ek-2L4W;
	Sun, 06 Dec 2026 23:17:17 +0000
Date: Mon, 07 Dec 2026 00:16:35 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [sashal-linus-next:linus-next 42/45]
 fs/btrfs/disk-io.c:1868:(.text.unlikely+0xcd4): dangerous relocation: call0:
 call target out of range: __might_sleep
Message-ID: <20261207000621.ty3crC7n-lkp@intel.com>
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
TO: Sasha Levin <sashal@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sashal/linus-next.git linus-next
head:   dc4f7cef6108bb4d54f196707f7bbd87dea16025
commit: 02deaafc2b14bdea395be3c6179e1bcd5813ab69 [42/45] Merge branch 'tracing-next' into all-next
:::::: branch date: 8 hours ago
:::::: commit date: 8 hours ago
config: xtensa-randconfig-r2311-20261206 (https://download.01.org/0day-ci/archive/20261207/20261207000621.ty3crC7n-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207000621.ty3crC7n-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207000621.ty3crC7n-lkp@intel.com/

All errors (new ones prefixed by >>):

   fs/btrfs/disk-io.o: in function `free_root_extent_buffers':
>> fs/btrfs/disk-io.c:1868:(.text.unlikely+0xcd4): dangerous relocation: call0: call target out of range: __might_sleep


vim +1868 fs/btrfs/disk-io.c

7abadb6431a057 Liu Bo  2013-03-17  1865  
2e9f5954978cd5 Rashika 2013-10-31  1866  static void free_root_extent_buffers(struct btrfs_root *root)
2e9f5954978cd5 Rashika 2013-10-31  1867  {
2e9f5954978cd5 Rashika 2013-10-31 @1868  	if (root) {
2e9f5954978cd5 Rashika 2013-10-31  1869  		free_extent_buffer(root->node);
2e9f5954978cd5 Rashika 2013-10-31  1870  		free_extent_buffer(root->commit_root);
2e9f5954978cd5 Rashika 2013-10-31  1871  		root->node = NULL;
2e9f5954978cd5 Rashika 2013-10-31  1872  		root->commit_root = NULL;
2e9f5954978cd5 Rashika 2013-10-31  1873  	}
2e9f5954978cd5 Rashika 2013-10-31  1874  }
2e9f5954978cd5 Rashika 2013-10-31  1875  

:::::: The code at line 1868 was first introduced by commit
:::::: 2e9f5954978cd5b0c26e6eeb9fd4ccbdce0f5ecc btrfs: Add helper function for free_root_pointers()

:::::: TO: Rashika <rashika.kheria@gmail.com>
:::::: CC: Chris Mason <chris.mason@fusionio.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
