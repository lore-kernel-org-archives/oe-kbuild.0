Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784932;
	b=vf6brpcHFAhaMLs6pgxQSmAwvU70ciYILCgoXNWw56QEimnA0pZzBTqNz8f4G1tfquBk
	 mWIePw5S0kmp21bfYjkHs9XfH3+bZXj0xeLrsdRzZsnWUFW5eFhhwBRvzCNtPX2s1kAi7
	 U6nloCEhLlEjHTLpQ6p1bljLdCednN03xZM6wKJl/z+NLNfrSeaUMkfZCztjFZ+pYweSA
	 jCH8UlK3Jp/k8uCRmmAZI11B9zQ55D3gv7u1XOLWcBBEDKRmr0j6getW12JAKW1EQ3rK1
	 u5ohSPC9y3Qb5QO40U/48tcoDWacZFbKTVFlJHuNN7vHTgev8KhEiq8HOyYHKLL604A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784932;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ByFMDKn/aN6XuS1xyPVR5LX7Gs5WD4iDEKWIF1mC1eo=;
	b=ebc8DwW12TErvpTmG3k7/B7Jqkue88gsCLP78ySHh+S0Rr0t/PFtLSEpILRi79ALbNXT
	 bS9UPRuw8Vz59licR0vkm3KCdo36vJ3TNbxYsjzQwEgrlNL8kaZph2JmuMRaccWTQAIzy
	 dGu2HCaZ8ekTr6HJ6lYg5Xh+d/UnAk6JqvCPqLELfHJNJqGRSUNM44oZWL2aehLLSVB98
	 6XatpvDDMC5QnACnUWnGKiDGmistQHK+ZV4xmrPvVSy0+iiIYYscmwPmVcmPPgdm0E1KU
	 MdfepTVbd7++Ci0+k022wR7fYyCVsUE3inJKzI31M3h1mzznHHdl5YHfmxtaTQTx1Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NYeTOHYV;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D89606A320
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 02:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D89606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NYeTOHYV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796784934; x=1828320934;
  h=date:from:to:cc:subject:message-id;
  bh=ByFMDKn/aN6XuS1xyPVR5LX7Gs5WD4iDEKWIF1mC1eo=;
  b=NYeTOHYVQx5fnGfcFKtFm1N8sEaeDeVxvrpT5knBrqS5UuOpCOWpVukK
   hdx0q+ackcDigxl/33l4T71fno/7HVIc3WbrdxTj9yHeBWRIGrBlX0YuL
   kE3pMgcg0OD5+hb6CbJSEdQU8VvGrsS6+QJ6Y8675TTCoq8tVaOaLEax8
   FxbeemBJ8pblwbeA+QwboULfNO0V70xW0ZY7h+IK/eN0o7Y3SA/evy2NN
   2f0RG4FL93zqc0Tx/gUuaFlGBjX+bEURX7Vlv2xCRUXm/V8iptEEn/ja5
   76OwWF/zAJkZOCJuWlgE5n3EsQdx5+29mheV+StGCo8A2t9oqJPmAVb53
   Q==;
X-CSE-ConnectionGUID: 9OwQG7oLTCC+ajmKJLUjYw==
X-CSE-MsgGUID: kFUZkTHaT3SEP/pWKnGTBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5634311"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5634311"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 18:55:34 -0800
X-CSE-ConnectionGUID: 0K4iLe84SgePHZgMtKPN+w==
X-CSE-MsgGUID: sBUggx+wTdqf4s5G2VAWxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15267991"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 08 Dec 2026 18:55:31 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb7q4-0000000019T-28cD;
	Wed, 09 Dec 2026 02:55:28 +0000
Date: Wed, 09 Dec 2026 03:55:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [rockchip:v7.5-armsoc/dts64 128/138]
 arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb:
 /soc/i2c@2ac90000/fuel-gauge@64: failed to match any schema with compatible:
 ['cellwise,cw2217']
Message-ID: <20261209035146.LLybDJJ9-lkp@intel.com>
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
CC: linux-arm-kernel@lists.infradead.org
CC: linux-rockchip@lists.infradead.org
TO: Chris Morgan <macromorgan@hotmail.com>
CC: Heiko Stuebner <heiko@sntech.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git v7.5-armsoc/dts64
head:   3130811628a9e030116ea98c9802da48f3a0ba19
commit: 89e4c72e8bb2074b71d030320aeb9c24705453b3 [128/138] arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro
:::::: branch date: 5 hours ago
:::::: commit date: 15 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261209/20261209035146.LLybDJJ9-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209035146.LLybDJJ9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209035146.LLybDJJ9-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: /soc/dfi@2a000000: failed to match any schema with compatible: ['rockchip,rk3576-dfi']
>> arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dtb: /soc/i2c@2ac90000/fuel-gauge@64: failed to match any schema with compatible: ['cellwise,cw2217']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
