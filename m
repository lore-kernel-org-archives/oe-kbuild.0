Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881010;
	b=JyIwFgQZJoFUA3cmDsyoQNIxlPxJCozAOvFVjTE6Cns7TZfS/2JW2556LXXxAv+gQPtS
	 Vx/9tGGNWIWTcawPMIls5DihkcwtMbKSTrkd8/Z4sNmqt0QsBH/xE3x6tbHWoTlWCScAm
	 kwGYLzP2Iuf2woayNfRu3oYA92Esm4w0UT/IpxtqolSvaMx5cpyKZPpbupfl3F9pWAqzn
	 j2bMKARVfTj7tpDMWgIR61BJvQClIFxayB2sfG1+l/AbmJdEseotJ216ohi22xgOkZbk5
	 gZWFB42YO4fWcjdTuclL98pPL/9IHcAC2zgu31ljBF+wp2DjWyQj9DCdzDvJZ+505ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881010;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=54+97ZEoRF7RHo9ELmAGIhxD98Hrhf4UxanMK1V3ObY=;
	b=G4/kpzYWoBWa/Zu2EIsjLSKOVL3mR499P/e9wqGljqQIGOHE6B5EluDY2Zz3A4b4cfIM
	 lhjAzH+AmPCvdHz5X5lknuXz1hEf93I36r1oUwkYTQwLWZvMQC1o/Z+ogVYWiVw9tuh0U
	 44qRy8YwcFLjCVeV0Al1Wy0ZBTcPtGRUac+HegGKgXr1N6ruAd6OXuQleLineNdldmM2v
	 r0PlWctbAw1VdgOCrTScKDg5ytDqf/alrWHCeW2Y2Gj6RINdbA5jdeAlduzMdYMcMD8qR
	 b4PfyR4M7AGzfRaBFUt6A+RkyQe9RY0csrBW5wkmUDVngsgMPFhrPeyq57FWOW0IRqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LV7992no;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1715606A685
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 09:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1715606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LV7992no
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798881010; x=1830417010;
  h=date:from:to:cc:subject:message-id;
  bh=bq6vi1i4M7TBm+WFjI7Ki7ufOu6o64K8y2+30/swkM8=;
  b=LV7992nokVUqX6SO6wORwjxOjZH8BYB7yFPvaASjNnS59RARINftw9sl
   mfwaRbnsoS7f4m+50GA1jjpqNwYzf0SbrCnS8jC3TAxXbluBnEaeR9IO2
   AtC5pElgj4fdXO5ouRf4es+GocLulUJB8B+U4b+bntLL1gpoMKwnvRUp3
   kHQHeFoVduPrLrXRGKSwPhsicPlEPSMoUWS/NRQ6s/5mj/oOSO6rVwBa9
   fUMoRY+JHHCkqZ6Q7M469AvBkMMgpq7jcYdjyMIw71zawSGtfE5gzSq9c
   lH474AQOeTU85PeqJmBqGnhoBlbBXf1JF/IhXr+S8Q1f1+bO4DeBSxYdR
   A==;
X-CSE-ConnectionGUID: FrnRx64SRzagvzvHXQnoVQ==
X-CSE-MsgGUID: s+HD17+BSp+sN1W11tsxHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2450272"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="2450272"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 01:10:08 -0800
X-CSE-ConnectionGUID: SRdbdJWxTcar3d2q4NksCA==
X-CSE-MsgGUID: aKYD523RQSqEdnEZqGwpdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21690471"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 02 Jan 2027 01:10:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjv7l-000000001DF-0NEA;
	Sat, 02 Jan 2027 09:10:05 +0000
Date: Sat, 02 Jan 2027 10:09:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/accel/amdxdna/amdxdna_gem.c:380:6-10: ERROR: invalid
 reference to the index variable of the iterator on line 349
Message-ID: <20270102100208.rzYzLAMq-lkp@intel.com>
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
TO: David Zhang <yidong.zhang@amd.com>
CC: Lizhi Hou <lizhi.hou@amd.com>

Hi David,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 2cd0fa4c0f4ed9cba065f64fc11a27e47994806f accel/amdxdna: Make populate_range common for AIE2 and AIE4
date:   2 months ago
:::::: branch date: 34 hours ago
:::::: commit date: 2 months ago
config: x86_64-randconfig-2100-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102100208.rzYzLAMq-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2cd0fa4c0f4e ("accel/amdxdna: Make populate_range common for AIE2 and AIE4")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102100208.rzYzLAMq-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/accel/amdxdna/amdxdna_gem.c:380:6-10: ERROR: invalid reference to the index variable of the iterator on line 349

vim +380 drivers/accel/amdxdna/amdxdna_gem.c

