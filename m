Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037132;
	b=DxBNF23FbdCKpMlafBeLrKRkxati6ZV6ley6S3qbX/uimv1tepA/7sPGApnUpne6D5Rg
	 5+GEWb7rgEGwyGRjRgaJ8D7fj0yYB6+IOyRsxIj+Ns98Gfj2F6YELsGBaRKNO+MSkmwG0
	 ovwJKGrGXvh67YNbIu2+zS+zILe+NMe26hJSLKwvnI3pbJO3FISlXTJbcy3kV2W9UIYaH
	 eebXCFKJRrBB9TYRF0B6B41RLCsjvi4MbhKCE+rLhDioOSc7n1SpE6zm+qWqdxunNp/++
	 Y31T0L5rJ1fwg2KOhC/TVh37zxK6pYLG0ZQLO3Syqe8VUi6fput/yeTpw7dDdxHDlAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=w8QMpqzz7kgPUrn/FXb1pxM64KrFoJj7nEVwCzF3a3Q=;
	b=BydxGwsuFwEBKNMBYp+mS2KPkIx1oML8btrIHLG3hODPVMFdsIEyG49bL3Hb5UUflu8N
	 6aTB05xJhoWnKWkf7vuSWlBePTHmx3VSUHY0a+pkhBErQPsjGxgnqOwggIpSx/We5AE+G
	 h3thh4XdacQLa79NDkhFczylg3E8dWsEgwtNw4tY2LJ6efbb+lAz9WUGw6tDujej53Lg2
	 r0t28J4jUMUqs85iR8UfAEg9YH7Q2SARAq57NQ0qRDkhY2WLfUdZ5CJlTybiBdor3ADBe
	 GHMtKEZqZb+q2ut52E+tpyd36sxhT0eeetbeA+ToqOdklISvdYmBb1fSQ65QQIlUVFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=khl7b5CQ;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5517606A31A
	for <oe-kbuild@lists.linux.dev>; Wed, 23 Dec 2026 14:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5517606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=khl7b5CQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798037132; x=1829573132;
  h=date:from:to:cc:subject:message-id;
  bh=S6nnOwZpADhRgHBuB4mT2uEe5PtdlYvIhpt6PA+84hg=;
  b=khl7b5CQtzsfn6l2wMcMMftPwL1/jxsUXHzg98pXsy+NlfKCPSTiLI1Q
   vAW9hOs3JAYgP+itG1HNNQBXuZfeR6L9j+X9zz2qhRQdJ9B50fGCT7uvG
   GYDOUKXNaRpoSW+AZxHtWFMEJe6xGzMVF1YF7gFw1kyUHu4etxfujClt/
   vdEOHpkzo6uY6XWnAawNg9pSdeamy6NQBMEehOJxyj27d8eX3zMNy9oMJ
   1svLeo0q2hdkVmUGvz0r4JzEsTBZn2kEPFq543u2gV6rkCW5c7XA4eFnx
   8IiO74td+4H2+JPKQ8wveV/wReOGMp3kS2pV0M0ihmKgcYkXd5AQxulUk
   A==;
X-CSE-ConnectionGUID: wHVRNFk/Te+n2TQ3UQwmUQ==
X-CSE-MsgGUID: 7JpjC5QFRAqmCKzoOZ28aA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="242449"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="242449"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:45:31 -0800
X-CSE-ConnectionGUID: 3BT4q0nYRe6CeoGbVORAHw==
X-CSE-MsgGUID: sbCVXWmlTHyYu4C45J912w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="20011757"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 23 Dec 2026 06:45:30 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgNaq-000000001LP-1ivl;
	Wed, 23 Dec 2026 14:45:28 +0000
Date: Wed, 23 Dec 2026 15:45:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/kasan-checks.h:38:27: warning: 'sk' may be
 used uninitialized
