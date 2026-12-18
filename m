Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584398;
	b=2hlZtg4l6thj9VTySalLpbFf7ygPzCqISaREgPl0GKwlUVLHTa0z61Nf2ebnQD6628bj
	 UpPnlYBi2+rtk/mRImQdiL7agohv3vcuoUv9pphA183VJ+ptNdN7OIJ9h2KxRWkw+S/bA
	 MT4/rF1c+3bfyyo0RdTQ5Oche1365QwqiblmR31sqeVAtBKg1pL3qnD5o4ZQNVz5NY1Bt
	 u7RFPzmbCMjcPZhbRtL7185ASjb5Ip+b8Re49FOh98gAKVMoMiA8YRuGem0LTBDxgQEnS
	 7kRbchqyIIkSndbDvSvgRngX/1JvVifxInJfMirjjvdY0w0R+nNRzG+i2d2ELN3RV7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584398;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DpXi9drAIqdFPW6bVbstKLgPjJn+BsPuDMp7IwqKwSQ=;
	b=jgEZrmsvqthG4UXR60QX4f6KuQFgMKSgI1Hvi3GaoNNfpDjrjiWAwaH9jZs8jmGoUcmy
	 Y570DnoqKyhR9EebCL9llFI4zdu2VoFLM/3XyrfiyktN6kBJO+X8XoUuMDAvV41LkphlG
	 ku5FGJ/7vqZmicMXhSRdPmZk/lDJ4p363gFIvtqfbMy2gtU9vsyUAXBGk8FE3vz3uH6v1
	 ujCUh2NGfmfWd9z5DD0acaNNHgDHt9FpeSZDrK6Uyx37jIqQDTpuGbGRviLoi3TOad2St
	 QsIj/H798udnr50fMnrCXh+XKqgvhxC2L7TcZBFrEWx+0KIDa6/K0ao5fj757eUc6sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hAA5Hp2Z;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A6B606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 08:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A6B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hAA5Hp2Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797584397; x=1829120397;
  h=date:from:to:cc:subject:message-id;
  bh=DpXi9drAIqdFPW6bVbstKLgPjJn+BsPuDMp7IwqKwSQ=;
  b=hAA5Hp2ZL8LOxT8q8BPCADcn3UCJMZiK/hI14wv7gER5ZS2FZkESM2DU
   Q8A0NaOw6OYa6qJCmQmg6/9KgRyZAUxlH4XmNHn15abwyJ+jc7bH2fMbc
   BqCkX1x7BPnbDTjLdEAMYuc1zZpqfEcLQ6BatAurKFaiawGgxlRyF9eiq
   85QQ7osNBLva533T8BdLgx9HKqI/chWD4w0z4mRO6Jsi52EI72oNnZE9q
   4RTOZk0pSPb4tp4jrQaA8/GPQwCMN1k+i0/fNpLzgIZDI6RAaZ7hfGpye
   LabES+ZKtcHFkw7i6UfbT4scey1ETws3LBHHH4BRes9BQgtIPtGpJeAKl
   A==;
X-CSE-ConnectionGUID: SGy8ADRhSWyYUlQ1BQYVSA==
X-CSE-MsgGUID: ZEytb2ObRAC+lbelyvZzoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6729288"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6729288"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:59:57 -0800
X-CSE-ConnectionGUID: Jzpq3qHMQlWSYshy5OXkMA==
X-CSE-MsgGUID: XRPiw/DdR+yW29j4g2wO2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17876586"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 00:59:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeToe-000000004WP-1NI0;
	Fri, 18 Dec 2026 08:59:52 +0000
Date: Fri, 18 Dec 2026 09:59:36 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [soc:qcom/arm64-dt-3 397/433]
 arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dtb: pmic@7 (qcom,pm8550):
 typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
Message-ID: <20261218095254.xGMrfTWr-lkp@intel.com>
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
TO: Neil Armstrong <neil.armstrong@linaro.org>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git qcom/arm64-dt-3
head:   457855803966543b2fa0d6407e87df50820ec572
commit: fbe399f1ce065449e8d81a85b9a3e6bbdf946c3b [397/433] arm64: dts: qcom: pm8550b: add USB VBUS regulator and Type-C nodes
:::::: branch date: 4 days ago
:::::: commit date: 7 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261218/20261218095254.xGMrfTWr-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218095254.xGMrfTWr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218095254.xGMrfTWr-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4384.27-4439.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4289.27-4363.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2mini.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2mini.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2mini.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2mini.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2mini.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4289.27-4363.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4289.27-4363.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4384.27-4439.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
>> arch/arm64/boot/dts/qcom/qcs8550-retroidpocket-nova.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-retroidpocket-nova.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-retroidpocket-nova.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/qcs8550-retroidpocket-nova.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-retroidpocket-nova.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
>> arch/arm64/boot/dts/qcom/qcs8550-retroidpocket-rp6.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-retroidpocket-rp6.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-retroidpocket-rp6.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/qcs8550-retroidpocket-rp6.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/qcs8550-retroidpocket-rp6.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4289.27-4363.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4384.27-4439.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8550-hdk.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8550-hdk.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4384.27-4439.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8550-mtp.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-mtp.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-mtp.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8550-mtp.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8550-mtp.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4384.27-4439.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8550-qrd.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-qrd.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-qrd.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8550-qrd.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8550-qrd.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4289.27-4363.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4384.27-4439.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4289.27-4363.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4384.27-4439.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
   arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts:1426.29-1429.4: Warning (unit_address_vs_reg): /reserved-memory/lost-reg-mem: node has a reg or ranges property, but no unit name
   arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts:1436.31-1440.4: Warning (unit_address_vs_reg): /reserved-memory/splash-region: node has a reg or ranges property, but no unit name
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5860.27-5916.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
   arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dtb: watchdog@17411000 (qcom,apss-wdt-sm8650): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected
   	'qcom,kpss-timer' was expected
   	from schema $id: http://devicetree.org/schemas/watchdog/qcom-wdt.yaml
