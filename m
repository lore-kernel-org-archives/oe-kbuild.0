Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888363;
	b=a48Pgs2DsJWebfaiwJbVI2mmzxcdhtY5ZgQN73SbE61SlF6J6Yu78p5qFRIBbpAf5gd8
	 QjGJAMZWk5QEfNsjAtMyWGZX/D3GKUBsyNLOH2etPvCwJ4bt2mIR9c1soK6q++XImlNq5
	 UnRtTVJo5/Fg44OFdez0uKAWDVfxFeHHaD/VDK+cxXjKfUal6y9aCARtYctBWWsKDA6pK
	 hSs0gbDRIsNa9uYfqiqhZc6jUfYIKm+EG4p5utpLhjr7J9b2i/3TaZnwgPUHDnM8rVrjT
	 I7p7WurN6tK5tG+S7XpQHacjH4LMMGPM8a/mD0+8vMSbtBfNvur8boIV8z0KszW4gNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888363;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=upDibJleCt5HOMgPESJO3/RfqSbHjB8pEW5r5pgThqA=;
	b=QtyOAYCCYWPMF9hA07HAclPAjcOhhQoSHGVZAeiKDDYe2xUf2T/1ckP2ojLMF+MhZV0N
	 1gE3sOPjzteWiaUcN+3I5E/YRbqWoz5CNNKFlNEdYmtTGOyWmLj9fRJ9Ze42OJ4mAFLzz
	 LBFZQ6ZyAYX6MAODeGf1fWKdaXiHro0mTW3Ik76oFDUhqlemqt660lCdmbbGesdCsj/zD
	 Z2yb/qHB70ARVBevKqWnYSEZz+f+ZhBewvq6MH+bmbpL/EsozZ653PMqXeYlaFgpL0w1V
	 WFMGw9BnBLM+LB7loTLgaqk0EXkuW77ToK6wlXHUQeIG+oxTh5o3zS2QAeYP6OQK4rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QUkmwqTM;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6722606A327
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 07:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6722606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QUkmwqTM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796888362; x=1828424362;
  h=date:from:to:cc:subject:message-id;
  bh=upDibJleCt5HOMgPESJO3/RfqSbHjB8pEW5r5pgThqA=;
  b=QUkmwqTMfpP7x6PQZZReyaUs2quizAhVryGf2+k0EIY1A4EIXj47grUJ
   KbY92GKBlt/po7B8XuD9m8iX5v/URAQJu37lhqGYzGFj6i/ui5s41P66F
   OAv42RgNoL4dzoyOOjMhOsQIJS+rLSiZELm30JnZlIWtveqEa09G4odmP
   ZxxJa3zEMFjfL/zD5aBgeLTqmKj0ur6K/jZ2AR8DY/QONTTfnYelNK+mO
   MAnMr2hxzsbS3ncpzhqCcvGfS8FJlR+p49FgHgFS4lhfqQEh6ELTXCcEr
   foVeheEdlHUQeiDlWXtRwde2YPSJmhzlLwIXvXoQkBnxPGCDndf1AGKuw
   g==;
X-CSE-ConnectionGUID: 5ZT/5OZ3QBWV0RdxxH6JmA==
X-CSE-MsgGUID: xG+enq/WSgiYJivc7la/eg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5777883"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5777883"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 23:39:21 -0800
X-CSE-ConnectionGUID: rd+r2elTR3aCvgPDVJZ5aQ==
X-CSE-MsgGUID: hYH6370ERl2mHsOadd40pw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15473249"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 09 Dec 2026 23:39:21 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbYkI-000000001T5-110l;
	Thu, 10 Dec 2026 07:39:18 +0000
Date: Thu, 10 Dec 2026 08:39:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [robh:alif-e8 3/13] arm-linux-gnueabi-gcc: error:
 unrecognized command-line option '-Wout-of-line-declaration'; did you mean
 '-Wold-style-declaration'?
Message-ID: <20261210083726.PlyicnHD-lkp@intel.com>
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
TO: Harith George <harith.g@alifsemi.com>
CC: "Rob Herring (Arm)" <robh@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git alif-e8
head:   05a79e56fef4f8ee7473cb70e8205cd45d1e430a
commit: f477e4beea2d1ab27d6ed9ef3530eae00eaf618c [3/13] arch: arm: Add mach-ensemble
:::::: branch date: 17 hours ago
:::::: commit date: 4 months ago
config: arm-randconfig-2004-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210083726.PlyicnHD-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210083726.PlyicnHD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210083726.PlyicnHD-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arm-linux-gnueabi-gcc: error: unrecognized command-line option '-Wout-of-line-declaration'; did you mean '-Wold-style-declaration'?

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
