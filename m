Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385350;
	b=lT3H7ohFfn2vdUDlmoMN3C/RDlHmauBtgUS6lq3maqHFM70ZY9n5m/EDT5u3dFbvZpi6
	 5L6KdTPFrKYH2wwqSY/pHee1NUWl88HxpqcENH9cMXfxCaHivHiadfmND5lIEhPORNUdH
	 QlRUkQj0UnDF4OVrl/2mwXI7VClz1TFJCRPe70NgkkadAC4uuOt3TDDGbkUgNXwq67RkM
	 hNXJ1+nhdbY6LZZ5ZprEVKEiENrHgQr2k+5cYJ282kFUj+ygFMPKBn63V/PwNDcXjuCss
	 Q96LuOIOJq2X/MHx2TiIu1dThSnsK0sqU0Oyu77EvksQF9yRRzYxEU5z/Fq2MCF7NmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385350;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1gWYKdWvDsuxzuybwisijQ1ga+2HJd5nOk0kGbcCawg=;
	b=yoR19UVqbcKOT3uQCqmACDJV07R4zd2ZSujt/QCiRLP3Aisj/rb+lRScnqnSX0HL1+9r
	 ihCo2YWgUE4H4H89VRtQWMXW/z3HG2C55aGv4jr8jUktyhMaus6dltmqRTXxvydLOrvpT
	 oBalBerkDdij/dDG0gQeophORx+2H9/r27sO/oA4XeXArSRlItVi9R06lGL/4UlA+Xpja
	 qammyIZ8RnJ14Q2YsZQno4FpHA68IizmdtYu1FSpQDRRh4iuqcmiMWl+YYtdL2282sKRA
	 vHQgLrZu6em0qCbY1e8y0jg3H9BNYDjfFL713rXAeh5FUlw0FnevYERAg3glOS54MCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="a7knB/jl";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91F8606A32F
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 01:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91F8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a7knB/jl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797385348; x=1828921348;
  h=date:from:to:cc:subject:message-id;
  bh=1gWYKdWvDsuxzuybwisijQ1ga+2HJd5nOk0kGbcCawg=;
  b=a7knB/jlWEB978KmYA3I/w5OJJzArA4ifg5Bk7kMyb3pGRZXZ847YMZz
   Dt7tGR2XjbBmQbWWna2bbpkp6WYIJ5g0zyYvuSELUyXTAO2PoWeWumjpl
   /mxw0arYHkyZUaDlz+0HgDrXkNfhusF/oiY5NaXde45TiSLgiqXbrnhXQ
   A1hNQw2UhmW84UtKywPt5ridLWoiDB1qQ0DTifKq8hp0eMVBXj/qZ4ROb
   zWDPNlIhYqMM+a+JEDOlXXLBMB6jW01hetqS+OwVfo/s/DIqGqy/O62Xy
   9M7FWm7bgVNhHW9NG4UxGmNtU2AXfkabxBtbT5a1f2/2VqyUfZ9wB5ira
   Q==;
X-CSE-ConnectionGUID: Kyn9JAu/T1CErhaUfYzAgw==
X-CSE-MsgGUID: zX9OlBatSAazLOlWqj9mQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6480894"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6480894"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:42:27 -0800
X-CSE-ConnectionGUID: vsPGyFTQSoKbAmGxfKSrDA==
X-CSE-MsgGUID: MbWNAYJ6R7SVIfmBA+gHBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17433536"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 17:42:26 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xde2C-000000003UV-1nmw;
	Wed, 16 Dec 2026 01:42:24 +0000
Date: Wed, 16 Dec 2026 02:41:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [jirislaby:next_master 191/223]
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dtb:
 /soc@0/pinctrl@2000000: failed to match any schema with compatible:
 ['allwinner,sun60i-a733-pinctrl']
Message-ID: <20261216023846.Uj2dGcIw-lkp@intel.com>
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
TO: Linus Walleij <linusw@kernel.org>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/jirislaby/linux.git next_master
head:   18bc3012f24ca15c0650f707cbaf55e49d3d64f8
commit: d5810235f18207ea86fecd78e32a45c6870836b1 [191/223] Merge branch 'for-next' of ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git
:::::: branch date: 31 hours ago
:::::: commit date: 32 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261216/20261216023846.Uj2dGcIw-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216023846.Uj2dGcIw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216023846.Uj2dGcIw-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dtb: /soc@0/pinctrl@2000000: failed to match any schema with compatible: ['allwinner,sun60i-a733-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dtb: i2c0-pg-pins: allwinner,pinmux: b'\x00\x00\x00\x06' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dtb: mmc0-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dtb: mmc1-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dtb: mmc2-pins: allwinner,pinmux: b'\x00\x00\x00\x03' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dtb: uart0-pb-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dtb: /soc@0/pinctrl@7025000: failed to match any schema with compatible: ['allwinner,sun60i-a733-r-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dtb: r-i2c0-pl-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dtb: r-i2c1-pl-pins: allwinner,pinmux: b'\x00\x00\x00\x03' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
--
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: /soc@0/pinctrl@2000000: failed to match any schema with compatible: ['allwinner,sun60i-a733-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: i2c0-pg-pins: allwinner,pinmux: b'\x00\x00\x00\x06' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: mmc0-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: mmc1-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: mmc2-pins: allwinner,pinmux: b'\x00\x00\x00\x03' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: uart0-pb-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: /soc@0/pinctrl@7025000: failed to match any schema with compatible: ['allwinner,sun60i-a733-r-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: r-i2c0-pl-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
--
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dtb: /soc@0/pinctrl@2000000: failed to match any schema with compatible: ['allwinner,sun60i-a733-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dtb: mmc0-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dtb: mmc1-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dtb: mmc2-pins: allwinner,pinmux: b'\x00\x00\x00\x03' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dtb: uart0-pb-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dtb: /soc@0/pinctrl@7025000: failed to match any schema with compatible: ['allwinner,sun60i-a733-r-pinctrl']
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dtb: r-i2c0-pl-pins: allwinner,pinmux: b'\x00\x00\x00\x02' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
