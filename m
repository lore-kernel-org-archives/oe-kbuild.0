Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242046;
	b=V+oPgrLzWvpeUA907GKlCfBZVA2HgRrkEC220vPfcp1AIr6s0rxyI0W+/7ltywEmGdzI
	 zxbraV4ysFOCeNqkLSoB8oFRROa9MNTQQk4ipAWgBDzdvSql5WakdkNKIhu1lHP4SgRJc
	 uAGp8/bX7X/ENmyXr2FVh5UdG/jQibX90R+wyD9m/IKur0ONCSmqeQ6lmjrhy0jC8EDA1
	 DBYIfpzY8WquhF3h6BthWSMPXCbsJ3q3GqaYpp5eeIU+wbivhdKAhgrjg8E8Oji3j48dh
	 crDg/UEYiUqpwkz1Xkx6KNdBp3x3eF0MYIVQ6g9m4H/bzwIqupqvYXKLa/0wZQweeqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242046;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eYzD+V3yg9RTXIJ6liO1oP06QFS+yy7FhBeeGbDcPjQ=;
	b=WMjGIOM7hax5YZp2299WRdymlTVXM2Bi207D3talhHgT+QLwxnhWENIqA/H7D3lZ6+jI
	 kKfGqbAHD+YqOPJ0nQ5/GThVe2VWrDC60RR7tM+sJ9xqP5zODtdfoRD8bKiNT6P2gv3SU
	 A70QnOIE4NGCRXWLOtqzegKAelBH/NtzLBvYkQUjIKu+z+R5kGtc+zQ8dRoCQ3rewOhk5
	 a7A38hBPAMU7e4mgQPXmdrAmN5WZXlzRdf8yjc7bf1lEOu6uPpOw+te7Co0q0mql5eoZk
	 BxOnhahxHh2jWTEHa66xc/tn1wStxZ4owTK6Cd94HKnANsSEPykrt/JiCg9kOjxUiZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i8xArmtz;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95D6606A33A
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 09:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95D6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i8xArmtz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797242045; x=1828778045;
  h=date:from:to:cc:subject:message-id;
  bh=eYzD+V3yg9RTXIJ6liO1oP06QFS+yy7FhBeeGbDcPjQ=;
  b=i8xArmtzzHQ+9NTA92jSJYCbn99S/s5baAfrTQ+JLJIYUJLOt1flxORS
   hK4cG/aSWI7LkV22Wwy9tBi37DP9/0TKekNcHyceC6xBrX3AOEyGpQNii
   a3Osy6CTvUJlu/LGsrGvMHVsRJWNb2XgaabYWPeQMFhv0t8iEtNvGT8LY
   ZXMhWE5jQsRovfTbAWTF+aJPIM5SyhaNLv7TaO1Yk2DOMrVPQ+FN4I/+Q
   kWBCQWrqf0YjRr8K/imZ9IJuTdGYxbYkwuCo2UvBqY5Rl+IS1MmFJQNpu
   m4O1NgCNaykayVdilrjFU7maKX8Z0ZKqVWkjkmimuEmpu1H2PDNj0OTy0
   w==;
X-CSE-ConnectionGUID: 7Y8UYRygSIGH8BkaDvmteQ==
X-CSE-MsgGUID: 1aQDnUcfRACvXR1DuVG3Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6251977"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6251977"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:54:03 -0800
X-CSE-ConnectionGUID: h7Kolt0gQ9O8ZZ7jIMjM7w==
X-CSE-MsgGUID: 6VHn6qZmToKggdyOxjiYVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="8094782"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 14 Dec 2026 01:54:02 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd2kp-000000002pf-4AEP;
	Mon, 14 Dec 2026 09:53:59 +0000
Date: Mon, 14 Dec 2026 10:53:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 413/433]
 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dtb:
 /soc@0/geniqup@9c0000/i2c@9a0000/fuel-gauge@71: failed to match any schema
 with compatible: ['siliconmitus,sm5714-fuel-gauge']
Message-ID: <20261214104547.vqiGnSK0-lkp@intel.com>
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
TO: Nizat Mikayilli <nacht@dxdmail.cc>
CC: Bjorn Andersson <andersson@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   457855803966543b2fa0d6407e87df50820ec572
commit: 26e3b237e06196ad0b089ffd0c48cf1cba4ce2c8 [413/433] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add battery fuel gauge
:::::: branch date: 6 hours ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214104547.vqiGnSK0-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214104547.vqiGnSK0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214104547.vqiGnSK0-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4289.27-4363.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4384.27-4439.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dtb: /soc@0/geniqup@9c0000/i2c@9a0000/fuel-gauge@71: failed to match any schema with compatible: ['siliconmitus,sm5714-fuel-gauge']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
