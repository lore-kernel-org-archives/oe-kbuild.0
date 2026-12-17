Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488749;
	b=0AbxCx0SDxdw1MhSb66M9zpnTdTMFdj+UltbH6TH7T6mNRm7S0zi7WU3n5KSHEJCWnW7
	 k7a1/uvQhSfMSsyEXKWsxj7Mtw9ZLytJZtrHvez6Zufl1HW3EFpeoLx4gfIuK1jbmQEoC
	 SMBunmLVLAqq740/M+OVTNcO/NPdQsJuEdzwGcvja3gSHX1kuBJ6WdmL+9ehwgXOTAAa9
	 xADuBiJspN0DKzVxVb+l3UIVVK5Ra4Kw6DrL6bFQSeC6KzBGUfiyMnF9hT8My/TDmWBdC
	 QLCj4kb3P+MzK+u5xLcRnmRtfIaZaf4dtADQFCrwEXl6NaqOwv9Y1tO+/93e6L7xvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488749;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Q88tH5aZhQp+i+OQbJLAO5jc988ZuHvWTIc99hR6fbg=;
	b=cNC1mpebF9lHt1Pj7TvTcMJsmlWOUCHva247wYXAqfANfKn08aCHuTILJ6xxd4Nydcvb
	 JXZblZ1ukxSltEXDKsALqCrT7KiAYI4RucDtfqlmHTZO77EG7e1XMKO92kMW17YfQcJJT
	 wY82SLvUM+bU0VZD/fqr3VeRwPtQFDaeOLyUwJJiTLIuPyNzn50eZCaDUWJStGbivdAf5
	 T4xkQh3uTjlzc3h5PcJ87iU511JSXeNzOoYPpM6VmG5Ei3LoPKR/eU+xTZTxtmcVnukou
	 neQMOkJEgf3nKQfhvVHNhvQDtH2fRWlEr4zKzvCsKBMWOsDbgLMfLniHUsxdbkpNrZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQMzE4yC;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCD6606A321
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 06:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DCD6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hQMzE4yC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797488750; x=1829024750;
  h=date:from:to:cc:subject:message-id;
  bh=Q88tH5aZhQp+i+OQbJLAO5jc988ZuHvWTIc99hR6fbg=;
  b=hQMzE4yC+SCYchaYovJqUploAgEHDQ0GoemMcKZeJSaf1tOTPZyRbmwq
   nk/w9UQIyLnu+8WlbmB0t8GFieoDfQv4javjIZFFO0g/oDQy0d5UzwGcl
   DyZLb6g1sx2rui3MuaCY7dCqbyiGEb6xYr0y4bbHhQm6JbSSrTkpNp+cZ
   918LxlseuP5Cg+rMXEM5qT6adbjGOco7B1S9Z0Kp6l4767bW/J1DjK91S
   rzuiq9r27ULY9gKpD1yk0CSVwq3EZNSw30odKYWbVaHZGHMDH1XwGcxTo
   XNYk265LYUMvXnRUBvpt0loDBy2wyp+p3CGvFSrxGJZXg03s1VnGdM9XM
   Q==;
X-CSE-ConnectionGUID: gIfi3E3zTbaa+oUsaeporA==
X-CSE-MsgGUID: VxfQea53RpixNBbBHwRojg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6504949"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6504949"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:25:49 -0800
X-CSE-ConnectionGUID: 5EFvcJ9aTci5v0Zr4oeyUA==
X-CSE-MsgGUID: mgckHIdXSBGW6pQP/Tplxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19220570"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 22:25:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe4vx-0000000043r-1sid;
	Thu, 17 Dec 2026 06:25:45 +0000
Date: Thu, 17 Dec 2026 07:25:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: net/bluetooth/af_bluetooth.o: error: objtool:
 bt_sock_reclassify_lock+0x1c: can't find jump dest instruction at
 .text.bt_sock_reclassify_lock+0x14c
Message-ID: <20261217071930.5LyEa1Ls-lkp@intel.com>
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
:::::: Manual check reason: "only suspicious fbc files changed"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Josh Poimboeuf <jpoimboe@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   db76e4b3b62c3466ba829ce49da26324be6ae1f2
commit: 1fd1dc41724319406b0aff221a352a400b0ddfc5 objtool: Fix ERROR_INSN() error message
date:   10 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 10 months ago
config: powerpc-randconfig-r2306-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217071930.5LyEa1Ls-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 12.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217071930.5LyEa1Ls-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1fd1dc417243 ("objtool: Fix ERROR_INSN() error message")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217071930.5LyEa1Ls-lkp@intel.com/

All errors (new ones prefixed by >>):

>> net/bluetooth/af_bluetooth.o: error: objtool: bt_sock_reclassify_lock+0x1c: can't find jump dest instruction at .text.bt_sock_reclassify_lock+0x14c

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
