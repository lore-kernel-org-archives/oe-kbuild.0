Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319854;
	b=UFGy0mxjrKClx2yD/G7mS03vlq9p5gZyoq9MBYGJHeIZCcpIgPMRz1m6jamQFgSweJ40
	 zJRvxR79Ws8f+0Naivd2080qUcWfkj6SrzZw3jh3o47itvC+biw2XZiKRjqkmuyXDEiPa
	 SQdjC0qTLr98Z3wWjOGO80XunLbnKZsLjtddsd3ruGbgnPimC303FATgqvShgI6P/8WIt
	 xyRzYx9h4oA7C0FV7TgN0yZy4aWPHXUWvw4nCrJ5oxw/IuXc8nax8dTce+w0ONzJlBYvE
	 gFXNlvZpYr4Jyes6IVJlKGfHD4ozlFWKEuqM6KeC3kgMJH5K9psFOzGVpiHfsmr/HxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=T4Fw+iF+BDtV3rpKD6cGb4uDzkH+eYo1ByT7XVAz+r4=;
	b=eLXw6+gefdcL/iOlWGZP1MF9Cu55ybYBWnWfHW9uizFDIAiC5a0ceyowNFMPxRywR1sP
	 DsICWYEW5PZEF/gI+/NfaFsL5aBa4xfQcCrpJTmwpR18xcMU6df233cfrb8PxLm6+7W1S
	 qJ61rTEmH6eLJh2x2RmdM9WVYPosF8N1kFprdDHOzFTbmc5Ftzw6eBznz5bHbPBRLCA59
	 qVTt0bH78MgtzzfuKUH530xjhDI5H0aauku2PRZvodNkQYOvy6JezeZ18BN14fPznqXOh
	 K+/0bTmFAzmwSx3lZE9O7F/SfQO0blLJD6aLTwWKjNDwNvqp04IWrp+E7+9lwEIRuXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="B/r8VraC";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4B9606A33E
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 17:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4B9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B/r8VraC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796319854; x=1827855854;
  h=date:from:to:cc:subject:message-id;
  bh=T4Fw+iF+BDtV3rpKD6cGb4uDzkH+eYo1ByT7XVAz+r4=;
  b=B/r8VraCK4g0TnGfVzT8XRxl+j9pLpxw8rzkoCSDZdlXER7Glh3gLgF5
   JyppSubuacGdhGFZfnlTlYaQ1U6drb4eKXdRwjK/Aj45t4MiEPqbsO+v6
   nM/nNwh2VZrgnUzR6FLRFaXJIDtcN4RiGtfv0rHH00ripkkzVx0YUfZjE
   W4wgLaHg/nbW8MxYDieKywNuQX9ZctfO58uFp3JLs1Ma8BqRo1+2bClii
   vq6DUW5YQIKdEBkEuF2SvDxd5zDN76PGtgGoY5eDIr7V1ggug50lkq/Zu
   LwmkR1fPO+zdoe7aSBN6Q2mapHoz7NsQDA8pqoNhAQ0tUi6pgHxi2T4Eq
   Q==;
X-CSE-ConnectionGUID: nZctvHBXT1yyLHrVRswtZA==
X-CSE-MsgGUID: CnjBPSF4SZG7E5umDU6EzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5337119"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5337119"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:44:13 -0800
X-CSE-ConnectionGUID: k+brpI2XR3+Zp2k1/w5YMA==
X-CSE-MsgGUID: Gw485G3IQGGyTJwnxyKUXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5349872"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 03 Dec 2026 09:44:13 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZAqo-000000003qs-3GnZ;
	Thu, 03 Dec 2026 17:44:10 +0000
Date: Thu, 03 Dec 2026 18:44:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:xrp-ext 46/99] kernel/bpf/coro.c:57:17: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203183830.v3x779EP-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   bde7908c2f1cfa233b5db05c39048d2bb294ecab
commit: 2ad2e8b29bb6a04929e1f2c1a33ce568ec088d60 [46/99] bpf: Add bpf_coro_frame_alloc/free kfuncs and PTR_TO_CORO_FRAME
:::::: branch date: 6 hours ago
:::::: commit date: 7 hours ago
config: m68k-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203183830.v3x779EP-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203183830.v3x779EP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203183830.v3x779EP-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/bpf/coro.c:57:17: sparse: sparse: Initializer entry defined twice
   kernel/bpf/coro.c:57:17: sparse:   also defined here

vim +57 kernel/bpf/coro.c

2ad2e8b29bb6a049 Kumar Kartikeya Dwivedi 2026-09-05  54  
2ad2e8b29bb6a049 Kumar Kartikeya Dwivedi 2026-09-05  55  static DEFINE_PER_CPU(struct bpf_coro_free_list, bpf_coro_free_lists) = {
2ad2e8b29bb6a049 Kumar Kartikeya Dwivedi 2026-09-05  56  	.frames = LLIST_HEAD_INIT(frames),
2ad2e8b29bb6a049 Kumar Kartikeya Dwivedi 2026-09-05 @57  	.work = IRQ_WORK_INIT(bpf_coro_free_deferred),
2ad2e8b29bb6a049 Kumar Kartikeya Dwivedi 2026-09-05  58  };
2ad2e8b29bb6a049 Kumar Kartikeya Dwivedi 2026-09-05  59  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
