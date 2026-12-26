Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300887;
	b=yPwon7oywFDBNE0MSbMw2mA3NLtKwfBL3JJubvtHHxy7od2fjiVhmZ6zG9NVPaPpZWLT
	 fCWn9I2ggUqIW0AblC/1TbMzbJQegYym05DS7bzFZ5yQ7+5hsHy8JbuI3DLvINI3EGLbJ
	 zJ0oWoS5oUazjfbA0jnvCcCMSdu6/8I4GXdqrrMu77+yyHy3Wawew12XYsqNq2baWt9gA
	 lBM7fdgXVBMMJ0eFpXK6t/0KRExibuST8+qp5mQOCSVX/pnFC2wuJact6chOdFWOP7MCm
	 e1B9SiuL75vacG3LRyn5W6KYsOVzusfNOH1rSvD8OM6ohaHzLqxIIktu1AUOV9a9zMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300887;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vdd+085KnE3q115Vj39vPDa8vFPHAHdGIUlEJNebVYU=;
	b=WhjK9NkvnCWY+8pXDJUo3MFg63XlXGLfO524vBXkSO7s3CuS8simxBSVMxYPJY0b+Tti
	 IemlR8QFKt2opPFI3X7LzkryCtBAsH+GRUgiGim2kKTUxiNJhHwEFve1ES2tk9WbmMI6F
	 7nPXyEZXYCpNFcYKSVjhgoDno5y5WocpHIgYd2LpbeEajjjQJwSFA50RHsuiVxO9XyAPZ
	 pnFIxVa9k8+/Nh7vPm+GwY1sjt28tj790jHuahJIRg/yusZPgNlWG1CWDCniiQNqcpdk6
	 ze7xFRYYHgzb+svMY4ROf7KUPZ9d+xyJM4L9prVJhvPPprr2JQZh1zYi2KOaJzHZpDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="P0KX/IvX";
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC39606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 16:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P0KX/IvX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798300886; x=1829836886;
  h=date:from:to:cc:subject:message-id;
  bh=vdd+085KnE3q115Vj39vPDa8vFPHAHdGIUlEJNebVYU=;
  b=P0KX/IvXHY1WnLoTh4X1XoQLIxhP1PJ1h+VveG67TpQ4M9cLiMcbXpqZ
   EPnascbn+wlaSgSuwhA6RxaaP7NBnekdqQY1cF28dg7hPs8b7weJmLMaW
   XXhdp3sA+nxnJbvQZ7osdeTEE0vk3lddSgPbgQNpDbsurAEYxGVOpbQ8m
   2Uo7i2Qk7/GJg9AyOZ7r3TZAUac01FVzBObEFDU5EtHOjVtcBJRc428Yk
   DbXOWnXkc3OFiL3Q/oSN8p9kaXKgSoYdflUS/J43ymyeOb8Rq3FYQQQdu
   Cvgmr4UsGVXSijaQ0brl7ub+rMJm66xm35zHSs8fgB2Xbi5yBJwWXdiZv
   A==;
X-CSE-ConnectionGUID: VdjW8xi9Qfm2WahoRKvbgA==
X-CSE-MsgGUID: K0ntVhgeQlilVFd8+OhTWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7226179"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7226179"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 08:01:25 -0800
X-CSE-ConnectionGUID: kepcTI/HTKehdd6FyfAt4g==
X-CSE-MsgGUID: 42tXZB4HRlS6J7ECNkYbUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="11476598"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 26 Dec 2026 08:01:24 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhUCw-0000000030J-1nFJ;
	Sat, 26 Dec 2026 16:01:22 +0000
Date: Sat, 26 Dec 2026 17:01:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: drivers/watchdog/booke_wdt.c:316 __booke_wdt_check_running()
 warn: bitwise AND condition is false here
Message-ID: <20261226165329.HWDZ15b6-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Rosen Penev <rosenp@gmail.com>
CC: Guenter Roeck <linux@roeck-us.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: e666bf52b4d15dfd9ed7620c9b1105884eb7538e watchdog: booke_wdt: tell the watchdog core about a running watchdog
date:   13 days ago
:::::: branch date: 2 days ago
:::::: commit date: 13 days ago
config: powerpc-randconfig-2200-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226165329.HWDZ15b6-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e666bf52b4d1 ("watchdog: booke_wdt: tell the watchdog core about a running watchdog")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261226165329.HWDZ15b6-lkp@intel.com/

smatch warnings:
drivers/watchdog/booke_wdt.c:316 __booke_wdt_check_running() warn: bitwise AND condition is false here

vim +316 drivers/watchdog/booke_wdt.c

a46e9eb4de1135 Rosen Penev 2026-12-12  292  
e666bf52b4d15d Rosen Penev 2026-12-12  293  /*
e666bf52b4d15d Rosen Penev 2026-12-12  294   * TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the watchdog
e666bf52b4d15d Rosen Penev 2026-12-12  295   * was started, by the bootloader, a previous kernel or this driver before it
e666bf52b4d15d Rosen Penev 2026-12-12  296   * was reloaded. Where WDT_CAN_STOP, a stopped watchdog has period 0, which
e666bf52b4d15d Rosen Penev 2026-12-12  297   * practically never expires.
e666bf52b4d15d Rosen Penev 2026-12-12  298   *
e666bf52b4d15d Rosen Penev 2026-12-12  299   * Early boot on e500 clears TCR[WPEXT] (32-bit) or all of TCR (64-bit), so
e666bf52b4d15d Rosen Penev 2026-12-12  300   * a watchdog started before the kernel is left with a period of 3 or less,
e666bf52b4d15d Rosen Penev 2026-12-12  301   * at least 2^61 time base clocks, and no longer resets the board. Periods 1
e666bf52b4d15d Rosen Penev 2026-12-12  302   * to 3 practically never expire either, and the driver never sets them, so
e666bf52b4d15d Rosen Penev 2026-12-12  303   * on e500 the watchdog only counts as running with a nonzero TCR[WPEXT].
e666bf52b4d15d Rosen Penev 2026-12-12  304   *
e666bf52b4d15d Rosen Penev 2026-12-12  305   * Also note the reset type, so that CPUs without one get the same.
e666bf52b4d15d Rosen Penev 2026-12-12  306   */
e666bf52b4d15d Rosen Penev 2026-12-12  307  static void __booke_wdt_check_running(void *data)
e666bf52b4d15d Rosen Penev 2026-12-12  308  {
e666bf52b4d15d Rosen Penev 2026-12-12  309  	bool *running = data;
e666bf52b4d15d Rosen Penev 2026-12-12  310  	u32 val = mfspr(SPRN_TCR);
e666bf52b4d15d Rosen Penev 2026-12-12  311  
e666bf52b4d15d Rosen Penev 2026-12-12  312  	if (!(val & TCR_WRC_MASK))
e666bf52b4d15d Rosen Penev 2026-12-12  313  		return;
e666bf52b4d15d Rosen Penev 2026-12-12  314  
e666bf52b4d15d Rosen Penev 2026-12-12  315  	WRITE_ONCE(booke_wdt_wrc, val & TCR_WRC_MASK);
e666bf52b4d15d Rosen Penev 2026-12-12 @316  	if (!WDT_CAN_STOP || (val & WDTP(0x3c)))
e666bf52b4d15d Rosen Penev 2026-12-12  317  		WRITE_ONCE(*running, true);
e666bf52b4d15d Rosen Penev 2026-12-12  318  }
e666bf52b4d15d Rosen Penev 2026-12-12  319  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
