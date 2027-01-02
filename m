Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850341;
	b=PJCue7cjZUpRiLkWEOeh30e8erlm/BVzE1YIhNfHgJ3ldAAZvRgQ33BIdGASqY9mHWfC
	 J7wSevKeft+iy5ybOKwKwqDofvyZQipcmMaVpAy0HB1MkJjvPqnHuCAISwjGgLy0wgMtl
	 PdkxhoOdJEFgHpdZuLzIa8CV5VY1/r0gN+lZPxFBXg3TGsd/NB1w9vUfzXLXG4ZIakGqj
	 9SEaclgW90inwnRQauVgieXKvj3G4j2MQ47Gr8H/PMkha+BP/JkTjM4XsOqK4YJqzOMjv
	 IbzROjmP2pYrnUDbkUvznOT5hMV0vmA2XYA0cmoXi4JBCZw08gDOhDW5yroyh3EQMMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850341;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cUT2e0FsfZzo8uXaNtp0waHmR6joyZBvmYdGgcH7kmI=;
	b=kn5rBq3fxIAP5b5YUe0gql1sr4gwdznpJSZVKzIbfYSiHOg2lA4qSXELbQPmnlusFh11
	 Qd+pmWxEJExuhqBa2KXGdtk5b6pZtmo//cfyQ/6zlrbcXk8Gz5Z1F5D1U774TGkh2rF1q
	 nHUUSnyd00OD9Zf39mdAocuTU4jreRt0Aqkh84YSy9sViN582vTBbhQjnIbNrYYJI4pKN
	 rTjOoBZy5ddUBwBPGYPaOk+tOiqJa24p6/5DfVZY1G7goMnPkaf9oaJlBVD1Xip8s/sKZ
	 VR/1nj0nsqqvZ3ZqGHHCgsb5JCyIwujC9oCt3l32ML6VncI9j23ME/jHJ8yrhkm8V+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UD+7+5nt;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E39606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 00:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UD+7+5nt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798850341; x=1830386341;
  h=date:from:to:cc:subject:message-id;
  bh=cUT2e0FsfZzo8uXaNtp0waHmR6joyZBvmYdGgcH7kmI=;
  b=UD+7+5ntr/xueTeime68y4j3BqcEc33yGgEa/WBtX4z/WomCrl2jesvZ
   n7re+z/A58sEYJKHAcTK0+DfqyRW+4qtfitrLj8TMxF+ev0nAHhJt9rVJ
   sNOuc1K8pyNLoXYGUzmnhv1I0y6mJf9Ea0rajqN4cFpb2d4sQEPY7VgWV
   4NUZ0rO91TYBrIInDIcYRY7iTgitKfFdYkwUDLdYGolxg47hVOIcZrUyE
   xonWF0foAiW712oAH3ybLSyF0HULGqSHjGS//H75xhWRx4k3qKoeK1vBl
   RYYaOUtm08g9FbMA2lYMu6I14XmZazY/V3W/9QF0eh9jwx9YxWGhgmJW/
   A==;
X-CSE-ConnectionGUID: rYeBbSpUTPeBm5YvxRYOZg==
X-CSE-MsgGUID: gEfjb8IJQNKahT4+W8lpVA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7609963"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7609963"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 16:39:00 -0800
X-CSE-ConnectionGUID: 4Xe6prrzR9Gep3k9rFXWaw==
X-CSE-MsgGUID: ExyoX/UQTDCKzkPycBUeRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="22786191"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 01 Jan 2027 16:38:59 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjn96-0000000015f-2AOR;
	Sat, 02 Jan 2027 00:38:56 +0000
Date: Sat, 02 Jan 2027 01:38:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/vfio/pci/vfio_pci_core.c:61:1-20:
 vfio_pci_eventfd_replace_locked() asserts &vdev->igate is held but lacks
 __must_hold(&vdev->igate) or __must_hold_shared(&vdev->igate); check
 prototype