e486147c912f653 Lizhi Hou   2025-03-25  335  
2cd0fa4c0f4ed9c David Zhang 2026-10-19  336  int amdxdna_populate_range(struct amdxdna_gem_obj *abo)
2cd0fa4c0f4ed9c David Zhang 2026-10-19  337  {
2cd0fa4c0f4ed9c David Zhang 2026-10-19  338  	struct amdxdna_dev *xdna = to_xdna_dev(to_gobj(abo)->dev);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  339  	struct amdxdna_umap *mapp;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  340  	unsigned long timeout;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  341  	struct mm_struct *mm;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  342  	bool found;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  343  	int ret;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  344  
2cd0fa4c0f4ed9c David Zhang 2026-10-19  345  	timeout = msecs_to_jiffies(HMM_RANGE_DEFAULT_TIMEOUT);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  346  again:
2cd0fa4c0f4ed9c David Zhang 2026-10-19  347  	found = false;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  348  	down_write(&xdna->notifier_lock);
2cd0fa4c0f4ed9c David Zhang 2026-10-19 @349  	list_for_each_entry(mapp, &abo->mem.umap_list, node) {
2cd0fa4c0f4ed9c David Zhang 2026-10-19  350  		/*
2cd0fa4c0f4ed9c David Zhang 2026-10-19  351  		 * Skip entries that have already been unmapped.
2cd0fa4c0f4ed9c David Zhang 2026-10-19  352  		 *
2cd0fa4c0f4ed9c David Zhang 2026-10-19  353  		 * If userspace unmaps the address and later submits I/O using
2cd0fa4c0f4ed9c David Zhang 2026-10-19  354  		 * it, the IOMMU will reject the access and report a fault.
2cd0fa4c0f4ed9c David Zhang 2026-10-19  355  		 * Ignore such entries here.
2cd0fa4c0f4ed9c David Zhang 2026-10-19  356  		 */
2cd0fa4c0f4ed9c David Zhang 2026-10-19  357  		if (mapp->unmapped)
2cd0fa4c0f4ed9c David Zhang 2026-10-19  358  			continue;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  359  
2cd0fa4c0f4ed9c David Zhang 2026-10-19  360  		if (mapp->invalid && kref_get_unless_zero(&mapp->refcnt)) {
2cd0fa4c0f4ed9c David Zhang 2026-10-19  361  			found = true;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  362  			break;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  363  		}
2cd0fa4c0f4ed9c David Zhang 2026-10-19  364  	}
2cd0fa4c0f4ed9c David Zhang 2026-10-19  365  
2cd0fa4c0f4ed9c David Zhang 2026-10-19  366  	if (!found) {
2cd0fa4c0f4ed9c David Zhang 2026-10-19  367  		/*
2cd0fa4c0f4ed9c David Zhang 2026-10-19  368  		 * This also covers the case where all mappings have been
2cd0fa4c0f4ed9c David Zhang 2026-10-19  369  		 * removed. There are no invalid mappings left to process.
2cd0fa4c0f4ed9c David Zhang 2026-10-19  370  		 * Any subsequent I/O using the unmapped address will be
2cd0fa4c0f4ed9c David Zhang 2026-10-19  371  		 * rejected by the IOMMU.
2cd0fa4c0f4ed9c David Zhang 2026-10-19  372  		 */
2cd0fa4c0f4ed9c David Zhang 2026-10-19  373  		abo->mem.map_invalid = false;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  374  		up_write(&xdna->notifier_lock);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  375  		return 0;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  376  	}
2cd0fa4c0f4ed9c David Zhang 2026-10-19  377  
2cd0fa4c0f4ed9c David Zhang 2026-10-19  378  	up_write(&xdna->notifier_lock);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  379  
2cd0fa4c0f4ed9c David Zhang 2026-10-19 @380  	mm = mapp->notifier.mm;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  381  	if (!mmget_not_zero(mm)) {
2cd0fa4c0f4ed9c David Zhang 2026-10-19  382  		amdxdna_umap_put(mapp);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  383  		return -EFAULT;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  384  	}
2cd0fa4c0f4ed9c David Zhang 2026-10-19  385  
2cd0fa4c0f4ed9c David Zhang 2026-10-19  386  	mutex_lock(&mapp->lock);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  387  	ret = hmm_range_fault_unlocked_timeout(&mapp->range, timeout);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  388  	if (ret) {
2cd0fa4c0f4ed9c David Zhang 2026-10-19  389  		mutex_unlock(&mapp->lock);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  390  		goto put_mm;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  391  	}
2cd0fa4c0f4ed9c David Zhang 2026-10-19  392  
2cd0fa4c0f4ed9c David Zhang 2026-10-19  393  	down_write(&xdna->notifier_lock);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  394  	if (mmu_interval_read_retry(&mapp->notifier, mapp->range.notifier_seq)) {
2cd0fa4c0f4ed9c David Zhang 2026-10-19  395  		up_write(&xdna->notifier_lock);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  396  		mutex_unlock(&mapp->lock);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  397  		amdxdna_umap_put(mapp);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  398  		mmput(mm);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  399  		goto again;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  400  	}
2cd0fa4c0f4ed9c David Zhang 2026-10-19  401  	mapp->invalid = false;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  402  	up_write(&xdna->notifier_lock);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  403  	mutex_unlock(&mapp->lock);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  404  	amdxdna_umap_put(mapp);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  405  	mmput(mm);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  406  	goto again;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  407  
2cd0fa4c0f4ed9c David Zhang 2026-10-19  408  put_mm:
2cd0fa4c0f4ed9c David Zhang 2026-10-19  409  	amdxdna_umap_put(mapp);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  410  	mmput(mm);
2cd0fa4c0f4ed9c David Zhang 2026-10-19  411  	return ret == -EBUSY ? -ETIME : ret;
2cd0fa4c0f4ed9c David Zhang 2026-10-19  412  }
2cd0fa4c0f4ed9c David Zhang 2026-10-19  413  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
