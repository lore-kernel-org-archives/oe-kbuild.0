Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416270;
	b=dzfX2hQZn3T0cUt6o1Vu5qdZ0d0YL/ZNCyVKHJxVQM/1hy4WS/yB+t3HeIvM4C4CYUnq
	 1hLPExbx88oQeXV2iqYDT/aKo4dEHVbLB06C1U+21Rg0DJ+Qpfkrxo2PkqnMbSO3AbUnV
	 9qBXmYYKulL7+kDZCYei5/vvdwX2ifM5Wg3DA2QmRaWTUFGL1of9yKoWBz00YZmVstmoC
	 0odBMOcdP0sSjd0abTB81zmV3Ls9ZxOKmbJMDMuBBDk9I8BTwy6lfyUzOgMY0j11GAQZ+
	 3/bugPu/445I6RSYZuXa1VE4c5I8JigPWDxRvbfgS23JNga0OLTaB7BUgteI5KL8V6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416270;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZmsicFYmqXS75RtaBjHZApWE9V2VnJhU+hjYNbxmh6U=;
	b=W9dvkHqj7Wup1atPd7GFGEHV54BGgfd4vtJ2p6BAnx8o4FyMpCXEF/3JVUbZL+Nx+wps
	 GgfVjqbxbF504W4Ji3Syi2bw78pnkb0QBRXWCMqPA8AKohmR8aa4+bJJ2j46NDDVwThLI
	 DU2QGkrgPuZIAcL4GNEx03BPpgD4ANSzVd25AK08xVzXd4eME3JdhidKMwTyxcEKGfX10
	 dSKEtbEf6Z3UsOxH4go4muwakAvV79rVnfjsLqgftHJ/nMgMq1WFs0yriK/8eqYrKkF3o
	 uFFERXqbbGWchGVWnkbCkmq5z/DGhonGg9ujuk4gHqcO+kK+8N2SA2QST+jFLDpgFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JaNBPIdC;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC83606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 10:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JaNBPIdC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797416269; x=1828952269;
  h=date:from:to:cc:subject:message-id;
  bh=ajw138WTxHTBcj4AwM/qlyC5NDWSfrxc9+8RttvUfb4=;
  b=JaNBPIdCgSyoEdHJTxkjxhSekNpnOJz6dJaMJj7sSUhyUXYWWWWYIpRs
   PMD3iXQDRbO54pMyFjkBKRKeKNgzQEGlTJRlIMGGkzOFN0qut+c037gmF
   NKoJ4CE+IJO9ncfzE6nVSqPhOQG0jLIbuhFOkCxQXQsWWnDfOadpGExHV
   Dm71pmtfPgl8wKLoV5T3a0HRTYysSJodg4Kb4heSu299n9XLsPR/BC5Oc
   356fGhTqyBnbK+vWkDM6fXgeugX5zCxCLumpGfoO2aV0pUkL/8I92dmfs
   TZUJqSFlE0AaPIpYJD8GDxB4RHj+DgY5SiYigOwhWQvgbM8WCGqNf+jkI
   Q==;
X-CSE-ConnectionGUID: lIOcWMSlQgGJstnn+izvtw==
X-CSE-MsgGUID: tWWglU9+Qsq1znpD8Lu/Lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="152459"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="152459"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:17:45 -0800
X-CSE-ConnectionGUID: tPwNBo//SYKvdX1WotpiBQ==
X-CSE-MsgGUID: wALeXoR1SHOkFERLW8sVRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17417286"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 16 Dec 2026 02:17:41 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdm4p-000000003eb-1hf0;
	Wed, 16 Dec 2026 10:17:39 +0000
Date: Wed, 16 Dec 2026 11:17:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android12-kiwi-5.10 349/349]
 drivers/virtio/virtio_pvclock.c:58:9: sparse: sparse: no generic selection
 for 'unsigned long long virtio_cread_v'
Message-ID: <20261216110648.vmrBv3Qp-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/virtio/virtio_pvclock.c:58:9: sparse: sparse: no generic selection for 'unsigned long long virtio_cread_v'"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android12-kiwi-5.10
head:   cd5aec6b77e9849f51bf073e6e0edc7d43a0482d
commit: 029865ac9555743665dd106b4bbefb2f371849e9 [349/349] ANDROID: virtio: virtio_pvclock: initial driver impl
:::::: branch date: 14 hours ago
:::::: commit date: 4 years, 11 months ago
config: x86_64-randconfig-r2303-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216110648.vmrBv3Qp-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216110648.vmrBv3Qp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216110648.vmrBv3Qp-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/virtio/virtio_pvclock.c:295:9: sparse: sparse: mixing declarations and code
>> drivers/virtio/virtio_pvclock.c:58:9: sparse: sparse: no generic selection for 'unsigned long long virtio_cread_v'
>> drivers/virtio/virtio_pvclock.c:58:9: sparse: sparse: incompatible types in comparison expression (different base types):
   drivers/virtio/virtio_pvclock.c:58:9: sparse:    bad type *
   drivers/virtio/virtio_pvclock.c:58:9: sparse:    unsigned long long *
