Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173505;
	b=4Qq2eSRwyoEilFNV2x9uOpAgv4zaKnFCGveiJo9UfJusJMh+jbbZDncSza1/x/6zklRZ
	 j7qKr0ELH2j4NUxudaotzDMBtG2YibfxASyX9vj5JBvwXKL0O2QZXbTnGLFHmIpQgkgor
	 9g3kRDjI4HcGnwsAF4ndO+RIaql7vwDyZ+Vp9Hy3tlqrU0oCJ9VWAItjO8RHJzye4OUB/
	 cTy5kOlObsMqbbbf5hexV1CrBXx0onGBzP84Puchi3LlQXPGsjUKVRkgdZ8r3B46+L4sU
	 lW/bA3+RMhaU/KsM89q6Gbyczv2o+27VJnjiw5Qs/jQtV9PmejwSxx0ROYPUKxykMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173505;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BhPo1BjJOYQEvGpvwZtI+ppuzh731z+RnRQeHpJxrcM=;
	b=z6d5W+9qBT9GdpDeNLq8K4SYoeFAroGHHtx0LqyCnSMGmiYwbKE8a2PxgvlKSqCtjnhM
	 HnSCdIIdygaKuBHzcdBKn63RgN4qDz9fbpdCJjfKkO+lWuByTt35cgktD97nrH+IoCjoO
	 vlDWWIKENnlMZzp26vdQDCPpGIMf/vxGoDvRb53YXd+xChFwvJzJI5NlX3UGheW+1skHE
	 ZTmpo7sskZpS3nj9yNozGXTn0yJl3JoOv8YBwDJFu0KkUomeKf2TwJhgcTR88vJMNVtTZ
	 nK3CsEAcdqWXPxXV0kE0pNddVVKOV4Bb510CC3uVIGWgyaOtTTLoIWNM1rRVmrGilGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ZgNqf0/Z";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6284606A320
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 04:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6284606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZgNqf0/Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798173505; x=1829709505;
  h=date:from:to:cc:subject:message-id;
  bh=BhPo1BjJOYQEvGpvwZtI+ppuzh731z+RnRQeHpJxrcM=;
  b=ZgNqf0/ZCWoXBCoT5mJPqPkrdbjYNmR3PlXyUxmf2zl4mI7HHxMHFnD0
   zifhlbBNEODOr1G/Mt4US5idPmBums/tTGGwEA+kWsoUmP/PJpJTfeqDA
   WrXuERajgTF6c6tigY2bYSuHIZio/V9j6FOYOqcHMKcv4KzeMfOjCDg/q
   kMxE0ecBdeSogKJQnL+mJIgxNRcTvrnM4gputdp77QmDQWH1VibwPncDg
   Xgc3R8fnnL93BHRoMuF56KNxMy+YsfPkgWu4cYYw7vgQJMjrxW9nm4bUz
   5obRstCJkeY+I/t7VpUAtPVEwyLE7m0B1Rjh/0ehz3G+LRzeJstrvvbPF
   Q==;
X-CSE-ConnectionGUID: URxq8F50QQexfszqOMfllA==
X-CSE-MsgGUID: KhzguH8pTN6YMueW5tQpZA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7289939"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7289939"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 20:38:24 -0800
X-CSE-ConnectionGUID: v3wl60P0SIOiXAQdktUHjw==
X-CSE-MsgGUID: mSaLvESZRBGRCBNTuMevCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21391840"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 24 Dec 2026 20:38:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgx4P-000000002BJ-0zHk;
	Fri, 25 Dec 2026 04:38:21 +0000
Date: Fri, 25 Dec 2026 05:38:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [paragon-software-group-ntfs3:master 37/43]
 arch/csky/include/asm/uaccess.h:147:2: warning: 'retval' may be used
 uninitialized in this function
Message-ID: <20261225053433.34CS4Zs0-lkp@intel.com>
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
:::::: Manual check reason: "likely FALSE maybe-used-uninitialized warning on old compiler"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: ntfs3@lists.linux.dev
TO: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

tree:   https://github.com/Paragon-Software-Group/linux-ntfs3.git master
head:   3399c2334823973959d41809a8a1b1d467f75ff9
commit: bc059fdd8e3bc5fc5439cbc30ee95c5969ef1631 [37/43] fs/ntfs3: support fiemap for compressed files
:::::: branch date: 18 hours ago
:::::: commit date: 18 hours ago
config: csky-randconfig-2002-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225053433.34CS4Zs0-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225053433.34CS4Zs0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225053433.34CS4Zs0-lkp@intel.com/

Note: it may well be a FALSE warning. FWIW you are at least aware of it now.
http://gcc.gnu.org/wiki/Better_Uninitialized_Warnings

