Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050702;
	b=XqH7O995dOw47b8JcOtZiLykY2o3fgeAYeQQ8luYwFm1/g38ci8KxyBm47uKbr5fi8YJ
	 GJI79r4ZeDnS5m8sAsG6+6XEebtHaIyxcoeXAG9YzaICxBTLUyTchsFh0MGta2RChTh6F
	 mr0GJaGVom9dZirtfwUz3CNI2DiVxCm0uLnefUrdPd/XKxEqsTsxLYw6YcMkUlyYH++eM
	 oh0Zey8yE98DxaEAbg6cYMYrEmjELI3Zl84XEuLsO2w3XC7j1W2HCLQPjujvvCJuYkKVG
	 vWPoWYEWAxuBXTzB5imXOFqX6M204hDC82TWJ0TMciEVfasVJOBDQz2x2PqlZstE2/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050702;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=OG/JdT+BD0ojKoiljV+XUnXaw1kM5LVdpRmQl2wtKYo=;
	b=DA0cdZuzx8XIycqMj9+R/VxbMPSO8rZOmb3ktic/G7lXcH+Z0SCxoctY27PLUdNhjVeF
	 LpV+DEWy0bKqUIRf19NhfNuLqv+PXd8msC+S/hnYRSTL9elTqFtJQ6rh2VSICyYjZ0UJ0
	 wwf5/JMdvAcnbxVJtaBU/IhVf3E4NAO+/mw9FRppyPHWVO2r2jSJVTiCKOLmXFYg/Q15e
	 oqJU9sCXoIf+bnBdZcFn5yU1cQAQpQv+R9Tln+0drjY/6P+TEXYPEvoWmgk6cIFTFSWkP
	 8wHdHDNODxenLP9N32l5N8DENUZ/FzWA7OB8LKGXmq1+BKzf/gL1QNY7GLp+Q7HB5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H9H8IIcM;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0279606A31A
	for <oe-kbuild@lists.linux.dev>; Wed, 23 Dec 2026 18:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0279606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H9H8IIcM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798050702; x=1829586702;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=OG/JdT+BD0ojKoiljV+XUnXaw1kM5LVdpRmQl2wtKYo=;
  b=H9H8IIcMKBswNsEIgUZohI9UAo/8+Tbfl95Zw8U+JU4kHq4YMvhi5i6G
   zj9Rid+XXs3v10+CEIEtSU8uOwHwtHOiag/XtS6BLfdcu1F7mRrp9D6wB
   0g+3+4vvXRmn3UwXY/Gl7DiL4igq2tyYvBzhmNoRYfzLIZ+Ad03WSCpKB
   aiLqLOMYgD/YT+9ntYz5rSNf50jNrk+AM6erm+Q8nZUjcDQOg1Lo0Gf9c
   m4kD/N+GEljsrhYgTpnn5kzrwQrt3wDntZ8xEyhhNDKTB9jqF3EOw/OuM
   KuQyerXH94B2onxwzKVIahHucPT0hwxLauU4aUT5dU0P3B1MadIpxnXGY
   g==;
X-CSE-ConnectionGUID: d0I5tAZNRLOcyTDisjoaJg==
X-CSE-MsgGUID: aXOY8+ExS/yhZZH0/jBw7A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7099344"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7099344"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 10:31:40 -0800
X-CSE-ConnectionGUID: Xuk8FnCwRFmX94vzjWP98g==
X-CSE-MsgGUID: HXrjAEYjR16vEGI1B1VuMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="16185798"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 10:31:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgR7d-000000001QR-1Tba;
	Wed, 23 Dec 2026 18:31:33 +0000
Date: Wed, 23 Dec 2026 19:30:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/2] arm64: dts: renesas: r9a09g056: Add IVC and ISP nodes
Message-ID: <20261223192139.VpiWZegf-lkp@intel.com>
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
In-Reply-To: <20261216195910.3028043-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261216195910.3028043-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
TO: Prabhakar <prabhakar.csengg@gmail.com>
TO: Geert Uytterhoeven <geert+renesas@glider.be>
TO: Magnus Damm <magnus.damm@gmail.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: linux-renesas-soc@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: Prabhakar <prabhakar.csengg+renesas@gmail.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>
CC: Fabrizio Castro <fabrizio.castro.jz@renesas.com>
CC: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi Prabhakar,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linux-review/Prabhakar/dt-bindings-media-renesas-r9a09g057-ivc-Add-RZ-V2N-support/20261216-194727]

url:    https://github.com/intel-lab-lkp/linux/commits/Prabhakar/arm64-dts-renesas-r9a09g056-Add-IVC-and-ISP-nodes/20261216-195909
base:   https://github.com/intel-lab-lkp/linux Prabhakar/dt-bindings-media-renesas-r9a09g057-ivc-Add-RZ-V2N-support/20261216-194727
patch link:    https://lore.kernel.org/r/20261216195910.3028043-2-prabhakar.mahadev-lad.rj%40bp.renesas.com
patch subject: [PATCH 1/2] arm64: dts: renesas: r9a09g056: Add IVC and ISP nodes
:::::: branch date: 7 days ago
:::::: commit date: 7 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261223/20261223192139.VpiWZegf-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223192139.VpiWZegf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261223192139.VpiWZegf-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
