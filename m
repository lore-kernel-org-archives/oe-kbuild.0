Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330666;
	b=JDuCs6mbcDDlFT2uhVAD+W06IzqHpBnyRecgavRFSDXY2WkBJ8shrBNJVmxTqLwNYV1L
	 iQCS7TAE30MEYsKT4J3hseEcu/aJZ05ut3h1cR185KvDqO3L44p1rmiec82uV9NXrIMxj
	 DLHLdwtdD15zRIP2qLuD8y4+qbJ3E5vVuy7H0ERwDCToA7fqQeftAgqeK3IMjFdD+92ft
	 ommuKGkiL89WaIskW0IRz3YC1t+za0d7YWmZrQAKEKx9iInYgA3VKRWyrcF+rEkDW8bYu
	 KqtESyxB+DkbfWx3BqPMqcG+MEy0ruDQxcbbF6kF5A43VuAGsz4rTACW2Q/p/Kr2/Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330666;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WKWvjM7VJn0NeJoQ8wiuEjaiuCoaVeaxoRU9J+Crcus=;
	b=U+x/XdJYWalkjfBw/CQsZJKH9Wyf0biwZvokUwYqf29cVLM9yRxeZeDJYgc6oP70lejr
	 fQFx9Ea5RWW/5kJmQSThvTtoxdJNJuGMhPdUtqj2tILugsrHo3XULKk5VMr4z0131fpYL
	 PSBprfBsVDpJ1p3I6Bs0owedUxQ76m8N7F/6q/BML6ugSo2fBys33uu/xBslF+jFybf43
	 6QcqXgTcGa1ETZgCL8FLnRH4v4coWrE/X0BuiG1PUBziU2d/GSUU9q3jQEUwO7DtLwM5D
	 pFYsYsmxUMjqSEXOmrBOOi8lJRRJPJtRtFEl66Fv/u3h7UfvjSoSBZNVJGKa/9oI0Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jxlVIrrl;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE875606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE875606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jxlVIrrl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796330666; x=1827866666;
  h=date:from:to:cc:subject:message-id;
  bh=WKWvjM7VJn0NeJoQ8wiuEjaiuCoaVeaxoRU9J+Crcus=;
  b=jxlVIrrl8e+bYHXqW6Q3fYiNyW/iI/076seZKvjwHdYosID5K/OJ9NYI
   S1ea40dWvIoLdy41i4/QI1Qw2QOs3WF9UJfkYDNljnIn86M5SUl0ew5eT
   Cmmq8ZSgMeVzabu82CCXCAhim+UJxk7uapl7VFrrvpuVTUJOjtJQW3BbQ
   AIhvsDPYL8ceqfxbBFQYDR0J5MR8a7Ea7CsiUnj49noQ/xYuoQVBbRugW
   zqnUiKgdyqDKmthwfs0qgf9T8YfUrAxFkcys5UXkWgjfA6ZlC8GR2ssor
   WZiWiRA7rG9T/6H0clx6DQ8fTEnjb8Gg15qMf59XbqDLtCDxbFklC/2bk
   g==;
X-CSE-ConnectionGUID: eYXb/kFLQMG9zpsBjwzbIA==
X-CSE-MsgGUID: M6T6qBpwTcetERQaJ9KXfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5301941"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5301941"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:44:25 -0800
X-CSE-ConnectionGUID: fn79aquGSvK3cfuaSnBfQg==
X-CSE-MsgGUID: qAKsDt2ZRGaBCuKdF8bSlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13943913"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 12:44:25 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDfC-000000003x6-0IDL;
	Thu, 03 Dec 2026 20:44:22 +0000
