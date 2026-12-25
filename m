Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162343;
	b=E8M1nHjIrvpIHuFf1K5/8sZPfjtjwbl7VQAYB7Nb+w24s9QFkW11wMKXuUCLW9Ho3UbF
	 D66miRtCcuxXdJXq0Fz/mqdUHEoLB2gV5MbL3btWfVnYUAutb3kDrftpWRdEroI0h/QCe
	 4pKl1uL38pg5h72g2vsQII6SjHmN8KCm6XP2h/4zsJfw/16X4rxg+sDe56mjRSCT689Ef
	 T2EvvipwJ2xGIFQ/6daK51k6cFsf6lXhJsMhuluflL0Z24ro5m1YjdpvZR4y2rAvxaI84
	 mFbuHqb5Fj798TleqHqwpdxRozWJQVtY+VDubQQAQYYNdvEOw+W4gOIzzGnn0STlnjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162343;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=FiIetMPOQNZ3/1A5Sxc1RvvxyF+n2Wa6gPr4Ox+ZLV8=;
	b=O7nV2iSuny+I9pJGAjSVl+/DfhrOp5nwfKBL9mizqJPsSJT2UVPBhMEyWcqX/qM9GPe4
	 s4Ypz0MaCVO+8JTzRepnwKLXYHlkBoLC6K2HUiJX0n3it0ASGfFlpmgCFBMpwJ7SPcZaR
	 78K1d3sSTaU2I8aVUt0yiy+N8Ze2Iu0ze9VPLUXqzSbh1Y6nAYOvoyTF5ea544wSj77i9
	 YNa1ycho4WVgD+C7vlJiWag35CGFUSPgzdA8NARA/QR9RQ7pawUqsBcdvr/P87vHc/3rI
	 0FB4QwbjwMSnQlhLGN7KkdbzRnRwb2tcTRN5uMuclB/gBtnaZzyNX84SYEEDpQLceQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nv4mk8NE;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6636606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 01:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6636606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nv4mk8NE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798162341; x=1829698341;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=FiIetMPOQNZ3/1A5Sxc1RvvxyF+n2Wa6gPr4Ox+ZLV8=;
  b=Nv4mk8NEm59tFceuhEUyJJQFkK8Nlzn3dKuX2JRlSVFHVUIPsHSiKefD
   IWpF+5QG7ubAwQI/Wz4eRXhw8B9RfTo1Pughxm+Gw5l7wMODkMuGiim7o
   3H6dsZCQo/MEyrqf2KE14rENWz/2dPj4633/SMTN+tlXX92zsPTWNZ/RR
   1A52rhxOW1jkRusNpzggrRnIW91aqXkSqKVFTRrEw7dSxvjQNxuZdpmHr
   YxB0po16UatS3sYBZe7qH4lSf9i6TuS9A4pvIg/bhiCWMG0LiSQlU9ygi
   q1IHPyDWmaZoiHzhB79BLkWvARHfMeSCIcntciRmDSWvRbo2sw1F5JMur
   g==;
X-CSE-ConnectionGUID: 12Bp4atsQoWK47qWt/y2fQ==
X-CSE-MsgGUID: Rien7fCsS+C0/NR7jC49rA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7255535"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7255535"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 17:32:20 -0800
X-CSE-ConnectionGUID: jBBgXDJCSeWzmNZqfyGWpw==
X-CSE-MsgGUID: YwRSQDp/TreI4/MO/RrhEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="16296750"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 24 Dec 2026 17:32:19 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xguAL-0000000026x-1GTr;
	Fri, 25 Dec 2026 01:32:17 +0000
