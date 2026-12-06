Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556601;
	b=Te9gswcMwpHiGIbyS985ajlA2cVMxoNWDobb+8KzcZoQdQPwXKv2CcqoTu5cf1j4IPln
	 Me43IYEQlo74JPyaXORkgfiK3vDxf+ods7ozWt9zc+8ZrGwgbpf6NZaczii6XGC2Ou47y
	 ylayrZOjq6APBTI/fHD3X4QBkXE1vI021eLavOarBNME6S4TUEh5cmTEXaoP98gFuGaUM
	 msFf4jMUP3eGfqpS5x8fLcV4/5IlYpbCVdsMD2Ml/WGrFtbfJomatyYKBWEfsctEGmXdD
	 yB12kv53EKPRNfaZBG9XWj4HGtUicRx5yMwen4iT9wFWE5gwNeC8WBapKwM++PWZdqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=aQoCsuGygKJqDCDMJWNMrBnaKvlwIt+tYHhi1ynjtOM=;
	b=yydxSO5n2ptmCZuTtY6vLLHZR7AGlkbzQcyUHkkptZ325MNf8SSujC30dKphOQ36JPQQ
	 I21RFarBX1QZ/Z1DuKu67G/A9VC8WCzhNYQqXM40c0rQmqNB+NcvGF6Y+UoUJg2aUoT8u
	 Vmty9hIkfYuzAP4Slos29otnFBuEVhUEwrgGybppZMSHMhH+ZBgIPkCzPIg+IYi86s7yU
	 8L1bQSJx71x4pM2LhbflvDKKX/yoBCBiNAKt2gaXxddHfdirfE4kbA8rERsuwU8iT2JjJ
	 39K35vzGKeoATG0jh6Xgzgiq8B4Sn54enGOB3/dsnp9HTDYyMMn/nxA4KmRb042AWmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vr2PGuJb;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01A0606A688
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01A0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vr2PGuJb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556601; x=1828092601;
  h=date:from:to:cc:subject:message-id;
  bh=aQoCsuGygKJqDCDMJWNMrBnaKvlwIt+tYHhi1ynjtOM=;
  b=Vr2PGuJbBdD2pUMClBcmAbTLu9EUrjR8euVPmcCuPzu1xD+EROLpldq5
   Gl0A7HaepFEGag0XLK+17evsqpU8DVMHz1qQI88fgvEnS8/rM/D+e9GaS
   HW/BdE2vEGhsTS1lGHUzF1yEDBNxhm16WZOm4yEKNwC+GMuCLEHIN/EeH
   RrA4y8ZH659l0IZeGNToIIv/tbRfpHBMxI9IQFR2plCMuPCHed865zfkQ
   46P3AYzKJwYLOtLVgkn87nHnNBLmaBlSxvGnXUc2tqvh8Dk0XRWU8+iA4
   QuJ0YcnFyhTPKPstq4uOEF+V6HwOk5J7X2RH16j5y0WAeJ2ftXIMTfMkJ
   w==;
X-CSE-ConnectionGUID: ZFPXDxHtQhmZcK2WELEgNA==
X-CSE-MsgGUID: IiadtYQcTj6Qu+C8PiItDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455600"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455600"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: XoTgJ6BcTseC/Ggnq4JhDw==
X-CSE-MsgGUID: //4ivx+RSqGuYnpq/Mpf5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693648"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004zH-3Wab;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 163/363]
 arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/clock-controller@15220000:
 failed to match any schema with compatible: ['qcom,glymur-av1ecc']
Message-ID: <20261206064110.YefM1kCF-lkp@intel.com>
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
TO: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
commit: 3b0df46f80ea1ee0111796f6ffc74be3a2873e9f [163/363] arm64: dts: qcom: Add Mahua QCB
:::::: branch date: 83 minutes ago
:::::: commit date: 4 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261206/20261206064110.YefM1kCF-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206064110.YefM1kCF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206064110.YefM1kCF-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
