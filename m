Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330665;
	b=G52HAhynAMJMhQyE7EdBcnMshFNHl0We46RmZq7yVwEoJtqgGb2GiuQUjslv0g28XaJy
	 WguI7VWB9eRp8vG3PHZuVNreoZOPWD0cqDg7j72bgvcYR8+j1fG9dLCa2GF+Q7y9pvM4Q
	 R8ym0LoyAs41ozhEDa9+YF3wxD2BOwbAFk9T0ZcsqcADJwJlDGxvGoDgWizFFsUKVc//G
	 6YsSg9d/2dBXxiNeRFfAONMRTyxQhRjDJCKdAcc0pJNLgW2l0HsT+G4AECzFSCrDtlwFU
	 LykJMosNCbJX8adzc/iykowq3XbSLSmiYtMEfxD4PNiCyHOqaSKOsMor7ET/d4EiQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330665;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Z8Cfjdk+7F4K4PgDOF0jm8a7iQVfHJyJOd7tgXwvMHo=;
	b=XZz2N02BAEr1UAGc/ys/yh5iNI+06Ltc8FTFVDrmqkcB4XckJcrtzuqeTpvEt6rKCmKW
	 CzXI9H/sre5c0yt9GFnFyd7FJCd4uIcydj55HGDwT+ayFi+mw3tyTXkDLhiuIhwvmPaLu
	 cXuRjyyMbKOZnip7nOI4ymN/rPjUy1lqwg7NBfvLrg4AXKniD0VRd8xMeQQwLl8DtjafW
	 siYGUK5Gw7D99orjMm8hfjiXZcOO6JcEQ7lTWNRvlrr000Re+zzsnpwwElrSdotFDkbwT
	 97RtNe0QvJVOHL1SXOAX2ybNgDVdcuRI6zMdT+1PisQQcGZNcmtxrOeO562qLJuayDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nfkVQwOm;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C23606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C23606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nfkVQwOm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796330665; x=1827866665;
  h=date:from:to:cc:subject:message-id;
  bh=Z8Cfjdk+7F4K4PgDOF0jm8a7iQVfHJyJOd7tgXwvMHo=;
  b=nfkVQwOmaaievWquKBDY9WFj4+cmi5VG6vQWcYl8EaUyFQWkJoBO1wPE
   t9JtT9WuCYO+J8nO1ivKG0JOAhEM/bb43P3fSs2FxDPxklJXsL6BQoWIo
   wO8IBQ8DqEkFb7UcJXqAld3IH6HA74jqxCL3aAPUdq0v2w20wwLSYE5K3
   1ffxoE0VfwPDoJgLJKRLk1Gxy0GrObK1cXO9ig2t6/KpVgKIpSz0qoD1L
   GcEow6InSKTZ9suvfacMw1sUo8KvxqASvHDDR54tZ3KhgaAyUFJPTVYYX
   KE6unCZDo2n6ZLOOfK7gXDysLvtMdq9fzbFnL7URqMvTA3Xi/dgAhCnUA
   Q==;
X-CSE-ConnectionGUID: S6BSLt3GS6CPRD6FEJke0A==
X-CSE-MsgGUID: ZyIVYTDWRTa3j6r87hqd9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5301939"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5301939"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:44:25 -0800
X-CSE-ConnectionGUID: eWrpYD3nT5W8gWtLsk1tag==
X-CSE-MsgGUID: itqg+s0tR22ZTOVOSyS5Kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13943910"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 12:44:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDfC-000000003x8-0TT8;
	Thu, 03 Dec 2026 20:44:22 +0000
Date: Thu, 03 Dec 2026 21:44:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: security/inode.c:342:27: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203213426.ynvlrvNy-lkp@intel.com>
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
TO: Paul Moore <paul@paul-moore.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 935d508d4d7ab9d19c603bd7eb2937249551d507 lsm: get rid of the lsm_names list and do some cleanup
date:   1 year, 1 month ago
:::::: branch date: 4 hours ago
:::::: commit date: 1 year, 1 month ago
config: powerpc64-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203213426.ynvlrvNy-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203213426.ynvlrvNy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 935d508d4d7a ("lsm: get rid of the lsm_names list and do some cleanup")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203213426.ynvlrvNy-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> security/inode.c:342:27: sparse: sparse: Initializer entry defined twice
   security/inode.c:342:27: sparse:   also defined here

