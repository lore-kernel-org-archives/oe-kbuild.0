Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339672;
	b=y+zSAMfZqab4Appb2z6aIhGoxCc52lJdhY+OCvDrVQnIMbrHG+LGar3tQNKMdhaVpaDm
	 6owilDdFbhhIpm+yQ3V0LzBMGTmqaoI75+rbdjcVoQQ39GbeYBvq4TBP6qIy812nxmDtZ
	 /DKugrtG4+jToi+FvE0ExUqQNkz2pRyQGd4b558d6Zo/tva+o63J4Mrk+MwFwB6dYhui5
	 RYzoBSHSpxiZZOi2zbq5Zbzj6ZFEbj8fFPgNvcVZjEhN2YxLQCTbuhaXz7hruEXeuxiJJ
	 Eopqz9ps/X6FzbYTNxeBNPuGrXBNNDd0Zn5l9rXP6gTqRF4SRz3/Ynn8u1zM/d9fIZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339672;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vXnaoVI7zoiNYCnRRJ0HCn8Qk3g+j7+4cekbctgG884=;
	b=iFTbS8ZpWqbmRJgehUGEypkpBADvBd226+gF+HdWPHgOupEHlkrnnv0+jZWVNKFFWny0
	 QdjXeM/iJsofSrxVqA2naZtk46hopq/hmQWcAHcyrv/eFqeo0iAzclAp+ZcR/2N2xkpCw
	 FJVgbasGX0P9H5d/hqW5BKNfU2yq6jNy8XNQlmGSKu9mlKcVKGPBQpbdnCAED/c51Ycup
	 bL5K8/jSLCCQtSio6+nCs88OaLNyI1hKZzUyEeXm+bEpFhOMeDbEuKUALNP+6XUQj1EWs
	 8gd52iJh97wcr56OOOi+3mH/rMLQ73eLrjaqHmA9rZiVVRVAM9U2QWCqC/YGUykdH4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lVWjSQZz;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63921606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63921606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lVWjSQZz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339672; x=1827875672;
  h=date:from:to:cc:subject:message-id;
  bh=vXnaoVI7zoiNYCnRRJ0HCn8Qk3g+j7+4cekbctgG884=;
  b=lVWjSQZzvh6kzM3w7we53eJD4k3dKcBxmzUbkT7YxHJrGEJ+o4tOVzF9
   U0u1jjvN9z/S+NxagkdDMkMctj43RqE73unn01KqxuTy1QN7Ve4EHYobx
   oXNevaDearUSHaOjUOehWH2Iy+m9biXXH1cFZrmpwsRKrwM0p7li5ucyM
   +4fwSXBDRRCvyqZqgac0nSOTRkuc620iJn4q2QWBN0Bqqu5hfu73MEBxF
   vhLK7RaiG9kdFCJYPy7XNlhObvYlapNEIK9Jwtw+CACjUzWeGJz3AfPhC
   cd9c04rfeOJHIkbzrk1YCp0VgA+avDd3P7mdtRFEGHdUjbeKWIHDPeGfm
   w==;
X-CSE-ConnectionGUID: Xm7fBPDiRz2RFugkkzYSCQ==
X-CSE-MsgGUID: DGSA4EWWTaqJoH546A2MSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5323829"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5323829"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:14:31 -0800
X-CSE-ConnectionGUID: STaKeAIXSc2SaS5CXpebpQ==
X-CSE-MsgGUID: TLyeAU7uSOa3Y4fPk1N9Xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13966640"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 15:14:30 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZG0R-0000000042M-41O4;
	Thu, 03 Dec 2026 23:14:27 +0000
Date: Fri, 04 Dec 2026 00:14:11 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/ethernet/adi/adin1140.c:774:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261204000640.SaddXZHe-lkp@intel.com>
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
TO: Ciprian Regus <ciprian.regus@analog.com>
CC: Paolo Abeni <pabeni@redhat.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 20e69e671070ab0b712b34a0e8977e8a402aa5eb net: ethernet: adi: Add a driver for the ADIN1140 MACPHY
date:   5 months ago
:::::: branch date: 6 hours ago
:::::: commit date: 5 months ago
config: hexagon-randconfig-r2300-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204000640.SaddXZHe-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204000640.SaddXZHe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 20e69e671070 ("net: ethernet: adi: Add a driver for the ADIN1140 MACPHY")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204000640.SaddXZHe-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/ethernet/adi/adin1140.c:774:9: sparse: sparse: Initializer entry defined twice
   drivers/net/ethernet/adi/adin1140.c:775:9: sparse:   also defined here

vim +774 drivers/net/ethernet/adi/adin1140.c

20e69e671070ab0 Ciprian Regus 2026-07-08  771  
20e69e671070ab0 Ciprian Regus 2026-07-08  772  static const struct of_device_id adin1140_match_table[] = {
20e69e671070ab0 Ciprian Regus 2026-07-08  773  	{ .compatible = "adi,ad3306" },
20e69e671070ab0 Ciprian Regus 2026-07-08 @774  	{ .compatible = "adi,adin1140" },
20e69e671070ab0 Ciprian Regus 2026-07-08  775  	{ }
20e69e671070ab0 Ciprian Regus 2026-07-08  776  };
20e69e671070ab0 Ciprian Regus 2026-07-08  777  MODULE_DEVICE_TABLE(of, adin1140_match_table);
20e69e671070ab0 Ciprian Regus 2026-07-08  778  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
