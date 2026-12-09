Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813030;
	b=NtyQ74zBRpsyb0LTFqIWu/0ldauR8PJXmWmP+3JizccEKNzekjPFkxpwdYa/P5rDlsU4
	 EWh84jmhFXvsF8OZxS8TBWabgHAcOt/FdtnZVdHxy3aBoS8nF3TENsrpvy6c1yJWU4lKM
	 Ou56u4vSgM3deCab8XiYfs/88lj/3iJR9YWTSSlKvJgXhYCX5LeEvPI197ln77uLZra2S
	 2p3vuM9D9uWie6wW/HKTsPLdB/cDGMvv2JODEIitRmum0X5lDYMsX4pw+YNAKsZTsahi9
	 NzpeZnl1DpcouUhiHhcRW+XRRnJlU3J6BgxWIClGMRMkVnMXfOceZJNtBpnXCnhfmsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813030;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fas12yLLVA835I1eF8+d700xYvd8R/4mja3FIzlmD3w=;
	b=lDgrOV6hYelzJ5cOKhhR1NcWtRJmruVWLIr3v+DEsP/aotFBJqpN6TKp52vMtcs5on/d
	 EI6gfnwyDnMv2J7Dk6du6CPRQxmFp5dEk12/qwpFwneiJ9KZ/TRoZlh23rubL6mD39PYC
	 n9TD6+dE6rZ0ejbwrM/RV6baQAuUNimLyc1+NptHcllEyBgU/taW4Z7gtR3kszPQYpC6V
	 BpPfFhkkHabFiWffmAeXq50s/+pNygjJubUCP/L3JL6j6MNVWNGcDxR/TkpZplSKzF62a
	 SedpmcEbA2+eLUVO4c0i/UhFxCkB4ckR/8aztMljP0FDVpxuGxfi7s+grhAcv73gWZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=czBP0NNS;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC82A606A31D
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 10:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC82A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=czBP0NNS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796813030; x=1828349030;
  h=date:from:to:cc:subject:message-id;
  bh=fas12yLLVA835I1eF8+d700xYvd8R/4mja3FIzlmD3w=;
  b=czBP0NNS+no+IL2zPSljeD17tER8awZ3pyB9vj3C6sKJWqfbCNyHOVVx
   vm+YGUUibwC2ptsIp5ScO8xXWYWPLKnxgvs6SX4/CIVMFJegQAhRkUgiy
   zb/hjs6EmHEZQS4Op95zA9LPXPhblJBF6RwKNSKmOpmiTHr3aHLMSg4k6
   /kcT9L7BN7NiefXANidb7Zkr/x9Bv3lv88WyDHjakZyxS51YZRRBpeI7n
   fq1ALs+/zyMwEwo3paFpEGbRRR0H9e9AriTkVvZdWBaOelzVh8K9GUkV6
   rlpAG/DUJdJYNF04ZCDQWbgCwMs8NwNDWFwWpADucqHRfpnKAES19x9zX
   Q==;
X-CSE-ConnectionGUID: H/yPQLikQk2mTel1e4Ae8g==
X-CSE-MsgGUID: CdEhdnBSQQyhVq/RGt2sTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5645827"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5645827"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:43:49 -0800
X-CSE-ConnectionGUID: kCrfkAT1RFKqbBW151+Y0g==
X-CSE-MsgGUID: 0BwCnTbYQXGKXEZrclbIfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16976999"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 09 Dec 2026 02:43:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbF9G-000000001FK-1m9b;
	Wed, 09 Dec 2026 10:43:46 +0000
Date: Wed, 09 Dec 2026 11:43:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [rockchip:v7.5-armsoc/dts64 131/138]
 arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-plus.dtb: vop@fdd90000
 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the
 regexes: '^pinctrl-[0-9]+$'
Message-ID: <20261209114258.5dccjuvz-lkp@intel.com>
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
TO: Diederik de Haas <diederik@cknow-tech.com>
CC: Heiko Stuebner <heiko@sntech.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git v7.5-armsoc/dts64
head:   3130811628a9e030116ea98c9802da48f3a0ba19
commit: bd0f93580d52299aea79df31ecafd4e5b2f8e79b [131/138] arm64: dts: rockchip: Add support for FriendlyElec NanoPC-T6 Plus
:::::: branch date: 13 hours ago
:::::: commit date: 21 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261209/20261209114258.5dccjuvz-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209114258.5dccjuvz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209114258.5dccjuvz-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-plus.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-plus.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-plus.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-plus.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
