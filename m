Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570567;
	b=bLR6iIn3fyufsDY+eobGrKNvdcFJrDqrqJa/QjBnS7AsdU0sxd7wrO8qK185zheOCG4h
	 vafwcAaXr/YWY7AcLlHtnLeoEiJzp8jdGF1YAGR7kprG3fKxlBZPMAldJ5zrmWBPSc2rZ
	 Uvz7Gl1jBUYC0le8z691Kr8pg4Ni2B6RrY9X9Izu/FXzZI/L5c4j5QaD9PK54S6m1yFaT
	 9KkhUEmYnifLNSOh4dxoObTSu1ONlGd66+CZ/mBeLowKxTYm641CEdfXI6gKNINXImbpv
	 Q/Z4ZaCyJgj7sz1uN6Tr7E3MfKxdoaXkToBb16UYNa/PS9W432QPfHUunGXU9vGutkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570567;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=EjeCGx8Sb7R48TuKbJXE5hawhrAhxt+O7g1u2Lwtpbo=;
	b=ZqMloNRP+bEOAo/yNB9xvm03U85Wd0NqVda7dJEPNjMLLR7UF3XiD+RhSgryde44cYF0
	 z9R/gPdhF2mmH4Z9tCbfGvbTthnalYTgrx1Qzo6SqluhRC5XHGDaX0ik6Uk7N6tz7/JC2
	 0XvcFFX5JIof/NSYM8rmI0CTkvI9CQqgrzza8yTOKNX1KYFbZyBuiUfOjXKNgOBXKH82H
	 rNIZYshYXqCOtU6qdp/D9iGETMtABBQaF07l1OYj8z82D6w3ZbW1HB5LTRv1JrMRTnPKz
	 d+nlgV+6qOtEQuM1sqi5+P88fuoGJquvIRCCpc6Z/ydBhCLcdrMAbNpdVd9vq+troDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EGYfOPEX;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67195606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 18:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67195606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EGYfOPEX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798570566; x=1830106566;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=EjeCGx8Sb7R48TuKbJXE5hawhrAhxt+O7g1u2Lwtpbo=;
  b=EGYfOPEXHyFkruSYoEAmEauw9/lmZxIF59mNouORE+EmoUqusi+k5AUx
   Yg+7A+e0a8R0sLWTBPaYPT6x0PbcVaChhT+R13EzPVGYLvPaCurENjvOS
   YJxJkT5H/gJBriLYC76kuVZRMKqdp4FVG8n2dC6FjAIUjjluo4/fCH1yC
   GdbJYUAxq48rqwEahKxbarEa42DYJ7JVYBH1SqxunjIdMjA/1llFFhmou
   4jgTpkXVNglL0OO8DakC+t4KWgp9sH9GURiPXP/5WpfboINuQ2cxS/KwY
   htKKQGA1e8+aJ0k7YvHr/5Hv78PqmTzfe5NZQkNTtkKmDDRehguGQP//I
   w==;
X-CSE-ConnectionGUID: JtwyQ8c6SKiq0I/nEsU4iA==
X-CSE-MsgGUID: czcpK+iwSAG/XFtUZeVNTA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7448363"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7448363"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 10:56:06 -0800
X-CSE-ConnectionGUID: 61faEeCnQgimQHI5iKtWPA==
X-CSE-MsgGUID: rkvZm5QmR1Cm39J7lbcZUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20385173"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 29 Dec 2026 10:56:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xicMd-000000004JP-00Dp;
	Tue, 29 Dec 2026 18:56:03 +0000