vim +342 security/inode.c

935d508d4d7ab9d Paul Moore      2025-02-13  323  
d69dece5f5b6bc7 Casey Schaufler 2017-01-18  324  static ssize_t lsm_read(struct file *filp, char __user *buf, size_t count,
d69dece5f5b6bc7 Casey Schaufler 2017-01-18  325  			loff_t *ppos)
d69dece5f5b6bc7 Casey Schaufler 2017-01-18  326  {
935d508d4d7ab9d Paul Moore      2025-02-13  327  	int i;
935d508d4d7ab9d Paul Moore      2025-02-13  328  	static char *str;
935d508d4d7ab9d Paul Moore      2025-02-13  329  	static size_t len;
935d508d4d7ab9d Paul Moore      2025-02-13  330  	static DEFINE_SPINLOCK(lock);
935d508d4d7ab9d Paul Moore      2025-02-13  331  
935d508d4d7ab9d Paul Moore      2025-02-13  332  	/* NOTE: we never free or modify the string once it is set */
935d508d4d7ab9d Paul Moore      2025-02-13  333  
935d508d4d7ab9d Paul Moore      2025-02-13  334  	if (unlikely(!str || !len)) {
935d508d4d7ab9d Paul Moore      2025-02-13  335  		char *str_tmp;
935d508d4d7ab9d Paul Moore      2025-02-13  336  		size_t len_tmp = 0;
935d508d4d7ab9d Paul Moore      2025-02-13  337  
935d508d4d7ab9d Paul Moore      2025-02-13  338  		for (i = 0; i < lsm_active_cnt; i++)
935d508d4d7ab9d Paul Moore      2025-02-13  339  			/* the '+ 1' accounts for either a comma or a NUL */
935d508d4d7ab9d Paul Moore      2025-02-13  340  			len_tmp += strlen(lsm_idlist[i]->name) + 1;
935d508d4d7ab9d Paul Moore      2025-02-13  341  
935d508d4d7ab9d Paul Moore      2025-02-13 @342  		str_tmp = kmalloc(len_tmp, GFP_KERNEL);
935d508d4d7ab9d Paul Moore      2025-02-13  343  		if (!str_tmp)
935d508d4d7ab9d Paul Moore      2025-02-13  344  			return -ENOMEM;
935d508d4d7ab9d Paul Moore      2025-02-13  345  		str_tmp[0] = '\0';
935d508d4d7ab9d Paul Moore      2025-02-13  346  
935d508d4d7ab9d Paul Moore      2025-02-13  347  		for (i = 0; i < lsm_active_cnt; i++) {
935d508d4d7ab9d Paul Moore      2025-02-13  348  			if (i > 0)
935d508d4d7ab9d Paul Moore      2025-02-13  349  				strcat(str_tmp, ",");
935d508d4d7ab9d Paul Moore      2025-02-13  350  			strcat(str_tmp, lsm_idlist[i]->name);
935d508d4d7ab9d Paul Moore      2025-02-13  351  		}
935d508d4d7ab9d Paul Moore      2025-02-13  352  
935d508d4d7ab9d Paul Moore      2025-02-13  353  		spin_lock(&lock);
935d508d4d7ab9d Paul Moore      2025-02-13  354  		if (!str) {
935d508d4d7ab9d Paul Moore      2025-02-13  355  			str = str_tmp;
935d508d4d7ab9d Paul Moore      2025-02-13  356  			len = len_tmp - 1;
935d508d4d7ab9d Paul Moore      2025-02-13  357  		} else
935d508d4d7ab9d Paul Moore      2025-02-13  358  			kfree(str_tmp);
935d508d4d7ab9d Paul Moore      2025-02-13  359  		spin_unlock(&lock);
935d508d4d7ab9d Paul Moore      2025-02-13  360  	}
935d508d4d7ab9d Paul Moore      2025-02-13  361  
935d508d4d7ab9d Paul Moore      2025-02-13  362  	return simple_read_from_buffer(buf, count, ppos, str, len);
d69dece5f5b6bc7 Casey Schaufler 2017-01-18  363  }
d69dece5f5b6bc7 Casey Schaufler 2017-01-18  364  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
