Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657571;
	b=R1JlWS7e+43la5sBmkXctoMyJXuSTNP4nCuUr3rimVnqDmLhFLkKEF/VQvImmmTYBcYN
	 C1K844+qKRb7eXOUTk8H4LXgkA7VJwmiQMt/3rJFikmIjoFmJOu9Dx3CeB0Pnp0RskBUp
	 zTfam24QeOupolysoAYeyi0L4pi1v4yi1zVq+UdX19Ibuk5eXnl7NcaMsKBGSgBh9oeqY
	 KZiP4NThmevWmwbL9XeyVVnJ7EUFwu2SFWEtj0FwLlimbtHCD9b81DIaGxPrvewqORKV6
	 367OGDzHZm/rYM0EvZ+6Z+5HfcWlFoLMYybd/acAagS4oXvSpkj1lFQgkoyHPbcgD2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=seN4rk5PRjD1gNvoTr774tGsIHvZzjtLkAfkK1GNCEs=;
	b=DD2XyE+eOWtCcisBoIgsr2ndTwpP/WPzit1/63mvkwAy/oxUPIYsU7limlpPETO6BkeR
	 oCu0Rbfi5fQ+TTgBzZ2ndmXyECFkdyV8rnw72/9MtgqisFrp476qDOLeqjFBxNjM+HazE
	 FuZKzSFB8hQ8wpLSuYTY6Td+bkLMXUVYeW6fz82Mlsmn8nWPfAQerD+OBdQnhN3TpaKPL
	 TYLfVvTUYw86yLa7B26G/yYsJ6C2+vCfgYwT0avCj8q0lY2t0PArwZMbUSSdt2WLPXSlh
	 EpWHCJv4RcjB2Burl54wKwlQDMxEl4Z3xccpAhorAHBmaTdGUhga2fG56RMKuE2iMYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PexmpP7c;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87118606A684
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 15:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87118606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PexmpP7c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796657567; x=1828193567;
  h=date:from:to:cc:subject:message-id;
  bh=SA0S4uHTiwyznMNqEbI+qzryGNOhmc1gZCG7EPtkbTA=;
  b=PexmpP7cKn6Nh1x8xXbVMfXmb4h+02ZfsbYqV2leXcs1r8+C29SgNn8h
   bMB0T8kSOycdSpuqU/FEGqhBuQdbF3PIqbaHhJq+wtw/XbJnrV+PgJXYY
   GwU72bk29hs4Wnlihp4ceaeRTsQeVpQXstyf979OHgP9ArPTtG77AghjV
   0862DCxs+yR17aVONVSS/ly56ruWdaA46OU/2pjea18nbaymMIrg4h5Il
   GbjUgnbBZf6B62oge/O8pmpesXhQLkJl8fJSu2s1S1R2HRZKjO6+Nq0zl
   Dg4cIokP2oL+zLljynWQAQSs5Fp2d7lIPhGQ05owXOLFL3ZK4wMh7RkQ0
   g==;
X-CSE-ConnectionGUID: jxmHKgE3RsuDrTmiUDzCQQ==
X-CSE-MsgGUID: WJcE/NldRke4135JD+ihdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="325161"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="325161"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:32:46 -0800
X-CSE-ConnectionGUID: 6bUbjTmZRxycYQf47md0hA==
X-CSE-MsgGUID: sKNFyLZhQmC4LDaQ8hBczQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14829470"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 07 Dec 2026 07:32:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaahm-000000005Yc-2u08;
	Mon, 07 Dec 2026 15:32:42 +0000
Date: Mon, 07 Dec 2026 16:32:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpu/drm/amd/amdgpu/amdgpu_doorbell_mgr.c:42:24:
 sparse: sparse: incorrect type in argument 1 (different address spaces)
Message-ID: <20261207162611.ZS0hzJTZ-lkp@intel.com>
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
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Alex Hung <alex.hung@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Harry Wentland <harry.wentland@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   292ac9b693fa0ccb541abb54c60a8507507ce364
commit: 43c9f7cba9f9fcd09a5e23686ab4f0f67b62d888 drm/amdgpu: Pack nested ucode_info struct
date:   4 months ago
:::::: branch date: 17 hours ago
:::::: commit date: 4 months ago
config: sh-randconfig-r2308-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207162611.ZS0hzJTZ-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207162611.ZS0hzJTZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 43c9f7cba9f9 ("drm/amdgpu: Pack nested ucode_info struct")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207162611.ZS0hzJTZ-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/amdgpu/amdgpu_doorbell_mgr.c:42:24: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got unsigned int [usertype] * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_doorbell_mgr.c:42:24: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_doorbell_mgr.c:42:24: sparse:     got unsigned int [usertype] *
   drivers/gpu/drm/amd/amdgpu/amdgpu_doorbell_mgr.c:65:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got unsigned int [usertype] * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_doorbell_mgr.c:65:17: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_doorbell_mgr.c:65:17: sparse:     got unsigned int [usertype] *
