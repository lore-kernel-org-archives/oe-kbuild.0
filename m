Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319855;
	b=v5Bs9UuXVfo4wkc06PDAKqTIU5jSx6xXR0NXASKGREKkrblp291b4Haah3a15WCIrggV
	 nJOU6yR4JULKMuTqv+aNfDbMiSb6nXy74kLIXFX+AvDL4PUnwxlMvSLC6THliuiM7/qOI
	 AqiuhPERZMSN+9C7wJXM9lVKnqR5k5//pIlmGXYqMxXypTIKi6gRC+u5GzT8oDDN9C9g7
	 UcRapkfjDnYdGXqnsIHmG7tyYS2EtylMNyws8Q/cYUwLvVaTPat3PB1lcmHI2n7zKj1pz
	 lo7aQQuW5WQx4qRSelU63bFi8IhxpuUJYoINBo42MK6Qv42xAV8lFpNZULc5MHrLKng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319855;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oJLEGBeAGFYo2tawQVaz0EpWg8qMwaVdMkA+qwbMnWw=;
	b=kzBoPH/EcYVTu7nd2c4nEIk3b3c1tQvbhKc/sC+lEn3g1/E40LOK0mguPFfvRYswHkDb
	 DrBacJvXUHKyT5VEzpMaDSwHMcE4WhXUxQYuzWhRLRHPw2/dnQH6J6vSUrpVjh5MqZ+A6
	 fpjPwmqan6AaGIVQ2mCK484yUiCKEBVrIC5mHfwQ3d5E6vnPDfG6dWOjAS352ap9AL83Z
	 gVni8eVwTogvCujuPNFAzzLORJnsqqLD8y6Ezk6J2DHs0H87siAvIldIp8uSqLzPkeYZX
	 /e6zHGxCLis07ynQumSk06AmuhSihIxuh5YuBPNWljkdK5d58bFQuVR4ghhhmJs/chQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BSFqIy1Y;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15D1606A681
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 17:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15D1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BSFqIy1Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796319854; x=1827855854;
  h=date:from:to:cc:subject:message-id;
  bh=oJLEGBeAGFYo2tawQVaz0EpWg8qMwaVdMkA+qwbMnWw=;
  b=BSFqIy1YcqwXMYr/R+tCIoUf2ANmxxSIFfSErxc54KZEMEhv5ag/TDM/
   C9ALaumvkx73Gbmgz70jK/a4rztqkFji1dW1hCDYJjEqD1TLrTW1TvwiG
   5NiN+jf3rZ+aSA9Jq7HGofSCEXKf2CUt95KGOrtwLzIUFZWs+rGYI0Wbd
   6P0BNFhvd1HTx7axgOhvK284KKYQXzsV1G+dmD2LYbUkvnDGXCpfO89mf
   Yt1f1l2Mu9aFCmnWFtUlQ8OuDND4d2FEkeDx3U2ytH16LDd5lPpm5NNDT
   f8LQyMFLH8CU2MsQQU2zCDrueAUqzfD1z/icQ0rV3hv8syA27k3mgL0XZ
   Q==;
X-CSE-ConnectionGUID: lKxciwhTRvG7Yaw2IU0vxQ==
X-CSE-MsgGUID: a8yewXnPR8GmNExgioaPlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5337120"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5337120"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:44:13 -0800
X-CSE-ConnectionGUID: da1IIegzR0yq16/VjsZULw==
X-CSE-MsgGUID: DgOkMvwxRu6UMgUdOQ3FvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5349875"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 03 Dec 2026 09:44:13 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZAqo-000000003qu-3VWG;
	Thu, 03 Dec 2026 17:44:10 +0000
Date: Thu, 03 Dec 2026 18:44:05 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hv/mshv_debugfs.c:159:26: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203183301.ik1VGDCV-lkp@intel.com>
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
TO: Nuno Das Neves <nunodasneves@linux.microsoft.com>
CC: Wei Liu <wei.liu@kernel.org>
CC: Stanislav Kinsburskii <skinsburskii@linux.microsoft.com>
CC: Praveen K Paladugu <prapal@linux.microsoft.com>
CC: Mukesh Rathor <mrathor@linux.microsoft.com>
CC: Purna Pavan Chandra Aekkaladevi <paekkaladevi@linux.microsoft.com>
CC: Jinank Jain <jinankjain@microsoft.com>
CC: Michael Kelley <mhklinux@outlook.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: ff225ba9ad71c4c5f900b9aa1b757adafcfb449d mshv: Add debugfs to view hypervisor statistics
date:   10 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 10 months ago
config: x86_64-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203183301.ik1VGDCV-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203183301.ik1VGDCV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ff225ba9ad71 ("mshv: Add debugfs to view hypervisor statistics")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203183301.ik1VGDCV-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hv/mshv_debugfs.c:159:26: sparse: sparse: Initializer entry defined twice
   drivers/hv/mshv_debugfs.c:159:26: sparse:   also defined here
   drivers/hv/mshv_debugfs.c:332:18: sparse: sparse: Initializer entry defined twice
   drivers/hv/mshv_debugfs.c:332:18: sparse:   also defined here
   drivers/hv/mshv_debugfs.c:475:18: sparse: sparse: Initializer entry defined twice
   drivers/hv/mshv_debugfs.c:475:18: sparse:   also defined here
   drivers/hv/mshv_debugfs.c:515:27: sparse: sparse: Initializer entry defined twice
   drivers/hv/mshv_debugfs.c:515:27: sparse:   also defined here

vim +159 drivers/hv/mshv_debugfs.c

ff225ba9ad71c4 Nuno Das Neves 2026-01-28  153  
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  154  static int __init mshv_debugfs_lp_create(struct dentry *parent)
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  155  {
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  156  	struct dentry *lp_dir;
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  157  	int err, lp_index;
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  158  
ff225ba9ad71c4 Nuno Das Neves 2026-01-28 @159  	mshv_lps_stats = kcalloc(mshv_lps_count,
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  160  				 sizeof(*mshv_lps_stats),
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  161  				 GFP_KERNEL_ACCOUNT);
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  162  
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  163  	if (!mshv_lps_stats)
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  164  		return -ENOMEM;
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  165  
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  166  	lp_dir = debugfs_create_dir("lp", parent);
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  167  	if (IS_ERR(lp_dir)) {
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  168  		err = PTR_ERR(lp_dir);
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  169  		goto free_lp_stats;
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  170  	}
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  171  
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  172  	for (lp_index = 0; lp_index < mshv_lps_count; lp_index++) {
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  173  		err = lp_debugfs_create(lp_index, lp_dir);
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  174  		if (err)
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  175  			goto remove_debugfs_lps;
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  176  	}
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  177  
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  178  	mshv_debugfs_lp = lp_dir;
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  179  
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  180  	return 0;
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  181  
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  182  remove_debugfs_lps:
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  183  	for (lp_index -= 1; lp_index >= 0; lp_index--)
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  184  		mshv_lp_stats_unmap(lp_index);
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  185  	debugfs_remove_recursive(lp_dir);
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  186  free_lp_stats:
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  187  	kfree(mshv_lps_stats);
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  188  	mshv_lps_stats = NULL;
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  189  
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  190  	return err;
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  191  }
ff225ba9ad71c4 Nuno Das Neves 2026-01-28  192  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
