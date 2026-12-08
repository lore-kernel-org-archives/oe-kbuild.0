Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772072;
	b=sXnYQTLR9gwJaFAKUiZLzhB07m/TwczZHvMf7RH/HOD+fn23WZlWHxHrooIFUc8BN3iZ
	 CLLdiC+WnbUdftVobL9K0otcWxXzWd7N3jvuVhVBGvP7ASabRNiwhvbd+Be18KaPrNBCs
	 RNkr2OfvLCxAX9/dZJhhnJKnm1obeCR8gneuzJOyFnjE10obNMO6Dd+n/jZQQiBNVhUpT
	 MT/z3i9VZNfS0tCtVNCaM7JXseoY7i/lRHUo12b/aiEU3Rcj/hFtVoa94aLDYoAk4hV5c
	 VARyz5AbZDTAoRIvpuvTWduBZsfAuim10ms2Oc1rKUWXfGgF0KAJCcN9Wa3n7jXPDyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772072;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uN5zbFALFuF/9bmD4MoVReU8Hw8SUGlb8DhUkHd7kqA=;
	b=zduvbnodW8qY3S0BqF6bmlp6ulx0wRUdKDjGleZUE2ow2DUfohPsUGsW9AI6Lc3TP619
	 KDtx/5lB8SGgwAr0eOkkRsx3WkFyivxmkFUb308HcxeqzwpYxLwkI4hggXRJPy0PXlb64
	 c4IMTDizHlz3aoc3dJAXW7XM9wKSY1RdpMIhdt7NLpRmwd3GS0Wy4o9WrOtAw1vSBRzar
	 fDc+901Y3cz5bl6ovcPcfOsL6OpVjtXEQOzUlM43aQ6DER9zE0OUBTzHxCTzO03q/afnB
	 oL4N8ZcBnIgSm0fpyN8JjSO9w1Up0j1Vs0A6Vsl7MUuc63XmczxA/7GW3ejSXcfwJvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gVRi0wpd;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84943606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 23:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84943606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gVRi0wpd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796772073; x=1828308073;
  h=date:from:to:cc:subject:message-id;
  bh=rmxNkCbU21I1fTQ5x4wmyk2U03TkepqOtjTXDhieUBA=;
  b=gVRi0wpd8z9NYSZasOkF1BUr4I1Q3M7fYTQcc63uIT7td+fgS4ET2QNT
   IY/pqI/GhNLUJDRUK5+BImruP2i2W2EgDaseryE7qD+H4JQP2hysmP3mA
   xACcAKNXaJQG1uT9fY+pnV1W/bPlAgzOXW+YM29hUigW8b+kesI0TWs97
   D2Yd9sqRS2Rp395bAeFE/o45HBgisv/5QEx8RegdjGZd80uI0I9GiDbED
   rpICs4ARHRNUzWnbXA2Pl9RtO76xdiZD5u6SZNNSWbjPuuqGyLAxPaYWY
   Bnzh1FuwlnBqjNimQeAV8faCjrk9RQY9PY5hQLCARzx1I14Z2EV2P7FxW
   g==;
X-CSE-ConnectionGUID: JYEsXsSpSHili9iNdgu4Vg==
X-CSE-MsgGUID: N3PMmW5jR0ezH/WOPAh6cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="486468"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="486468"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:21:12 -0800
X-CSE-ConnectionGUID: xxUCKlPlT2Gbic1OTPrwWQ==
X-CSE-MsgGUID: csSSU5v7Tp6VXpOAryR5lA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="17085779"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 08 Dec 2026 15:21:09 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb4Ud-000000000qL-10BY;
	Tue, 08 Dec 2026 23:21:07 +0000
Date: Wed, 09 Dec 2026 00:20:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [rockchip:v7.5-armsoc/dts64 99/138]
 arch/arm64/boot/dts/rockchip/rk3568-photonicat.dtb: phy@fe840000
 (rockchip,rk3568-naneng-combphy): 'rockchip,sgmii-mac-sel' does not match any
 of the regexes: '^pinctrl-[0-9]+$'
Message-ID: <20261209001838.sLmw5N8s-lkp@intel.com>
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
TO: Coia Prant <coiaprant@gmail.com>
CC: Heiko Stuebner <heiko@sntech.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git v7.5-armsoc/dts64
head:   3130811628a9e030116ea98c9802da48f3a0ba19
commit: e977e7f4647222de3c528b9a5abd86d74e53bfe4 [99/138] arm64: dts: rockchip: enable SGMII LAN port on rk3568-photonicat
:::::: branch date: 2 hours ago
:::::: commit date: 25 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261209/20261209001838.sLmw5N8s-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209001838.sLmw5N8s-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209001838.sLmw5N8s-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/rockchip/rk3568-photonicat.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
   arch/arm64/boot/dts/rockchip/rk3568-photonicat.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
   arch/arm64/boot/dts/rockchip/rk3568-photonicat.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
>> arch/arm64/boot/dts/rockchip/rk3568-photonicat.dtb: phy@fe840000 (rockchip,rk3568-naneng-combphy): 'rockchip,sgmii-mac-sel' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/phy-rockchip-naneng-combphy.yaml
>> arch/arm64/boot/dts/rockchip/rk3568-photonicat.dtb: phy@fe840000 (rockchip,rk3568-naneng-combphy): rockchip,sgmii-mac-sel: b'\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
