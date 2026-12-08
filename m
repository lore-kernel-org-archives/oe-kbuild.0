Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718737;
	b=I81/rHZbmZeodePM0NPAVZeaQKwWfFRLbwubT9B55+WtVNA4iCb7n7MAHgLyFdaTfIi2
	 /C5sXU1rBBbDQG3swsVK+xoNXV1kE38HDhQMOhL162CHC8pXBs04HBSWY02dLmd1F/J2e
	 +FpHijqVi62Kx8yRcNqlxaxeD6eVzibaRO8G7GbRQhVbQGfBNhIFkpK5Z1Rhjv1UtkmcN
	 ZhFhR1YjEnqR9v7qYSpBh9UmRn9UXmQUPR0o8VFDCALoEmlrZRaJxjt36n5rszpFZyrxV
	 LPSEnA4eIEmP+V7lh1TRNkkUWLLOrwyB+45f8qX4BLOU9aLwYSXhkojEXS9iMTSEutg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718737;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=T+lCDxViY4mhyrrzyttISW5BpWDyJqXf79qRRegUSws=;
	b=tdze3iBB7oi0ar5pUQatteehkiaYUeRwsIO4cBevukhYVjnD8MDYWO+zBl2r/P6zWHuI
	 YDQbIFBbePhaIsASZGd6VgnNFvq2wA3mwRSUkuvxvs13J0FyPJYGV6Ro13JsAxu1WxegI
	 QFHNQ3MmH7pvXtk2fjtBdyOReEcP2DchyJ78wdWPRUem2GyTarBiPDP3N4DqqpnarLqVn
	 i6GdiQjpJtkCiwQjqqsPKghw3rlmLc0jGUbxN3d81ojyB73ZRAyUyB7FWOZLqBWFJZhSt
	 M9WkzCsRVqCstDGGJ5FA8k9g3OkhkkPiMh+2fXqjNW3xDoXM9wWbRMzBNaKFX2iWRqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AqlILT+r;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6658F606A6A1
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 08:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6658F606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AqlILT+r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796718738; x=1828254738;
  h=date:from:to:cc:subject:message-id;
  bh=T+lCDxViY4mhyrrzyttISW5BpWDyJqXf79qRRegUSws=;
  b=AqlILT+rI6cAWxIAoEsDk1QR6Dj0ZMm7ODjTGMtu1sWEbeS0V2JGT8pF
   OlnL+ogOT1f6ozRWVmHQpMdBMj9/ajhbK8MdwMs1b9bCpNUzMZ1xMvb9f
   MSsVz7DG6/3Cd0CUs+rftnHy9O1LWdKmW+/GqvJ3dm/WZ2BRB0Q/pBa/8
   amQQUXr6es2P3MG0cWorM4GXutbKPl1eEnEk7GOAkZ60fMCuR3lmGNj+P
   MhlaBxp3Fw6bVA3NgowXJBW1pa13sOJnf5ZLULYOx4tVyZ71VHNCKxeAp
   ZxWLsEX7w1kTzFWKMBRsfKwuCWUaz+/VEVxmejqgC3ITCpx+7gF0F65aw
   g==;
X-CSE-ConnectionGUID: j+lL3WXgT9iBg5zO28WFRw==
X-CSE-MsgGUID: Z6/czr9cTPGs4jEA9Zd7pQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5698862"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5698862"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:32:17 -0800
X-CSE-ConnectionGUID: k0afXGI0QGqiPheyA2dCsA==
X-CSE-MsgGUID: Ew1C1njBQ4uswar2233BjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15218262"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 08 Dec 2026 00:32:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaqcQ-000000005pI-0TeR;
	Tue, 08 Dec 2026 08:32:14 +0000
Date: Tue, 08 Dec 2026 09:31:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 195/386]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any
 schema with compatible: ['asus,zenbook-a14-ux3407na-ec']
Message-ID: <20261208092316.yay4KBpS-lkp@intel.com>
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
head:   6c353dcfe604092f223c2b4f133925a1c4a9d07b
commit: 2622886dcb5fcc519cd8e697e35c476c1b46392f [195/386] arm64: dts: qcom: glymur-zenbook-a14: Add Embedded Controller
:::::: branch date: 9 hours ago
:::::: commit date: 3 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261208/20261208092316.yay4KBpS-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208092316.yay4KBpS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208092316.yay4KBpS-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any schema with compatible: ['asus,zenbook-a14-ux3407na-ec']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
