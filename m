Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285093;
	b=Mx8CXkxYVUVjAtDHkICaQdVeOYKUyooMiVdYNOWqF1tq5wnmeQQrmZLqgWqaKQbRGLqA
	 dqW3QkBGowNTQddWgcTvxs3o+/y7h/QbbDA08VQAJgGZkHlDBLPE/oHaKZo7t8MfRqQIw
	 LhdXjm+0zAhfaRKJPZc2A5gFH/u6ZFUy6ipvUM93d2fTSb/P/S3W+Bkk/C+cMlu7co3Z1
	 M1NWO9fzopFAhcwqwmLGO370xJmocbeullB7Cs0OWm/x/6zNINJgEpeEUH6azf8hDG6ji
	 m9ikA8QRucrEgScqTu5NpPDe+zOQ8DKEfUYFvL/M0+g+ATEIRoiWYNVxwGNSLTAY0dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285093;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A5LfjCBeoE18ZLC2K5tNWfMIc4OFd3ZTwzGnAjV7Lns=;
	b=b3NPSnN8b6VDnYtoyWBf13WtCdoM1RFyfU8ytmEEbY3mgN934kChVuroikYIBFetFrfb
	 UImA32Ahx5vkb7/mXw9dnRh7MIbeTNMatf0ydY93uiBqL3Mdp3ULWnm6w8rs+kwECq1ml
	 pECarcMnUABn80AOmGjluH5js53U+OJEU2cPhJ4q/92bXBKUSWaB6Pv+2+qJlkqJ70Vbg
	 tFfx8NfprYo81z4DVVIjz4udrSmHT9yFfx50xGJbYDzbevWLJ1oSfqTtahIgymbJhBNl4
	 0ITaNFklYE81LhS0cTw5PcWEj2AGQ7KHqhJyL8+9hbshGLGeL8m8Cyw13pOS187D61w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DijJRjOm;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558D2606A32C
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 08:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558D2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DijJRjOm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796285093; x=1827821093;
  h=date:from:to:cc:subject:message-id;
  bh=A5LfjCBeoE18ZLC2K5tNWfMIc4OFd3ZTwzGnAjV7Lns=;
  b=DijJRjOmv1J5TvcvPjnEwkIt0ermPOWh9s6e1JwnxSjtBVU49IMO1evq
   InAfzm5Y9wZxCktLHSdE6MK+FiIMxu9VUZ0dZHnROrtjhFbirO/MiwrPq
   dk8DUPIGqG5Sn/eKK6Ff77ye4ZrgSBieRdARO+B9w69oJQlO5XPDbRaiU
   0/FKqhu6kj9yHbLYOeZsv/xcr2QabUxdOcNoqRASw606jKWdA7ikYIfkV
   peZ9hlL9HLQ4jcJguhSjRPKeUbB6RBBZ+b6cflotXCo3En4qfbAALxVZz
   B6wwA/Dm1RWJaK3Xj6eP8aM9k3ztYQxC16R4RDQSNISV+hl8dvoA2nWsb
   A==;
X-CSE-ConnectionGUID: ZzcUzoxCQqO3RdnxBW5PVA==
X-CSE-MsgGUID: ubU+SLmLQumouDAVcmASHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5082037"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5082037"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:04:53 -0800
X-CSE-ConnectionGUID: m/472/zkSkij6GsWONZFqg==
X-CSE-MsgGUID: 2PTRrktJSw2RuCk71ZnZ6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13572134"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 03 Dec 2026 00:04:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1o9-000000003d0-3Pgf;
	Thu, 03 Dec 2026 08:04:49 +0000
Date: Thu, 03 Dec 2026 09:04:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: include/linux/compiler_types.h:702:45: error: call to
 '__compiletime_assert_625' declared with attribute error: BUILD_BUG_ON
 failed: NR_PAGE_ORDERS > F2FS_IOSTAT_RD_FOLIO_ORDERS
Message-ID: <20261203085740.bvmOcdPT-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Hajime Tazaki <thehajime@gmail.com>
CC: Johannes Berg <johannes.berg@intel.com>
CC: Ricardo Koller <ricarkol@google.com>

Hi Hajime,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 626ff2b34dbb7679b798f7a4962a8b3def695045 um: allow deselecting CONFIG_MMU
date:   2 months ago
:::::: branch date: 7 hours ago
:::::: commit date: 2 months ago
config: um-randconfig-r2109-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203085740.bvmOcdPT-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203085740.bvmOcdPT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 626ff2b34dbb ("um: allow deselecting CONFIG_MMU")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203085740.bvmOcdPT-lkp@intel.com/