--
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5763.27-5838.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5860.27-5916.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8650-hdk.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8650-hdk.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
   arch/arm64/boot/dts/qcom/sm8650-hdk.dtb: watchdog@17411000 (qcom,apss-wdt-sm8650): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected
   	'qcom,kpss-timer' was expected
   	from schema $id: http://devicetree.org/schemas/watchdog/qcom-wdt.yaml
--
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5860.27-5916.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8650-mtp.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-mtp.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-mtp.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8650-mtp.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8650-mtp.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
   arch/arm64/boot/dts/qcom/sm8650-mtp.dtb: watchdog@17411000 (qcom,apss-wdt-sm8650): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected
   	'qcom,kpss-timer' was expected
   	from schema $id: http://devicetree.org/schemas/watchdog/qcom-wdt.yaml
--
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5860.27-5916.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8650-qrd.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-qrd.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-qrd.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8650-qrd.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8650-qrd.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
   arch/arm64/boot/dts/qcom/sm8650-qrd.dtb: watchdog@17411000 (qcom,apss-wdt-sm8650): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected
   	'qcom,kpss-timer' was expected
   	from schema $id: http://devicetree.org/schemas/watchdog/qcom-wdt.yaml
--
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5763.27-5838.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5860.27-5916.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
   arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: watchdog@17411000 (qcom,apss-wdt-sm8650): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected
   	'qcom,kpss-timer' was expected
   	from schema $id: http://devicetree.org/schemas/watchdog/qcom-wdt.yaml
--
>> arch/arm64/boot/dts/qcom/sm8550-hdk-display-card-rear-camera-card.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk-display-card-rear-camera-card.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk-display-card-rear-camera-card.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8550-hdk-display-card-rear-camera-card.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk-display-card-rear-camera-card.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
>> arch/arm64/boot/dts/qcom/sm8550-hdk-display-card.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk-display-card.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk-display-card.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8550-hdk-display-card.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk-display-card.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
>> arch/arm64/boot/dts/qcom/sm8550-hdk-rear-camera-card.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk-rear-camera-card.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk-rear-camera-card.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8550-hdk-rear-camera-card.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8550-hdk-rear-camera-card.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
--
>> arch/arm64/boot/dts/qcom/sm8650-hdk-display-card-rear-camera-card.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk-display-card-rear-camera-card.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk-display-card-rear-camera-card.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8650-hdk-display-card-rear-camera-card.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk-display-card-rear-camera-card.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
   arch/arm64/boot/dts/qcom/sm8650-hdk-display-card-rear-camera-card.dtb: watchdog@17411000 (qcom,apss-wdt-sm8650): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected
   	'qcom,kpss-timer' was expected
   	from schema $id: http://devicetree.org/schemas/watchdog/qcom-wdt.yaml
--
>> arch/arm64/boot/dts/qcom/sm8650-hdk-display-card.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk-display-card.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk-display-card.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8650-hdk-display-card.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk-display-card.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
   arch/arm64/boot/dts/qcom/sm8650-hdk-display-card.dtb: watchdog@17411000 (qcom,apss-wdt-sm8650): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected
   	'qcom,kpss-timer' was expected
   	from schema $id: http://devicetree.org/schemas/watchdog/qcom-wdt.yaml
--
>> arch/arm64/boot/dts/qcom/sm8650-hdk-rear-camera-card.dtb: pmic@7 (qcom,pm8550): typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk-rear-camera-card.dtb: pmic@7 (qcom,pm8550): usb-vbus-regulator@2700:compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-vbus-reg'] is too short
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm8150b-vbus-reg', 'qcom,pm4125-vbus-reg']
   	'qcom,pm8550b-vbus-reg' is not one of ['qcom,pm6150-vbus-reg', 'qcom,pm7250b-vbus-reg', 'qcom,pmi632-vbus-reg']
   	from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk-rear-camera-card.dtb: /soc@0/spmi@c400000/pmic@7/usb-vbus-regulator@2700: failed to match any schema with compatible: ['qcom,pm8550b-vbus-reg']
>> arch/arm64/boot/dts/qcom/sm8650-hdk-rear-camera-card.dtb: typec@2b00 (qcom,pm8550b-typec): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,pm8550b-typec', 'qcom,pm8150b-typec'] is too long
   	'qcom,pm8550b-typec' is not one of ['qcom,pmi632-typec', 'qcom,pm8150b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm6150-typec', 'qcom,pm7250b-typec']
   	'qcom,pm8550b-typec' is not one of ['qcom,pm4125-typec']
   	'qcom,pmi632-typec' was expected
   	from schema $id: http://devicetree.org/schemas/usb/qcom,pmic-typec.yaml
>> arch/arm64/boot/dts/qcom/sm8650-hdk-rear-camera-card.dtb: /soc@0/spmi@c400000/pmic@7/typec@2b00: failed to match any schema with compatible: ['qcom,pm8550b-typec', 'qcom,pm8150b-typec']
   arch/arm64/boot/dts/qcom/sm8650-hdk-rear-camera-card.dtb: watchdog@17411000 (qcom,apss-wdt-sm8650): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8650', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8650' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected
   	'qcom,kpss-timer' was expected
   	from schema $id: http://devicetree.org/schemas/watchdog/qcom-wdt.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
