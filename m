Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687192;
	b=3Jpw9HoIOX3MdizOM2KwZP2mqLXHa9bQRj374xgReJyaW0pNphKLdJFLjVsUQrD0esFx
	 RWuj2X/jpInK6BKwpjZq/Qo4AznkAcn5FzMsQ/j8r3bY6mltsJdJZAPCgpR12dIrf5LDI
	 QYbCD07tQ7r6gXmhU1VcQF9W6ai1ksex3r/8BGaBVZQ54X7dh+JCSWS9cM17xodE1Ar6D
	 YEEj5HqaoiPVyc94uTB5zxW7BKe+OoQq+RlGw4rHnvyeOVB6x3FXiCVQxeQQbT0JRUkp5
	 /wQaC0VuTYNo656hhXNiM3F49wh43BWyYs1sqbQGadQYjnLcR0HzN1D3XK0Nu5XBTfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hW1mIkNcEJBvnMFRbCKfjDXJkW3JIphm/Bwz9jodRyY=;
	b=0XVsEYp6H/gvOc+fTwdvfkfFh5K6kekdoMp4V1+W4rVFv9SlDRk5RrLz3s3kRjEdop4R
	 WAqMCe5BA9omPtdLSuCRbhoFOwWBZ+BLbeeC9RpdzUPi/TEV/HbgzQZYAaTZKQUw60fQv
	 SZYiV9bjM2w6aCaKU0nbH2BUvYFOqDZVjJjtD/L1BaAYrRR+3xVzkZZNBujCvRF5YGyxj
	 lsdizTxDCOa06P51nuojUx9DeutYJHrMz1Eb0rU+h5WEAZkLP3Njmh/erAMhdRGUvKF1a
	 iHb1aU5T3X4CZzI1u7cCFSGnxhiN15TfjrolT0wpY1Y91u9W1j1w96ECpMgV+c/AHxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J2nEVYi0;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0111606A683
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 03:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0111606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J2nEVYi0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687191; x=1830223191;
  h=date:from:to:cc:subject:message-id;
  bh=C/OT8Ox3rVkUo7AXdMOa+hOss84QcsWtqKpCMZlTczI=;
  b=J2nEVYi0Wh/0f0qgfrq2pBi4a6Rjrm6kxJGpCBF88uQfhwLo4rbV3NI5
   sEZqhTJaAgcba9HfF/46Htqby1ELgSBUqDcAy+WZkQYjJkhmNyqT2IyDs
   CqokvSh99rIHVcF/OPD5NWmrWk4Cr9Xc8FputF9v8AqJs1q8xMQ/iEbRf
   FFd/2tZUaeeVhIvv6G4LXBMsX3rPOYo1NZxruHt/nkwFOeTCrhqXWiSI9
   hQ5jCJdPlRNyUdkDeFyVa5G7S1LvxQtlKLOG0PKMGKEj7UIR/1JHo2GHM
   QLqeQ2OBlgGG96F6QpNKJXG4OVvFdtXJaqjE8VFT29447E4JBZ8RXvUx/
   g==;
X-CSE-ConnectionGUID: mLA9/S+5RR2o6K0gJ8O+SQ==
X-CSE-MsgGUID: Ji7HQLfUSaibJf0EMCo7tw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="412274"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="412274"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:19:51 -0800
X-CSE-ConnectionGUID: EdqZTvOxRMyF93hb5+UiHg==
X-CSE-MsgGUID: oQabzaPzTw60tQVAO+asRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20679117"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 30 Dec 2026 19:19:50 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj6hg-000000000FF-01Z9;
	Thu, 31 Dec 2026 03:19:48 +0000
Date: Thu, 31 Dec 2026 04:19:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: decompress.c:undefined reference to `__ashldi3'
Message-ID: <20261231041346.2opIqTej-lkp@intel.com>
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
TO: Josh Law <objecting@objecting.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

Hi Josh,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: d4dba3b9c03a326cfa73833d6b166aeb442f82b5 lib: decompress_bunzip2: fix 32-bit shift undefined behavior
date:   9 months ago
:::::: branch date: 26 hours ago
:::::: commit date: 9 months ago
config: mips-randconfig-r2106-20261230 (https://download.01.org/0day-ci/archive/20261231/20261231041346.2opIqTej-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231041346.2opIqTej-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d4dba3b9c03a ("lib: decompress_bunzip2: fix 32-bit shift undefined behavior")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231041346.2opIqTej-lkp@intel.com/

All errors (new ones prefixed by >>):

   mips-linux-ld: arch/mips/boot/compressed/decompress.o: in function `get_bits':
>> decompress.c:(.text+0xc4): undefined reference to `__ashldi3'
>> mips-linux-ld: decompress.c:(.text+0x158): undefined reference to `__ashldi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
