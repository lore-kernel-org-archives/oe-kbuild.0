Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893977;
	b=fgVXPWGt5PH0qZqf7HpsQ+/omfxO7UX2hd/oi+XtGidnwxqmWEF3GXPlVvhno9Oxn3kJ
	 4aQzz63oaIex8tCkGw1o1vzLqr0VBsfsbkKI+OBqDmalJ1rS0HvLYsLzeGMtLYu+RkvTN
	 ETzjbNMpOmOx96YpGK4RmnhIPTDntqrTbCJTO9B+N/aYYg2Jk+cL+Yy9deHa5nGvIZh1U
	 IjQMjhsJ0KKdkP6UHL8riIuFe6epemZDAjMY8IiBP6Xd8vfcXNRY7NgPB5LGLVtTkoso0
	 BxlN8CeprJ85VM1K68188ZUE/fcKa6l17XOfFTC0jRKsoD/Vt9Pc0stDSJ3ci8hLpfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893977;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8RhvvJXJH8AJDlfPBZNIjFwVQ24unSKDGyRrt+DzboQ=;
	b=fZf5eOBRF9I0ZXWdyGGfr4+yteB2mTgGG0XnoDW7VqNylA/hbbbeplSx0gSsE/HkBaKz
	 9+8gAPkVCVRbFdp4gGrr1uxFUjGhFWZxUjAAxD/9UCRiHHo7HW03QAr+SFTwL/PNsRAgA
	 xP5O+zRiDAM44yWOgp8vpQRFdV5gk19+X2pMDWdkv5gbg+4S8w4Pi5AOZNewiP0oPnRJh
	 J68fK9gl3GJYvsg8QHI1wZsRWT1zq85pXAMZ3QULhnkAAY3RUvZOCIS5QhHbY1KmyO5Bz
	 SMvM7flsc/CerhgAy2GCAl3m86kzq/BjR1+81/PfIYPzsANpkqnJl5wzMK6yI/heI8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U1IrtTXq;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF08606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 22:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U1IrtTXq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797893978; x=1829429978;
  h=date:from:to:cc:subject:message-id;
  bh=8RhvvJXJH8AJDlfPBZNIjFwVQ24unSKDGyRrt+DzboQ=;
  b=U1IrtTXqMEcQuMRGoOImWQJkgnI5ffnUOEsFxeC32d6JZkFKogWvX6wB
   0iFrwuFzFjU8DFNOTD64OlfM+CkwNwt4KlpGej+6mRv/+XrvJg2pXSgR3
   hHbZtG5JC6u3YbZFkkhwiJZ8w/q1/b/mKlMy4z5GElMJlH80CNrsUxv1s
   r2l5Th1S5ntowYkEK04H7dtjeugInx+WIln9iuzmx864FjsvI22oxFYuD
   BqvBHTvAx/bfFMXqLs5f/ko7/enOPg54vGpxZoZWxHlCSXD1O5QsV/P7E
   t/+U+NvZzqJoZQaJ4jX/a+k+PycMrFPsD3lWuGOHk1YVkKCzL/yZXhfyM
   g==;
X-CSE-ConnectionGUID: 6igR4dYAQzixXb2QUWFfFQ==
X-CSE-MsgGUID: 85w4rRFCQhiiAJrXKHulyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6894435"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6894435"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:59:37 -0800
X-CSE-ConnectionGUID: ksF/uZyMTACEG6s9ZScrFQ==
X-CSE-MsgGUID: xqEZISSvQsuHXKIPkaSHyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="10435826"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 21 Dec 2026 14:59:35 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfmLt-000000000Wp-021M;
	Mon, 21 Dec 2026 22:59:33 +0000
Date: Mon, 21 Dec 2026 23:58:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android15-6.6-2026-07 2/2]
 drivers/firmware/arm_ffa/driver.c:1012 ffa_partitions_cleanup() warn: double
 check that we're allocating correct size: 8 vs 88
Message-ID: <20261221234826.NWGBTiPh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android15-6.6-2026-07
head:   b09dc1364e4ce42ea3b47e9c669c61bed95dbadf
commit: 42a0b4c7d9ea219824803022caa732ba50faadfd [2/2] UPSTREAM: firmware: arm_ffa: Add schedule receiver callback mechanism
:::::: branch date: 11 hours ago
:::::: commit date: 2 years, 6 months ago
config: arm64-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221234826.NWGBTiPh-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261221234826.NWGBTiPh-lkp@intel.com/

smatch warnings:
drivers/firmware/arm_ffa/driver.c:1012 ffa_partitions_cleanup() warn: double check that we're allocating correct size: 8 vs 88

vim +1012 drivers/firmware/arm_ffa/driver.c

d0c0bce831223b0 Sudeep Holla 2021-05-21  1003  
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1004  static void ffa_partitions_cleanup(void)
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1005  {
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1006  	struct ffa_dev_part_info **info;
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1007  	int idx, count = drv_info->partition_count;
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1008  
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1009  	if (!count)
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1010  		return;
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1011  
42a0b4c7d9ea219 Sudeep Holla 2023-10-05 @1012  	info = kcalloc(count, sizeof(**info), GFP_KERNEL);
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1013  	if (!info)
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1014  		return;
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1015  
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1016  	xa_extract(&drv_info->partition_info, (void **)info, 0, VM_ID_MASK,
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1017  		   count, XA_PRESENT);
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1018  
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1019  	for (idx = 0; idx < count; idx++)
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1020  		kfree(info[idx]);
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1021  	kfree(info);
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1022  
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1023  	drv_info->partition_count = 0;
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1024  	xa_destroy(&drv_info->partition_info);
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1025  }
42a0b4c7d9ea219 Sudeep Holla 2023-10-05  1026  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