Date: Fri, 25 Dec 2026 02:31:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 2/2] dt-bindings: watchdog: add MT7629 TOPRGU resets
Message-ID: <20261225022854.FoGDq0KA-lkp@intel.com>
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
In-Reply-To: <b23e1be5668180e06eb9e769328f2e7a64c440ea.1798009238.git.ryder.lee@mediatek.com>
References: <b23e1be5668180e06eb9e769328f2e7a64c440ea.1798009238.git.ryder.lee@mediatek.com>
TO: Ryder Lee <ryder.lee@mediatek.com>
TO: Wim Van Sebroeck <wim@linux-watchdog.org>
TO: Guenter Roeck <linux@roeck-us.net>
TO: Matthias Brugger <matthias.bgg@gmail.com>
TO: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
TO: Philipp Zabel <p.zabel@pengutronix.de>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: linux-watchdog@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-mediatek@lists.infradead.org
CC: Sam Shih <sam.shih@mediatek.com>
CC: Ryder Lee <ryder.lee@mediatek.com>

Hi Ryder,

kernel test robot noticed the following build warnings:

[auto build test WARNING on groeck-staging/hwmon]
[also build test WARNING on groeck-staging/hwmon-next groeck-staging/watchdog v7.4]
[cannot apply to groeck-staging/watchdog-next pza/reset/next pza/imx-drm/next linus/master next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ryder-Lee/dt-bindings-watchdog-add-MT7629-TOPRGU-resets/20261222-230955
base:   https://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon
patch link:    https://lore.kernel.org/r/b23e1be5668180e06eb9e769328f2e7a64c440ea.1798009238.git.ryder.lee%40mediatek.com
patch subject: [PATCH v2 2/2] dt-bindings: watchdog: add MT7629 TOPRGU resets
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261225/20261225022854.FoGDq0KA-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225022854.FoGDq0KA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225022854.FoGDq0KA-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/mediatek/mt7629.dtsi:163.38-172.5: Warning (simple_bus_reg): /soc/interrupt-controller@10300000: simple-bus unit address format error, expected "10310000"
>> arch/arm/boot/dts/mediatek/mt7629-rfb.dtb: watchdog@10212000 (mediatek,mt7629-wdt): compatible: 'oneOf' conditional failed, one must be fixed:
   	['mediatek,mt7629-wdt', 'mediatek,mt6589-wdt'] is too long
   	'mediatek,mt7629-wdt' is not one of ['mediatek,mt2701-wdt', 'mediatek,mt6572-wdt', 'mediatek,mt6582-wdt', 'mediatek,mt6797-wdt', 'mediatek,mt7622-wdt', 'mediatek,mt7623-wdt', 'mediatek,mt8127-wdt', 'mediatek,mt8173-wdt', 'mediatek,mt8188-wdt', 'mediatek,mt8189-wdt', 'mediatek,mt8365-wdt', 'mediatek,mt8516-wdt']
   	from schema $id: http://devicetree.org/schemas/watchdog/mediatek,mtk-wdt.yaml
   arch/arm/boot/dts/mediatek/mt7629-rfb.dtb: pinctrl@10217000 (mediatek,mt7629-pinctrl): ephy-leds-pins:mux:groups:0: 'gphy_leds_0' is not one of ['ephy_leds', 'ephy0_led', 'ephy1_led', 'ephy2_led', 'ephy3_led', 'ephy4_led', 'wled', 'wf2g_led', 'wf5g_led']
   	from schema $id: http://devicetree.org/schemas/pinctrl/mediatek,mt7622-pinctrl.yaml
   arch/arm/boot/dts/mediatek/mt7629-rfb.dtb: pinctrl@10217000 (mediatek,mt7629-pinctrl): ephy-leds-pins:mux:groups: ['gphy_leds_0', 'ephy_leds'] is too long
   	from schema $id: http://devicetree.org/schemas/pinctrl/mediatek,mt7622-pinctrl.yaml
   arch/arm/boot/dts/mediatek/mt7629-rfb.dtb: syscon@1a000000 (mediatek,mt7629-ssusbsys): compatible: ['mediatek,mt7629-ssusbsys', 'syscon'] is too long
   	from schema $id: http://devicetree.org/schemas/clock/mediatek,mt7622-ssusbsys.yaml
   arch/arm/boot/dts/mediatek/mt7629-rfb.dtb: syscon@1a100800 (mediatek,mt7629-pciesys): compatible: ['mediatek,mt7629-pciesys', 'syscon'] is too long

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
