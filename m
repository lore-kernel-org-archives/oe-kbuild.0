Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143013;
	b=MuQ07xFmX2tY3NtA4LUeKEv3BlnXmcdUrWRZxSDHjQ8HKBg31H7KlEKsYm1QYSi4PEE7
	 NzqJJ/orRwQvnbfvkjjbhkT3AxrkId5bOq7kw4fOeOAbwukVeBanKWASnajKAvkWLM481
	 GAd3cB2BGeDxek6dNkfte4mHJgMQMwvENaHFSm5gjrmmWR4m1kaXxi6y0JEyn/Pam+VmB
	 g6J9v+5FoglmQ+mNWuXJAlefCHTsoDa9Fl7bVbYKddWHXegXPw8axLwORi3SXGh0YfbQ8
	 LMYA1tRY6tD/c0yimiizlEN2OaXygNR0RNzrPeyvuGWz7UMpRsj0VUgXo2p2czqWvow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143013;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OPN/qdKzu5z8QFUu77OawFX/YDLpBdCcNCmqX9azfO4=;
	b=NVzB21IQTYG0iQ639Lf82XL38uT6lkuOnwh9v5iPnzOBwixRGXhY94BwdgVqwo9ohyel
	 ehSGg8Lm3ltznJe/zOrYTJ6tFSz+K/tDYndPd518NiNOHsFroD77ZvHfApyxmmDoB0uHE
	 bed3XorOUG8nW9z+TAgdBhINTLQk16QlhsjKoQCtugaDo/GYPs5MAudgfEuS8pLAQjFzQ
	 CxMYvqVLD7BA7htTw5vDdo+h2TlIn0rkeyZI3cTgFoNmaqZPSaw8EQDA8lmc7ZcSElhk9
	 4E8B3c4jtvx0VqQMwH1mMtHQp8QGuPvMghebTy9A2vDvAyzFd1/XfJbuZBr7R+ZdXmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xd40G8L3;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C385D606A31D
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 06:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C385D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xd40G8L3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797143012; x=1828679012;
  h=date:from:to:cc:subject:message-id;
  bh=OPN/qdKzu5z8QFUu77OawFX/YDLpBdCcNCmqX9azfO4=;
  b=Xd40G8L3WDHtAxrnCZGq7CmZrisP8cOfP67GWz8y4afP3rmXTjLnWtM+
   mEoFmLsy3xQrcdQWmTTzTxWAxyRoONDt2wcUCn/nytzNuM/tjNud4JTPX
   RnQym3GQEWoNqPLjHIZBNEenlSkc+Ty0ctlbDHgbMQ/O3Peo0OO7aAQKt
   z/4E1FySAb/lymjvUvMg3qMelmIYU7VVzhttq9ZRBIjemIKyq4elrTsEa
   037JUWSiiJypzc/lor+CUZ0TJQz1hR5nf9hEi4zcbcToIzZB7e3kuIT9/
   z/szYON0x8a6kOrqWKjQOHAqfDYM3GZwvCZsLtNYyH7HnbQt9rs2DufIn
   w==;
X-CSE-ConnectionGUID: MZ11fullQYSCStzxbXw72g==
X-CSE-MsgGUID: V+uaED/+SjWn/lgaNi3tcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6203025"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6203025"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 22:23:32 -0800
X-CSE-ConnectionGUID: 8YGLdXABSGisoXxKSoKwNQ==
X-CSE-MsgGUID: haYOQzyRTcWADDI31Y3/vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16110507"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 12 Dec 2026 22:23:31 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcczY-000000002LT-3CUj;
	Sun, 13 Dec 2026 06:23:28 +0000
Date: Sun, 13 Dec 2026 07:22:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [superna9999:topic/sm8650/el2-integ-next 35/42]
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000
 (qcom,sm8650-lpassaudiocc): clock-names: ['bi_tcxo', 'iface'] is too short
Message-ID: <20261213071438.aUBFITjL-lkp@intel.com>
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
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261213/20261213071438.aUBFITjL-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213071438.aUBFITjL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213071438.aUBFITjL-lkp@intel.com/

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
