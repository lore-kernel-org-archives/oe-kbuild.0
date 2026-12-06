Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591170;
	b=OpGDqFu0AiYvqrZGA1A2fHFOL6FReBG21j2AUr0DgevghRWAVyCwgbHNl94PWrHw0zWP
	 O1YYZANcLWrAYMVymSK+tqTRpSrW1hqLRzyYdee+p2QG1nMuf1Z4ACur68ZGf27N/1al8
	 lnqPXcCiZfk1p4/Ya0I1kRmA+JDKDWDtzBqxTKSzuc4gUX8TIoIkFcWAMkRffE69V8TcX
	 RfT71KPjdwi7J5IGCamWFimQV01VFYtoicbskWbVpwZwNBDhS8qcnSwS7UoMJWtWBLVnV
	 SvDVulQRWOw+4fwanmW4v1rW/x5q0JaTNx8EL3luJMJR1WYAnb03aWjuVYOXjRi5DnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591170;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pZJihFcpEzz45WfgGAGcR3pubbPYKdtAccaL1FP07Y0=;
	b=1yGvfw3d18pPJwjH64dPYDJlfYUmxQ2UPeD2GhwemP/SzP239fhPBDg5c6u7t4BT9Xf+
	 5WFIs4NwRUU67rDrinK4qTlV2lzmtjW7Kmk28tBYK1DHWUn4fZuMSZsyANAEi67IvtiH8
	 g/fKyvuRkOWt136K+qAc82pVOHPAx6YhtbQOv4keMVIZfXzEB5Q6GjdGCIXkKiZFK+5zH
	 KqV7LuXprEY3X1P3VNFJDmOBNpyQrSEpg4IyZtZ5Eif7pgW2fHaUlNDiO002FvI43dYbC
	 fRBo9rM9zNpFMfOohIyi9HfDDoMC18Ft3lWxzauJYHrsQZMNDBKxl4p3RRJC44ATvKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jnj23EaN;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176EC606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 21:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jnj23EaN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796591170; x=1828127170;
  h=date:from:to:cc:subject:message-id;
  bh=pZJihFcpEzz45WfgGAGcR3pubbPYKdtAccaL1FP07Y0=;
  b=jnj23EaNkkx4pAq/1EcVGkgnWYtH+eBYm9U8Gfl96WM5Qw5ikLaRl8dN
   31y9X1bFoFl14z/vf2PGfKBugRVQcjiHlZNP64Fp+h+Wl2uUcF4EBH3uN
   RbnPhK1hvc81LJVOT5elS1Fs6oqfq/XBo1S//NoEg30jNCMSSzuJg+9CW
   FOIseIWiBotMC1CzB+LuY7xOp2tuzFlnS5jCri/L2eO38QBnogGamQmDi
   /RYJLK6TLOXdviyX3NlV9gIrd8fAxyvdJv9yrukzuhp+iixujtMK7zP46
   CM5RCi632peHEfMHiw8W2flyqaw8GpBEbd9C/rPheWULQjPjqu/TYMxMW
   g==;
X-CSE-ConnectionGUID: ElXZCUvGQHKIqYxJjK9KBA==
X-CSE-MsgGUID: e29uQRM1QbqupB3ux6cXKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5362201"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5362201"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 13:06:09 -0800
X-CSE-ConnectionGUID: SnpSjtUUQber44WyBKP52w==
X-CSE-MsgGUID: vnp1UXYfTSOYhhyfaUpS9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14561358"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 13:06:09 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaJQs-0000000056w-1OnQ;
	Sun, 06 Dec 2026 21:06:06 +0000
Date: Sun, 06 Dec 2026 22:05:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 194/364]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb:
 /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any
 schema with compatible: ['asus,zenbook-a16-ux3607oa-ec']
Message-ID: <20261206215807.6zhTM9qF-lkp@intel.com>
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
head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
commit: 9947a8980a94319aa4546407b656eb588c9dfcd5 [194/364] arm64: dts: qcom: glymur-zenbook-a16: Add Embedded Controller
:::::: branch date: 17 hours ago
:::::: commit date: 3 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261206/20261206215807.6zhTM9qF-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206215807.6zhTM9qF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206215807.6zhTM9qF-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any schema with compatible: ['asus,zenbook-a16-ux3607oa-ec']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
