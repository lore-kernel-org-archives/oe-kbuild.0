Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798150514;
	b=kF4Fg/0M9ReEqajXhufCXpMB1mmXxnLzh1l+EJhDbljKfTYPT2Sswf6pm1mxEr0ZzfBL
	 iMVt9NOQQuzQEObvYAOcNeEb78T127lE5ENJ5IkDvhhwje+ZZdxm4bIckWLJnaI6Fx7eo
	 KH31rP5rSDp63fiOqOYsuTVhHnoYg0eCzkesk+fkVh0ngYfYWWi5cHcT97096i3MYQhlj
	 cFvg9TWFwNn87Pl8fZWS6s6TRjKfued5T0Rzw2pliIpm4j1YCa0riGOr0NC2AAiQbAMcx
	 mWXIN919O8b8h9VIN/i+FXuxi9izhr5HwQzJzaMQj0yooY0WXDJD51q1GI6NQ6EsOhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150514;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=M9yzltmZ/DMqGzBKsFCFZV5hLuIVRdU119KmFKgoWs4=;
	b=QByc9RXlwJ67XSMbs3cxn1aMV0Rmxib98biCrmxIULkb1n6yxhLdo6xeF3ZKRiF1eyRf
	 cl9Dx1mcnTXdJ+cs86Ryan76L2wnHsOdZyQIDUed+Vw/53l1zCNtVNTQPHgUsEyBjTa0H
	 6YSEBmWNNOiYXMnh2kxuRHZCPr8uBFzUz+HuEt4JqGL29lB3EMoHp908bIJ6giJv95k69
	 ESfZP6sWZNBUJ3mnn0BS4iYg4jjL5cvlNQ2jQucYxsgoO3TCSqe8GdgoEb/uQy/YOFOFX
	 o7sJTKcnCpUck/EHagaN20veRmXEEEt7ivAbK1+uvu0lYketifcHGywtoHcVwyysLZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UptuEOpw;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8F5606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 22:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F8F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UptuEOpw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798150512; x=1829686512;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=M9yzltmZ/DMqGzBKsFCFZV5hLuIVRdU119KmFKgoWs4=;
  b=UptuEOpw8SrfAqAZXZcLSyfv/kLIAIxYGRgOI++JvlLU1+wqpqHZKMsV
   UEhEgXNn6SMvxy91yMQpmr3U8o1Dl0ZXuBL8BICQbaX5Jw+31mkH8Y6UA
   O6fegfyLIaWA4XYt+NaI5o5Bc/LDh/bHqO5GoNsl9WFUkg/MJmbEinwGX
   XGYfgGLH0067YMQT2JDRxGcvk0S1WLo3dcJ4h4TrG1RdtMfP7p8K3W8Ak
   raBV6eq2tLlB+u/0nGo1NY6y8ijRode4j9X+uKvjShWGFcL0JpmuHlWg6
   bz1oJhIWTdk0y36zfY9On3YLpaA/Gh/BbMMZVicrAOdrC9Ohxrc6hUsLi
   w==;
X-CSE-ConnectionGUID: HTsOjhH0S4SSM04VqhKx1A==
X-CSE-MsgGUID: tEDW5Eu1RcKBxU7x61WpGw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7120814"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7120814"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 14:15:12 -0800
X-CSE-ConnectionGUID: fZJJ69UtSnOy5DN4qvcuwg==
X-CSE-MsgGUID: //4eLufjQ8C9AD/ZiRb3IQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19698633"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 24 Dec 2026 14:15:10 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgr5Y-000000001zX-1d3g;
	Thu, 24 Dec 2026 22:15:08 +0000
Date: Thu, 24 Dec 2026 23:15:06 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v9 1/2] arm64: dts: lx2160a: describe the pad muxes as
 the DCFG RCW override
Message-ID: <20261224231214.cGZ1WklA-lkp@intel.com>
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
In-Reply-To: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-1-9a25ae5b2aa0@free.fr>
References: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-1-9a25ae5b2aa0@free.fr>
TO: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
TO: Frank Li <Frank.Li@nxp.com>
TO: Sascha Hauer <s.hauer@pengutronix.de>
TO: Pengutronix Kernel Team <kernel@pengutronix.de>
TO: Fabio Estevam <festevam@gmail.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: imx@lists.linux.dev
CC: Vladimir Oltean <vladimir.oltean@nxp.com>
CC: Ioana Ciornei <ioana.ciornei@nxp.com>
CC: Linus Walleij <linusw@kernel.org>
CC: Vincent Jardin <vjardin@free.fr>

Hi Vincent,

kernel test robot noticed the following build warnings:

[auto build test WARNING on ee632742ae09863a6c0f2d6b12c3d20fd93fa255]

url:    https://github.com/intel-lab-lkp/linux/commits/Vincent-Jardin-via-B4-Relay/arm64-dts-lx2160a-describe-the-pad-muxes-as-the-DCFG-RCW-override/20261211-004836
base:   ee632742ae09863a6c0f2d6b12c3d20fd93fa255
patch link:    https://lore.kernel.org/r/20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-1-9a25ae5b2aa0%40free.fr
patch subject: [PATCH v9 1/2] arm64: dts: lx2160a: describe the pad muxes as the DCFG RCW override
:::::: branch date: 2 weeks ago
:::::: commit date: 2 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261224/20261224231214.cGZ1WklA-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224231214.cGZ1WklA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224231214.cGZ1WklA-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-bluebox3.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-bluebox3.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-bluebox3.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-bluebox3-rev-a.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-bluebox3-rev-a.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-bluebox3-rev-a.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-clearfog-cx.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-clearfog-cx.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-clearfog-cx.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-half-twins.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-half-twins.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-half-twins.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-honeycomb.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-honeycomb.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-honeycomb.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-nbxv3.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-nbxv3.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-nbxv3.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-qds.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-qds.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-qds.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-rdb.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-rdb.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-rdb.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2162a-clearfog.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2162a-clearfog.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2162a-clearfog.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2162a-qds.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2162a-qds.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2162a-qds.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-tqmlx2160a-mblx2160a.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-tqmlx2160a-mblx2160a.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-tqmlx2160a-mblx2160a.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']
--
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-tqmlx2160a-mblx2160a-12-11-x.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): 'pinctrl@12c' does not match any of the regexes: '^clock-controller@[0-9a-f]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-tqmlx2160a-mblx2160a-12-11-x.dtb: syscon@1e00000 (fsl,lx2160a-dcfg): compatible: 'oneOf' conditional failed, one must be fixed:
   	['fsl,lx2160a-dcfg', 'syscon', 'simple-mfd'] is too long
   	'fsl,lx2160a-dcfg' is not one of ['fsl,ls1028a-dcfg']
   	from schema $id: http://devicetree.org/schemas/soc/fsl/fsl,layerscape-dcfg.yaml
>> arch/arm64/boot/dts/freescale/fsl-lx2160a-tqmlx2160a-mblx2160a-12-11-x.dtb: /soc/syscon@1e00000/pinctrl@12c: failed to match any schema with compatible: ['fsl,lx2160a-rcw-pinmux']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
