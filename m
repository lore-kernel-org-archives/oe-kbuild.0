Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328726;
	b=dZNggVHVeXetISQm07kmoYDnW0F/suPovqVWVAbJNyCswlWX+ES6qQkfCJd4WFd9rY9G
	 D7AY+DMTshfNCzsRAhH/Ux4GaW9Z21pUJO+MxASMELD7AdRL2W7O95HhlgbjkB8PeDx1X
	 ygjLtFD1vjF4yfPwrOAWqIXnZdY//x5xWOM+Dx2RM+ywoN4OruYzVNMn/GyQS0wbJm9EE
	 cShY1DdGH5YiWWWOTsuo5aLZd9UdAWIaMEImgpZfxzu38zz2B9nTuHT22FSgobh93WYsM
	 afDu3Zu9O6SC+PhGZM+f6dR6k7iSUGu1wuYQozY+OQmN6b88PONcIjl7AYlF4ixj86A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328726;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xZOPirWIuwziqT7jsZh36ArXqT2G3y4OcsMrP4CQLU8=;
	b=XwcsJXCfTm3Y69j5lze5PLyloekQYw8aGlke2KGU7vId2fpvzA2c0c5gob87FlwgHgWB
	 W0zZd04iJ47yPoOyribbGUp5E8vD4lZSnc0CeW+zF+C6qus1jQqinOQ1fiz3hVvSki3Fz
	 OE3wz2dAAUmh9CZw6WlJ3jMatm7VPn4ij8hacHw4ejsK+v6RfFP0obcqP7e4wU279zFH1
	 pu6yRKKmOLcxLTZDzhd/Zf6AKmL4i5FlkGtkbOeclbJP9nwMWggzEZHKvynsXzpiGSbcV
	 NvGHYxB7ixMpulM2OpxBzUiVvFZ82mAwbQu9Yy6xbzm2ItRRc5vdXrC7RuH7JIWgVZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ksbuk9Ie;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1576606A33D
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 09:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1576606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ksbuk9Ie
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797328725; x=1828864725;
  h=date:from:to:cc:subject:message-id;
  bh=xZOPirWIuwziqT7jsZh36ArXqT2G3y4OcsMrP4CQLU8=;
  b=Ksbuk9IerPDBX1B9S2cQB1HSM0X1SYOJyezg/tHPhkYcV2p2uiAyQ6Xz
   nVV/c3rU9e37Ww2BI6G/s1EwGKnxtax1GqypQKhwThM6nDK7cy1PJe8MP
   ZM9yuQfdy6SDCInf8uAZDchu/w+ATUXkcieXLGLnY5AIk/uYB6Pq6XMai
   4+Wnyk4WwOEGAYxIO6aRdkQLyoRIEjxulgowzJFzTbYGH2Kw4F87gW0kC
   x0NgD/GZIN25nxrFCSGjps1bjq4mKtcUY8jsyRPgZc3Kg5dvRv8nq0ksw
   OQUnEpVay5WIcVwPFOtac8jzzJoF7v/4PPyr/KGKBMYcJJw1UPTbpBtzW
   A==;
X-CSE-ConnectionGUID: LSpXCoyASaiIBByMhqR/2Q==
X-CSE-MsgGUID: fnxUW4U8Q3yO4slr5zc13A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6450493"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6450493"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:58:44 -0800
X-CSE-ConnectionGUID: vgNQDk+KT2G4y8IxYhCNUg==
X-CSE-MsgGUID: ZKUYbEplQ9ihNbyzyT4sog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16892152"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 15 Dec 2026 01:58:44 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdPIv-000000003Ep-2AR9;
	Tue, 15 Dec 2026 09:58:41 +0000
Date: Tue, 15 Dec 2026 10:58:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [superna9999:topic/sm8650/el2-integ-next 35/42]
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000
 (qcom,sm8650-lpassaudiocc): clock-names: ['bi_tcxo', 'iface'] is too short
Message-ID: <20261215104925.dNSCuvWG-lkp@intel.com>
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
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215104925.dNSCuvWG-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215104925.dNSCuvWG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261215104925.dNSCuvWG-lkp@intel.com/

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
