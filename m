Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342855;
	b=lCN4AQRx8K9rjnwA+wIUsoahV+vzB9FLB+iC+mcP6Gah2m9kqvlc0KJ6/ZVMBbbdP1Ez
	 peKIL7DI2RB2D4hJC/nGssJ9oihcdoVpeJTKBUvtH4gFEt7MD6xPDMxyWfiKcyvkmCJh+
	 +p7eyk60gtLEF7qDmYi+pT/6IEmUc/KplpuWEN0flZMkvgPqT5FONN4oXWEEUj9/VtccM
	 eJ0Uy3Ox4h4vB5yw7FdZuNj+DixN7JnSN40JS2LJ4lcU2wlSQGcc3n2GSXIhurhMxv9u6
	 1pUd+4dUI3jsHldXReQqAmMl0nWG55XYGhbIgZ0htB0KRCey2YeXfzIqisvTmrhYU0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342855;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0eIv37ZvqOAbAhGw6Kh/JzUr/EmHSOKADlC4b/ylIfo=;
	b=HCO+t3eLdQnJXAnKoVknqLeg2hZQw/McWPtm0qir3EOIFGD1blnhg3PNPklnkrRT/NW/
	 5IpKRAnopCLbuUSmdhw0wEDKmKroon+WSmN001v1gf0Ney1faDsHf2njZB2al3wI8+KSW
	 4xmHKy1sMYHkP1MIk4gG7GQcHKFWoYCS2RLRt5y6mdqwHYyWwInlIqz/I1nSoSLHylP4t
	 94K3OHM45lrABNjSqRdjJpo1bk66RYCLTjtqmTz1T3VSSEm/wBruJVFshycV5LSf+Ysrz
	 Of8x00+9tcznR1TPfzXfZ3zsuJFrCPV4PKPHjOxnqC+w7pkdgVYsXLR9SI8f1o7kLLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DoZXdFWJ;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79632606A33B
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 00:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79632606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DoZXdFWJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796342854; x=1827878854;
  h=date:from:to:cc:subject:message-id;
  bh=0eIv37ZvqOAbAhGw6Kh/JzUr/EmHSOKADlC4b/ylIfo=;
  b=DoZXdFWJ/4ieARx8AuphPkhFLSL5AANkua2VJV6i2inSEZmVwGJhpA1/
   xkWY5UOkbF8fi11YtRZcbZwRz+WkXGqwwPQUHkuhb9feMEX7Cq7isIYDc
   r+v2ducp/rS+oNngQsH2l7NoD+EwKRCCaaCOlHX28ED6SuRSuLEUSqIHK
   P4BABY2UeDt7HC6TZlTOLSO0LG4yrwL7fajKwYzjcV9ZIUi3jaScbdl6a
   MhNcdzTwK/n0l+3Rit2AIFfh2NnnCQ2LPshHE6Tasu0T7IcV09vbwP/h1
   h44g3Tb7NwOtjLhWIcv9qfW1lEIADYti+dUJT4d53LrKz7Mn669R6Y0wo
   g==;
X-CSE-ConnectionGUID: jxpwLH1BS1OAPAet9F23tg==
X-CSE-MsgGUID: mntos4p7RwSMWHzfTeehNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5329269"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5329269"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 16:07:33 -0800
X-CSE-ConnectionGUID: 7U2KIzV3RQqDEBRkBv46uA==
X-CSE-MsgGUID: coMH7VW3QyeK+wS5Oj1J8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13808039"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 03 Dec 2026 16:07:32 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZGpl-0000000043y-3lP5;
	Fri, 04 Dec 2026 00:07:29 +0000
Date: Fri, 04 Dec 2026 01:07:05 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [android-common:android14-6.1 19/19]
 mm/userfaultfd.c:806:13-14: WARNING opportunity for swap()
Message-ID: <20261204005611.H1aKMhkx-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android14-6.1
head:   81e63a1f7c1926c66366a13bd3600f280f512907
commit: 5025ad140e977654afb4896e2882bfc7fd6e48a5 [19/19] BACKPORT: userfaultfd: UFFDIO_MOVE uABI
:::::: branch date: 6 hours ago
:::::: commit date: 2 years, 7 months ago
config: i386-randconfig-r2104-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204005611.H1aKMhkx-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261204005611.H1aKMhkx-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> mm/userfaultfd.c:806:13-14: WARNING opportunity for swap()

vim +806 mm/userfaultfd.c

5025ad140e97765 Andrea Arcangeli 2023-12-06  794  
5025ad140e97765 Andrea Arcangeli 2023-12-06  795  
5025ad140e97765 Andrea Arcangeli 2023-12-06  796  void double_pt_lock(spinlock_t *ptl1,
5025ad140e97765 Andrea Arcangeli 2023-12-06  797  		    spinlock_t *ptl2)
5025ad140e97765 Andrea Arcangeli 2023-12-06  798  	__acquires(ptl1)
5025ad140e97765 Andrea Arcangeli 2023-12-06  799  	__acquires(ptl2)
5025ad140e97765 Andrea Arcangeli 2023-12-06  800  {
5025ad140e97765 Andrea Arcangeli 2023-12-06  801  	spinlock_t *ptl_tmp;
5025ad140e97765 Andrea Arcangeli 2023-12-06  802  
5025ad140e97765 Andrea Arcangeli 2023-12-06  803  	if (ptl1 > ptl2) {
5025ad140e97765 Andrea Arcangeli 2023-12-06  804  		/* exchange ptl1 and ptl2 */
5025ad140e97765 Andrea Arcangeli 2023-12-06  805  		ptl_tmp = ptl1;
5025ad140e97765 Andrea Arcangeli 2023-12-06 @806  		ptl1 = ptl2;
5025ad140e97765 Andrea Arcangeli 2023-12-06  807  		ptl2 = ptl_tmp;
5025ad140e97765 Andrea Arcangeli 2023-12-06  808  	}
5025ad140e97765 Andrea Arcangeli 2023-12-06  809  	/* lock in virtual address order to avoid lock inversion */
5025ad140e97765 Andrea Arcangeli 2023-12-06  810  	spin_lock(ptl1);
5025ad140e97765 Andrea Arcangeli 2023-12-06  811  	if (ptl1 != ptl2)
5025ad140e97765 Andrea Arcangeli 2023-12-06  812  		spin_lock_nested(ptl2, SINGLE_DEPTH_NESTING);
5025ad140e97765 Andrea Arcangeli 2023-12-06  813  	else
5025ad140e97765 Andrea Arcangeli 2023-12-06  814  		__acquire(ptl2);
5025ad140e97765 Andrea Arcangeli 2023-12-06  815  }
5025ad140e97765 Andrea Arcangeli 2023-12-06  816  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
