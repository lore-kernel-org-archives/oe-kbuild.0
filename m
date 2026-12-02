Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237547;
	b=ivcK4NsF4w6z2NIkZ3CAyKs70WHaViFpgDe/FOj0w9KoJEtlODhiORiQ0NYu3RakvOVy
	 vbKb6MSd0HyR9RvrdUsXO6WM9wOcx1LFmT9IPhpcxvP+7poosFQtJSHZFt7+GzNrOec6J
	 Bs5t/O3ELIwVLfslXdM4xms+bew5nUn3XPCz9CtwfkNqEhzfTXaRuroKtClQokfI9ASMK
	 NU90zgIcyL0ejHsDDSa0REcHqe75x0DCs+Of9av4ZTfdmue8GDcdxxta9iJeyBqVWC8ex
	 2vbem46bkqrKJPnB17ALEjbp2pp8Qnchl68FxtoXuQQ9xmkd48yAq1ia7DHTrDiu4mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237547;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RuFCOQOoyKIGP4+HAxkU5afrIGspSLmiq/7/pJSMgh0=;
	b=FdVFCpLrZp2h7h7cUUeSjShNBAyHnnT8SlywCVYjHlaguvlv8vYpSnXNSl56QYdNvghK
	 KjXTVFCHAy6X47mysBwQ7ACY84hhmbxS6Mc4MB12r2NeVmRP7eHC2XAVET3meGAlOkQuv
	 xoLwxOOzn/xUm+cqdSkmU3bqd8n08mSncpY7vIGb1gy1ko2zMo7R+CPvr1LRVV8HkyMMJ
	 Q+um0LZ6QYUMjT5Y3IVqB2SKI6+QDHyh/Hm0vsAqUbmL7dIN1yX6eKyymUmINR49KicHa
	 VzURFgqJ5l/qgKZNOt4HvoF22mj7NXnMrnjS79PMHH8EM0z5Cs9o5+X7Lod7Ti2bo8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eg3Tm4gG;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B176606A681
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 18:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B176606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eg3Tm4gG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796237543; x=1827773543;
  h=date:from:to:cc:subject:message-id;
  bh=RuFCOQOoyKIGP4+HAxkU5afrIGspSLmiq/7/pJSMgh0=;
  b=eg3Tm4gG3aRlestVgazVI12spFr6EATlnZdcloqtRhCHW6wNj0uzLEPI
   LPRvUqf4lDsjHS0wYgkVgmG1hG9afNOBf/Uqm2k3ahIoCtli1kPuv2veu
   YbLK/jsxDZR+Zf1SlQ/KZVUr1vwouN2wqFe55LwKVraWpGGT+E6XsSbdR
   fr0xgZA8MXRcJLvoAGvgtIj7p9haYMjXwSZpsA8Ph2ZIeVIQA+oEzFb0T
   41Fqicvn6WJIKURBMweBe4mEX7NuJkbHukLFjq9zJwZ+CgFzUeeAkTR0s
   YRtviSKb554tBRXfEqJh98gWbBgtI1EHT+O0J2p9vhlAaeCJFyEN48OvW
   g==;
X-CSE-ConnectionGUID: En1kUcGBQQ+uYr9mQzk+mQ==
X-CSE-MsgGUID: XXgIabz/QeKUtavcqZ2kag==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5086870"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5086870"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:52:22 -0800
X-CSE-ConnectionGUID: JJEwsSlRTsmDYUf5wYbzMw==
X-CSE-MsgGUID: aCce7p19SqS9zUl/qTxOYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13572158"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 02 Dec 2026 10:52:22 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYpRD-00000000390-1BuS;
	Wed, 02 Dec 2026 18:52:19 +0000
Date: Wed, 02 Dec 2026 19:51:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/platform/amd/isp4/isp4_interface.c:130:20:
 sparse: warning: Initializer entry defined twice
Message-ID: <20261202194720.d0GzqiLI-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/media/platform/amd/isp4/isp4_interface.c:130:20: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Bin Du <Bin.Du@amd.com>
CC: Sakari Ailus <sakari.ailus@linux.intel.com>
CC: Sultan Alsawaf <sultan@kerneltoast.com>
CC: Svetoslav Stoilov <Svetoslav.Stoilov@amd.com>

