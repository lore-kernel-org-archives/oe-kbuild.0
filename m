Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546928;
	b=Yr+tcsL2xIqqNajh7E5cSs/MsRG3KYtWLD+71ARt8PQv8QisrbDs1fCr8p/DowkHRuL7
	 XRWUe0LuMAoJszK1hfNgWbFz80ON0MfJwJnFxdXatsAvkfkrEatJUNOb35Aclv2jA+IM+
	 6qlwi0kAbAmGW6XDZ1/RJc6BgSdz8iE3Q3x5dr5c9pmZkxKvC3vpk2qbI5R3gZguYzYGJ
	 nqZboxFN0h04YFEDS0kifBtP8XBzu+tTiZvJZDLA089RoS0ZWgJz6x2F8FAnkNJHJSsN8
	 42U9WCnVbQrbW81kgI0cn8TpPC4k/XDkg9BRADGG2qKFoo7Rr7yLx/MH8gsUQ5a4QQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546928;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=gjQ3V9sV+UN2mid2xcgnogZ8VN+aGvnSUAs5N0kIvjY=;
	b=wxK+borDzM5fPPv2pPWOs8Cn136YEQp9ZF3AtXwvamHlMjHbrYxIPPOwgnMiSzvCBpWx
	 v4w5q3O6FZWFnCl+1au35RT4uSjxUth/XdWOlaEFFOYdnCVAopyQANIrK5dbvJxgEtZTl
	 iv1MepuOsfKyOSDYiSHQmy13FQUUN+6uXL8p2FYZ30GoLUUc0HH4bKdKy+Wbhh+cSNoCO
	 gITbhLTk/m06i9DsRfKY72DdTonG/+ULrvUz8q6btgztfrEGaR5EBvQ28ijHgYg0dEO1T
	 6KAugANtIxjb97N4tW3I0pdNvYtygIjkwpbXo4x9JOFYuTeFVzWU06X5P/5FvV5v2Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TTKwGQYH;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A8D606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 08:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TTKwGQYH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796546928; x=1828082928;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=XLwdFXuuz48NsIfj9K6Aw2HbAHHSruL4usozewnWb7M=;
  b=TTKwGQYHh/jRyESKc2lp8vE0te97wyj992M0PJmWeODa9NFiJ49wxUlc
   RD5OlP9XEYUnSoYhgiwC8lqH7cUOA50o7/d7WqC4bVW3m7IJRcfInsW+Z
   wqNxKIk3byh46oHArdaBtIUnP9B52b8S6aYYc7dhCQI4d3wQEaEYjtcmG
   62aur7H5G9kBorvOzUtJsBCx3+PXYOksTIfGTDiajrwyQQ7v3C/3Q6Iwh
   p5scSzIA4FsQzhSi/nCQ1bERzBGzrYwqvXB5I+X2TyrpfhvcAAl0cyZgb
   A/4Ow3tJGj0r0tkSAAw9SpoEZdGpwkOJPuskPWdUF2/vOk5d+2PRhteW6
   Q==;
X-CSE-ConnectionGUID: rb7YsrN2SkWjKyq/0B1z0A==
X-CSE-MsgGUID: 64tTxHKeQwGvsGkLSwt34A==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="35845"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="35845"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 00:48:47 -0800
X-CSE-ConnectionGUID: ULBLrf0ORjO2sglgJuPv+A==
X-CSE-MsgGUID: S2U4mi9tR4eIFqFNNfKEXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14741743"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 06 Dec 2026 00:48:46 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa7vH-00000001ndx-1fjn;
	Sun, 06 Dec 2026 08:48:43 +0000
Date: Sun, 6 Dec 2026 16:48:28 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 5/7] sched: Extend task command name with
 TASK_COMM_EXT_LEN
Message-ID: <20261206163948.ylGuwMIb-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261205-tonyk-long_name-v9-5-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-5-98244983d8b3@igalia.com>
TO: "André Almeida" <andrealmeid@igalia.com>
TO: Peter Zijlstra <peterz@infradead.org>
TO: Juri Lelli <juri.lelli@redhat.com>
TO: Vincent Guittot <vincent.guittot@linaro.org>
TO: Steven Rostedt <rostedt@goodmis.org>
TO: Christian Brauner <brauner@kernel.org>
TO: Kees Cook <kees@kernel.org>
TO: Shuah Khan <skhan@linuxfoundation.org>
TO: willy@infradead.org
TO: mathieu.desnoyers@efficios.com
TO: David Laight <david.laight.linux@gmail.com>
TO: Linus Torvalds <torvalds@linux-foundation.org>
CC: LKML <linux-kernel@vger.kernel.org>
TO: akpm@linux-foundation.org
TO: Yafang Shao <laoar.shao@gmail.com>
TO: andrii.nakryiko@gmail.com
TO: arnaldo.melo@gmail.com
TO: Petr Mladek <pmladek@suse.com>
CC: kernel-dev@igalia.com
CC: linux-mm@kvack.org
CC: linux-api@vger.kernel.org
CC: linux-trace-kernel@vger.kernel.org
CC: "André Almeida" <andrealmeid@igalia.com>

