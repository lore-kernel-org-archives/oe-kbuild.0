Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206572;
	b=SOI58njK/ooGxE6x3H+OTrqfSgTKU8OFCGPSeBOS10LW+uqhxle4hGU/bo3FFVmpI9Gs
	 jDtMxspcDF0H1gJ3MQFKzLckYFlkzWimWraxnIZh3ZkdYJ3OX+9MGk/4H6isvlMKO0S75
	 ucX5heLrXdLrmzdA4L0c+KkZWwkBRnW1PtVS/qKumIfg7Io9lBCQzBcWJda6/G+COJPxA
	 m0SPFn2BX8k/RJ1lBf9i7GcNg+fAVuw0gi7DIdRmbar72Borsdg1liObsAZo4hv8CzFRZ
	 HxUSOPVLqe0j9/mrQxZEFG3SuBuxqh0oj2aqgxurh3Bt0FJrnclkdgPkXjES5IMSHkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206572;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=v3PXAt/JwMBrraZQkrIaLi1cQ1L5s1q27j2lOWfeEKU=;
	b=UzFfWMh5yGSlwW5sB4+W/LllNhCPobaDHp8K+qmwkBCJWcYfd6PNYW+WWo2sTASH5TgZ
	 pYossDWL9NIkU/qM2/SN74aJFMwyKOghhAS4xP2D97CXxPEdE/rodM2qMl4ilb/8C9sA2
	 ESZ2uRGdvL4bCSy8PW9BLU4EhqzkBaSmy7yUx9L8tKhWzcAYe4S9nC+vgZbgVsBv4SkW5
	 Ta1vZredoNBLVaunrmNvR7BIZa8o0VVY22lYGILDPY1WL0UV6kw28sgQaOdDBYM+yWt7e
	 vHmp99BkvtlRxoNG+0Gn94yA6YrRP4aZI50oBBYXBjbTo2nj17Qby9VHMP7ct2k/j5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZipWz0I;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734FC606A31D
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 00:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZipWz0I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797206571; x=1828742571;
  h=date:from:to:cc:subject:message-id;
  bh=v3PXAt/JwMBrraZQkrIaLi1cQ1L5s1q27j2lOWfeEKU=;
  b=PZipWz0IS8UZpndSGbtnHQiF3uuKiL0H1DulTKu26uvDVeD8HWvesM8L
   woQfstvgC0vY24p2R8iSsNNyB4D0eBbnyPjgMRTTLG5l5xsVVlJ8YszXi
   ZmGx7qbZHoV7o1xP6NIihdLIazmkI6a3cVmYRXGwClHM+Px4kbf7Blcg0
   gY8j1ucKZt6ycVaFauMPOpw3RTsWzdas1zAmrwOfkk77okam6GedB38mp
   v4/BjqL89sBlFWyT7dT2aYq4oUwX0G2kioWJvnGtSOH1VGjPeeS8/BS3Y
   Umr20yPMGLWp1ysB1a48qMts6kctJ3LjDtQ7WXR0gVUHY2NqboiWB5VHO
   A==;
X-CSE-ConnectionGUID: lHxJdKHCQTW0kIq0C8tsvQ==
X-CSE-MsgGUID: pcXCR2z7RX+WvFmbRIaTqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6222795"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6222795"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 16:02:50 -0800
X-CSE-ConnectionGUID: VKdIlrH6Sv2VYsLPOSW+TQ==
X-CSE-MsgGUID: /pynmifVQNyG8Q8WPER46A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16386706"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 13 Dec 2026 16:02:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xctWg-000000002hh-1kol;
	Mon, 14 Dec 2026 00:02:46 +0000
Date: Mon, 14 Dec 2026 01:02:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:clk-for-7.5 79/102]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 clock-controller@aaf0000 (qcom,glymur-videocc): clocks: [[59, 0], [59, 1]] is
 too short
Message-ID: <20261214010021.s1vqf0RG-lkp@intel.com>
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
TO: Shawn Guo <shengchao.guo@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: "Rob Herring (Arm)" <robh@kernel.org>
CC: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux clk-for-7.5
head:   db2fdc637d820c3fcd161c1b899aecdf2d8cf218
commit: 998c7d18798264a9efc155dc3b7a30ba904236c4 [79/102] dt-bindings: clock: qcom,sm8450-videocc: Fix clock inputs for Glymur
:::::: branch date: 8 hours ago
:::::: commit date: 9 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214010021.s1vqf0RG-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214010021.s1vqf0RG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214010021.s1vqf0RG-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: clock-controller@aaf0000 (qcom,glymur-videocc): clocks: [[59, 0], [59, 1]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
--
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: clock-controller@aaf0000 (qcom,glymur-videocc): clocks: [[59, 0], [59, 1]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
--
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: clock-controller@aaf0000 (qcom,glymur-videocc): clocks: [[59, 0], [59, 1]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
--
>> arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: clock-controller@aaf0000 (qcom,glymur-videocc): clocks: [[59, 0], [59, 1]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
--
>> arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: clock-controller@aaf0000 (qcom,glymur-videocc): clocks: [[59, 0], [59, 1]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
--
>> arch/arm64/boot/dts/qcom/glymur-qcb.dtb: clock-controller@aaf0000 (qcom,glymur-videocc): clocks: [[59, 0], [59, 1]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
--
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: clock-controller@aaf0000 (qcom,glymur-videocc): clocks: [[45, 0], [45, 1]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
--
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: clock-controller@aaf0000 (qcom,glymur-videocc): clocks: [[45, 0], [45, 1]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
--
>> arch/arm64/boot/dts/qcom/nord-rrd.dtb: clock-controller@aaf0000 (qcom,nord-videocc): clocks: [[133], [139, 40]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
--
   arch/arm64/boot/dts/qcom/sm8750.dtsi:3584.27-3647.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8750-mtp.dtb: clock-controller@aaf0000 (qcom,sm8750-videocc): clocks: [[36], [42, 167]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
--
   arch/arm64/boot/dts/qcom/sm8750.dtsi:3475.27-3562.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8750.dtsi:3584.27-3647.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8750-qrd.dtb: clock-controller@aaf0000 (qcom,sm8750-videocc): clocks: [[36], [42, 167]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
