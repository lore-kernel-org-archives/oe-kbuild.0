Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237736;
	b=33e6wuJGx7N5H/Sat0dpn4/gNA5KeyLmY5VUBvfaPCaK+I9eGkQ3HqtdDb4iBvYv4H7Y
	 EKHGx0dPy7T8A+q6mc2CJkNRMmuhOP2rdc0eJB+pDzZThnUPufeTITQJjCO/rbILJ4/0I
	 5TXGkFiBrlPazqoL01StF5cMW752VShGwuLUkFl0hvP6q9rIzWQYk7KvEQCkuxt5X+CkV
	 xwU46FqfcDbT8G90+33eyt4+mAY5wa+aMh5W7dk33kxfXCNbDv4SsHnRfoMnderMNxb9L
	 MAjjKsY3/vnF3eTMc3tr9LewE0n7amJ9pYsN5VFEbCKked0/ndK01J0xk+qsMyXbPIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237736;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=K2dkHZWWumCURowsKekG+Hx4dsp6yt9n3Ee6w23Pmtk=;
	b=LQQ+eCT0CzsRbT80LjfQJghZWGOEfZknESWyao27B5apLHjAKoBxGL//nYmxjTCCNdZ5
	 atvExGkhyRDIadyYEtX3/6rzty52dolzANXFF0Hwai6igc1rlModLxo4+tqYj6bz4BWDx
	 juwUviBDEeZUNSZ8Nxk9uig2FpukyS9MsgDv5WzHrFUD2D5UPXjDbeN9PLzk7iQUgWqNo
	 qEyEM8R7b3zAMGcvijJmaoF5vTr79JjqxirAbycU3O1VANV9svYQTjZLXAJDKYnLPu/mU
	 KYFNmZQ/Wfg3lvg25EAeKEFQLblL06RkWLT76kIdPESmvkDlU9g6cPSr+YsLB4ST4aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WZA5V1eE;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D925D606A32C
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 18:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D925D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WZA5V1eE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796237735; x=1827773735;
  h=date:from:to:cc:subject:message-id;
  bh=K2dkHZWWumCURowsKekG+Hx4dsp6yt9n3Ee6w23Pmtk=;
  b=WZA5V1eE3QnaU5t0gihxzQWL04vmxmDS08faMMuQn5Nwzx3rAn2WDTg7
   Nhkj+3ySsL9NE+rIa8bGJn0B2xSfmhSx2ZwKPKL3tes2e6qUR+mcwcFYn
   WZsg1Z8EfKCDYIPEm+utQMBl6TqTKBLQofyshGxKrEjodxrv3owhA6FG7
   xFkfKQz3vnetmhJ3iOH3RepUU6OFaH5IKV08dwPTf5t2Mp0XoRphDF15S
   9f8XXqCwPB85kBygyuDd0WPj/6Mjh+zZXpr2aqyDYr1EvR3EhMVrKEo79
   jNDVK0HvgO+FCJqcdXIY2QBEKTm8oK2qs/k7W0jrSDH6iWZhqHUJDRNb0
   A==;
X-CSE-ConnectionGUID: B7RAUBfjQxmnREoaxLCCGA==
X-CSE-MsgGUID: I3oQTL80RfesVziWhF2TVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5177763"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5177763"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:41:22 -0800
X-CSE-ConnectionGUID: BEEIjwqXSxKOhXs3xuxMDg==
X-CSE-MsgGUID: q9YxkYAwRZyybq2kcXOtAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13538236"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 02 Dec 2026 10:41:21 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYpGY-0000000038Y-3ybV;
	Wed, 02 Dec 2026 18:41:18 +0000
Date: Wed, 02 Dec 2026 19:41:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/vfio/pci/virtio/main.c:225:10: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261202193208.qf5AmB2g-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/vfio/pci/virtio/main.c:225:10: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Simon Song <xinmengs@nvidia.com>
CC: Alex Williamson <alex@shazbot.org>
CC: Jason Gunthorpe <jgg@nvidia.com>
CC: Danilo Krummrich <dakr@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   3f963696da4447986959d4a25c2ed69433ca3665
commit: 6a5f427bee12c82beaf13efbd133416da1541c39 vfio/pci: Remove the core dependency on driver data
date:   8 weeks ago
:::::: branch date: 17 hours ago
:::::: commit date: 8 weeks ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202193208.qf5AmB2g-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202193208.qf5AmB2g-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6a5f427bee12 ("vfio/pci: Remove the core dependency on driver data")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202193208.qf5AmB2g-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/vfio/pci/virtio/main.c:225:10: sparse: warning: Initializer entry defined twice
   drivers/vfio/pci/virtio/main.c:227:10: sparse:   also defined here

vim +225 drivers/vfio/pci/virtio/main.c

eb61eca0e8c3efb Yishai Hadas 2023-12-19  219  
eb61eca0e8c3efb Yishai Hadas 2023-12-19  220  static struct pci_driver virtiovf_pci_driver = {
eb61eca0e8c3efb Yishai Hadas 2023-12-19  221  	.name = KBUILD_MODNAME,
eb61eca0e8c3efb Yishai Hadas 2023-12-19  222  	.id_table = virtiovf_pci_table,
eb61eca0e8c3efb Yishai Hadas 2023-12-19  223  	.probe = virtiovf_pci_probe,
eb61eca0e8c3efb Yishai Hadas 2023-12-19  224  	.remove = virtiovf_pci_remove,
6a5f427bee12c82 Simon Song   2026-10-05 @225  	.driver = { .pm = pm_ptr(&virtiovf_pm_ops) },
eb61eca0e8c3efb Yishai Hadas 2023-12-19  226  	.err_handler = &virtiovf_err_handlers,
eb61eca0e8c3efb Yishai Hadas 2023-12-19  227  	.driver_managed_dma = true,
eb61eca0e8c3efb Yishai Hadas 2023-12-19  228  };
eb61eca0e8c3efb Yishai Hadas 2023-12-19  229  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