>> drivers/virtio/virtio_pvclock.c:58:9: sparse: sparse: no generic selection for 'unsigned long long [addressable] virtio_cread_v'

vim +58 drivers/virtio/virtio_pvclock.c

029865ac955574 Colin Downs-Razouk 2021-09-07  48  
029865ac955574 Colin Downs-Razouk 2021-09-07  49  void update_suspend_time(struct work_struct *work)
029865ac955574 Colin Downs-Razouk 2021-09-07  50  {
029865ac955574 Colin Downs-Razouk 2021-09-07  51  	u64 suspend_ns, suspend_time_delta = 0;
029865ac955574 Colin Downs-Razouk 2021-09-07  52  	struct timespec64 inject_time;
029865ac955574 Colin Downs-Razouk 2021-09-07  53  	struct virtio_pvclock *vp;
029865ac955574 Colin Downs-Razouk 2021-09-07  54  
029865ac955574 Colin Downs-Razouk 2021-09-07  55  	vp = container_of(work, struct virtio_pvclock,
029865ac955574 Colin Downs-Razouk 2021-09-07  56  			  update_suspend_time_work);
029865ac955574 Colin Downs-Razouk 2021-09-07  57  
029865ac955574 Colin Downs-Razouk 2021-09-07 @58  	virtio_cread(vp->vdev, struct virtio_pvclock_config, suspend_time_ns,
029865ac955574 Colin Downs-Razouk 2021-09-07  59  		     &suspend_ns);
029865ac955574 Colin Downs-Razouk 2021-09-07  60  
029865ac955574 Colin Downs-Razouk 2021-09-07  61  	mutex_lock(&vp->inject_suspend_lock);
029865ac955574 Colin Downs-Razouk 2021-09-07  62  	if (suspend_ns > vp->injected_suspend_ns) {
029865ac955574 Colin Downs-Razouk 2021-09-07  63  		suspend_time_delta = suspend_ns - vp->injected_suspend_ns;
029865ac955574 Colin Downs-Razouk 2021-09-07  64  		vp->injected_suspend_ns = suspend_ns;
029865ac955574 Colin Downs-Razouk 2021-09-07  65  	}
029865ac955574 Colin Downs-Razouk 2021-09-07  66  	mutex_unlock(&vp->inject_suspend_lock);
029865ac955574 Colin Downs-Razouk 2021-09-07  67  
029865ac955574 Colin Downs-Razouk 2021-09-07  68  	if (suspend_time_delta == 0) {
029865ac955574 Colin Downs-Razouk 2021-09-07  69  		dev_err(&vp->vdev->dev,
029865ac955574 Colin Downs-Razouk 2021-09-07  70  			"%s: suspend_time_ns is less than injected_suspend_ns\n",
029865ac955574 Colin Downs-Razouk 2021-09-07  71  			__func__);
029865ac955574 Colin Downs-Razouk 2021-09-07  72  		return;
029865ac955574 Colin Downs-Razouk 2021-09-07  73  	}
029865ac955574 Colin Downs-Razouk 2021-09-07  74  
029865ac955574 Colin Downs-Razouk 2021-09-07  75  	inject_time = ns_to_timespec64(suspend_time_delta);
029865ac955574 Colin Downs-Razouk 2021-09-07  76  
029865ac955574 Colin Downs-Razouk 2021-09-07  77  	timekeeping_inject_sleeptime64(&inject_time);
029865ac955574 Colin Downs-Razouk 2021-09-07  78  
029865ac955574 Colin Downs-Razouk 2021-09-07  79  	dev_info(&vp->vdev->dev, "injected sleeptime: %llu ns\n",
029865ac955574 Colin Downs-Razouk 2021-09-07  80  		 suspend_time_delta);
029865ac955574 Colin Downs-Razouk 2021-09-07  81  }
029865ac955574 Colin Downs-Razouk 2021-09-07  82  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
