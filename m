Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556597;
	b=p+qHpRSJ1qnvJTnGVAq6oNoUBZ0bJEQhORWPDGawDm5v8KmW3zgTcF2IYmJyjC5m/6Nk
	 1dUF8ytbNgOImyOUZ31MHsLboHs7b1i6cbB+iULOV/ZSQmBCSTvC68fwsuY7ImuP7SEPd
	 NqbEjsIUG4GgVVn1wIB/n0S/Cq4KwNGwgJy1jV+wQmcpm0QT30JSJ0UwYJ3sSNsqpMsyQ
	 k7xjR92HFOPvVdnBs4sSPrQQwlJG/sWl1S7VV/4EA5O6QJJN+nSRpubMhvQJ/aV+orjJ2
	 SDJHiiilHLOfDcrUpgJx+PbwDzrDBaiZ27WLiyLj1u/PFyHcZzRGPLpd29skR11QSCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556597;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hDM89PVCyhuxEqOxxchtV276WG7UhmddEB+ZUqrHB9Q=;
	b=OMolEWauDWRApdG1/ZY7my8lCXSMH9YBOYHJjueg9Ka1OtoT+3DtrCbx5QHZXL2W4XFr
	 ofvEYSlXwQxHNFoBzCVWQH+icCN2Y4yHGeDHtTVXbGNO+K+/OHBkiPd9z9wL05irm+QoO
	 8h+UDX3pevvNV+rs4DXH+sPfBmb6P4AIp82judXL0/rV7YlpxDw6dgIzW/uVEQ+xzV58G
	 H1/U46aq3AL9fBrwNO7sXGgiz58mihZnv6hwfT/bWXwcMsD05UxMbgxoMT2gWVz6drKid
	 Du1RuFvsU0qRwkWy2d18iR4nqiQWJ5buYko4/lyHc2YC6t16p70jbfdYdqB0hUYFu+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lTb9zdvf;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64649606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64649606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lTb9zdvf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556596; x=1828092596;
  h=date:from:to:cc:subject:message-id;
  bh=hDM89PVCyhuxEqOxxchtV276WG7UhmddEB+ZUqrHB9Q=;
  b=lTb9zdvf41bNVd2IcxBWtpRW/CLwX4gzzHzxnTXAeXvuHvTH1Gh3QAm0
   noVhtlgOZw0/uitz0V2GbHPYE77Szu2MmCmAhg0PjFqRVZGUfyP1TYKh2
   WjS1v2mDgp023PEk9GK9C+nCnHmjwoilhmoozBRWfXuUtBJyzuJyjRBPE
   ftOhAtFqFMcUq3aGRLJa86hLr/52fWJsJySvvqjM8xL76Kto/1oGEGY3p
   Lfl6I/RYNDMSAq7j5eRnPX38ILIH8uia0jWpuHMAx7VxvqMX8yLsxxHUb
   wedtQuMUKHIgPGT4fCsZ1jW70B+f1juGLgDIb2CP8X0vxTA2hg7s/nHwI
   A==;
X-CSE-ConnectionGUID: iQzESX3tTp+BJ88i07H8mQ==
X-CSE-MsgGUID: N23MNVM1SDqepvdhb1WLzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498746"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498746"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:56 -0800
X-CSE-ConnectionGUID: 4fGYofOvQTmL68hGDc/9bw==
X-CSE-MsgGUID: 9nJqqIxpTV6YYKBzfQh9eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14968451"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARF-000000004xu-2Ls1;
	Sun, 06 Dec 2026 11:29:53 +0000
Date: Sun, 06 Dec 2026 12:29:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: ERROR: modpost: drivers/net/ethernet/freescale/fec.ko:
 symbol '__udivdi3' undefined!
Message-ID: <20261205143635.1imDbjE7-lkp@intel.com>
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
:::::: Manual check reason: "only suspicious fbc files changed"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jani Nikula <jani.nikula@intel.com>
CC: Nicolas Schier <nsc@kernel.org>
CC: Nathan Chancellor <nathan@kernel.org>

Hi Jani,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   28a23309c8e40d651faf4cc3cc9b71458a11b987
commit: d900723d78adec229996aefbab0dcaa66a177b77 modpost: use mod_warn() and mod_error(), clean up logging
date:   4 months ago
:::::: branch date: 11 hours ago
:::::: commit date: 4 months ago
config: powerpc-randconfig-r2109-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205143635.1imDbjE7-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205143635.1imDbjE7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d900723d78ad ("modpost: use mod_warn() and mod_error(), clean up logging")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205143635.1imDbjE7-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/net/ethernet/freescale/fec.ko: symbol '__udivdi3' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
