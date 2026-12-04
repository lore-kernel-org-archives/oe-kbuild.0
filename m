Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345437;
	b=EyXfmYuxN8hqZghO+AzRddqBwzJpK8ltx/L3H6mKhMOwrCblI/o5TVBGHQwF6ZzlV1RJ
	 7Te+8/SCedU0a+SdfOR5jTu/MFT+TTfl2lYA0xBXs8+OBap46NJbVCdxSuSrw/t9ssMu0
	 0F0dem4qO5T6DHX1ONEyr8umPIUQtD9GQXf/SiYz6kQVo8YfNnvHz+tY0fZBKJL6u0mem
	 hfIQy+0scpD6OKNsBT/m46v9/DUREAAlnTIPahp6G77kA/bdDBU1MhMn1ALratx1tq1Cw
	 wWcA79/vEpx2ulu/A86B8CK2j7yMNqRrjDqnP23vZBLwon1fJTxFsc9Q426E/wvUV3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345437;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=iw6cr5rUY9OPZDR2vE0MZyueJxx8ZRuf+76fOfbMUDI=;
	b=wb/R2CE3VeyJ63bWNcRhN4BMvatbAlZ6lXAQdBv9xl0lTdQN0oNJtZiJ0po1tD+nEPWx
	 h2/adg839nfDebjS7OebtcESUgEqjdwJX2YWc9AE8W5UGpTrPIh1Nkm6rzJ8OcFSPbG32
	 Js79gqguJVUHB4DyT0x43BqKOfAIyftY+n6f2JOXcQ3TyFRBcJlEdk8rglD57qAGGuXA6
	 6wP0AZutSxwo+B2qBnIZeoHX5vL5la22jueexWlA5KLCxyfF4aY6SUllfS+tJS/4l58WB
	 Ib8CzrlfhupbhT+YoJgVMCvOaZdRkVmDwHhTMFB7kY7lQqaIlj7GV8RiBrA5JjGx0oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RKYHOkjk;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F16606A32F
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 00:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F16606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RKYHOkjk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796345437; x=1827881437;
  h=date:from:to:cc:subject:message-id;
  bh=iw6cr5rUY9OPZDR2vE0MZyueJxx8ZRuf+76fOfbMUDI=;
  b=RKYHOkjklAkgpzr9wr33oc/rasFFqy1BqoZC6l/NuTccqyPrr33hExxR
   4Jj+EQqBVIcmrjgkUytoO0e3zv/AelgjrtJ4s6Skr5LULmsAShSb+bKDH
   0k7iM41Ncn6/RLCnxptRf/S8l6on4n3zn3F4YTuEvNtFqJhCRyh3oIY96
   sck416giIWF847Wh9RsasZvPgB5zAd6LGRih7zEFccRutT2o181j3ZQd4
   Px7/ihscK/xWhJVh4bhwryuc6tDpRbB0bEMyli8HAOkpxCgzkDtsSKYCh
   JedM3dNb78r/9fb3Gof7ctcS0fOFVrsIVWSrI8iIlaQRSRqAJqTcg6wqW
   w==;
X-CSE-ConnectionGUID: nRnKOb/oRp2l1WqrMrKAXw==
X-CSE-MsgGUID: ulG2ohYYTw+GBxw8Vt5jkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5318270"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5318270"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 16:50:35 -0800
X-CSE-ConnectionGUID: 6v+tS3PwTw6NKdPJp0QgTg==
X-CSE-MsgGUID: YGnGkvzSSNGchoMLPGIsog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13734356"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 03 Dec 2026 16:50:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHVQ-0000000046C-1pUB;
	Fri, 04 Dec 2026 00:50:32 +0000
Date: Fri, 04 Dec 2026 01:49:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/vfio/pci/virtio/main.c:225:10: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261204013852.QZaCWqOH-lkp@intel.com>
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
TO: Simon Song <xinmengs@nvidia.com>
CC: Alex Williamson <alex@shazbot.org>
CC: Jason Gunthorpe <jgg@nvidia.com>
CC: Danilo Krummrich <dakr@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 6a5f427bee12c82beaf13efbd133416da1541c39 vfio/pci: Remove the core dependency on driver data
date:   8 weeks ago
:::::: branch date: 8 hours ago
:::::: commit date: 8 weeks ago
config: x86_64-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204013852.QZaCWqOH-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204013852.QZaCWqOH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6a5f427bee12 ("vfio/pci: Remove the core dependency on driver data")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204013852.QZaCWqOH-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/vfio/pci/virtio/main.c:225:10: sparse: sparse: Initializer entry defined twice
   drivers/vfio/pci/virtio/main.c:227:10: sparse:   also defined here

vim +225 drivers/vfio/pci/virtio/main.c

eb61eca0e8c3ef Yishai Hadas 2023-12-19  219  
eb61eca0e8c3ef Yishai Hadas 2023-12-19  220  static struct pci_driver virtiovf_pci_driver = {
eb61eca0e8c3ef Yishai Hadas 2023-12-19  221  	.name = KBUILD_MODNAME,
eb61eca0e8c3ef Yishai Hadas 2023-12-19  222  	.id_table = virtiovf_pci_table,
eb61eca0e8c3ef Yishai Hadas 2023-12-19  223  	.probe = virtiovf_pci_probe,
eb61eca0e8c3ef Yishai Hadas 2023-12-19  224  	.remove = virtiovf_pci_remove,
6a5f427bee12c8 Simon Song   2026-10-05 @225  	.driver = { .pm = pm_ptr(&virtiovf_pm_ops) },
eb61eca0e8c3ef Yishai Hadas 2023-12-19  226  	.err_handler = &virtiovf_err_handlers,
eb61eca0e8c3ef Yishai Hadas 2023-12-19  227  	.driver_managed_dma = true,
eb61eca0e8c3ef Yishai Hadas 2023-12-19  228  };
eb61eca0e8c3ef Yishai Hadas 2023-12-19  229  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
