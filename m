Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878548;
	b=xS9ZnQUH/18h9STlcF/Fgnjn16OoF5Qwch8x2/UPNMpwE3r+bzHb2rNnMl2ShJ8Gwzja
	 0i1hTRHNDmLyuUOGz8jaH++/UIp7k1Ir9coBE+OS1EARJzWVsIJy76pOGhUD4OWRI87Y8
	 nNQ604fi3kuFBgxOjYufRasVukXlVbIf5jTY6nzpG0hNzVlwKHru2cl+Lp1nGcWeiPhTE
	 XqmVqNKlTJOJwJImLHLu1aX2o5Rp7l/LMhRpO5TR/pcXAhwD9+vx0w1raIgEVLsUG+s04
	 m6w16esej688jy6QExwIvBD7mC4CQVf4EY5gsiGqyjx/Fwbp7IKPqSgCfN1bjTqvqzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878548;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-Ironport-Invalid-End-Of-Message:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 User-Agent;
	bh=XmJRIvIwXYswqa0p2WhVlopV7yvckN1LkwWbLvTtMY0=;
	b=p2tNTCxmtFBB3HFRVTG2rwj55uMGWmyzQKicol4CN19Evbe9hUnRziBcnGcasPR3H4TW
	 gzXUf2PsJxEMPFYbhVGOo5zlXA5SFlu9cQoxi7uF1RskA3QJnqqRWLlw9j3I/8+hXGNwd
	 BeZowrWkVIJwu7+gUWEzE6D0ont1tjUHz0f0LARuGCFUUDUYZ7C3pF7230uMxvJ/NCqRp
	 8wFfnGZ9H186U1ekQ6umSkrI3LwujGDdCQmYBKNsp89Sx5krREadvSZd0AAK798Kzc2ON
	 1SxnoAa0p5pu0f38u0/lc8GBECL3BYryxiE9M009fPgqYuWejBggFigrVCYf04tYAcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZMoZn6Bo;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C46606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 08:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZMoZn6Bo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798878549; x=1830414549;
  h=date:from:to:cc:subject:message-id;
  bh=XmJRIvIwXYswqa0p2WhVlopV7yvckN1LkwWbLvTtMY0=;
  b=ZMoZn6BoB48yR6Nw5akzfPr0we9+gUPEZ1ZzWjvbTqD6COlHyqwGz1uf
   pwq6rcYzzXGsVoX8DHffmYtJ6GWtuczDweqVJ2h+OrSmNl8evDtO1+L2/
   D8qO+b8ocPruG7jk6+FA0ksYRQwiJIdr2RiqYbImXRYSdS4hu/Uj16z+H
   YNjv1RcpNMIMHsYH9uU2+NaWZgYqj8asKnSul9N5lV6BU/IVtahO9knVs
   o8VchlBel0AEuNIQJw8r+LvYZcNG2+AVHzg2oDyOh8VrKNpNY/6LMJh6H
   m5yvUR1D2qJQRnNOFwIQVZcj4bE0PKHDXodLIZ0qGE/oVrqqJiaj7o16f
   Q==;
X-CSE-ConnectionGUID: REGf2DzxRr+9SqmjEK2ypA==
X-CSE-MsgGUID: rsU4MrFfSuGc2X+A9u37Kw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7560070"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7560070"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:29:08 -0800
X-CSE-ConnectionGUID: ITu7WEBqSlWBqvQXAIYp7A==
X-CSE-MsgGUID: hBamic5lQJuT/3CMsC+Xuw==
X-Ironport-Invalid-End-Of-Message: True
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21238096"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 02 Jan 2027 00:29:06 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjuU4-000000001CZ-16jM;
	Sat, 02 Jan 2027 08:29:04 +0000
Date: Sat, 02 Jan 2027 09:28:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/hwtracing/coresight/coresight-core.c:2040:7-32:
 WARNING: cpuhp state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name
 "arm/coresight-core:dying" (expected suffix (':offline', ':online'))
Message-ID: <20270102092329.Ax7J9DXk-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Leo Yan <leo.yan@arm.com>
CC: Suzuki K Poulose <suzuki.poulose@arm.com>
CC: Yeoreum Yun <yeoreum.yun@arm.com>
CC: James Clark <james.clark@linaro.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 7105d2aa76d81d5133b2819a32c62c6dfbfbe12f coresight: Move CPU hotplug callbacks to core layer
date:   8 months ago
:::::: branch date: 33 hours ago
:::::: commit date: 8 months ago
config: arm64-randconfig-r2102-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102092329.Ax7J9DXk-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7105d2aa76d8 ("coresight: Move CPU hotplug callbacks to core layer")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102092329.Ax7J9DXk-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/hwtracing/coresight/coresight-core.c:2040:7-32: WARNING: cpuhp state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:dying" (expected suffix (':offline', ':online'))

vim +2040 drivers/hwtracing/coresight/coresight-core.c

7105d2aa76d81d Leo Yan 2026-05-15  2031  
4d8dd98ee5bf9f Leo Yan 2026-05-15  2032  static int __init coresight_pm_setup(void)
4d8dd98ee5bf9f Leo Yan 2026-05-15  2033  {
7105d2aa76d81d Leo Yan 2026-05-15  2034  	int ret;
7105d2aa76d81d Leo Yan 2026-05-15  2035  
7105d2aa76d81d Leo Yan 2026-05-15  2036  	ret = cpu_pm_register_notifier(&coresight_cpu_pm_nb);
7105d2aa76d81d Leo Yan 2026-05-15  2037  	if (ret)
7105d2aa76d81d Leo Yan 2026-05-15  2038  		return ret;
7105d2aa76d81d Leo Yan 2026-05-15  2039  
7105d2aa76d81d Leo Yan 2026-05-15 @2040  	ret = cpuhp_setup_state_nocalls(CPUHP_AP_ARM_CORESIGHT_ONLINE,
7105d2aa76d81d Leo Yan 2026-05-15  2041  					"arm/coresight-core:dying",
7105d2aa76d81d Leo Yan 2026-05-15  2042  					NULL, coresight_dying_cpu);
7105d2aa76d81d Leo Yan 2026-05-15  2043  	if (ret)
7105d2aa76d81d Leo Yan 2026-05-15  2044  		cpu_pm_unregister_notifier(&coresight_cpu_pm_nb);
7105d2aa76d81d Leo Yan 2026-05-15  2045  
7105d2aa76d81d Leo Yan 2026-05-15  2046  	return ret;
4d8dd98ee5bf9f Leo Yan 2026-05-15  2047  }
4d8dd98ee5bf9f Leo Yan 2026-05-15  2048  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
