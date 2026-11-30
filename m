Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025538;
	b=lYY//ThbQggSR7idVWsvVHcEbjdzdLxEJpsM8YsTWhGlpGfWBFX1tmbaSaqQDhDu3vVG
	 FWxDSWMsPfqJB9Sm324U6BeM99o0OfNKGr+GqKf5cUq6Emkw5D2D2TTLZ0+rpt/t57mIo
	 S5/NADSIyjSU/6OXumiKNWNriNWv2nB6/3ntVwdItwYZ0z8DVmv1rApieSx4MWtJJeeIK
	 bQuj/QkjUzzraAs2NEsDOCgkzjdogsivG57MXGtI2CUZeTYQKKT7M/85RGmVzjMD81pz/
	 4owRLtcB8n1yoa9EpGg+Gp2q/hxLFL3Jw+Uq7lB8nVa0DXmuemYLLFmYghArpJeBqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZX1P0fI2ICYOG+FUuqQo2UPfw3mK/PJzrLAKbvJLG3g=;
	b=DGvAgn7y2nwCK4Dm7a9H/nOUaPpQqrinR6y8nrrRt7jgfExZqiD320eOlgkLerIus+Po
	 Y+w/Ll3J+9i0qd0OmYeFdodTrvK+HSgSTElxk77Xb+FId4r/uCnlJ+EMstuS7sqe48FZj
	 nd8eMrMX6/Q2kaw/j5t0ul5E777YAPP8ApydrxSXIsRm8iHPy0UIECRPJbmMrI+nCdERz
	 IRLfz8qGUo4bR/G0S7DWi2dAu4rAApjKKrRFnr+BEJ7ORDRxw4gb0C4srrc75CCSiKB5S
	 XXV6drFPMGctkYs1juJDo3zzs8D46IB1nIR3P5XfidO2/cnfuB/1xeN18kIGaunAaBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XMkFGJhW;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C751606A32C
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 07:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C751606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XMkFGJhW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796025537; x=1827561537;
  h=date:from:to:cc:subject:message-id;
  bh=ZX1P0fI2ICYOG+FUuqQo2UPfw3mK/PJzrLAKbvJLG3g=;
  b=XMkFGJhWMff5Orn3Wg5hfPKEth8mKMnpU6Wn29ixhI5MrNsZRwsWOiiT
   NMnMo3Q0fDnnh2FIs+POJina1jONZqshzKn+xylFiHQbdsk6C3kDvz/Hk
   WPvgDfzdhf4CyRIwNUFPt4LgUeCpDApAkpDV2euSugNQbjkxbGGhnwW25
   uDi3ogCk7EylG7w44jaXXbI1neUfSUPSU+ZGUh6rA1yLMnlMuS8ap0v+4
   xLU2fmGDtYfnX0YuIPcoKZF7wyZJ0axaKh0FjrFpdcFI0iQbV+xOfiAB0
   aQvdCid+xRaLHxsZYGQxY1y52FJHFIwua8zB9qkbpxaeTHYW7tpBftZqD
   g==;
X-CSE-ConnectionGUID: IpSn+7O+RkGWJqtRNa3I7g==
X-CSE-MsgGUID: ZM9BckJzRW2Dk3yqQG+H9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4832415"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4832415"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:58:57 -0800
X-CSE-ConnectionGUID: PQ3DMtUDT9S5VT4+4hVhpQ==
X-CSE-MsgGUID: uV0cpkg8SGqdQXMBpxq1tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12903822"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 29 Nov 2026 23:58:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXwHm-000000001Jj-04Rn;
	Mon, 30 Nov 2026 07:58:54 +0000
Date: Mon, 30 Nov 2026 08:58:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 4354/13037] WARNING: modpost: vmlinux:
 section mismatch in reference: rcu_torture_init_srcu_lockdep+0x478 (section:
 .text.unlikely) -> initcall_level_names (section: .init.data)
Message-ID: <20261130085106.Bc90va1y-lkp@intel.com>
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
TO: Kees Cook <kees@kernel.org>
CC: Steven Rostedt <rostedt@goodmis.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   e5aad2bdbbee783611d32599f89cea3f12f9593d
commit: 7b8cd26b6aab8cf147165610d13964f79200a5a7 [4354/13037] seq_buf: Mark a seq_buf overflowed when terminating it loses a byte
:::::: branch date: 3 days ago
:::::: commit date: 3 weeks ago
config: xtensa-randconfig-2000-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130085106.Bc90va1y-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130085106.Bc90va1y-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130085106.Bc90va1y-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: rcu_torture_init_srcu_lockdep+0x478 (section: .text.unlikely) -> initcall_level_names (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
