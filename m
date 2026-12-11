Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002691;
	b=luXkc/G5NYeYtPItvFBrvD9Ymd+wDrcj2nw4Wmi9B3M20qPQj7r0/xqx6thAp3Tv6f7P
	 3nxjsx7p7ZbaWz6fD+QLLP/iklcdikvUsLTD+3+6iDthgK/ONtllAFTSrQIAcsMr/rycT
	 Xx90HOe97PmdXL017tOh1Zv+s7Mk8XKFOrdBWByftBBFewz7dIAT4VYyMs+L1AKIP0Flz
	 5gF7NXTdgYeq+pwSkeLS7XJNN4V1Q9rupMck4pqfgMB9/ojfqvJHPenY5gmy7WnGy1wLN
	 Th7cTZluK+82BcVWGDbSRtXFOTZj18cEpbbkW/MdydNNNcSNZ2NLqZ/b0Dsf+rG7wdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002691;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=iRezKHMfmemdRCWxSft8sxo5wqeCtZsMf8x3GSz5M5M=;
	b=aja9WnDF8eYA/I82KQ4SLUOExSrRF7RO6FPks7DeWoriSPayTLRCcscQAqlPijFcldMh
	 CIYenAV6vWc80YMJWH08SnBKgyGNTyk+xarbEsInDTR3HsYW+YusxPHaE7qIgonlTX36W
	 6lJtd/pbKyNN/KYsT1q8Wea0+VMrliTh7WtIBfFbVtBRStjHvrrN3g3m2JqPEo8IqjwGF
	 glhgsj9DcE1+nm0MSC+leh8+U3S82CA6sitjAraptS6y5bfIwKyeiLkprGKzusK/RTv7R
	 mcgtiyeXnaXu1plUugTuzFPuRlgrHolxv8jfhe4aw4DL5yjEHFvCRKewnhsb+FU3w9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JevLFaaw;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE90606A335
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 15:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE90606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JevLFaaw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797002689; x=1828538689;
  h=date:from:to:cc:subject:message-id;
  bh=iRezKHMfmemdRCWxSft8sxo5wqeCtZsMf8x3GSz5M5M=;
  b=JevLFaawE54CMbb6Ei5DOrC+8HiF25Q2HWNueDfvCjh/tPgpN7RxvL4l
   Oi69cbROScxGqgI3xp0m+FlV0zS00UIEzqgG60goCKj+kUb5UcaQKVWXS
   mNVYYagFg0HJQVkyyGQVTEBcIHiLGHAHCJhDRbg/LKpEEGAKSnKJ7PkLR
   joysjbKn7COSgrNa3MX/bL76EHWcOKHhpE5sbj4dwojkZCaMGWEnD5k91
   T8hNLPthjRLYsla07wJfoc+lEWy6pgJWULhJm1mUPPT/jz8WnD1qNrD9a
   sclKneI/7kljd/B8zJGrsET/0ebm3J6hm7OxASh27GetbDBMO1gftEk5X
   A==;
X-CSE-ConnectionGUID: A1ChHYL+RfWavCoosXkvzA==
X-CSE-MsgGUID: IJdYJZbrRSSVs0edvBKgxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6043756"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6043756"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:24:41 -0800
X-CSE-ConnectionGUID: PAG5EtnnRLaUIVNvEJt3JA==
X-CSE-MsgGUID: GsPXYE0eTlW4ysJKLeMFSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16058499"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 11 Dec 2026 07:21:17 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc2Qt-000000001vT-0oui;
	Fri, 11 Dec 2026 15:21:15 +0000
Date: Fri, 11 Dec 2026 16:20:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 163/392]
 arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/clock-controller@15220000:
 failed to match any schema with compatible: ['qcom,glymur-av1ecc']
Message-ID: <20261211161711.7poGUmng-lkp@intel.com>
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
head:   f7d8239eb155e913506043f3bc2113e0939a4855
commit: 3b0df46f80ea1ee0111796f6ffc74be3a2873e9f [163/392] arm64: dts: qcom: Add Mahua QCB
:::::: branch date: 78 minutes ago
:::::: commit date: 5 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261211/20261211161711.7poGUmng-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211161711.7poGUmng-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211161711.7poGUmng-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
