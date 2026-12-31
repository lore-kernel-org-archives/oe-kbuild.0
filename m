Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682745;
	b=jMrIWHa0pKy2V82yZUufsHQGsncGdyEpLJ9zJqzlDLJj3MunWAjvCLbAp+3l4GlZ7gHL
	 8Iax/fMUAPTAnYYVKT2+sH2u2Wof917Liy6K5KwiPZKdJRF/X/F/Xm4tPjo7lZo+AYaTd
	 hlIMigdYsgpfpobhTopxUICFzQ+HpVAOW3KygbDCAaCNqiKlXK3z5hJJmiWwScSQ4WQ97
	 Btu4dtUDJUbMCWnMdvyhaqriG73bwa1dueV3XFWumOmnxhZxrXHDZku9qWobql7jJA9eM
	 1Pd0m4xhwsIGM77B6iFlzMoDIWz+cJO9d0NiBtI2kF+rbxdU2jC7y0oDu8DC5fKvQSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682745;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JRT8ju50e3DuXIeEw1JQLUt2NxvGRmiTVPg4b5UYqvs=;
	b=flQn3I2nErtmWEskaBI6v670KDWtLV5KIvjCAUSsVLaD2B29+L678hw1+PSOZghgCGoP
	 yt+FcjpHNDCxleMV/SzOjuCX0oryRoxaY2a7mnfATJqR1tq2ED23fO/ACfVtRX7MZCAr3
	 3nc4160Wwm29UdPnQBi0lZZBL2zch2KesAw9xI8XOwXX43sxuBuKEdDdddVl7EWPKPmsV
	 JL8AB0DYwYJzC7fnMLUOD2+FdnCLVO9Db+LvZ197IlJFESbEhWcmWvtNhKU+LQThE7tnf
	 h72iJebWkc5Fyyp8wbfWTqNGTOszxmF5nq8AmEQGTWM/sLV1PhWwl9eDBkoSnOa68qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="W+W/wuL9";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2BC606A683
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 02:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2BC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W+W/wuL9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798682745; x=1830218745;
  h=date:from:to:cc:subject:message-id;
  bh=JRT8ju50e3DuXIeEw1JQLUt2NxvGRmiTVPg4b5UYqvs=;
  b=W+W/wuL94ivJj1MurnP8N5zAbnjXYNsrdAoKSs3O9bCN4A2l+7xgAafp
   FzHwF/aYlFlqx9bEEG5lbpsLQ0424UFcKTLLn+brc3bd7lglXuyINLd8s
   v/9VY42wNPcItDnRurzqNv4S8M/aT32DBeWrxSh6DJCDkuTiaPazcMZDt
   jPqLHPbYQQL1KOBpMkEQzqJEcGI0BvEG9S33KKu2PFbljfsjY7X4+ifeu
   NU1RaWx+0wmrV8qgFzo1s4bVmd/V0clqr4c88r8nKtZYCEe7VrN55EDV2
   mL64L8nZQtsTXknnMXFPgkIYejmiXx19RAQVZqFr3U8GHCicMZNw8df1R
   A==;
X-CSE-ConnectionGUID: iYUmQsbJT2yaxnT2+GRQNg==
X-CSE-MsgGUID: lZ6XRQD6ReeITa8Qe0Zw5A==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7493199"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7493199"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:05:44 -0800
X-CSE-ConnectionGUID: v+4mawJJTHeScFJyoO4P9g==
X-CSE-MsgGUID: QeHgJ5RjSaiL3BF6hmqYYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20848358"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 18:05:44 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj5Xx-000000000Cl-1AkK;
	Thu, 31 Dec 2026 02:05:41 +0000
Date: Thu, 31 Dec 2026 03:04:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: 
 /usr/lib/gcc-cross/aarch64-linux-gnu/14/../../../../aarch64-linux-gnu/bin/ld:
 cannot find -lfuse3: No such file or directory
Message-ID: <20261231030050.Lpz3bZM4-lkp@intel.com>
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
:::::: Manual check reason: "low confidence bisect report"
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Luis Henriques <luis@igalia.com>
CC: Miklos Szeredi <mszeredi@redhat.com>
CC: Amir Goldstein <amir73il@gmail.com>

Hi Luis,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: c7d054ac8ee905801db370b3fddbf2bd0775ca5d selftests/fuse: factor-out test fixture setup/teardown
date:   3 months ago
:::::: branch date: 25 hours ago
:::::: commit date: 3 months ago
config: arm64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261231/20261231030050.Lpz3bZM4-lkp@intel.com/config)
compiler: aarch64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231030050.Lpz3bZM4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c7d054ac8ee9 ("selftests/fuse: factor-out test fixture setup/teardown")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231030050.Lpz3bZM4-lkp@intel.com/

All errors (new ones prefixed by >>):

>> /usr/lib/gcc-cross/aarch64-linux-gnu/14/../../../../aarch64-linux-gnu/bin/ld: cannot find -lfuse3: No such file or directory
   collect2: error: ld returned 1 exit status

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
