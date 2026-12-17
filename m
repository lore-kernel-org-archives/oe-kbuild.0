Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492532;
	b=Edp6w6s8UC9zwgQtjdCfqMXprBzJgbKvQZMWniqJjsy80UsbLy6lNOYa03W5Hec4bSVA
	 AEXxAMvq7tPiQnKyCEOzknKTB12PKe+kr2oy/vcVPH17FDY/2VWUp7cPYkcM4VwvUysHg
	 pIdwnwfn1BqxokXe9OjgtXsDqqYNmHxYXBsfS8Vp78kFPrDDfUvP5wbCRTI5/nl7ocejo
	 5znZSVmDQq3I545KbpYsPI+dUbl7tTp9jq625v8rm/NCyhDcPUOicxfwOBkWKEHzjqViF
	 AjEoPTbRPrnM76v9CGSaXjywlNIqoC7zFHar5N5BQjhsI3uYJcKlw8WUhY77K1e9m8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492532;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lxkdN+rGliIoNTpoIn8T0DwEWNx/rR/okSCOOGemKao=;
	b=sstXNjY0C+F/O3/tCAzAw5zsUSW+xJRg9IIpACtKEcqc7GJ37RlDeLMDZAK0xY0p+ajN
	 Zhs9XgLX/6Q0Jf1DtIPIPTAqIIqEi2tBEbB96sxqKwH6KolJb8qz/XervmBLDQIwat+rr
	 I0gB+Igi5JAptlrLSg3kkmP28vZysQqG0j9apQ7UqwTeIcQdioEFrIckISHe9QS4DvZss
	 fuonr5fPhzVOXEV8yXocO+/JPeTTti2uAHg08h+4ELMkU+91WrvLij4Z5FIFGPx5wwMR+
	 BV5rjvYgckkfy1Uzu7a74cCPXdyY/u1NQN1xOBULukfmwR57QmUes7dxND9oCKYl4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nzLm9tBf;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7B8606A31D
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 07:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nzLm9tBf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797492531; x=1829028531;
  h=date:from:to:cc:subject:message-id;
  bh=lxkdN+rGliIoNTpoIn8T0DwEWNx/rR/okSCOOGemKao=;
  b=nzLm9tBf7Z2mtu3ZnOcc7DVLJkA/b71bVCt213JkzcemvgdP5T2J7fmp
   YuVrHVGBTVoVBn28y6giN8Bv4GbmCgtu/939mi7ZwzbF4EvbPNbN5Kl9B
   rEbS3z0phyuQIbr10siaY9ctRT+k4KTiIQLLTyAX/cuJsl1j+lQcc2Kvt
   aU7TbdbfNR2fW5192Ua7lOSO06ZHFAI64sWXP3agZ/Vwu3S+3p1/Lia4l
   RGLSxspanChHD0GjN6GFQPIrVC5KRvsbdGhaqrz7pq5TJ41ZEluqoTnvM
   UwKZMYJIANjQqMud77CNfPfpeZtK7oGfdg5y2b6oAFkoEPTheYxZy/4rY
   g==;
X-CSE-ConnectionGUID: JN22AyRsTbypSYkx8D3qyg==
X-CSE-MsgGUID: 2Sqgr/NCQ9ySql3/ig6fMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6631227"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6631227"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 23:28:50 -0800
X-CSE-ConnectionGUID: 4Mqnzoe9Rgq9LH7Y3frojQ==
X-CSE-MsgGUID: KI+qaetZTdmiR7VYfDaE4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17692728"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 16 Dec 2026 23:28:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe5ux-0000000045B-2Jai;
	Thu, 17 Dec 2026 07:28:47 +0000
Date: Thu, 17 Dec 2026 08:27:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [soc:mmind/rockchip-dt64 99/138]
 arch/arm64/boot/dts/rockchip/rk3568-photonicat.dtb: phy@fe840000
 (rockchip,rk3568-naneng-combphy): 'rockchip,sgmii-mac-sel' does not match any
 of the regexes: '^pinctrl-[0-9]+$'
Message-ID: <20261217082045.takFRPra-lkp@intel.com>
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
CC: arm@kernel.org
TO: Coia Prant <coiaprant@gmail.com>
CC: Heiko Stuebner <heiko@sntech.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git mmind/rockchip-dt64
head:   3130811628a9e030116ea98c9802da48f3a0ba19
commit: e977e7f4647222de3c528b9a5abd86d74e53bfe4 [99/138] arm64: dts: rockchip: enable SGMII LAN port on rk3568-photonicat
:::::: branch date: 8 days ago
:::::: commit date: 9 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261217/20261217082045.takFRPra-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217082045.takFRPra-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217082045.takFRPra-lkp@intel.com/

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
