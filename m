Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799479;
	b=R12FqWGh7GJuHc1x4RtmafWTVhbyCG8PE60GmR/7Y4mFNVA9iYajqTxkMurDPoXFx1xU
	 1jIydod2FGsHdF3BT2S/j72nrkYl85e2ovo7ipoLLMNRGLcQyZEQee2VjenP4eI5lBROT
	 mMHNX40+ibmQCGp+8nogDMmpqoETF2ru1K0Dy13TSd7UYIddPkyH/oaoCuLYBLn6XuY5Z
	 5d4YuCg0dqCSIQK7hJoPUGdMPBoxZP00Xn55C9owMFLOzlBKTkzpFIo0UlFhOpIEAv8PS
	 +09vMpMgcIshq/libRr12HL2NAhqATpO2EoG5YbuTMnWjtjCX/wsFf3IVTvn7mBkCEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799479;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=XpGO+9G/mJIKhrL6LKRPrM6AS5kEevwm4k37adPsKGw=;
	b=oC/41lz6fNgBAkqMTLnfdAa1adDtt/rdBqGX2idbBPC2PDDaloOSE4fMtlzFuOBcpfLh
	 5mATR5PBrK4fNv3hMASxAm/QKGx8VazgZ3ugpib4XzdrZWVn1RDam4twngCv4M9ngyIfm
	 tsODSNTlqt3WzjDiZuPM4Ah/OFKusncnkvfp4+pEbo2bdJBKndw52hQKliEx7ZWERg0Mi
	 BTLO3lhRDQzxQJxyHpx3Na8l5W9v83IgfQ76tfaBgM98kjLj5OsnECVglU/lcRq4dA+BH
	 0vVHPjYE+HzDbdw6PS5VgrVa0MNU3z006oxnt5v8Htpb5LpNQtWkMYvg9wSuu6SkzoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iN3gl5tL;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEAA606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 20:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDEAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iN3gl5tL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797799478; x=1829335478;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=XpGO+9G/mJIKhrL6LKRPrM6AS5kEevwm4k37adPsKGw=;
  b=iN3gl5tLVjbNAgExmansv9Xd6BdNtYGyB1gsgRQgD8WO3UAYWcBd30Ia
   YGKkcbQhol76tQ3Q5rny6gm1s0EsVSfApzY9xXLpsBykbOUhq1v8Bh/uX
   ejaGQ8nlF1fhDsa3C+yTbmUNxcZ69BpdU0IWunJw4cL6z+6ADqbvcGev8
   c0tUcO2jSVwEShgydNVP21P7fKKfbJh/KmpQ3uJL4eIj9+UVxSyboaA1W
   Bi/IFBXm4DhVBlcyB/gtLC0LzCeE8T8lYisDe8fcNc2OswdijUKRoS18c
   uBFLHn+aBP9pURcVYERC+QocxEbl7+OYmLSCd4YV9p4+q3k9YQzFUbcQH
   A==;
X-CSE-ConnectionGUID: SjkfOmsqQNKAJhZllbk5ag==
X-CSE-MsgGUID: aV7iMX7STiKGT2TMSn03jg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6953544"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6953544"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 12:44:37 -0800
X-CSE-ConnectionGUID: xE8+Vs8dRaGwGk//nLoJww==
X-CSE-MsgGUID: 5FPxoWlrRpib4ijIDLpVoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18825368"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 20 Dec 2026 12:44:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfNlh-000000000Cd-1RVJ;
	Sun, 20 Dec 2026 20:44:33 +0000
Date: Sun, 20 Dec 2026 21:44:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: Add YourLand CodeBook
Message-ID: <20261220213455.raEW4RDx-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261217165244.2284702-4-weihong.guan@gmail.com>
References: <20261217165244.2284702-4-weihong.guan@gmail.com>
TO: Weihong Guan <weihong.guan@gmail.com>
TO: Heiko Stuebner <heiko@sntech.de>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: Zhang Yinkui <yinkui.zhang@nanocode.cn>
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-rockchip@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: Weihong Guan <weihong.guan@gmail.com>

Hi Weihong,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b26739a0015c6bf48c488be6965c86b4ae0e95b9]

url:    https://github.com/intel-lab-lkp/linux/commits/Weihong-Guan/dt-bindings-vendor-prefixes-Add-Gedu-Information-Technology/20261217-165242
base:   b26739a0015c6bf48c488be6965c86b4ae0e95b9
patch link:    https://lore.kernel.org/r/20261217165244.2284702-4-weihong.guan%40gmail.com
patch subject: [PATCH v2 3/3] arm64: dts: rockchip: Add YourLand CodeBook
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261220/20261220213455.raEW4RDx-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220213455.raEW4RDx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220213455.raEW4RDx-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: bluetooth (brcm,bcm43752-bt): compatible: 'oneOf' conditional failed, one must be fixed:
   	['brcm,bcm43752-bt', 'brcm,bcm4329-bt'] is too long
   	'brcm,bcm43752-bt' is not one of ['infineon,cyw43439-bt']
   	'brcm,bcm43752-bt' is not one of ['brcm,bcm20702a1', 'brcm,bcm4329-bt', 'brcm,bcm4330-bt', 'brcm,bcm4334-bt', 'brcm,bcm43430a0-bt', 'brcm,bcm43430a1-bt', 'brcm,bcm43438-bt', 'brcm,bcm4345c5', 'brcm,bcm43540-bt', 'brcm,bcm4335a0', 'brcm,bcm4349-bt', 'brcm,bcm4384-bt', 'cypress,cyw4373a0-bt', 'infineon,cyw55572-bt']
   	from schema $id: http://devicetree.org/schemas/net/bluetooth/brcm,bluetooth.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: /serial@feb40000/bluetooth: failed to match any schema with compatible: ['brcm,bcm43752-bt', 'brcm,bcm4329-bt']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
