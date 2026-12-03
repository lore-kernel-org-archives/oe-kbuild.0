Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312231;
	b=upjMfojmGTItX+omLGAgQjVx4itIrK+4Of9xPxl64XCApRhF1G/g7YIPp2nyfdAHCUbN
	 PLP04cJUsQxc47FvTIIj68i6GX/HlG+S54nFdyiMdj9AhT/UQPMYAg1Ob43hZZxdkqipZ
	 2ZQAcg9nY3lJOpUXtUnxPinMbKlqJOiFPWgQuv0y5jYcHcaGxRkGgklUGzrd0wYTPof5F
	 6IO8/dUamjZLnXoEB1XgdshCYK7cPyBR2R/ZcsIc9hHgVrsFfoDvn2TRdB6awYhqTScSB
	 K79IaxlrAdha4hkPV4ytnurrAhE9e+cO3eJGj88fh6t6KP2frvX28g7+JjcXoh7Zimw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312231;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hQixieK1AyJJPvv36/Q/cDkazKxYsAxbEF6WUVuL1ro=;
	b=ijjYkbocacThmyUUzVuL6JKWSgBGGn+QqUp2MAcvdDBDXlsnqvbdBSYNmd8pBPA/SHcl
	 izIXMIkgH/cnPrdjGkNYvLiT9Usqu5Ra6P9iom40ageqXQxYdArs0XUOnQje7Xdat2ug8
	 y62maSY2ZVCt/xkOn7WNjvbKMEPH4iHHtNF2OHhZ2wgftWlS7lUBpPmQHudW0rxy8NQiV
	 QsZXRqA7ZFwJmur6FBHBOXRrE2SKOnEsoOWD5C6GRukMy7muBZpWX1MC7ah6IuC/WW/i1
	 iTNiapxKeOyHZGHHQvOKIrTLYq0zE5TCnlLx8AD4KKEslg5r3oY0uXuTg5F5x4HElWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NJafjmgR;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53828606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 15:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53828606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NJafjmgR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796312231; x=1827848231;
  h=date:from:to:cc:subject:message-id;
  bh=hQixieK1AyJJPvv36/Q/cDkazKxYsAxbEF6WUVuL1ro=;
  b=NJafjmgRiRvl57jz7ThBQUQXLEIdZC1S/19ln0xdBo0BL9akar9Sakyi
   rcuArpGZKZDj4q3UC16EpEWPTnaxNhW9ixvddbhFHpJXsFmQKNgnrUTiJ
   XpTiRXrmH56TWGp0lEZv7VOx97WGCNqgFS8qoUbcPNfMHHRij3FebpCXL
   JU8xMFcSAIVKK2UoGXI/33KWmsMalGlrQzhlq5SY+3lmVG8IE8DRFqBR1
   ykp5Ik42rxqnbikeDMkQtzQ8fMLaHb/12oH3YlZeoNqkUxbPp048aykKF
   USffJ2hV/k2XDq83dRjij5dy6UCv9v9seKlSTCDeQsrZGefakx+uGwxZJ
   w==;
X-CSE-ConnectionGUID: Xy9h4BEiT32n8Xqyzl1vDg==
X-CSE-MsgGUID: ZGFn0TlXQkyFD9WBAkrLrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5174572"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5174572"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:37:10 -0800
X-CSE-ConnectionGUID: aySPpqU4QqSdJ5Li5nOi6A==
X-CSE-MsgGUID: 84UPVEatRr2xEIS2n/XpYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13835140"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 03 Dec 2026 07:37:09 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ8rq-000000003oA-2Nez;
	Thu, 03 Dec 2026 15:37:06 +0000
Date: Thu, 03 Dec 2026 16:36:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 3472/14229]
 drivers/firmware/arm/scpi.c:909:9: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261203163408.wBWzNK9t-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Sudeep Holla <sudeep.holla@kernel.org>
CC: Yeoreum Yun <yeoreum.yun@arm.com>
CC: Suzuki K Poulose <suzuki.poulose@arm.com>

Hi Sudeep,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: 49c49ca0c4d02848a9576f72c4741c38c5ba09de [3472/14229] firmware: arm: Group interface drivers under arm/
:::::: branch date: 25 hours ago
:::::: commit date: 3 weeks ago
config: microblaze-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203163408.wBWzNK9t-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 12.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203163408.wBWzNK9t-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203163408.wBWzNK9t-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/firmware/arm/scpi.c:909:9: sparse: sparse: Initializer entry defined twice
   drivers/firmware/arm/scpi.c:910:9: sparse:   also defined here
   drivers/firmware/arm/scpi.c:1043:9: sparse: sparse: Initializer entry defined twice
   drivers/firmware/arm/scpi.c:1044:9: sparse:   also defined here

vim +909 drivers/firmware/arm/scpi.c

8cb7cf56c9fe541 drivers/firmware/arm_scpi.c Sudeep Holla 2015-03-30  904  
ed7ecb883901015 drivers/firmware/arm_scpi.c Sudeep Holla 2021-06-02  905  static const struct of_device_id shmem_of_match[] __maybe_unused = {
ed7ecb883901015 drivers/firmware/arm_scpi.c Sudeep Holla 2021-06-02  906  	{ .compatible = "amlogic,meson-gxbb-scp-shmem", },
ed7ecb883901015 drivers/firmware/arm_scpi.c Sudeep Holla 2021-06-02  907  	{ .compatible = "amlogic,meson-axg-scp-shmem", },
ed7ecb883901015 drivers/firmware/arm_scpi.c Sudeep Holla 2021-06-02  908  	{ .compatible = "arm,juno-scp-shmem", },
ed7ecb883901015 drivers/firmware/arm_scpi.c Sudeep Holla 2021-06-02 @909  	{ .compatible = "arm,scp-shmem", },
ed7ecb883901015 drivers/firmware/arm_scpi.c Sudeep Holla 2021-06-02  910  	{ }
ed7ecb883901015 drivers/firmware/arm_scpi.c Sudeep Holla 2021-06-02  911  };
ed7ecb883901015 drivers/firmware/arm_scpi.c Sudeep Holla 2021-06-02  912  

:::::: The code at line 909 was first introduced by commit
:::::: ed7ecb8839010150e3adb41800d218ef3d62e269 firmware: arm_scpi: Add compatibility checks for shmem node

:::::: TO: Sudeep Holla <sudeep.holla@arm.com>
:::::: CC: Sudeep Holla <sudeep.holla@arm.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
