Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209693;
	b=UxIMNCxll2vNH2+C5nGi8KxvRo3iok9KekAFzCPZemZ+I88ksL4tWPv7HXfXT1awR03N
	 He0Mi2m5P6OhcGX6ZK5McO49dBAlAnyAHLQe283DJij65M2pA8LD4r0kPBTUm1JkFmC/n
	 7q6J6y/454TvwLU78N33R6iYvhgOAm71WxvnpmLuURouAT7UzwCFiHawzT97B95ic6GRa
	 Fead8ErfvAI2z5ppiVNWRlqE7kMS7hcIYbMt8+kvtdN+A25lRleIXYvH+/Ctn6e9lpP5r
	 vqPsvwF/tg7gnDhGC0Bbq3BQ546hilqtBdixyI/HCvr8FBlVjAgzIeWiPfguM+nfulg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209693;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VSnkg9fy+5tbmZAdrkWn33dlfUiEOI2QybaS4gU6Me0=;
	b=wJTK5aKxz8HLhtKPrSJFoQzwcR9Vnl+J91DTS0Skh5mjcOd9kiFfvxxxDohPaCG+VVLW
	 pN4f1BK0QpYrlZCRjD0UtZ//vWbgPCDH/HNy/2K7iwmBPwma/W9UprSvyRuOA3btNbOia
	 o+JarOx1SDmgu1Fxucg7xexIZtKeFvRuqrxZGDJAKdHuKXtXeXY32Zae7l9XgMjtS8pw+
	 Jga8DHghBkJgKIK5uRMyhE8jwnDZeKzYP9rsOZZgisGmCJdu7ld+zh+8jDoYwJ4Wx4fbG
	 Nca59ebJi2MbWfNhWy4bZVm3MClEBTxFoqswS62syuFceP7covuroGgzysROxwmCeJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P+xNB43h;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEA4606A329
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 00:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEA4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P+xNB43h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797209691; x=1828745691;
  h=date:from:to:cc:subject:message-id;
  bh=VSnkg9fy+5tbmZAdrkWn33dlfUiEOI2QybaS4gU6Me0=;
  b=P+xNB43hZw3pDY3LhqSqMAP6CkZhAMN30j0o0QUfWmS9USCXULFsyx6/
   50LDgqmA5WOu8Npb4DngfCU8xi77U6uBjpIyE6bUrSBJnkEdDVt52/9rx
   ECwnW/OqmCNdI4tdUmf/rS51kPcHIK6neYPGZdxoQTwf2SgFrYFoCg6Ee
   7PWkuBzWD3J4o4i+T0TVzjBBQpG5xCds8wgSaWz1tOzMM2HsPaQ9fLBa2
   YrHpLFk2IHU7/bD6w5D235tBAX30q+NcuTKLTK6fICDwg/Ojd2kfBrIfC
   804drQUjVlU/dxXvO4moLLR11kriYwDLVAQhM9qbMpyez7ca668/whLIb
   g==;
X-CSE-ConnectionGUID: 05IkScMeSB2MJUeWERUkVg==
X-CSE-MsgGUID: M+BBiHlDQZyO0ZxY3ud9ug==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6078699"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6078699"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 16:54:50 -0800
X-CSE-ConnectionGUID: Yprj5CM2QmS4XsQE8l7zHg==
X-CSE-MsgGUID: ZzpuLCBgQOGJOVApTZn+lQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18124815"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 13 Dec 2026 16:54:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcuL1-000000002iR-0zlR;
	Mon, 14 Dec 2026 00:54:47 +0000
Date: Mon, 14 Dec 2026 01:54:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 397/432]
 arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dtb: pmic@7 (qcom,pm8550):
 typec@2b00:compatible: 'oneOf' conditional failed, one must be fixed:
Message-ID: <20261214015116.ffjOt2wh-lkp@intel.com>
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
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   1f50819aee742e41d88a5fe7e4e3f87108e0eb40
commit: fbe399f1ce065449e8d81a85b9a3e6bbdf946c3b [397/432] arm64: dts: qcom: pm8550b: add USB VBUS regulator and Type-C nodes
:::::: branch date: 8 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214015116.ffjOt2wh-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214015116.ffjOt2wh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214015116.ffjOt2wh-lkp@intel.com/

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