Hi Bin,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   3f963696da4447986959d4a25c2ed69433ca3665
commit: ec4bec227b9d3796cb78af0d3d9bcdd26f0769c5 media: platform: amd: isp4 debug fs logging and more descriptive errors
date:   7 months ago
:::::: branch date: 17 hours ago
:::::: commit date: 7 months ago
config: i386-randconfig-r2307-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202194720.d0GzqiLI-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202194720.d0GzqiLI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ec4bec227b9d ("media: platform: amd: isp4 debug fs logging and more descriptive errors")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202194720.d0GzqiLI-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/platform/amd/isp4/isp4_interface.c:130:20: sparse: warning: Initializer entry defined twice
   drivers/media/platform/amd/isp4/isp4_interface.c:130:20: sparse:   also defined here
   drivers/media/platform/amd/isp4/isp4_interface.c:373:23: sparse: warning: Initializer entry defined twice
   drivers/media/platform/amd/isp4/isp4_interface.c:373:23: sparse:   also defined here
   drivers/media/platform/amd/isp4/isp4_interface.c:749:16: sparse: warning: Initializer entry defined twice
   drivers/media/platform/amd/isp4/isp4_interface.c:749:16: sparse:   also defined here

vim +130 drivers/media/platform/amd/isp4/isp4_interface.c

4c5feef6a62c22 Bin Du 2026-05-06  122  
4c5feef6a62c22 Bin Du 2026-05-06  123  static struct isp4if_gpu_mem_info *
4c5feef6a62c22 Bin Du 2026-05-06  124  isp4if_gpu_mem_alloc(struct isp4_interface *ispif, u32 mem_size)
4c5feef6a62c22 Bin Du 2026-05-06  125  {
4c5feef6a62c22 Bin Du 2026-05-06  126  	struct isp4if_gpu_mem_info *mem_info;
4c5feef6a62c22 Bin Du 2026-05-06  127  	struct device *dev = ispif->dev;
4c5feef6a62c22 Bin Du 2026-05-06  128  	int ret;
4c5feef6a62c22 Bin Du 2026-05-06  129  
4c5feef6a62c22 Bin Du 2026-05-06 @130  	mem_info = kmalloc_obj(*mem_info, GFP_KERNEL);
4c5feef6a62c22 Bin Du 2026-05-06  131  	if (!mem_info)
4c5feef6a62c22 Bin Du 2026-05-06  132  		return NULL;
4c5feef6a62c22 Bin Du 2026-05-06  133  
4c5feef6a62c22 Bin Du 2026-05-06  134  	mem_info->mem_size = mem_size;
4c5feef6a62c22 Bin Du 2026-05-06  135  	ret = isp_kernel_buffer_alloc(dev, mem_info->mem_size,
4c5feef6a62c22 Bin Du 2026-05-06  136  				      &mem_info->mem_handle,
4c5feef6a62c22 Bin Du 2026-05-06  137  				      &mem_info->gpu_mc_addr,
4c5feef6a62c22 Bin Du 2026-05-06  138  				      &mem_info->sys_addr);
4c5feef6a62c22 Bin Du 2026-05-06  139  	if (ret) {
4c5feef6a62c22 Bin Du 2026-05-06  140  		kfree(mem_info);
4c5feef6a62c22 Bin Du 2026-05-06  141  		return NULL;
4c5feef6a62c22 Bin Du 2026-05-06  142  	}
4c5feef6a62c22 Bin Du 2026-05-06  143  
4c5feef6a62c22 Bin Du 2026-05-06  144  	return mem_info;
4c5feef6a62c22 Bin Du 2026-05-06  145  }
4c5feef6a62c22 Bin Du 2026-05-06  146  

:::::: The code at line 130 was first introduced by commit
:::::: 4c5feef6a62c22b578344891232872056415a3dd media: platform: amd: Add isp4 fw and hw interface

:::::: TO: Bin Du <Bin.Du@amd.com>
:::::: CC: Sakari Ailus <sakari.ailus@linux.intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
