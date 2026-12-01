Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115416;
	b=ai3A7/oB8I65UZIs8w2hiBuhUMJFHOT3mIl7pGj0fxL40SdntU4oL/HOUR2fOta+k7Dd
	 Gwv7sn+s6Jfr44ofTwbQuDMaLrLfy7SFnYVnm7nrneYoeXWYwRlh16FZXV3XYBfUL7mhA
	 V7SGDdfilASAPBjGppqNIwVfOM9ED6f5ZyEh0a0lX2zuVOrRUMPOUBKz/3A7F2R7+DvjG
	 x93DNeU0xxnuFkC1p7iMFtyfSHNmy3du9wLWyArhodU0ECT2OPgwL6X4Xh5qGCyslUCM1
	 6wLrt/CvI/kxsHA3+/c4yHvS1GcwNjiHFAbDIi+pxEaf3mbB3AEJ4OhQqOMID1uiGTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5L9bDuvd2LQqYPsB8eHkmIXLj2oekZhyqHt+Nh+72aE=;
	b=Z56w2uwmAGU3b5eeyqZMMn/hj/REVXO0tItMXscMiLnPepObqa/cxyNPBU6PEl3JkjrC
	 Ai9NWOct1URiWHOOcauXG5zuvmQguaDXzfmnrecoD5jnnqVPIT8D1dSDTko5j2PYDVsLn
	 YGa9ssFlNFD6LBPpnxKBP0wDlpA1uAnv5C5EBqwBXdUXkimRXQxwBLgn3WzkFXPYq67z0
	 m3Y+JF+JnI3J1007iwfdrgAS+idJdqR1em/Nizi25ES4kOztegVVZJfzSE6DxZDu4rpy5
	 rGfqM9YLqsbJU7vUcd90Ue+4mY/jZ0ItKNuHLVkpNI3F1YCtvyT+FuK29F9Sf5iCrLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VwhloN1J;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32421606A689
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 08:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32421606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VwhloN1J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796115417; x=1827651417;
  h=date:from:to:cc:subject:message-id;
  bh=5L9bDuvd2LQqYPsB8eHkmIXLj2oekZhyqHt+Nh+72aE=;
  b=VwhloN1Jt50/EmJPZ/6uvJFfxfODDY19rX2xH5cqIwv006qrPxJv/pvt
   VRdREEJEoFOkHG7eUNFR+GVmOK+D21RM4PU96sg2QQ8BxUKPMcX5+1GPb
   3gfeeD3jbFkBc8C1nrRf2PPQhbF3IqLZeBFhjmxPFmmsaRMsuAPOGlgD5
   jWsnxrUoNWVScuXGWui08VgrPZ77igXBA/bm89tARVtCqt7qQmNxeCku8
   +6+NldBMGoYWkxxkYzmEp7RdUkObU+tQeCi8uWtmIk3+NbxScCUX75aWV
   weNXofIy55xwb/wbv6EiDrYJn8CWLwg2ZXvc7TzhMgcvsw3tZSg9d50Y8
   A==;
X-CSE-ConnectionGUID: vMLXYAruT3mYUiQVow9PNA==
X-CSE-MsgGUID: ubpgpzQiQEiyWZn3H1/rGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4945144"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4945144"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 00:56:56 -0800
X-CSE-ConnectionGUID: 6psLzPlWSgCGI4z19eNSqQ==
X-CSE-MsgGUID: JkclHTA6TNSS1T58ZbyoxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13029303"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 00:56:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYJfQ-000000001by-3bKf;
	Tue, 01 Dec 2026 08:56:52 +0000
Date: Tue, 01 Dec 2026 09:56:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android15-6.6-2026-07 1/1]
 vmscan.c:(.text+0x2ba2): dangerous relocation: unsupported relocation
Message-ID: <20261201094700.F9Dj4kfO-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android15-6.6-2026-07
head:   952ecc06319a381175bc5f513865288edb726e08
commit: 093bce68a3d77381073cf569c91da0c78a0fa8c6 [1/1] BACKPORT: mm: vmscan: put rotation-missed folios at the LRU tail
:::::: branch date: 26 hours ago
:::::: commit date: 3 weeks ago
config: arm-randconfig-2002-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201094700.F9Dj4kfO-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201094700.F9Dj4kfO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201094700.F9Dj4kfO-lkp@intel.com/

All errors (new ones prefixed by >>):

   arm-linux-gnueabi-ld: mm/vmscan.o: in function `move_folios_to_lru':
   vmscan.c:(.text+0x2ba2): undefined reference to `folio_total_mapcount'
   arm-linux-gnueabi-ld: (folio_total_mapcount): Unknown destination type (ARM/Thumb) in mm/vmscan.o
>> vmscan.c:(.text+0x2ba2): dangerous relocation: unsupported relocation

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