All errors (new ones prefixed by >>):

   19 | #define container_of(ptr, type, member) ({                              \
   |                                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   20 |         static_assert(__same_type(*(ptr), typeof_member(type, member)) || \
   |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   21 |                       __same_type(*(ptr), void),                        \
   |                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   22 |                       "pointer type mismatch in container_of()");       \
   |                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   23 |         (type *)((void *)(ptr) - offsetof(type, member)); })
   |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   fs/f2fs/f2fs.h:2230:16: note: in expansion of macro 'container_of'
   2230 |         return container_of(inode, struct f2fs_inode_info, vfs_inode);
   |                ^~~~~~~~~~~~
   In file included from <command-line>:
   fs/f2fs/iostat.c: In function 'f2fs_init_iostat':
>> include/linux/compiler_types.h:702:45: error: call to '__compiletime_assert_625' declared with attribute error: BUILD_BUG_ON failed: NR_PAGE_ORDERS > F2FS_IOSTAT_RD_FOLIO_ORDERS
   702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
   |                                             ^
   include/linux/compiler_types.h:683:25: note: in definition of macro '__compiletime_assert'
   683 |                         prefix ## suffix();                             \
   |                         ^~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
   702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
   |         ^~~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:40:37: note: in expansion of macro 'compiletime_assert'
   40 | #define BUILD_BUG_ON_MSG(cond, msg) compiletime_assert(!(cond), msg)
   |                                     ^~~~~~~~~~~~~~~~~~
   include/linux/build_bug.h:51:9: note: in expansion of macro 'BUILD_BUG_ON_MSG'
   51 |         BUILD_BUG_ON_MSG(condition, "BUILD_BUG_ON failed: " #condition)
   |         ^~~~~~~~~~~~~~~~
   fs/f2fs/iostat.c:339:9: note: in expansion of macro 'BUILD_BUG_ON'
   339 |         BUILD_BUG_ON(NR_PAGE_ORDERS > F2FS_IOSTAT_RD_FOLIO_ORDERS);
   |         ^~~~~~~~~~~~


vim +/__compiletime_assert_625 +702 include/linux/compiler_types.h

eb5c2d4b45e3d2 Will Deacon 2020-07-21  688  
eb5c2d4b45e3d2 Will Deacon 2020-07-21  689  #define _compiletime_assert(condition, msg, prefix, suffix) \
eb5c2d4b45e3d2 Will Deacon 2020-07-21  690  	__compiletime_assert(condition, msg, prefix, suffix)
eb5c2d4b45e3d2 Will Deacon 2020-07-21  691  
eb5c2d4b45e3d2 Will Deacon 2020-07-21  692  /**
eb5c2d4b45e3d2 Will Deacon 2020-07-21  693   * compiletime_assert - break build and emit msg if condition is false
eb5c2d4b45e3d2 Will Deacon 2020-07-21  694   * @condition: a compile-time constant condition to check
eb5c2d4b45e3d2 Will Deacon 2020-07-21  695   * @msg:       a message to emit if condition is false
eb5c2d4b45e3d2 Will Deacon 2020-07-21  696   *
eb5c2d4b45e3d2 Will Deacon 2020-07-21  697   * In tradition of POSIX assert, this macro will break the build if the
eb5c2d4b45e3d2 Will Deacon 2020-07-21  698   * supplied condition is *false*, emitting the supplied error message if the
eb5c2d4b45e3d2 Will Deacon 2020-07-21  699   * compiler has support to do so.
eb5c2d4b45e3d2 Will Deacon 2020-07-21  700   */
eb5c2d4b45e3d2 Will Deacon 2020-07-21  701  #define compiletime_assert(condition, msg) \
eb5c2d4b45e3d2 Will Deacon 2020-07-21 @702  	_compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
eb5c2d4b45e3d2 Will Deacon 2020-07-21  703  

:::::: The code at line 702 was first introduced by commit
:::::: eb5c2d4b45e3d2d5d052ea6b8f1463976b1020d5 compiler.h: Move compiletime_assert() macros into compiler_types.h

:::::: TO: Will Deacon <will@kernel.org>
:::::: CC: Will Deacon <will@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