Message-ID: <20261223154314.phh7uRvw-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
CC: "Harry Yoo (Meta)" <harry@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   204d9a62039b78714199e4e77b03d07618af1f3e
commit: 191d6b10514ac985fbb24fd62f588c091c58e121 mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects
date:   4 weeks ago
:::::: branch date: 18 hours ago
:::::: commit date: 4 weeks ago
config: um-randconfig-2003-20261222 (https://download.01.org/0day-ci/archive/20261223/20261223154314.phh7uRvw-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223154314.phh7uRvw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 191d6b10514a ("mm, slab: deprecate CONFIG_SLUB_TINY and reduce its Kconfig effects")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261223154314.phh7uRvw-lkp@intel.com/

Note: it may well be a FALSE warning. FWIW you are at least aware of it now.
http://gcc.gnu.org/wiki/Better_Uninitialized_Warnings

All warnings (new ones prefixed by >>):

   In file included from include/asm-generic/rwonce.h:26,
                    from ./arch/x86/include/generated/asm/rwonce.h:1,
                    from include/linux/compiler.h:391,
                    from include/linux/array_size.h:5,
                    from include/linux/kernel.h:16,
                    from fs/btrfs/ioctl.c:6:
   In function 'instrument_copy_from_user_before',
       inlined from '_inline_copy_from_user' at include/linux/uaccess.h:184:2,
       inlined from 'copy_from_user' at include/linux/uaccess.h:222:9,
       inlined from 'btrfs_ioctl_tree_search' at fs/btrfs/ioctl.c:1627:6:
>> include/linux/kasan-checks.h:38:27: warning: 'sk' may be used uninitialized [-Wmaybe-uninitialized]
      38 | #define kasan_check_write __kasan_check_write
   include/linux/instrumented.h:146:9: note: in expansion of macro 'kasan_check_write'
     146 |         kasan_check_write(to, n);
         |         ^~~~~~~~~~~~~~~~~
   include/linux/kasan-checks.h: In function 'btrfs_ioctl_tree_search':
   include/linux/kasan-checks.h:20:6: note: by argument 1 of type 'const volatile void *' to '__kasan_check_write' declared here
      20 | bool __kasan_check_write(const volatile void *p, unsigned int size);
         |      ^~~~~~~~~~~~~~~~~~~
   fs/btrfs/ioctl.c:1620:39: note: 'sk' declared here
    1620 |         struct btrfs_ioctl_search_key sk;
         |                                       ^~
   In function 'instrument_copy_from_user_before',
       inlined from '_inline_copy_from_user' at include/linux/uaccess.h:184:2,
       inlined from 'copy_from_user' at include/linux/uaccess.h:222:9,
       inlined from 'btrfs_ioctl_set_fslabel' at fs/btrfs/ioctl.c:4115:6:
>> include/linux/kasan-checks.h:38:27: warning: 'label' may be used uninitialized [-Wmaybe-uninitialized]
      38 | #define kasan_check_write __kasan_check_write
   include/linux/instrumented.h:146:9: note: in expansion of macro 'kasan_check_write'
     146 |         kasan_check_write(to, n);
         |         ^~~~~~~~~~~~~~~~~
   include/linux/kasan-checks.h: In function 'btrfs_ioctl_set_fslabel':
   include/linux/kasan-checks.h:20:6: note: by argument 1 of type 'const volatile void *' to '__kasan_check_write' declared here
      20 | bool __kasan_check_write(const volatile void *p, unsigned int size);
         |      ^~~~~~~~~~~~~~~~~~~
   fs/btrfs/ioctl.c:4109:14: note: 'label' declared here
    4109 |         char label[BTRFS_LABEL_SIZE];
         |              ^~~~~
   In function 'instrument_copy_from_user_before',
       inlined from '_inline_copy_from_user' at include/linux/uaccess.h:184:2,
       inlined from 'copy_from_user' at include/linux/uaccess.h:222:9,
       inlined from 'btrfs_ioctl_set_features' at fs/btrfs/ioctl.c:4256:6:
>> include/linux/kasan-checks.h:38:27: warning: 'flags' may be used uninitialized [-Wmaybe-uninitialized]
      38 | #define kasan_check_write __kasan_check_write
   include/linux/instrumented.h:146:9: note: in expansion of macro 'kasan_check_write'
     146 |         kasan_check_write(to, n);
         |         ^~~~~~~~~~~~~~~~~
   include/linux/kasan-checks.h: In function 'btrfs_ioctl_set_features':
   include/linux/kasan-checks.h:20:6: note: by argument 1 of type 'const volatile void *' to '__kasan_check_write' declared here
      20 | bool __kasan_check_write(const volatile void *p, unsigned int size);
         |      ^~~~~~~~~~~~~~~~~~~
   fs/btrfs/ioctl.c:4248:42: note: 'flags' declared here
    4248 |         struct btrfs_ioctl_feature_flags flags[2];
         |                                          ^~~~~
   In function 'instrument_copy_from_user_before',
       inlined from '_inline_copy_from_user' at include/linux/uaccess.h:184:2,
       inlined from 'copy_from_user' at include/linux/uaccess.h:222:9,
       inlined from 'btrfs_ioctl_encoded_write.constprop' at fs/btrfs/ioctl.c:4502:7:
>> include/linux/kasan-checks.h:38:27: warning: 'args' may be used uninitialized [-Wmaybe-uninitialized]
      38 | #define kasan_check_write __kasan_check_write
   include/linux/instrumented.h:146:9: note: in expansion of macro 'kasan_check_write'
     146 |         kasan_check_write(to, n);
         |         ^~~~~~~~~~~~~~~~~
   include/linux/kasan-checks.h: In function 'btrfs_ioctl_encoded_write.constprop':
   include/linux/kasan-checks.h:20:6: note: by argument 1 of type 'const volatile void *' to '__kasan_check_write' declared here
      20 | bool __kasan_check_write(const volatile void *p, unsigned int size);
         |      ^~~~~~~~~~~~~~~~~~~
   fs/btrfs/ioctl.c:4462:44: note: 'args' declared here
    4462 |         struct btrfs_ioctl_encoded_io_args args;
         |                                            ^~~~
   In function 'instrument_copy_from_user_before',
       inlined from '_inline_copy_from_user' at include/linux/uaccess.h:184:2,
       inlined from 'copy_from_user' at include/linux/uaccess.h:222:9,
       inlined from 'btrfs_ioctl_tree_search_v2' at fs/btrfs/ioctl.c:1659:6:
>> include/linux/kasan-checks.h:38:27: warning: 'args' may be used uninitialized [-Wmaybe-uninitialized]
      38 | #define kasan_check_write __kasan_check_write
   include/linux/instrumented.h:146:9: note: in expansion of macro 'kasan_check_write'
     146 |         kasan_check_write(to, n);
         |         ^~~~~~~~~~~~~~~~~
   include/linux/kasan-checks.h: In function 'btrfs_ioctl_tree_search_v2':
   include/linux/kasan-checks.h:20:6: note: by argument 1 of type 'const volatile void *' to '__kasan_check_write' declared here
      20 | bool __kasan_check_write(const volatile void *p, unsigned int size);
         |      ^~~~~~~~~~~~~~~~~~~
   fs/btrfs/ioctl.c:1650:43: note: 'args' declared here
    1650 |         struct btrfs_ioctl_search_args_v2 args;
         |                                           ^~~~


vim +/sk +38 include/linux/kasan-checks.h

7d8ad890dad00f Marco Elver     2019-07-11  31  
7d8ad890dad00f Marco Elver     2019-07-11  32  /*
7d8ad890dad00f Marco Elver     2019-07-11  33   * kasan_check_*: Only available when the particular compilation unit has KASAN
7d8ad890dad00f Marco Elver     2019-07-11  34   * instrumentation enabled. May be used in header files.
7d8ad890dad00f Marco Elver     2019-07-11  35   */
7d8ad890dad00f Marco Elver     2019-07-11  36  #ifdef __SANITIZE_ADDRESS__
7d8ad890dad00f Marco Elver     2019-07-11  37  #define kasan_check_read __kasan_check_read
7d8ad890dad00f Marco Elver     2019-07-11 @38  #define kasan_check_write __kasan_check_write
64f8ebaf115bcd Andrey Ryabinin 2016-05-20  39  #else
b5f6e0fc7d60e0 Marco Elver     2019-07-11  40  static inline bool kasan_check_read(const volatile void *p, unsigned int size)
b5f6e0fc7d60e0 Marco Elver     2019-07-11  41  {
b5f6e0fc7d60e0 Marco Elver     2019-07-11  42  	return true;
b5f6e0fc7d60e0 Marco Elver     2019-07-11  43  }
b5f6e0fc7d60e0 Marco Elver     2019-07-11  44  static inline bool kasan_check_write(const volatile void *p, unsigned int size)
b5f6e0fc7d60e0 Marco Elver     2019-07-11  45  {
b5f6e0fc7d60e0 Marco Elver     2019-07-11  46  	return true;
b5f6e0fc7d60e0 Marco Elver     2019-07-11  47  }
64f8ebaf115bcd Andrey Ryabinin 2016-05-20  48  #endif
64f8ebaf115bcd Andrey Ryabinin 2016-05-20  49  

:::::: The code at line 38 was first introduced by commit
:::::: 7d8ad890dad00f6cd64bfb44d9be4fceb10cf819 mm/kasan: introduce __kasan_check_{read,write}

:::::: TO: Marco Elver <elver@google.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