Hi André,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 1f9c740f15dae336d5dea23faf51e451e7e9f55b]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/treewide-Get-rid-of-get_task_comm/20261205-223915
base:   1f9c740f15dae336d5dea23faf51e451e7e9f55b
patch link:    https://lore.kernel.org/r/20261205-tonyk-long_name-v9-5-98244983d8b3%40igalia.com
patch subject: [PATCH v9 5/7] sched: Extend task command name with TASK_COMM_EXT_LEN
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261206/20261206163948.ylGuwMIb-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206163948.ylGuwMIb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206163948.ylGuwMIb-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/gpu/drm/i915/display/intel_display_driver.c: In function 'intel_display_driver_check_access':
>> drivers/gpu/drm/i915/display/intel_display_driver.c:450:63: warning: '%s' directive output may be truncated writing up to 63 bytes into a region of size 32 [-Wformat-truncation=]
     450 |                 snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",
         |                                                               ^~
   drivers/gpu/drm/i915/display/intel_display_driver.c:450:17: note: 'snprintf' output between 4 and 77 bytes into a destination of size 32
     450 |                 snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     451 |                          display->access.allowed_task->comm,
         |                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     452 |                          task_pid_vnr(display->access.allowed_task));
         |                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +450 drivers/gpu/drm/i915/display/intel_display_driver.c

bd738d859e71acb Imre Deak      2024-01-04  425  
bd738d859e71acb Imre Deak      2024-01-04  426  /**
bd738d859e71acb Imre Deak      2024-01-04  427   * intel_display_driver_check_access - Check if the current thread has disaplay HW access
f5d38d4fa88441b Jani Nikula    2024-12-04  428   * @display: display device instance
bd738d859e71acb Imre Deak      2024-01-04  429   *
bd738d859e71acb Imre Deak      2024-01-04  430   * Check whether the current thread has display HW access, print a debug
bd738d859e71acb Imre Deak      2024-01-04  431   * message if it doesn't. Such accesses are modeset commits and connector
bd738d859e71acb Imre Deak      2024-01-04  432   * probing. If the function returns %false any HW access should be prevented.
bd738d859e71acb Imre Deak      2024-01-04  433   *
bd738d859e71acb Imre Deak      2024-01-04  434   * Returns %true if the current thread has display HW access, %false
bd738d859e71acb Imre Deak      2024-01-04  435   * otherwise.
bd738d859e71acb Imre Deak      2024-01-04  436   */
f5d38d4fa88441b Jani Nikula    2024-12-04  437  bool intel_display_driver_check_access(struct intel_display *display)
bd738d859e71acb Imre Deak      2024-01-04  438  {
bd738d859e71acb Imre Deak      2024-01-04  439  	char current_task[TASK_COMM_LEN + 16];
bd738d859e71acb Imre Deak      2024-01-04  440  	char allowed_task[TASK_COMM_LEN + 16] = "none";
bd738d859e71acb Imre Deak      2024-01-04  441  
f5d38d4fa88441b Jani Nikula    2024-12-04  442  	if (display->access.any_task_allowed ||
f5d38d4fa88441b Jani Nikula    2024-12-04  443  	    display->access.allowed_task == current)
bd738d859e71acb Imre Deak      2024-01-04  444  		return true;
bd738d859e71acb Imre Deak      2024-01-04  445  
29c2faa51b3ed9d André Almeida  2026-12-05  446  	snprintf(current_task, sizeof(current_task), "%.*s[%d]",
29c2faa51b3ed9d André Almeida  2026-12-05  447  		 TASK_COMM_LEN - 1, current->comm, task_pid_vnr(current));
bd738d859e71acb Imre Deak      2024-01-04  448  
f5d38d4fa88441b Jani Nikula    2024-12-04  449  	if (display->access.allowed_task)
bd738d859e71acb Imre Deak      2024-01-04 @450  		snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",
c159dfbdd4fc62f Linus Torvalds 2025-01-26  451  			 display->access.allowed_task->comm,
f5d38d4fa88441b Jani Nikula    2024-12-04  452  			 task_pid_vnr(display->access.allowed_task));
bd738d859e71acb Imre Deak      2024-01-04  453  
f5d38d4fa88441b Jani Nikula    2024-12-04  454  	drm_dbg_kms(display->drm,
bd738d859e71acb Imre Deak      2024-01-04  455  		    "Reject display access from task %s (allowed to %s)\n",
bd738d859e71acb Imre Deak      2024-01-04  456  		    current_task, allowed_task);
bd738d859e71acb Imre Deak      2024-01-04  457  
bd738d859e71acb Imre Deak      2024-01-04  458  	return false;
bd738d859e71acb Imre Deak      2024-01-04  459  }
bd738d859e71acb Imre Deak      2024-01-04  460  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