All warnings (new ones prefixed by >>):

   In file included from include/linux/uaccess.h:13,
                    from include/linux/sched/task.h:13,
                    from include/linux/sched/signal.h:10,
                    from include/linux/rcuwait.h:6,
                    from include/linux/percpu-rwsem.h:7,
                    from include/linux/fs/super_types.h:13,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from include/linux/backing-dev.h:13,
                    from fs/ntfs3/file.c:10:
   fs/ntfs3/file.c: In function 'ntfs_fiemap':
>> arch/csky/include/asm/uaccess.h:147:2: warning: 'retval' may be used uninitialized in this function [-Wmaybe-uninitialized]
     147 |  __asm__ __volatile__(    \
         |  ^~~~~~~
   arch/csky/include/asm/uaccess.h:170:6: note: 'retval' was declared here
     170 |  int retval;
         |      ^~~~~~
--
   In file included from include/linux/uaccess.h:13,
                    from include/linux/sched/task.h:13,
                    from include/linux/sched/signal.h:10,
                    from include/linux/rcuwait.h:6,
                    from include/linux/percpu-rwsem.h:7,
                    from include/linux/fs/super_types.h:13,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from include/linux/backing-dev.h:13,
                    from file.c:10:
   file.c: In function 'ntfs_fiemap':
>> arch/csky/include/asm/uaccess.h:147:2: warning: 'retval' may be used uninitialized in this function [-Wmaybe-uninitialized]
     147 |  __asm__ __volatile__(    \
         |  ^~~~~~~
   arch/csky/include/asm/uaccess.h:170:6: note: 'retval' was declared here
     170 |  int retval;
         |      ^~~~~~


vim +/retval +147 arch/csky/include/asm/uaccess.h

da551281947cb2 Guo Ren 2018-09-05  141  
e58a41c2226847 Guo Ren 2021-04-21  142  #define __get_user_asm_64(x, ptr, err)			\
da551281947cb2 Guo Ren 2018-09-05  143  do {							\
da551281947cb2 Guo Ren 2018-09-05  144  	int tmp;					\
e58a41c2226847 Guo Ren 2021-04-21  145  	int errcode;					\
e58a41c2226847 Guo Ren 2021-04-21  146  							\
e58a41c2226847 Guo Ren 2021-04-21 @147  	__asm__ __volatile__(				\
e58a41c2226847 Guo Ren 2021-04-21  148  	"1:   ldw     %3, (%2, 0)     \n"		\
da551281947cb2 Guo Ren 2018-09-05  149  	"     stw     %3, (%1, 0)     \n"		\
e58a41c2226847 Guo Ren 2021-04-21  150  	"2:   ldw     %3, (%2, 4)     \n"		\
e58a41c2226847 Guo Ren 2021-04-21  151  	"     stw     %3, (%1, 4)     \n"		\
e58a41c2226847 Guo Ren 2021-04-21  152  	"     br      4f              \n"		\
e58a41c2226847 Guo Ren 2021-04-21  153  	"3:   mov     %0, %4          \n"		\
e58a41c2226847 Guo Ren 2021-04-21  154  	"     br      4f              \n"		\
da551281947cb2 Guo Ren 2018-09-05  155  	".section __ex_table, \"a\"   \n"		\
da551281947cb2 Guo Ren 2018-09-05  156  	".align   2                   \n"		\
e58a41c2226847 Guo Ren 2021-04-21  157  	".long    1b, 3b              \n"		\
e58a41c2226847 Guo Ren 2021-04-21  158  	".long    2b, 3b              \n"		\
da551281947cb2 Guo Ren 2018-09-05  159  	".previous                    \n"		\
e58a41c2226847 Guo Ren 2021-04-21  160  	"4:                           \n"		\
e58a41c2226847 Guo Ren 2021-04-21  161  	: "=r"(err), "=r"(x), "=r"(ptr),		\
e58a41c2226847 Guo Ren 2021-04-21  162  	  "=r"(tmp), "=r"(errcode)			\
e58a41c2226847 Guo Ren 2021-04-21  163  	: "0"(err), "1"(x), "2"(ptr), "3"(0),		\
e58a41c2226847 Guo Ren 2021-04-21  164  	  "4"(-EFAULT)					\
da551281947cb2 Guo Ren 2018-09-05  165  	: "memory");					\
da551281947cb2 Guo Ren 2018-09-05  166  } while (0)
da551281947cb2 Guo Ren 2018-09-05  167  

:::::: The code at line 147 was first introduced by commit
:::::: e58a41c2226847fb1446f3942dc1b55af8acfe02 csky: uaccess.h: Coding convention with asm generic

:::::: TO: Guo Ren <guoren@linux.alibaba.com>
:::::: CC: Guo Ren <guoren@linux.alibaba.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