Date: Tue, 29 Dec 2026 19:55:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 11/11] ARM: dts: ti/omap: omap4-embt2ws: Add displays
Message-ID: <20261229194537.pRuhc1Fk-lkp@intel.com>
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
In-Reply-To: <20261228-b2-panel-via-bridge-v2-11-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-11-d33db8c0c0b5@kemnade.info>
TO: Andreas Kemnade <andreas@kemnade.info>
TO: Neil Armstrong <neil.armstrong@linaro.org>
TO: Jessica Zhang <jesszhan0024@gmail.com>
TO: David Airlie <airlied@gmail.com>
TO: Simona Vetter <simona@ffwll.ch>
TO: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
TO: Maxime Ripard <mripard@kernel.org>
TO: Thomas Zimmermann <tzimmermann@suse.de>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Andrzej Hajda <andrzej.hajda@intel.com>
TO: Robert Foss <rfoss@kernel.org>
TO: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>
TO: Jonas Karlman <jonas@kwiboo.se>
TO: Jernej Skrabec <jernej.skrabec@gmail.com>
TO: Luca Ceresoli <luca.ceresoli@bootlin.com>
TO: Marek Vasut <marex@denx.de>
TO: Aaro Koskinen <aaro.koskinen@iki.fi>
TO: Kevin Hilman <khilman@baylibre.com>
TO: Roger Quadros <rogerq@kernel.org>
TO: Tony Lindgren <tony@atomide.com>
TO: hns@goldelico.com
CC: dri-devel@lists.freedesktop.org
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: linux-omap@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: Andreas Kemnade <andreas@kemnade.info>

Hi Andreas,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9ca8ec2d657977718af097b914509fa4fe7e482a]

url:    https://github.com/intel-lab-lkp/linux/commits/Andreas-Kemnade/dt-bindings-display-panel-Add-panel-for-Epson-Moverio-BT-200/20261228-120954
base:   9ca8ec2d657977718af097b914509fa4fe7e482a
patch link:    https://lore.kernel.org/r/20261228-b2-panel-via-bridge-v2-11-d33db8c0c0b5%40kemnade.info
patch subject: [PATCH v2 11/11] ARM: dts: ti/omap: omap4-embt2ws: Add displays
:::::: branch date: 31 hours ago
:::::: commit date: 31 hours ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261229/20261229194537.pRuhc1Fk-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229194537.pRuhc1Fk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261229194537.pRuhc1Fk-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: regulator-abb-iva (ti,abb-v2): ti,settling-time: b'\x00\x00\x002' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: regulator-abb-iva (ti,abb-v2): ti,clock-cycles: b'\x00\x00\x00\x10' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: regulator-abb-iva (ti,abb-v2): ti,abb_info: b'\x00\x0e~\xf0\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x11e \x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x13\xb2\xf8\x00\x00\x00\x00\x00\x00\x00\x00\x00 \x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x14\xfb\x18\x00\x00\x00\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x14\xff\x00\x00\x00\x00\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: /ocp/target-module@58000000/dss@0: failed to match any schema with compatible: ['ti,omap4-dss']
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: /ocp/target-module@58000000/dss@0/target-module@1000/dispc@0: failed to match any schema with compatible: ['ti,omap4-dispc']
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: /ocp/target-module@58000000/dss@0/target-module@3000/encoder@0: failed to match any schema with compatible: ['ti,omap4-venc']
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: /ocp/target-module@58000000/dss@0/target-module@4000/encoder@0: failed to match any schema with compatible: ['ti,omap4-dsi']
>> arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: endpoint: lanes: b'\x00\x00\x00\x02\x00\x00\x00\x03\x00\x00\x00\x04\x00\x00\x00\x05\x00\x00\x00\x00\x00\x00\x00\x01' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: /ocp/target-module@58000000/dss@0/target-module@5000/encoder@0: failed to match any schema with compatible: ['ti,omap4-dsi']
>> arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: endpoint: lanes: b'\x00\x00\x00\x02\x00\x00\x00\x03\x00\x00\x00\x00\x00\x00\x00\x01\x00\x00\x00\x04\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: /ocp/target-module@58000000/dss@0/target-module@6000/encoder@0: failed to match any schema with compatible: ['ti,omap4-hdmi']
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: /ocp/target-module@5a000000/iva: failed to match any schema with compatible: ['ti,ivahd']
   arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dtb: thermal-zones: 'cpu_thermal' does not match any of the regexes: '^[a-zA-Z][a-zA-Z0-9\\-]{1,10}-thermal$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/thermal/thermal-zones.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
