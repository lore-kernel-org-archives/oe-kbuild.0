Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925158;
	b=g1hKqlcQMsKzZAkHNK+XpYLts9UX5wJ1kW8tbCUBYkLHO+dt7H1mShQ1Bp5CQ8XVFw4Q
	 EDQEbi5AlyTWPQ4pWwaLP1FRMFTzhHaK/J1ZvfL94eKfcgdOoZ/h721yfAGR39JTG6A9q
	 p8KbhEbGefuWyH4J8dTSRK5uxESnkgjWVLAtp0Q3t6om25h+TG+GxizFMybeVhq2VSOmW
	 23UtZiV5DSIRbHkzEf5EqL+UAdTCYii37QiH6vX71pzOBanODAX0+Z+3UaGLSrTRGJ9E6
	 eHp9ZBqFm3G4dXHq7Ij+ZKgOKoNRZTfLnB4HQj8DDLVFIOhWnxCgXR3YIbtj75g+h/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925158;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dvCdgjuWAbn3x8MmHKIvpryksNUh96gdP1RNxIRiYW4=;
	b=acfVToGgHuwkeveMws/TqeJAXQ76J8FstIxNNrpnf2UCu2588DMyrbhag0/UFLwesI0g
	 9H2F3PkGNCP4StJxJAM3dG6Mu4tZUZuiIRsGyQbQQfBi+7vmFu8UZvvls0pW6NDCnMjGx
	 ax/3U0sFE6xdvHU7wCaUg9e43j3A2iVbbWeNiL5IEKseGrZVLWJsRL38ZJo4CNSoj1tT6
	 4jo9+2ZXEghIAUlbHUfKsUXprjtxWF1kDpTj/VoS4nolXlLFAjVispYMCVIKSIMCLWnSS
	 6RZVMY2+Xe70n5Gth1Xv1KwPM3lwc2LYtgleWLcsJSET/yxf/i9cwZNNquohKr+5NqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jZb7b5uZ;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7E1606A6A5
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 17:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7E1606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jZb7b5uZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796925158; x=1828461158;
  h=date:from:to:cc:subject:message-id;
  bh=dvCdgjuWAbn3x8MmHKIvpryksNUh96gdP1RNxIRiYW4=;
  b=jZb7b5uZhNS/K6C/rvxM/1FprklKpg6AzaSK0Lk6edmHLv9Xn/LhbdOs
   r8+uvw6swYfget+GJnyi6AJR5VfZZC5TWjeYYuhB7wO/SOBaCmp65wBsE
   8zDW9z/7NN1jzTrp7B8FgFCObp429SvJtr3Olo+B+3JdbE2pdh0oyTk2o
   6JIiAVsQkl1WDSO2OSQszpIgtJNMyKKRPXUtYO07s7H8i+yaTRFnoaev4
   LFuRUP+uGo5vBNJX+kSUWC6QuWSdtt42XthnfY+txSHqKxOOvv97Y9niz
   D6H82QAzaSsT4z5Js33p3/FENbLQzB4Qu1C5xzb283sYtOdMxjcq+B8+C
   A==;
X-CSE-ConnectionGUID: IhnC9ChUTH2VE77edzT+ZA==
X-CSE-MsgGUID: pIJ3ioEbSsqm3BpCYlpZpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5853560"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5853560"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:52:31 -0800
X-CSE-ConnectionGUID: gMWzeBITTQqaxoMfROpDJg==
X-CSE-MsgGUID: 1154MxFrTOeTuJ+qc1bcpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16185554"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 10 Dec 2026 09:52:30 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbiJf-000000001ar-3Taf;
	Thu, 10 Dec 2026 17:52:27 +0000
Date: Thu, 10 Dec 2026 18:52:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 163/391]
 arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/clock-controller@15220000:
 failed to match any schema with compatible: ['qcom,glymur-av1ecc']
Message-ID: <20261210184738.FBY3oxFd-lkp@intel.com>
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
head:   3992fe79694c1f69e85c1e23d2669824d0b2a9c5
commit: 3b0df46f80ea1ee0111796f6ffc74be3a2873e9f [163/391] arm64: dts: qcom: Add Mahua QCB
:::::: branch date: 23 hours ago
:::::: commit date: 4 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210184738.FBY3oxFd-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210184738.FBY3oxFd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210184738.FBY3oxFd-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