Date: Thu, 03 Dec 2026 21:44:05 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fs/nfs/nfs4proc.c:8560:10: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203214050.e0PM3Vjx-lkp@intel.com>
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
TO: Anna Schumaker <anna.schumaker@oracle.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 7537db24806fdc3d3ec4fef53babdc22c9219e75 NFS: Merge CONFIG_NFS_V4_1 with CONFIG_NFS_V4
date:   10 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 10 months ago
config: x86_64-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203214050.e0PM3Vjx-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203214050.e0PM3Vjx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7537db24806f ("NFS: Merge CONFIG_NFS_V4_1 with CONFIG_NFS_V4")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203214050.e0PM3Vjx-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> fs/nfs/nfs4proc.c:8560:10: sparse: sparse: Initializer entry defined twice
   fs/nfs/nfs4proc.c:8567:10: sparse:   also defined here

vim +8560 fs/nfs/nfs4proc.c

d9ddbf5d9225a4 Trond Myklebust       2016-01-30  8553  
99fe60d062cfec Benny Halevy          2009-04-01  8554  /*
fa940720ceff2d Weston Andros Adamson 2013-08-13  8555   * Minimum set of SP4_MACH_CRED operations from RFC 5661 in the enforce map
fa940720ceff2d Weston Andros Adamson 2013-08-13  8556   * and operations we'd like to see to enable certain features in the allow map
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8557   */
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8558  static const struct nfs41_state_protection nfs4_sp4_mach_cred_request = {
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8559  	.how = SP4_MACH_CRED,
2031cd1af143f4 Weston Andros Adamson 2013-08-13 @8560  	.enforce.u.words = {
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8561  		[1] = 1 << (OP_BIND_CONN_TO_SESSION - 32) |
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8562  		      1 << (OP_EXCHANGE_ID - 32) |
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8563  		      1 << (OP_CREATE_SESSION - 32) |
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8564  		      1 << (OP_DESTROY_SESSION - 32) |
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8565  		      1 << (OP_DESTROY_CLIENTID - 32)
fa940720ceff2d Weston Andros Adamson 2013-08-13  8566  	},
fa940720ceff2d Weston Andros Adamson 2013-08-13  8567  	.allow.u.words = {
fa940720ceff2d Weston Andros Adamson 2013-08-13  8568  		[0] = 1 << (OP_CLOSE) |
99ade3c71b1e40 Andrew Elble          2015-12-02  8569  		      1 << (OP_OPEN_DOWNGRADE) |
a02796250fe3e5 Weston Andros Adamson 2013-09-10  8570  		      1 << (OP_LOCKU) |
99ade3c71b1e40 Andrew Elble          2015-12-02  8571  		      1 << (OP_DELEGRETURN) |
a02796250fe3e5 Weston Andros Adamson 2013-09-10  8572  		      1 << (OP_COMMIT),
8b5bee2e1b60a6 Weston Andros Adamson 2013-08-13  8573  		[1] = 1 << (OP_SECINFO - 32) |
3787d5063c52b0 Weston Andros Adamson 2013-08-13  8574  		      1 << (OP_SECINFO_NO_NAME - 32) |
99ade3c71b1e40 Andrew Elble          2015-12-02  8575  		      1 << (OP_LAYOUTRETURN - 32) |
3787d5063c52b0 Weston Andros Adamson 2013-08-13  8576  		      1 << (OP_TEST_STATEID - 32) |
a02796250fe3e5 Weston Andros Adamson 2013-09-10  8577  		      1 << (OP_FREE_STATEID - 32) |
a02796250fe3e5 Weston Andros Adamson 2013-09-10  8578  		      1 << (OP_WRITE - 32)
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8579  	}
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8580  };
2031cd1af143f4 Weston Andros Adamson 2013-08-13  8581  

:::::: The code at line 8560 was first introduced by commit
:::::: 2031cd1af143f47dacacbb35efbef22f2fd079e6 nfs4.1: Minimal SP4_MACH_CRED implementation

:::::: TO: Weston Andros Adamson <dros@netapp.com>
:::::: CC: Trond Myklebust <Trond.Myklebust@netapp.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