Message-ID: <20270102013701.TXgyDszF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Alex Williamson <alex.williamson@nvidia.com>
CC: Jason Gunthorpe <jgg@nvidia.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 98693e0897f754e3f51ce6626ed5f785f625ba2b vfio/pci: Use RCU for error/request triggers to avoid circular locking
date:   1 year, 1 month ago
:::::: branch date: 25 hours ago
:::::: commit date: 1 year, 1 month ago
config: s390-randconfig-r2101-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102013701.TXgyDszF-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 98693e0897f7 ("vfio/pci: Use RCU for error/request triggers to avoid circular locking")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102013701.TXgyDszF-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/vfio/pci/vfio_pci_core.c:2362:1-20: vfio_pci_dev_set_resettable() asserts &dev_set->lock is held but lacks __must_hold(&dev_set->lock) or __must_hold_shared(&dev_set->lock)
>> drivers/vfio/pci/vfio_pci_core.c:61:1-20: vfio_pci_eventfd_replace_locked() asserts &vdev->igate is held but lacks __must_hold(&vdev->igate) or __must_hold_shared(&vdev->igate); check prototype
   drivers/vfio/pci/vfio_pci_core.c:597:1-20: vfio_pci_core_disable() asserts &vdev->vdev.dev_set->lock is held but lacks __must_hold(&vdev->vdev.dev_set->lock) or __must_hold_shared(&vdev->vdev.dev_set->lock); check prototype

vim +61 drivers/vfio/pci/vfio_pci_core.c

98693e0897f754e Alex Williamson 2025-11-24  53  
98693e0897f754e Alex Williamson 2025-11-24  54  int vfio_pci_eventfd_replace_locked(struct vfio_pci_core_device *vdev,
98693e0897f754e Alex Williamson 2025-11-24  55  				    struct vfio_pci_eventfd __rcu **peventfd,
98693e0897f754e Alex Williamson 2025-11-24  56  				    struct eventfd_ctx *ctx)
98693e0897f754e Alex Williamson 2025-11-24  57  {
98693e0897f754e Alex Williamson 2025-11-24  58  	struct vfio_pci_eventfd *new = NULL;
98693e0897f754e Alex Williamson 2025-11-24  59  	struct vfio_pci_eventfd *old;
98693e0897f754e Alex Williamson 2025-11-24  60  
98693e0897f754e Alex Williamson 2025-11-24 @61  	lockdep_assert_held(&vdev->igate);
98693e0897f754e Alex Williamson 2025-11-24  62  
98693e0897f754e Alex Williamson 2025-11-24  63  	if (ctx) {
98693e0897f754e Alex Williamson 2025-11-24  64  		new = kzalloc(sizeof(*new), GFP_KERNEL_ACCOUNT);
98693e0897f754e Alex Williamson 2025-11-24  65  		if (!new)
98693e0897f754e Alex Williamson 2025-11-24  66  			return -ENOMEM;
98693e0897f754e Alex Williamson 2025-11-24  67  
98693e0897f754e Alex Williamson 2025-11-24  68  		new->ctx = ctx;
98693e0897f754e Alex Williamson 2025-11-24  69  	}
98693e0897f754e Alex Williamson 2025-11-24  70  
98693e0897f754e Alex Williamson 2025-11-24  71  	old = rcu_replace_pointer(*peventfd, new,
98693e0897f754e Alex Williamson 2025-11-24  72  				  lockdep_is_held(&vdev->igate));
98693e0897f754e Alex Williamson 2025-11-24  73  	if (old)
98693e0897f754e Alex Williamson 2025-11-24  74  		call_rcu(&old->rcu, vfio_pci_eventfd_rcu_free);
98693e0897f754e Alex Williamson 2025-11-24  75  
98693e0897f754e Alex Williamson 2025-11-24  76  	return 0;
98693e0897f754e Alex Williamson 2025-11-24  77  }
98693e0897f754e Alex Williamson 2025-11-24  78  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
