Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955058;
	b=v0CAK2DrzIPLAQUSD3LlVF0/ZRJVI/sV5wafizlhr9jr+/7SiiTnQ3GyC2duG7d6aG14
	 NxuZkXG20QRelHno2PIXssbzsF8fhR0RHEmmlpo+f+2HqELSiaH4sk8nMGxuXY1Z+5ZK2
	 QLceLf50e5RzvOEdTBjcbhI+TA7cCeh1cpWoMjlApsWRmvxYPmIsSVhkU5IYY69ZRrCtV
	 PXoydCJd+qRyR5/xPLyG7kaFxmfc/Rt2IdMTXfxwgfuRbdLwaAtYGFLUIAsl57I5CCEws
	 QNA7ICCoDqy7EMtFOMsJ2pfLHAFs4lfSxutqUu9ovHtEj5V+ic4PV3sGOz0k0Y0HGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955058;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=f0k3abmFDtnQLgJ4zie92ntH8lpruk2RM5tTBuJRWTk=;
	b=ExtfTng3Oxrrpxv+HDdJyVP64afu4mSmZszWnjhrSamVAddj3WWDse/PuVQB3zRILdWG
	 3ttgsyZt6ClhhUD17b0Q84P4qYEweBwMpd3KE6r0BpWPrA96E0Dh0g+J5Wfa2y+Xf0IAc
	 1rwVkqCKl/bMkPn0TH8sp7dQwiUStwaBmrB4lhomZMuQQy4ojUE//QCpBGisdWr2/w8Rf
	 3j3F4V1cgDS32erlkd1asgQgX7aF19lPK/p7wfzhrVdgJyjWsRf9aD+kKZ13//f299lXR
	 nSqvby0XsBCnztpoxo1C/YO6x8NyquXHndovtdSDSnDilJgCmSYdCMQeR6lVsRQEC+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nYFW7nKJ;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB08606A323
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 12:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB08606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nYFW7nKJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795955058; x=1827491058;
  h=date:from:to:cc:subject:message-id;
  bh=T6X0zULVvd5nkSYCFiIV6JVfOGzs90o6WMNoirR33Po=;
  b=nYFW7nKJE4ZwUTT/RqOz5S+JZpy4KlE3NeA+bq6ZIyPxT3J42Dn91mRk
   OtZj2M0kG0WJ/LDTYY1bSTrERniFdvw3v6UkAvI5GIHNQ8a3MBde9NoVq
   Lshrnos+xnNNzb//pTK5yGV+FSAASYEa2dEuKLZamkPZWNTnRgd9mzPPt
   D7CSzPS1B3qi6+WCfJKeVVugEmsDFi6/zka9M/y1QnyBwOXHSgfkT8CaV
   YPu1ITEYPMyg573+1k2M/BpB/FZ0arH7g4TADs+8xH8XA7P8RwjHsCmsU
   jKpdxoGzKRAA9t3on8v5gli1rmXAYszxrl+OQR0bw04jRZp2R++tc9kJs
   A==;
X-CSE-ConnectionGUID: S7r6MHJlSn+u8yctHFBf8Q==
X-CSE-MsgGUID: Deo5jDEDSXe4KXgFFfAeug==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4754682"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4754682"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 04:24:18 -0800
X-CSE-ConnectionGUID: 1eYFD8ynR3C0+TV5nWGpNQ==
X-CSE-MsgGUID: 2h3joEfgSsCDyMWqbKVCZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4242531"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 29 Nov 2026 04:24:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXdx0-0000000013i-3oMp;
	Sun, 29 Nov 2026 12:24:14 +0000
Date: Sun, 29 Nov 2026 13:23:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:xrp-ext 117/185] or1k-linux-ld:
 drivers/nvme/host/pci.o:(__jump_table+0x14): undefined reference to
 `bpf_stats_enabled_key'
Message-ID: <20261129131858.U6Igpcpa-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   8f4a18d558eae3d5fb4828eb8f85d1e7b4fa53e2
commit: f6f83905a287ba9fc1dbfb1ff529a6b6ea15afd2 [117/185] nvme-pci: Resubmit an XRP read from its completion
:::::: branch date: 12 hours ago
:::::: commit date: 2 days ago
config: openrisc-randconfig-2002-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129131858.U6Igpcpa-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129131858.U6Igpcpa-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129131858.U6Igpcpa-lkp@intel.com/

All errors (new ones prefixed by >>):

   `.exit.text' referenced in section `__jump_table' of fs/fuse/inode.o: defined in discarded section `.exit.text' of fs/fuse/inode.o
   `.exit.text' referenced in section `__jump_table' of fs/fuse/inode.o: defined in discarded section `.exit.text' of fs/fuse/inode.o
>> or1k-linux-ld: drivers/nvme/host/pci.o:(__jump_table+0x14): undefined reference to `bpf_stats_enabled_key'
   `.exit.text' referenced in section `__jump_table' of lib/test_dynamic_debug.o: defined in discarded section `.exit.text' of lib/test_dynamic_debug.o
   `.exit.text' referenced in section `__jump_table' of lib/test_dynamic_debug.o: defined in discarded section `.exit.text' of lib/test_dynamic_debug.o

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
