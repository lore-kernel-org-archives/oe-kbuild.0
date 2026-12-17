Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477641;
	b=LiOXfq3TwLsRILq+0pAqZPMNywk7r1Jd1tDTfpfkI5cObQWhd7lvaOIY3hzKbIDUwwAm
	 hywCGcHEFWVNiwdX7WKfwjarC0p8EzAEqYLs5XEm7DYBWUJIMJkLdoVdkiNak9Emd+zKy
	 3DoAPAvGVUsz9AfMyO+3HULxA+mGpYlm55uaJx6P+eK0HA7jfnfOYT9V4xhJC5ez0OUYF
	 Q89mbRmG0gNt32rrLyglh8gYYifV5POyzPSnm9CT+eQbQVYXIZ4vEnG+Ab5TMJjpjJZhM
	 Nv1DJgRndjMGJ7OXyVNpsuuWtjsXtGR/3/ajvHpTig+mUURula9HDLCd2EPydsvJ2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477641;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nviGTAJG0d/yY+gDGCtD+2xXnbr3PlbZsnFo4TMwxxE=;
	b=ZdJIwg54ft3uScTisQxVe0hN/6/C4ENe8AfCkw1dTNoVABLzLERjA1DPZ7IJyXL2QtD5
	 EIxgZy3a3woch7EJMYD7vJQRhKvY/xQ9rUfjwzU+9DgPRUFyhHPcfvjRrkyYxcpbsvZGs
	 drHOkl3t0mHuS+VuKa/MLQ0cFtiO+Eo1wm7g4j9ZsA75idFjiLWkzAtfxl2sL/gJaOTdU
	 Dl9a3UPhcdTZ84PkFS6mZpDfSoVAGbWP4bHueVgVkUimQnErZ+9RgYZ36mKLaa+GUA7X0
	 KaWmYqZahFs9a5mRRKVm4/yGI950w4Oxot0JklPD5wUSwlxV72j7vrOEmudAGiwJ69w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nUx8kthI;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598B1606A32A
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 03:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 598B1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nUx8kthI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797477641; x=1829013641;
  h=date:from:to:cc:subject:message-id;
  bh=nviGTAJG0d/yY+gDGCtD+2xXnbr3PlbZsnFo4TMwxxE=;
  b=nUx8kthIPfFAT/Brn3qPDpo2k+HkUO2x9hJDwmYstNrkL6awtHRL87Bm
   8qRO3O7TMvd7WxZxL6bnZosUpSWYZpmGLVzwV8H3IEebIGw8AIxQu91pa
   0tJbRh2+4jYIH7SG93m4zjnhMzn2wyyWNj3IazLBeHcmJJbdgHxLH5Sbg
   5OKEdxbDePqVXFT9msPib6BiTyc3lpqDW5A798wRKRGQ05S9ahr1Cfseo
   l6uNn90cOl3+aqr7l6EekfHhVwhmmXBzOvxBf39mWxaLf/KWBLm1aXCu/
   DcDgIbTu29gWE3l8d5eJwHUU0MMiAYNXy7w2zLHhyaEZoaXmOu1mRE6TE
   A==;
X-CSE-ConnectionGUID: he1o9eyySC23TRxXKaCoFA==
X-CSE-MsgGUID: ovX2/dMYToyfR4b1iTRHZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6512012"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6512012"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:20:40 -0800
X-CSE-ConnectionGUID: scMZuKeNS+eWsv48ZDblsw==
X-CSE-MsgGUID: KblDIBHRS+e8fPIFQ0LWtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19268925"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 19:20:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe22n-00000000419-0YgU;
	Thu, 17 Dec 2026 03:20:37 +0000
Date: Thu, 17 Dec 2026 04:20:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [superna9999:topic/sm8650/el2-integ-next 35/42]
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000
 (qcom,sm8650-lpassaudiocc): clock-names: ['bi_tcxo', 'iface'] is too short
Message-ID: <20261217041824.N6WobUZ3-lkp@intel.com>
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
TO: Neil Armstrong <neil.armstrong@linaro.org>

tree:   https://github.com/superna9999/linux topic/sm8650/el2-integ-next
head:   f35d48f2ac65c55ba3f551938a0eda809d1ee941
commit: 8d56727e06ec75b039eb8ac939b44c7fc3fa153c [35/42] arm64: dts: qcom: add SM8650 LPASS CPU dtsi
:::::: branch date: 7 days ago
:::::: commit date: 7 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261217/20261217041824.N6WobUZ3-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217041824.N6WobUZ3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217041824.N6WobUZ3-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5234.27-5309.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5331.27-5387.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000 (qcom,sm8650-lpassaudiocc): clock-names: ['bi_tcxo', 'iface'] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000 (qcom,sm8650-lpassaudiocc): clocks: [[68], [182, 0]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: audio@7b87000 (qcom,sm8650-lpass-cpu): iommus: [[76, 4352, 0], [76, 4353, 0], [76, 4354, 0], [76, 4357, 0]] is too long
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-cpu.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
