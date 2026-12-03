Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312231;
	b=WWUKYhNbPXMVHsYzz2lEeCf8ZDoTy2Ep86GuRklQKd7eY5xGNuMbNDtqJa/C86Uro8p9
	 4DUSGYnXmbhAdxJxhgNWk9PE9oZuSjrSX6HW8xIH0JxUj+c2Qh4uVm21UCmq3NZrN1f4B
	 Fd2vXsWdjp3nFy85vkXWxfELtcG3+L+/RL49tEYO/8fcZuErx3VezoDCiOlHDB+6cH5cL
	 f3VEYYnBOILrMmgsrKR+OYWVxNihLJx4a1Jd7uHCh8j9kSOELv6pRYFWwI2spD+mKJT60
	 UkReGFGQ1cKtM70DDTqL3vWrrC3VM3A9UweoEeuMAdNZOiUujGttj+D2PHXd0Yd3MZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312231;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HSPzJJ5JEWWs++EvzHCI/3I4WRjv5QdtUT4GnHVhnVY=;
	b=UH4qR20+Y60QP/P46GHKML8I81syOHZRmgn3ri3xcb7X47LnHgTY6/QIErVcqZCn0blT
	 68dlXg+e8watfJF2p5rXe8HMHO0QcgmMGoKwH1R2Q+k1vCyddAtEyCx+oUQhsPqFSOU35
	 oG/oZEULQYLy4yY/1rK/TAEIoiffVvHq5UZcmKjm2FWvXXW6HSy8qIx3Qs4tXNOFJlylx
	 yZbZkVGIvryji7klLNn3i22k4Cg3/GUzGDLBuiqtJpGahPgLSRzE0Yl76E2pEdNNiipsh
	 OblM7YLdt+y99eS/YrlZpmtPwdiybyXFkcl/YWrPgnnx1BPGvTze2BLoo4g/AXmJlZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWJW4u+6;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AFA606A32D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 15:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85AFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UWJW4u+6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796312232; x=1827848232;
  h=date:from:to:cc:subject:message-id;
  bh=HSPzJJ5JEWWs++EvzHCI/3I4WRjv5QdtUT4GnHVhnVY=;
  b=UWJW4u+6izY4BPijzMuShvwKZ1apUVfroOd33DweTyQDKVKUPbAS17vo
   LB7mE0G9YoLb43od20W0DaAZ39f1HFDRIYnivfl5q7dk8x3uQXM/qBt5z
   gYD4nduoTMp+6UpwqOjTdP4xfXyCokXhMXj79rorRvyEXoxhHWwrABOEB
   EaaNsLl9/3/RMsAMBqtl9GWaFqMwHC0UfPHCr+rnGjYhllMY1xJj4GA7k
   /nvKcemDI9i0X/8uUDXVnNypOR6FkTvIMNorusciOjZANXm2fsGTIajyn
   j2HAWRqjKyihx/EWFQaTDRhAM35RYe59LohnB+PKkHMqm/kpf0mNFTBWC
   A==;
X-CSE-ConnectionGUID: yNdTezaXSfipN/NmRPEPRw==
X-CSE-MsgGUID: VfNxNKffSrGGJIT9s2ayJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5174573"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5174573"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:37:10 -0800
X-CSE-ConnectionGUID: JH+8sncpRjOcIkd4TnfnUQ==
X-CSE-MsgGUID: jghRe2FQQHqts5druYNG7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13835142"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 03 Dec 2026 07:37:09 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ8rq-000000003oC-2XHg;
	Thu, 03 Dec 2026 15:37:06 +0000
Date: Thu, 03 Dec 2026 16:36:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/usb/cdns3/cdnsp-gadget.c:1113:16: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203162828.VWMOeKWy-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Peter Chen <peter.chen@cixtech.com>
CC: Arnd Bergmann <arnd@arndb.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: e4d7362dc9cd50b0fc74c8649aa241376c48936c usb: cdns3: Add USBSSP platform driver support
date:   7 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 7 months ago
config: powerpc-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203162828.VWMOeKWy-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203162828.VWMOeKWy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e4d7362dc9cd ("usb: cdns3: Add USBSSP platform driver support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203162828.VWMOeKWy-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/usb/cdns3/cdnsp-mem.c:38:15: sparse: sparse: Initializer entry defined twice
   drivers/usb/cdns3/cdnsp-mem.c:38:15: sparse:   also defined here
   drivers/usb/cdns3/cdnsp-mem.c:49:35: sparse: sparse: Initializer entry defined twice
   drivers/usb/cdns3/cdnsp-mem.c:49:35: sparse:   also defined here
   drivers/usb/cdns3/cdnsp-mem.c:379:16: sparse: sparse: Initializer entry defined twice
   drivers/usb/cdns3/cdnsp-mem.c:379:16: sparse:   also defined here
   drivers/usb/cdns3/cdnsp-mem.c:578:37: sparse: sparse: Initializer entry defined twice
   drivers/usb/cdns3/cdnsp-mem.c:578:37: sparse:   also defined here
--
   drivers/usb/cdns3/cdnsp-gadget.c:166:16: sparse: sparse: cast to restricted __le32
   drivers/usb/cdns3/cdnsp-gadget.c:168:16: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int [usertype] val @@     got restricted __le32 [usertype] @@
   drivers/usb/cdns3/cdnsp-gadget.c:168:16: sparse:     expected unsigned int [usertype] val
   drivers/usb/cdns3/cdnsp-gadget.c:168:16: sparse:     got restricted __le32 [usertype]
>> drivers/usb/cdns3/cdnsp-gadget.c:1113:16: sparse: sparse: Initializer entry defined twice
   drivers/usb/cdns3/cdnsp-gadget.c:1113:16: sparse:   also defined here
   drivers/usb/cdns3/cdnsp-gadget.c:1925:16: sparse: sparse: Initializer entry defined twice
   drivers/usb/cdns3/cdnsp-gadget.c:1925:16: sparse:   also defined here
   drivers/usb/cdns3/cdnsp-gadget.c:1958:27: sparse: sparse: Initializer entry defined twice
   drivers/usb/cdns3/cdnsp-gadget.c:1958:27: sparse:   also defined here

vim +1113 drivers/usb/cdns3/cdnsp-gadget.c

3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1106  
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1107  static struct usb_request *cdnsp_gadget_ep_alloc_request(struct usb_ep *ep,
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1108  							 gfp_t gfp_flags)
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1109  {
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1110  	struct cdnsp_ep *pep = to_cdnsp_ep(ep);
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1111  	struct cdnsp_request *preq;
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1112  
69050f8d6d075dc0 Kees Cook      2026-02-20 @1113  	preq = kzalloc_obj(*preq, gfp_flags);
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1114  	if (!preq)
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1115  		return NULL;
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1116  
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1117  	preq->epnum = pep->number;
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1118  	preq->pep = pep;
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1119  
118b2a3237cf4997 Pawel Laszczak 2020-12-07  1120  	trace_cdnsp_alloc_request(preq);
118b2a3237cf4997 Pawel Laszczak 2020-12-07  1121  
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1122  	return &preq->request;
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1123  }
3d82904559f4f5a2 Pawel Laszczak 2020-12-07  1124  

:::::: The code at line 1113 was first introduced by commit
:::::: 69050f8d6d075dc01af7a5f2f550a8067510366f treewide: Replace kmalloc with kmalloc_obj for non-scalar types

:::::: TO: Kees Cook <kees@kernel.org>
:::::: CC: Kees Cook <kees@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
