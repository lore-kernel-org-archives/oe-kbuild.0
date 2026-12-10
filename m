Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901325;
	b=kSitsXAXRGRRgU+X0T4b48/ePxUA2AXXePKrZdpIDPUWO9uJiU5+C8Fqut+MrrTkgqM5
	 yzt/T4XYl0mDkX10z6SnrvUl6bmGvW+78K6Mq9hZ8SHMtCAxzA+g4vTMokoGQjezFgQJ2
	 QZ7SJ8MAkjQW5v6dpXFHx6OAKoWDDLK8aFUaipup7m7W9kin9BDzOahoQCONkKF9ki5kD
	 MWJ/paKvc1KePlxCFIEF6Lpw9fe4KM56AZKMC/Z8tzUqN3MGKU3X57HJkgE6ge/7fH7Iu
	 9P6Fdq7RQ702DHGe9jPr5LFhAUCwTMeNWxthKIEUBuurK4Qu2qU6c1FckIPGgp2clBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901325;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9Eu2XruCNZC+R9H9BESOCOWunn0T/VM7PvymudmNuY8=;
	b=rZfd7ag1TNc6RrIHvvALK08drVYsWsUnzN/xTQYJekXSbv5WlNjG2i2kqDjrQGuW9MSr
	 X0i4NY1zle0bWDw+uk9Sbi50cXpKEOWNiLE5SXPc2886sA0mPSnTk5l2QD+f44wXPnAY5
	 8xLcw2a/RfzoZDQIf/ffEer3IRXpkeCAl3mfi7VI1Znn7bKWssc3jD6uhUjoI+lr5GX1Y
	 JGrFScVetyw/OWEPN6i4phxC0Dg9t8GYdLp+nIacRxBmIOlTJrH6L4ns4lMXvD7ALz1bF
	 RthVn8yCJaia3gGJF/x3L3bg6gSufQhuic3uIWZ0nF+vSS4aZy5sPaywGW9i1dVWe1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JAZx1mbO;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650C4606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 11:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JAZx1mbO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796901325; x=1828437325;
  h=date:from:to:cc:subject:message-id;
  bh=9Eu2XruCNZC+R9H9BESOCOWunn0T/VM7PvymudmNuY8=;
  b=JAZx1mbOzbHqREA0wNUze9lTsAlrPIrxHpLZdsG7gHPE38uz48VwkdJV
   tm+REul1q5Kmr47OQX8LsM17yGVC2Tom4fmbqN9fmzOtvqTq/FlSjo7p6
   DEU/UcWzgBwDg0f9FV9wUaUY80kNF9/xd77IWm3Gv+JJ8nnAiDP3FfU3P
   9Gn8Uqy/e1jRkxE3s6KetSDBRbQC6Uye08U1GY+vSNFxYr898w92gFNY3
   UPNDabJgQUAzQqLGy7FuyXGyqcAfoX6cInRhHhLx0HkfdNmUo7+vQNXjK
   cu7D+CW6XDd3kpHnNLjw7NGnxk72766KzoclcccGUQe7MO7+1398PHSHF
   g==;
X-CSE-ConnectionGUID: mmlk4TatTH6dZ646/q5t1g==
X-CSE-MsgGUID: X5DoMPKxRDCrUYYbruzVmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5816131"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5816131"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:15:25 -0800
X-CSE-ConnectionGUID: Qo2v+kSRTfCWGzft931JJQ==
X-CSE-MsgGUID: q/qnAOPwQwyk28kjnYAvrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15456258"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 03:15:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbc7O-000000001WN-0ToV;
	Thu, 10 Dec 2026 11:15:22 +0000
Date: Thu, 10 Dec 2026 12:14:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 194/391]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb:
 /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any
 schema with compatible: ['asus,zenbook-a16-ux3607oa-ec']
Message-ID: <20261210121147.nlBijPIw-lkp@intel.com>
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
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3992fe79694c1f69e85c1e23d2669824d0b2a9c5
commit: 9947a8980a94319aa4546407b656eb588c9dfcd5 [194/391] arm64: dts: qcom: glymur-zenbook-a16: Add Embedded Controller
:::::: branch date: 16 hours ago
:::::: commit date: 3 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210121147.nlBijPIw-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210121147.nlBijPIw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210121147.nlBijPIw-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any schema with compatible: ['asus,zenbook-a16-ux3607oa-ec']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