--
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:50:12: sparse: sparse: symbol 'amdgpu_virt_dynamic_crit_table_name' was not declared. Should it be static?
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1452:18: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *vfi_cmd @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1452:18: sparse:     expected void *vfi_cmd
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1452:18: sparse:     got void [noderef] __iomem *
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1453:18: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *vfi_stat @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1453:18: sparse:     expected void *vfi_stat
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1453:18: sparse:     got void [noderef] __iomem *
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1454:18: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *vfi_addr @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1454:18: sparse:     expected void *vfi_addr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1454:18: sparse:     got void [noderef] __iomem *
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1455:18: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *vfi_data @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1455:18: sparse:     expected void *vfi_data
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1455:18: sparse:     got void [noderef] __iomem *
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1456:23: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *vfi_grbm_cntl @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1456:23: sparse:     expected void *vfi_grbm_cntl
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1456:23: sparse:     got void [noderef] __iomem *
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1457:23: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *vfi_grbm_idx @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1457:23: sparse:     expected void *vfi_grbm_idx
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1457:23: sparse:     got void [noderef] __iomem *
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1491:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *vfi_addr @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1491:9: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1491:9: sparse:     got void *vfi_addr
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1492:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *vfi_data @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1492:9: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1492:9: sparse:     got void *vfi_data
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1493:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *vfi_grbm_cntl @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1493:9: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1493:9: sparse:     got void *vfi_grbm_cntl
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1494:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *vfi_grbm_idx @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1494:9: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1494:9: sparse:     got void *vfi_grbm_idx
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1496:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *vfi_stat @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1496:9: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1496:9: sparse:     got void *vfi_stat
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1497:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *vfi_cmd @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1497:9: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1497:9: sparse:     got void *vfi_cmd
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1500:24: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *vfi_stat @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1500:24: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1500:24: sparse:     got void *vfi_stat
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1510:32: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *vfi_data @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1510:32: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1510:32: sparse:     got void *vfi_data
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1574:22: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *scratch_reg0 @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1574:22: sparse:     expected void *scratch_reg0
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1574:22: sparse:     got void [noderef] __iomem *
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1575:22: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *scratch_reg1 @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1575:22: sparse:     expected void *scratch_reg1
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1575:22: sparse:     got void [noderef] __iomem *
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1576:22: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *scratch_reg2 @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1576:22: sparse:     expected void *scratch_reg2
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1576:22: sparse:     got void [noderef] __iomem *
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1577:22: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *scratch_reg3 @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1577:22: sparse:     expected void *scratch_reg3
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1577:22: sparse:     got void [noderef] __iomem *
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1582:27: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *spare_int @@     got void [noderef] __iomem * @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1582:27: sparse:     expected void *spare_int
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1582:27: sparse:     got void [noderef] __iomem *
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1586:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *scratch_reg2 @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1586:17: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1586:17: sparse:     got void *scratch_reg2
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1591:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *scratch_reg3 @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1591:17: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1591:17: sparse:     got void *scratch_reg3
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1601:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *scratch_reg0 @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1601:17: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1601:17: sparse:     got void *scratch_reg0
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1602:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *scratch_reg1 @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1602:17: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1602:17: sparse:     got void *scratch_reg1
>> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1604:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *spare_int @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1604:25: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1604:25: sparse:     got void *spare_int
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1607:31: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *scratch_reg1 @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1607:31: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1607:31: sparse:     got void *scratch_reg1
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1613:23: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *scratch_reg1 @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1613:23: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1613:23: sparse:     got void *scratch_reg1
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1636:15: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *ptr @@     got void *scratch_reg0 @@
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1636:15: sparse:     expected void const volatile [noderef] __iomem *ptr
   drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c:1636:15: sparse:     got void *scratch_reg0

vim +42 drivers/gpu/drm/amd/amdgpu/amdgpu_doorbell_mgr.c

43c064db65e2bb Shashank Sharma 2023-07-14  26  
43c064db65e2bb Shashank Sharma 2023-07-14  27  /**
43c064db65e2bb Shashank Sharma 2023-07-14  28   * amdgpu_mm_rdoorbell - read a doorbell dword
43c064db65e2bb Shashank Sharma 2023-07-14  29   *
43c064db65e2bb Shashank Sharma 2023-07-14  30   * @adev: amdgpu_device pointer
43c064db65e2bb Shashank Sharma 2023-07-14  31   * @index: doorbell index
43c064db65e2bb Shashank Sharma 2023-07-14  32   *
43c064db65e2bb Shashank Sharma 2023-07-14  33   * Returns the value in the doorbell aperture at the
43c064db65e2bb Shashank Sharma 2023-07-14  34   * requested doorbell index (CIK).
43c064db65e2bb Shashank Sharma 2023-07-14  35   */
43c064db65e2bb Shashank Sharma 2023-07-14  36  u32 amdgpu_mm_rdoorbell(struct amdgpu_device *adev, u32 index)
43c064db65e2bb Shashank Sharma 2023-07-14  37  {
43c064db65e2bb Shashank Sharma 2023-07-14  38  	if (amdgpu_device_skip_hw_access(adev))
43c064db65e2bb Shashank Sharma 2023-07-14  39  		return 0;
43c064db65e2bb Shashank Sharma 2023-07-14  40  
43c064db65e2bb Shashank Sharma 2023-07-14  41  	if (index < adev->doorbell.num_kernel_doorbells)
54c30d2a8defee Shashank Sharma 2023-07-14 @42  		return readl(adev->doorbell.cpu_addr + index);
43c064db65e2bb Shashank Sharma 2023-07-14  43  
a3e510fd69c315 Lijo Lazar      2025-06-24  44  	dev_err(adev->dev, "reading beyond doorbell aperture: 0x%08x!\n",
a3e510fd69c315 Lijo Lazar      2025-06-24  45  		index);
43c064db65e2bb Shashank Sharma 2023-07-14  46  	return 0;
43c064db65e2bb Shashank Sharma 2023-07-14  47  }
43c064db65e2bb Shashank Sharma 2023-07-14  48  

:::::: The code at line 42 was first introduced by commit
:::::: 54c30d2a8defeef631d0111477218fe4ceecb3da drm/amdgpu: create kernel doorbell pages

:::::: TO: Shashank Sharma <shashank.sharma@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
