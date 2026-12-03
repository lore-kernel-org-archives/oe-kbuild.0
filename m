Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333247;
	b=zW2mJoJomikmNz8xF+PJsybyDFB7BOfO8O0UKEwAwXtz9FfsvrcZMcJHGJnnhtUi3uHn
	 8O7gdfadyDBX4ZDwjrOHFCnbM5txoXAHTF0N7FiTdKHsWB3dBQt7FhA+WVDyotBMXGHzs
	 pU/CSsVbobujpphdEpc/DdHsXJyZxHXzenQfnbH6qmcCJcIagU9lRb353QVVGqSSXIM44
	 D4NeRPyNnpVjI/4Oi1kKZzQ4o9VYOzqInKAWDqKZqGrArWV479rOwfYafIW0gWkXh2F7a
	 Cj+4Ja5Z2PpxE+toAQExihACKJnhEwygwxytRubbCmyPCghV/std/qfSbOeHo6gW1vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333247;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=V39/xA57XjuC5Ng7ml67LW+rLqQTkWXWh97IF3TUNG0=;
	b=S9V42JnqHKzRvDoLpEvMjEV5Nldp34fnXNPA0P0YcvWGpBn8tVZNoxbltc2/QQvT3118
	 udFiSnzp3E+Eh+eQqL8K2JD0vKYfjN8Sv6f2IAJKOv4BMInh/eWFw5x9fzoKiFEQ6wJRI
	 sAZXcnkSJpcyDoXm6i0ezgsbNTuc+vT4eTH7MY1QhOV/Xbu/r6kc3flqDx2fUoZgwyDEa
	 r3uP+Yvlr+XEz4znbRDq1fAHk2ZLwbtmHaS5HOgNmpqqt+oLUc612fd9C6duQsFOq/2sU
	 DiUJcmUJ4hHv7nISe91RR304nD5q/wRmZQthPbtqM/aih2DZwVkHjAfWxdOUE+Ge+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gxfeixb1;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEB6606A330
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 21:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BEB6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gxfeixb1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796333246; x=1827869246;
  h=date:from:to:cc:subject:message-id;
  bh=V39/xA57XjuC5Ng7ml67LW+rLqQTkWXWh97IF3TUNG0=;
  b=gxfeixb1iwfGin/z+nWjHtjm+WdIDtSPLBMn3dKS0z9TuoCH2ytUwpcV
   aAnq1gFOSnU3TBCxMEhffDfbPQ4p6ghGcCBQtVYM23kEZNQMPwoOoBdfr
   AMrE2tBcrdsiqGmJOcPhZiBkztlDVjdSem771ZQxWoIHrpIyOGZc5BFp0
   +2h2w7P4X5Q41klGSECakcZOskXFqhuPgscAweZ8YZwvh+zNiel9pIi/+
   FmqpFtl+AECzryAkfIKibfBECnOoxvAt5tPfzeXGpD4wFhfSg6oIdZk0O
   SY6WDy4H823GjJ8QKeU9hI9AW3rgkCcqD2LET+6x5IBEXuD03ZpMx7yRq
   Q==;
X-CSE-ConnectionGUID: FZYO+0lWSjGJ0JtOc7++jQ==
X-CSE-MsgGUID: BsJNaDuBRPyFVtxgM7pVcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5229522"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5229522"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:27:26 -0800
X-CSE-ConnectionGUID: XFqOBu2kRoSz9bKeLCjQNA==
X-CSE-MsgGUID: QvMm/4sMQRuPgh1uka8bjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14076757"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 03 Dec 2026 13:27:25 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZEKp-000000003yC-0HHn;
	Thu, 03 Dec 2026 21:27:23 +0000
Date: Thu, 03 Dec 2026 22:27:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/cpufreq/amd-pstate-ut.c:306:23: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203221633.yfJCYBAD-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: "Mario Limonciello (AMD)" <superm1@kernel.org>
CC: "Gautham R. Shenoy" <gautham.shenoy@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 7e173bc310d2b1df018edc66334a5304305889a2 cpufreq/amd-pstate-ut: Add a unit test for raw EPP
date:   8 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 8 months ago
config: i386-randconfig-r2304-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203221633.yfJCYBAD-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203221633.yfJCYBAD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7e173bc310d2 ("cpufreq/amd-pstate-ut: Add a unit test for raw EPP")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203221633.yfJCYBAD-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/cpufreq/amd-pstate-ut.c:306:23: sparse: sparse: Initializer entry defined twice
   drivers/cpufreq/amd-pstate-ut.c:306:23: sparse:   also defined here

