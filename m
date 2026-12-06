Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556598;
	b=tcIo8V2Oi0YxwpWxShrY4zlh4WrMIcPiKb3pklshSaTgmdzyp4IBeVqZRzzNWmXDaVhG
	 GH9Q+DS4dPnj7TWSLJQP2Ut+xMUFV2dLCQeI4OWGXwijjEZjCCf7JOghRzh1qjxmRKgP4
	 IpWWy6kpRAhOFoqWaXJl3WAQoItgdpwGm25DdZVBZa9+g9etf7AjqY6xuNx7W6pqmUFAc
	 HUaVj8wYoIMUJOhkIsIzYXyPD8eLcUTPai1Btu31wAhyASwPPXB7+n1RpGGBY7idBtlbE
	 hh594gqgeiFP3JFbeMe/lnXeyZ34Veaj9Mn5dIltGBR04pqhOuNfThi0TPK5oatclkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=W/U3GfWc+EUgou35pvdam6zyPIkdQnIK8gz9eru+lbQ=;
	b=f7BSG1lvD3e9jLlpxZJa7IRh5/2ssiuRHc15dpzkOajitR4c3xWKKZWRRrst/A+jbDJx
	 eQWKfqvFvNhTZ2H6SVXPKFxK3NDqyGGhwJpXdz/6WnERUdZgntk8EZ4rk6D3VsSVP2cSn
	 /bUXAXg9YG/ySfStc2jx0JDf8j1sQjaNair3DMyujaAuCIHzACbFUlcHikL7DKxjz5+Bo
	 BRVREW373sR2PMr5wsx1TBRTg0HwctugKtaOUHliux+tyUynX5F6ac838DQCfTBkUuNF1
	 afTG7PtFyWYaV1cnUH4BIqhqeVHWY3/v1twErOP9jeuU2RgPRdRCU32yFSnR9UC51aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hWKLCOVE;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5D8606A330
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5D8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hWKLCOVE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556598; x=1828092598;
  h=date:from:to:cc:subject:message-id;
  bh=W/U3GfWc+EUgou35pvdam6zyPIkdQnIK8gz9eru+lbQ=;
  b=hWKLCOVEgomGFYPetLFCgP0CJYUngeEXZWu0VJwZavZ5BcGDXDT3u5DZ
   r7vE8P7MGBTTX/zdgzBUtrgMjPx8eooprJUr6BEx0bOhil5/0d844NaJr
   eL71mXF/jyBojlvD7DNoJpP53D5GMyUqL4OAf0GaQsZkhDYPBFF7BZ+hs
   mJksP3ZOvqyDJIwJkZBuTMNxQVSv97yIrCdcS6whGR7exmuO4JZhUJBJ+
   EqiykkllmGBnxQiwqIhXSdG5AA2bJjxBXNtUGpa6CXfJamPCTXPJjY7A3
   TCQ6AkC1Ypw4f4vzFbTiuZqoJpQw1aT98dDdP9a0k9xnDbI5KUKhttKmv
   A==;
X-CSE-ConnectionGUID: 2NNGtt22QTKFL97uqYCO4Q==
X-CSE-MsgGUID: FzibD9bvTIKCIoNvMjxdPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393352"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393352"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: AnU1iCrITB6oAInTO4RX1Q==
X-CSE-MsgGUID: cyR/d+xRTJ2tC1z8VSV4Rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14266600"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004zO-3huR;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 194/363]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb:
 /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any
 schema with compatible: ['asus,zenbook-a16-ux3607oa-ec']
Message-ID: <20261206054932.NC12WqAR-lkp@intel.com>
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
head:   286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
commit: 9947a8980a94319aa4546407b656eb588c9dfcd5 [194/363] arm64: dts: qcom: glymur-zenbook-a16: Add Embedded Controller
:::::: branch date: 30 hours ago
:::::: commit date: 3 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261206/20261206054932.NC12WqAR-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206054932.NC12WqAR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206054932.NC12WqAR-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any schema with compatible: ['asus,zenbook-a16-ux3607oa-ec']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
