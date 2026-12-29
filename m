Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530234;
	b=1N4hkvGY+Z8tu0+97nvgP/+GwlGF1KXM1+om9pYVmWU79VmMVmOzQ7TSMQuHO57waMse
	 nGej3jhRpy1oSw2QJIQ8kx/xULMrmj+cAaTMorAQDMzfJYpjj/iMf+RiRPA0sYZm5XJaU
	 1Xryo4XbyVLGmkFjw1VblKqaOaHlnOLhdoJjaipHgiHQobl0a3rpBb7LhZw/wXkFe1GGx
	 YA/qrYZzCaGWAjz1ZJhAjxHwYRy94CrIUijFHwG45xlF81lyK7QQxXfp1fHeQFewWAuwe
	 C0XkDDapJGgnxV7cm4SquRnXuqShHyS3rA0KZl1xKJiEhBfDVNfqob/1K38zNpI2j1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530234;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kLCtSor3t8dUDoVnsce22iqxL3uzFyHMKgA9cpS6tTg=;
	b=2PDEOxns63epGZ5ma3FwLKJ6J9sNqPPxLcrsx4A007WVHe/IJhdbpA7A5lDyUdnNcYYu
	 6WH/AJmdkh1SECfSdLXyq6l5LXqeyt8SSTs5nxJz/WbwSyOv36FilKOT0mq73Z1brr/KL
	 YwymP3MmV+4xKKWZJ1sU3R/x4nz9hufHulxcLGy3I3pbYfgXu8NcLNoWocedfXqnm5v89
	 y+FX+2+iBjkhu39+SnWAwZ+AqF3++66C9k1pwU4tIW+GF0Bn3G2GvwvOivsPyhMH+K87X
	 G+JdsfHnZ2UiLtSPF5TvnnyZ7u3ghRku7SGNencRKU1/HrcEBlGGCNJjfdgTxHoLO/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kmvflzWG;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EA8606A68C
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 07:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72EA8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kmvflzWG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798530233; x=1830066233;
  h=date:from:to:cc:subject:message-id;
  bh=kLCtSor3t8dUDoVnsce22iqxL3uzFyHMKgA9cpS6tTg=;
  b=kmvflzWGiP596yV448zZiHnbGxBAvEszKmWUV4R0pq8J0Aj04rc1EYkM
   pu+u7olOIxbmm/YUFTQH870IzSdF8yO2+44qgWxYWtpY/TVGweLLfrv9X
   8N3R5Wecu1pyOt+9e/80bIQwKUjvoEy3ZNWhAzQ0wquO/r+CYDxIZ6DbO
   Ynk1oPZnwYzz94cYJsB8Nw4kvLeNFRy5h3/TsEt6MHaWx2fyz3kVTyDsr
   RfZFEwoThqaLfzZbKoSnyBAO5dTZ5NjeaPAeWZqyWD4hffkfTVvq8WYEi
   UJPRSuBHagD5hLpfDi1ggQP3LUpW3G5JVufGMZ2I8TosYnLOxlYu0ecDC
   Q==;
X-CSE-ConnectionGUID: 18Ts5Uw5TTGyL45ITxKXeA==
X-CSE-MsgGUID: gtyesELCQb2p7lsgrK3vDw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7480814"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7480814"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 23:43:53 -0800
X-CSE-ConnectionGUID: lObV99QiQtS59QZ4rtt8lg==
X-CSE-MsgGUID: EU/E7McIRkScnwIbS4RhJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20571640"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 28 Dec 2026 23:43:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiRs5-00000000481-1BCs;
	Tue, 29 Dec 2026 07:43:49 +0000
Date: Tue, 29 Dec 2026 08:43:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/cpuidle/cpuidle.c:722:1-20:
 cpuidle_unregister_device_no_lock() asserts &cpuidle_lock is held but lacks
 __must_hold(&cpuidle_lock) or __must_hold_shared(&cpuidle_lock); check
 prototype
Message-ID: <20261229083734.gniPqOyK-lkp@intel.com>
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
TO: Huisong Li <lihuisong@huawei.com>
CC: "Rafael J. Wysocki" <rjw@rjwysocki.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: a4c6c18e93a1d24df9ab95794cef471c89daefe4 cpuidle: Extract and export no-lock variants of cpuidle_unregister_device()
date:   9 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 9 months ago
config: riscv-randconfig-r2109-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229083734.gniPqOyK-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a4c6c18e93a1 ("cpuidle: Extract and export no-lock variants of cpuidle_unregister_device()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229083734.gniPqOyK-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/cpuidle/cpuidle.c:722:1-20: cpuidle_unregister_device_no_lock() asserts &cpuidle_lock is held but lacks __must_hold(&cpuidle_lock) or __must_hold_shared(&cpuidle_lock); check prototype

vim +722 drivers/cpuidle/cpuidle.c

4f86d3a8e29720 Len Brown             2007-10-03  716  
a4c6c18e93a1d2 Huisong Li            2026-04-07  717  void cpuidle_unregister_device_no_lock(struct cpuidle_device *dev)
4f86d3a8e29720 Len Brown             2007-10-03  718  {
813e8e3d6aaa0b Konrad Rzeszutek Wilk 2013-12-03  719  	if (!dev || dev->registered == 0)
dcb84f335bee9c Venkatesh Pallipadi   2008-05-19  720  		return;
dcb84f335bee9c Venkatesh Pallipadi   2008-05-19  721  
a4c6c18e93a1d2 Huisong Li            2026-04-07 @722  	lockdep_assert_held(&cpuidle_lock);
4f86d3a8e29720 Len Brown             2007-10-03  723  
4f86d3a8e29720 Len Brown             2007-10-03  724  	cpuidle_disable_device(dev);
4f86d3a8e29720 Len Brown             2007-10-03  725  
1aef40e288acfb Daniel Lezcano        2012-10-26  726  	cpuidle_remove_sysfs(dev);
f6bb51a53a7535 Daniel Lezcano        2013-06-12  727  
f6bb51a53a7535 Daniel Lezcano        2013-06-12  728  	__cpuidle_unregister_device(dev);
4f86d3a8e29720 Len Brown             2007-10-03  729  
4126c0197bc8c5 Colin Cross           2012-05-07  730  	cpuidle_coupled_unregister_device(dev);
a4c6c18e93a1d2 Huisong Li            2026-04-07  731  }
a4c6c18e93a1d2 Huisong Li            2026-04-07  732  EXPORT_SYMBOL_GPL(cpuidle_unregister_device_no_lock);
a4c6c18e93a1d2 Huisong Li            2026-04-07  733  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