vim +306 drivers/cpufreq/amd-pstate-ut.c

3e39e68dfbb6d4 Mario Limonciello       2024-08-31  274  
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  275) static int amd_pstate_ut_epp(u32 index)
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  276) {
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  277) 	struct cpufreq_policy *policy __free(put_cpufreq_policy) = NULL;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  278) 	char *buf __free(cleanup_page) = NULL;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  279) 	static const char * const epp_strings[] = {
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  280) 		"performance",
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  281) 		"balance_performance",
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  282) 		"balance_power",
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  283) 		"power",
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  284) 	};
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  285) 	struct amd_cpudata *cpudata;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  286) 	enum amd_pstate_mode orig_mode;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  287) 	bool orig_dynamic_epp;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  288) 	int ret, cpu = 0;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  289) 	int i;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  290) 	u16 epp;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  291) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  292) 	policy = cpufreq_cpu_get(cpu);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  293) 	if (!policy)
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  294) 		return -ENODEV;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  295) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  296) 	cpudata = policy->driver_data;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  297) 	orig_mode = amd_pstate_get_status();
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  298) 	orig_dynamic_epp = cpudata->dynamic_epp;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  299) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  300) 	/* disable dynamic EPP before running test */
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  301) 	if (cpudata->dynamic_epp) {
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  302) 		pr_debug("Dynamic EPP is enabled, disabling it\n");
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  303) 		amd_pstate_clear_dynamic_epp(policy);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  304) 	}
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  305) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29 @306) 	buf = (char *)__get_free_page(GFP_KERNEL);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  307) 	if (!buf)
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  308) 		return -ENOMEM;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  309) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  310) 	ret = amd_pstate_set_mode(AMD_PSTATE_ACTIVE);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  311) 	if (ret)
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  312) 		goto out;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  313) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  314) 	for (epp = 0; epp <= U8_MAX; epp++) {
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  315) 		u8 val;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  316) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  317) 		/* write all EPP values */
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  318) 		memset(buf, 0, PAGE_SIZE);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  319) 		snprintf(buf, PAGE_SIZE, "%d", epp);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  320) 		ret = store_energy_performance_preference(policy, buf, strlen(buf));
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  321) 		if (ret < 0)
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  322) 			goto out;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  323) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  324) 		/* check if the EPP value reads back correctly for raw numbers */
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  325) 		memset(buf, 0, PAGE_SIZE);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  326) 		ret = show_energy_performance_preference(policy, buf);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  327) 		if (ret < 0)
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  328) 			goto out;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  329) 		strreplace(buf, '\n', '\0');
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  330) 		ret = kstrtou8(buf, 0, &val);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  331) 		if (!ret && epp != val) {
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  332) 			pr_err("Raw EPP value mismatch: %d != %d\n", epp, val);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  333) 			ret = -EINVAL;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  334) 			goto out;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  335) 		}
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  336) 	}
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  337) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  338) 	for (i = 0; i < ARRAY_SIZE(epp_strings); i++) {
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  339) 		memset(buf, 0, PAGE_SIZE);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  340) 		snprintf(buf, PAGE_SIZE, "%s", epp_strings[i]);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  341) 		ret = store_energy_performance_preference(policy, buf, strlen(buf));
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  342) 		if (ret < 0)
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  343) 			goto out;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  344) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  345) 		memset(buf, 0, PAGE_SIZE);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  346) 		ret = show_energy_performance_preference(policy, buf);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  347) 		if (ret < 0)
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  348) 			goto out;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  349) 		strreplace(buf, '\n', '\0');
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  350) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  351) 		if (strcmp(buf, epp_strings[i])) {
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  352) 			pr_err("String EPP value mismatch: %s != %s\n", buf, epp_strings[i]);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  353) 			ret = -EINVAL;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  354) 			goto out;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  355) 		}
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  356) 	}
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  357) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  358) 	ret = 0;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  359) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  360) out:
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  361) 	if (orig_dynamic_epp) {
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  362) 		int ret2;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  363) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  364) 		ret2 = amd_pstate_set_mode(AMD_PSTATE_DISABLE);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  365) 		if (!ret && ret2)
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  366) 			ret = ret2;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  367) 	}
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  368) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  369) 	if (orig_mode != amd_pstate_get_status()) {
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  370) 		int ret2;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  371) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  372) 		ret2 = amd_pstate_set_mode(orig_mode);
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  373) 		if (!ret && ret2)
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  374) 			ret = ret2;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  375) 	}
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  376) 
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  377) 	return ret;
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  378) }
7e173bc310d2b1 Mario Limonciello (AMD  2026-03-29  379) 

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
