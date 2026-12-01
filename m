Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119138;
	b=rwCcXj3tCSMpVIhb1GMX78SP33p4sv7mW08yd+yIEsaRzbsKAIVVYkxQweKY7H7qlAhm
	 pZSuBripNObgdOtiKdVKqJOM2Y9kZbqOZZl/BSfTvYULvk1uVgRXwCRNuJUGOMsAJrzJP
	 W+C3MsX0d2zSH6cy25sqMfr9xpbMozd7LxfA0bQDZpP2yJQtTyoaAIzxNrqZG/O5BH41W
	 jcWrfvzPuckjhrj1ph4UuiwuUo6wmH9yQ7STDZbP7olknFS5gFf2l9LKJmgmdmsrIIt4i
	 B0x7MQwxxCpTA/u5QpP6TDqk2TCI88rt4/fOMB8Zt3Hoemu53IPeTzp+MVLOg3I9khQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119138;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uwDd8Tzfumhjiygr8hkZCkNgU0ARjDWG4gMfDol3uWg=;
	b=lE6x7Hl4nUuB3wk93g+Ks0aZX45ZJYp1fp7NIYuXj3cbngGukbyzC6E6AOl2qer2oosu
	 rDNfzucdJ+MMy7snNMX7nSShcMlQrK6XrmdBAG0Wrcjgl1nGdXe4PXxZkDp7TSFJXHh67
	 kLpLMpzqqqglJZ5DrGH8CLXFIgK1MjnzJI8S4bVMptUOvoegQii/EEbcCTgcEG+zQO3Y9
	 +RCm6pAC0XBJBJ8ZjHC3O+WYa/MoN6rWQCfK5aREMLeOKamPf+FTCnYjaC20iggQi9Sk6
	 Dp6keAbCeZ5clYiSl8M5Q9MVhJCEUfERB96FBS5j3uGoQNbbH9SXSUlP9A8tY5hshmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cFQ6C829;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCB1606A327
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 09:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FCB1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cFQ6C829
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796119137; x=1827655137;
  h=date:from:to:cc:subject:message-id;
  bh=uwDd8Tzfumhjiygr8hkZCkNgU0ARjDWG4gMfDol3uWg=;
  b=cFQ6C829VjNS4hljByAto7sY1fIS/urOjnMhvXYLv+m7rRMTtUKSJsAv
   p1bidIHK96lcqrxGYtghHeSVl8gSOnzSD4UFS7yNNf9wAOMjNNLQF44m6
   LnPGs/5ZXLH8NIw9yMUtYQOSa0nMmfA6rV/ufDWKXyl07ZwS+OebTWcmc
   VqZt/n3UZXmQ4rwKHPaiThMdTMxnEKba7EbjrNNyZv+MhKNRKCej/AAGc
   DWrwvhBbazY7TU/IqFvNsV6oQSrYe2dduqBvbej7lfAGPLNkJMV6AR5XC
   FIkIm3or7X/sXxmPV06EnkN9qfbJrb2QAQk42QVXypt0doclqrXQoQ1Qm
   g==;
X-CSE-ConnectionGUID: AsyZBPyqQBWzQQJcbcSVxQ==
X-CSE-MsgGUID: SgMEytIDTI2SDE4L0HG5bw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4834646"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4834646"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 01:58:56 -0800
X-CSE-ConnectionGUID: EmRGYJCrSEm7jm3mY4b0gg==
X-CSE-MsgGUID: 4KG9XK09Q7a9QFzv3y+x6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13170698"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 01 Dec 2026 01:58:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYKdR-000000001cM-1kLX;
	Tue, 01 Dec 2026 09:58:53 +0000
Date: Tue, 01 Dec 2026 10:58:36 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: 
 drivers/gpu/drm/amd/amdgpu/../pm/swsmu/smu15/smu_v15_0_0_ppt.h:28:6: sparse:
 warning: no newline at end of file
Message-ID: <20261201105147.gSJPfgg3-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: drivers/gpu/drm/amd/amdgpu/../pm/swsmu/smu15/smu_v15_0_0_ppt.h:28:6: sparse: warning: no newline at end of file"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Pratik Vishwakarma <Pratik.Vishwakarma@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: c7fc0f372374cf463be2ba4b5b21c20c3c051bb6 drm/amd: Enable SMU 15_0_0 support
date:   11 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 11 months ago
config: i386-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201105147.gSJPfgg3-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201105147.gSJPfgg3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c7fc0f372374 ("drm/amd: Enable SMU 15_0_0 support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201105147.gSJPfgg3-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/gpu/drm/amd/amdgpu/../pm/swsmu/amdgpu_smu.c: note: in included file:
   drivers/gpu/drm/amd/amdgpu/../pm/swsmu/smu14/smu_v14_0_0_ppt.h:28:6: sparse: warning: no newline at end of file
   drivers/gpu/drm/amd/amdgpu/../pm/swsmu/amdgpu_smu.c: note: in included file:
>> drivers/gpu/drm/amd/amdgpu/../pm/swsmu/smu15/smu_v15_0_0_ppt.h:28:6: sparse: warning: no newline at end of file
   drivers/gpu/drm/amd/amdgpu/../pm/swsmu/amdgpu_smu.c: note: in included file (through drivers/gpu/drm/amd/amdgpu/../amdgpu/amdgpu_virt.h, drivers/gpu/drm/amd/amdgpu/../amdgpu/amdgpu.h):
   drivers/gpu/drm/amd/amdgpu/../amdgpu/amdgv_sriovmsg.h:500:49: sparse: error: static assertion failed: "amd_sriov_msg_vf2pf_info must be 1 KB"
--
   drivers/gpu/drm/amd/amdgpu/../pm/swsmu/smu15/smu_v15_0_0_ppt.c: note: in included file:
>> drivers/gpu/drm/amd/amdgpu/../pm/swsmu/smu15/smu_v15_0_0_ppt.h:28:6: sparse: warning: no newline at end of file
   drivers/gpu/drm/amd/amdgpu/../pm/swsmu/smu15/smu_v15_0_0_ppt.c: note: in included file (through drivers/gpu/drm/amd/amdgpu/../amdgpu/amdgpu_virt.h, drivers/gpu/drm/amd/amdgpu/../amdgpu/amdgpu.h):
   drivers/gpu/drm/amd/amdgpu/../amdgpu/amdgv_sriovmsg.h:500:49: sparse: error: static assertion failed: "amd_sriov_msg_vf2pf_info must be 1 KB"

vim +28 drivers/gpu/drm/amd/amdgpu/../pm/swsmu/smu15/smu_v15_0_0_ppt.h

c7fc0f372374cf4 Pratik Vishwakarma 2025-12-05  27  
c7fc0f372374cf4 Pratik Vishwakarma 2025-12-05 @28  #endif

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
