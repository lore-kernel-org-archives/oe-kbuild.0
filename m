Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340333;
	b=oycWx10rmvYOqV5BY7YiY0/ICTmUdQHzB+tco7+gx83Ey8/IiFxFX9EOecMOKLkz+1Nj
	 2QO4Zrw+i6ZOhm0j091c7yP8euo20lequBXUdawU3xbfjaTVu4KohSonbqBK9TZQJjR8y
	 DCNQLX39o9BNYz3HVKShWvegXdMzFTGmU8ibyeTfyTAd5wXviiqiMrfG2vJwGl7/w/68B
	 n9pFwDIRdLRyWCD7rLFG2yiAGEKGzZsnXxpAQnA6Jb6dBLVFRXDQ8g/6THUxFmxwbKLZN
	 8EzH0Of4lOFnTKeGVKdE/d1zRD6lPcpA658bqRS7nanl0VS3PrAe7cx1yXaSCIkBiKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340333;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+kFJ9ewUYE97DW7rl00EG5vXoy0a4UKOnMgkoRfa5t8=;
	b=FUUkhzd4Y6gH9rwIRhfOHnA1gWkqdA7fbRjwial4DHPPSqZdYJ39sfkqmrENwZA8XQeM
	 rL+9NGbmOYM2njnZzY6/CPcR8T4UoWwZbm0tz0tSXsMljiefXo/OiMPLns33FPbIAyR52
	 bl+n+k0Vccittj5dpbHyrG0pSZ9s1obVR6f935IRlbOI/tCVMVUW9Uh7viyE3PeKlYQYg
	 Hk2H7e+rj2ooOkXKVnk9xfkLc+6ggvLq7crD4eFo8ZiShGKPYulvMgQxOIND0PU/xuEFr
	 JJr0Tyl5JJU6YMlJOZbxKYZ/S+bYms9y2uEfGzquPK+Ro4iP/+6u1eGyiezDNHLt8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MjpHchTI;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72088606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72088606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MjpHchTI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796340333; x=1827876333;
  h=date:from:to:cc:subject:message-id;
  bh=3RmfwnBELm7OYHt7LFCc2CC97HUeLUuSln/VY+gmTVk=;
  b=MjpHchTIcSH57/lgUJ26aoQpBVrw6MR3kadfQ0apDZVap1QyPKUlrBSn
   3xcIiIHwwSivGxcClN25rKPAgfu4iBiuKve890Qwns/+Xfzkql3sA4Oxa
   QzbRml3BUAZhOQafoSnUb8fuLmWgDz8WWNgArwFYR3jCqSPz/RuwO+oBX
   z/KJXbilF41takWWMut9CZTgiXZUU6BTWEnguJOvUJBSl+B+KZPxiyiEx
   mXSdiNReVjh0mH6BHP9/pxM6YwTL8jx9UcN2mqIcUZimm9O0DftqvemVA
   ghT1utLE8pjs9jCROLfFQj4mEWSFeCODuhkuz6WqPaTrGNGRwqPnbGFjZ
   Q==;
X-CSE-ConnectionGUID: 7NdJfUGqSECIVDgxgfoIgQ==
X-CSE-MsgGUID: ZGEk2ZP2Ti6PEKNsdJjt4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="69013"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="69013"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:25:31 -0800
X-CSE-ConnectionGUID: Nbs7i8AYRQKwjSe2xl0F3g==
X-CSE-MsgGUID: QlCwRVmZQ22Xj628QUVoEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14240476"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 15:25:31 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZGB6-0000000042y-2G4I;
	Thu, 03 Dec 2026 23:25:28 +0000
Date: Fri, 04 Dec 2026 00:24:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 12919/15362]
 kernel/liveupdate/kho_debugfs.c:34:13: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261204001936.dF8lXZ3p-lkp@intel.com>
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
TO: "Pratyush Yadav (Google)" <pratyush@kernel.org>
CC: "Mike Rapoport (Microsoft)" <rppt@kernel.org>

Hi Pratyush,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 19640f652acd3194d2f63bb57c3e70944d4469fb [12919/15362] kho: use acronym for KHO .c files
:::::: branch date: 4 hours ago
:::::: commit date: 3 days ago
config: x86_64-randconfig-2301-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204001936.dF8lXZ3p-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204001936.dF8lXZ3p-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204001936.dF8lXZ3p-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/liveupdate/kho_debugfs.c:34:13: sparse: sparse: Initializer entry defined twice
   kernel/liveupdate/kho_debugfs.c:34:13: sparse:   also defined here
--
>> kernel/liveupdate/kho_core.c:184:49: sparse: sparse: Initializer entry defined twice
   kernel/liveupdate/kho_core.c:184:49: sparse:   also defined here
   kernel/liveupdate/kho_core.c:1358:45: sparse: sparse: Initializer entry defined twice
   kernel/liveupdate/kho_core.c:1358:45: sparse:   also defined here
   kernel/liveupdate/kho_core.c:1505:17: sparse: sparse: Initializer entry defined twice
   kernel/liveupdate/kho_core.c:1505:17: sparse:   also defined here
   kernel/liveupdate/kho_core.c:1602:17: sparse: sparse: Initializer entry defined twice
   kernel/liveupdate/kho_core.c:1602:17: sparse:   also defined here

vim +34 kernel/liveupdate/kho_debugfs.c

03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  26  
4916ae386760ad66 kernel/liveupdate/kexec_handover_debugfs.c Breno Leitao   2026-03-16  27  static int __kho_debugfs_blob_add(struct list_head *list, struct dentry *dir,
4916ae386760ad66 kernel/liveupdate/kexec_handover_debugfs.c Breno Leitao   2026-03-16  28  				  const char *name, const void *blob,
4916ae386760ad66 kernel/liveupdate/kexec_handover_debugfs.c Breno Leitao   2026-03-16  29  				  size_t size)
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  30  {
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  31  	struct fdt_debugfs *f;
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  32  	struct dentry *file;
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  33  
bf4afc53b77aeaa4 kernel/liveupdate/kexec_handover_debugfs.c Linus Torvalds 2026-02-21 @34  	f = kmalloc_obj(*f);
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  35  	if (!f)
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  36  		return -ENOMEM;
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  37  
4916ae386760ad66 kernel/liveupdate/kexec_handover_debugfs.c Breno Leitao   2026-03-16  38  	f->wrapper.data = (void *)blob;
d9e4142e7635f6f7 kernel/liveupdate/kexec_handover_debugfs.c Breno Leitao   2026-03-16  39  	f->wrapper.size = size;
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  40  
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  41  	file = debugfs_create_blob(name, 0400, dir, &f->wrapper);
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  42  	if (IS_ERR(file)) {
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  43  		kfree(f);
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  44  		return PTR_ERR(file);
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  45  	}
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  46  
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  47  	f->file = file;
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  48  	list_add(&f->list, list);
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  49  
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  50  	return 0;
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  51  }
03d3963464a43654 kernel/kexec_handover_debugfs.c            Pasha Tatashin 2025-11-01  52  

:::::: The code at line 34 was first introduced by commit
:::::: bf4afc53b77aeaa48b5409da5c8da6bb4eff7f43 Convert 'alloc_obj' family to use the new default GFP_KERNEL argument

:::::: TO: Linus Torvalds <torvalds@linux-foundation.org>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
