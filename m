Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450761;
	b=jS/zhRDMO6OXibkugC6nlFiAHMGppLCupIXqnwCsWf6ijQzpU/QM9oaeEkl2ARUgj4Ns
	 u7jK6ecsiR8hUem8YvxDNa/qwDKYSQcBEZRjGZcscYj7J8AX3BOf6jd85eW+x8KvGUbPc
	 vfXdNnngan1In6tcjJ6/2GcR3nBQ4ukMlIpaXoOjMUOBY4QYZk+g9YOV2/OJJC9EmB7kl
	 P2hYGyqSMhvYJ4PCad9cFGCTWf9505dzTt2DZV4oFavUBkTWsp0rDoFIJHliwALAAZYyA
	 sYEExCI9VHHEGf0HNs7ILSoY2Bi07UyFpoiXV5qBwiZ9OpPOrE1WzsSKatyyJ1D8WTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450761;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xzzOgGIH+L9NGJCpy0uhYg+DOixKKSLYMm0+em4b4GI=;
	b=lJZr4EEprGH7vvoccD1PVrtMYuhtFeQieJPpGZ2P3mIDrfYaGKNg+R3KoYlh4uHhh4at
	 1cDG8egV6bMeAcsuwzN/rIpZrpe0o6vJntPf7NZY0OAAfKXKm0DZxpzfyw0YwOUJOH0Aq
	 T6sPj1JnRstkPbjJOolQGg4uIzxzxG9T1CTUXd1OilvjYJJf+q9z55doLCKx/50l5RoMO
	 umBh6r48dk/9e+ZE5l4WF1Dc0Pccb8cxG3fXkXwDxHhkuTTtFIUQzPEJOxkRhIrXBmPVA
	 cM9PkN13fwbh1qn82e6WztGe/EmwV01O0mLsZm+zZveBsZ5+QZFrrMgfiqmrveuK31g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EUrIPxMF;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFC1606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 09:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFC1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EUrIPxMF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798450761; x=1829986761;
  h=date:from:to:cc:subject:message-id;
  bh=xzzOgGIH+L9NGJCpy0uhYg+DOixKKSLYMm0+em4b4GI=;
  b=EUrIPxMFJ+qF2Hz1IVEEtDLWiBf28nKVdDkv67h8+JbNBkkoUPREvSbg
   iO4MXiji1NU5UgE6gMWzwik5bjM3bDvl6rDXIbzKn2+l8B0/C/lPSWcyn
   AUh49bMA4Q4oGSY4MxVtR8sSDwMJOj+MFDIYuDkuEtVOyzFr8XqJ4zHQT
   us6WUd3yCZcahWyj4sul3RhtHP8yFOle9N6sUUb+TrC3An6e6yBfuTGTH
   nYjAbaYLNGspsvAPGVQzxzvNENRsvBEfodlmwvqJsfv0rEb0mRV6QSMYQ
   rDPDYxzXSMrUBXjvQXlBdbOoMBL1sN6Wg2i5LgCiC0Tt+gEGpNjhfhs4S
   w==;
X-CSE-ConnectionGUID: sDzYj4L2SdOwwf41PGdH3g==
X-CSE-MsgGUID: NkdFBKlBT7+yPmaQrawAxA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7330266"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7330266"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 01:39:21 -0800
X-CSE-ConnectionGUID: D0nojH9vT36RBdfcwpkJMg==
X-CSE-MsgGUID: 5fDG/LzeTK67UrR2eA1tlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20080753"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 28 Dec 2026 01:39:19 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xi7CH-000000003gJ-0aIL;
	Mon, 28 Dec 2026 09:39:17 +0000
Date: Mon, 28 Dec 2026 10:38:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/iommu/intel/iommu.c:3693:1-20:
 domain_set_dirty_tracking() asserts &domain->lock is held but lacks
 __must_hold(&domain->lock) or __must_hold_shared(&domain->lock)
Message-ID: <20261228103747.VToMWwIl-lkp@intel.com>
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
TO: Zhenzhong Duan <zhenzhong.duan@intel.com>
CC: Joerg Roedel <joerg.roedel@amd.com>
CC: Yi Liu <yi.l.liu@intel.com>
CC: Kevin Tian <kevin.tian@intel.com>
CC: Lu Baolu <baolu.lu@linux.intel.com>

Hi Zhenzhong,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 922e2598a40f1851620144b3997aeefe066bd4de iommu/vt-d: Rename device_set_dirty_tracking() and pass dmar_domain pointer
date:   9 months ago
:::::: branch date: 4 days ago
:::::: commit date: 9 months ago
config: i386-randconfig-2104-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228103747.VToMWwIl-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 922e2598a40f ("iommu/vt-d: Rename device_set_dirty_tracking() and pass dmar_domain pointer")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228103747.VToMWwIl-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/iommu/intel/iommu.c:3160:1-19: domain_support_force_snooping() asserts &domain->lock is held but lacks __must_hold(&domain->lock)
>> drivers/iommu/intel/iommu.c:3693:1-20: domain_set_dirty_tracking() asserts &domain->lock is held but lacks __must_hold(&domain->lock) or __must_hold_shared(&domain->lock)
   drivers/iommu/intel/iommu.c:1105:1-19: copied_context_tear_down() asserts &iommu->lock is held but lacks __must_hold(&iommu->lock)

vim +3693 drivers/iommu/intel/iommu.c

55243393b06ced Yi Liu         2023-08-18  3686  
922e2598a40f18 Zhenzhong Duan 2026-04-02  3687  /* Set dirty tracking for the devices that the domain has been attached. */
922e2598a40f18 Zhenzhong Duan 2026-04-02  3688  static int domain_set_dirty_tracking(struct dmar_domain *domain, bool enable)
0c7f2497b39da4 Yi Liu         2024-02-19  3689  {
0c7f2497b39da4 Yi Liu         2024-02-19  3690  	struct device_domain_info *info;
0c7f2497b39da4 Yi Liu         2024-02-19  3691  	int ret = 0;
0c7f2497b39da4 Yi Liu         2024-02-19  3692  
922e2598a40f18 Zhenzhong Duan 2026-04-02 @3693  	lockdep_assert_held(&domain->lock);
922e2598a40f18 Zhenzhong Duan 2026-04-02  3694  
922e2598a40f18 Zhenzhong Duan 2026-04-02  3695  	list_for_each_entry(info, &domain->devices, link) {
0c7f2497b39da4 Yi Liu         2024-02-19  3696  		ret = intel_pasid_setup_dirty_tracking(info->iommu, info->dev,
0c7f2497b39da4 Yi Liu         2024-02-19  3697  						       IOMMU_NO_PASID, enable);
0c7f2497b39da4 Yi Liu         2024-02-19  3698  		if (ret)
0c7f2497b39da4 Yi Liu         2024-02-19  3699  			break;
0c7f2497b39da4 Yi Liu         2024-02-19  3700  	}
0c7f2497b39da4 Yi Liu         2024-02-19  3701  
0c7f2497b39da4 Yi Liu         2024-02-19  3702  	return ret;
0c7f2497b39da4 Yi Liu         2024-02-19  3703  }
0c7f2497b39da4 Yi Liu         2024-02-19  3704  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
