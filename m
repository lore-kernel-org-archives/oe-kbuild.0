Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=yXRw6Di2lJ/P+GAHEhKM2FGaIrjdeVO95f0cAKnoMgOTgVw1Jb+1qQhLd5PSe7UZznT0
	 QoyhKQFBSlCYf4O5PtfoQZwrf3r+KH/6a2KP5u+1/jvesVCC0qCWqwvM9ggWyXF60eJZk
	 +34KyRigo5kkN6GSxJchwOOoBVd4jBqnOLyjj5w6r2iK/MKEbvJhvE3Ty8VDXltHW6/2D
	 +NQj3W2+XnvjHzjOVDIQZvRyoypXmKsT8BTzftjFqWCmxy0uXjY8B9I+yVWAC+gETno0v
	 kvl4thwMeXc8yoamQltyaqaG6muWkN9aI7r0Hp5fOVxZjY7Zf+G37cfTOJCp9bHntPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=CpstIIHF+lRG8xmVn51tPmjT8r3MHoVzQXs0Qkj51SA=;
	b=d8/pjRTQNUZUekOIGNUF67+aUWUw4v25brmHGxkCunyXa8kyNegEZlYbrT/+CWx/05yi
	 JF/YI3q9qoTpWpT9UMFyAjLuq4FfhcE6lm+5Qt5Ca2BW+Lh72Vm9+qajxitXwcQ24/wTJ
	 mNT8PCdmfHAuFxVsegPV7Up1dDUkAdAFsmjm71rw4XqYKkTZ1ANNtrPbcumhNNBBrMUud
	 7EhiH5A8x5o0JttQ78OEWhfATasxoJ9sw6ku88o1jRAsyVKl/mgRvW5ArUlC53ph9dhwH
	 csOQnh9NBxIzXeVyfI/ssQRW2KbyMdxkTv14bl8EX45XoCuKOyO0o+DRwDI6hlzVWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SN5yuxmC;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C405606A33A
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C405606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SN5yuxmC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556476; x=1828092476;
  h=date:from:to:cc:subject:message-id;
  bh=CpstIIHF+lRG8xmVn51tPmjT8r3MHoVzQXs0Qkj51SA=;
  b=SN5yuxmCNNienqS5Y5UFP65A3YlBW7X0Bk8Oj2KPVaQj1SzTsit5yTIQ
   56GGcmblT3urFnPXu/gPeOX9jIaqyjYliVAj+ZaOMRb/oHE/Z1rNJi0Jm
   F6HdOTwaD7VoqNL/JBKhhkn9eedeDLbCrNBpNFUakZfRyZQZzPBsHeBXy
   0n1kscsvBJNNsPZ+vDhz99yDdaDZUBzt7o/cD+iLWmwtLzf+zAcHiD8sR
   nYsYsERdbzf3nYIXwL2afGDkzIseIWDgyCnedWF2YotXejvswXqjfwd5E
   2pR9juZom/eI1hm8I03LNGxSaj5eTqUboqCFDDGZHo5J2bEuzqc3ryFYX
   w==;
X-CSE-ConnectionGUID: Zy7LslB+Q3O4R3V/0VaooQ==
X-CSE-MsgGUID: R3Ydx6MORfmx9oQnvoHSTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498630"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498630"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: SR1iDB+3RLScvtHFpuv24g==
X-CSE-MsgGUID: a49PObBgQS6WcB7bmTz+tQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14803994"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004td-3st7;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 238/281]
 arch/arm64/boot/dts/qcom/sa8155p-adp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc):
 clock-names: ['core_clk', 'bus_aggr_clk', 'iface_clk', 'core_clk_unipro',
 'ref_clk', 'tx_lane0_sync_clk', 'rx_lane0_sync_clk', 'rx_lane1_sync_clk'] is
 too short
Message-ID: <20261204135326.WrLFO2MW-lkp@intel.com>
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
TO: Andrew Gigena <mail@andrewgigena.dev>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Krzysztof Kozlowski <krzk@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   a8e134dfba89f48d7db7716093e4373ec460ba4d
commit: 0f4c79d8042b659986784c4a5e9fe7a2352cdb41 [238/281] arm64: dts: qcom: sm8150: use standalone ICE for UFS
:::::: branch date: 23 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261204/20261204135326.WrLFO2MW-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204135326.WrLFO2MW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204135326.WrLFO2MW-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sm8150.dtsi:3999.27-4073.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8150.dtsi:4094.27-4149.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sa8155p-adp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clock-names: ['core_clk', 'bus_aggr_clk', 'iface_clk', 'core_clk_unipro', 'ref_clk', 'tx_lane0_sync_clk', 'rx_lane0_sync_clk', 'rx_lane1_sync_clk'] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sa8155p-adp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clocks: [[46, 157], [46, 3], [46, 156], [46, 169], [42, 0], [46, 168], [46, 166], [46, 167]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sa8155p-adp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): reg: [[0, 30949376, 0, 9472]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sa8155p-adp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): 'reg-names' is a required property
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sa8155p-adp.dtb: crypto@1d90000 (qcom,sm8150-inline-crypto-engine): compatible:0: 'qcom,sm8150-inline-crypto-engine' is not one of ['qcom,eliza-inline-crypto-engine', 'qcom,hawi-inline-crypto-engine', 'qcom,kaanapali-inline-crypto-engine', 'qcom,maili-inline-crypto-engine', 'qcom,milos-inline-crypto-engine', 'qcom,nord-inline-crypto-engine', 'qcom,qcs8300-inline-crypto-engine', 'qcom,sa8775p-inline-crypto-engine', 'qcom,sc7180-inline-crypto-engine', 'qcom,sc7280-inline-crypto-engine', 'qcom,shikra-inline-crypto-engine', 'qcom,sm8450-inline-crypto-engine', 'qcom,sm8550-inline-crypto-engine', 'qcom,sm8650-inline-crypto-engine', 'qcom,sm8750-inline-crypto-engine', 'qcom,x1e80100-inline-crypto-engine']
   	from schema $id: http://devicetree.org/schemas/crypto/qcom,inline-crypto-engine.yaml
>> arch/arm64/boot/dts/qcom/sa8155p-adp.dtb: /soc@0/crypto@1d90000: failed to match any schema with compatible: ['qcom,sm8150-inline-crypto-engine', 'qcom,inline-crypto-engine']
--
   arch/arm64/boot/dts/qcom/sm8150.dtsi:3999.27-4073.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8150.dtsi:4094.27-4149.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8150b.dtsi:163.9-178.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@c440000/pmic@3: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8150-hdk.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clock-names: ['core_clk', 'bus_aggr_clk', 'iface_clk', 'core_clk_unipro', 'ref_clk', 'tx_lane0_sync_clk', 'rx_lane0_sync_clk', 'rx_lane1_sync_clk'] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-hdk.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clocks: [[46, 157], [46, 3], [46, 156], [46, 169], [42, 0], [46, 168], [46, 166], [46, 167]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-hdk.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): reg: [[0, 30949376, 0, 9472]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-hdk.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): 'reg-names' is a required property
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-hdk.dtb: crypto@1d90000 (qcom,sm8150-inline-crypto-engine): compatible:0: 'qcom,sm8150-inline-crypto-engine' is not one of ['qcom,eliza-inline-crypto-engine', 'qcom,hawi-inline-crypto-engine', 'qcom,kaanapali-inline-crypto-engine', 'qcom,maili-inline-crypto-engine', 'qcom,milos-inline-crypto-engine', 'qcom,nord-inline-crypto-engine', 'qcom,qcs8300-inline-crypto-engine', 'qcom,sa8775p-inline-crypto-engine', 'qcom,sc7180-inline-crypto-engine', 'qcom,sc7280-inline-crypto-engine', 'qcom,shikra-inline-crypto-engine', 'qcom,sm8450-inline-crypto-engine', 'qcom,sm8550-inline-crypto-engine', 'qcom,sm8650-inline-crypto-engine', 'qcom,sm8750-inline-crypto-engine', 'qcom,x1e80100-inline-crypto-engine']
   	from schema $id: http://devicetree.org/schemas/crypto/qcom,inline-crypto-engine.yaml
>> arch/arm64/boot/dts/qcom/sm8150-hdk.dtb: /soc@0/crypto@1d90000: failed to match any schema with compatible: ['qcom,sm8150-inline-crypto-engine', 'qcom,inline-crypto-engine']
--
   arch/arm64/boot/dts/qcom/sm8150.dtsi:3999.27-4073.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8150.dtsi:4094.27-4149.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8150b.dtsi:163.9-178.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@c440000/pmic@3: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8150-microsoft-surface-duo.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clock-names: ['core_clk', 'bus_aggr_clk', 'iface_clk', 'core_clk_unipro', 'ref_clk', 'tx_lane0_sync_clk', 'rx_lane0_sync_clk', 'rx_lane1_sync_clk'] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-microsoft-surface-duo.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clocks: [[46, 157], [46, 3], [46, 156], [46, 169], [42, 0], [46, 168], [46, 166], [46, 167]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-microsoft-surface-duo.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): reg: [[0, 30949376, 0, 9472]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-microsoft-surface-duo.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): 'reg-names' is a required property
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-microsoft-surface-duo.dtb: crypto@1d90000 (qcom,sm8150-inline-crypto-engine): compatible:0: 'qcom,sm8150-inline-crypto-engine' is not one of ['qcom,eliza-inline-crypto-engine', 'qcom,hawi-inline-crypto-engine', 'qcom,kaanapali-inline-crypto-engine', 'qcom,maili-inline-crypto-engine', 'qcom,milos-inline-crypto-engine', 'qcom,nord-inline-crypto-engine', 'qcom,qcs8300-inline-crypto-engine', 'qcom,sa8775p-inline-crypto-engine', 'qcom,sc7180-inline-crypto-engine', 'qcom,sc7280-inline-crypto-engine', 'qcom,shikra-inline-crypto-engine', 'qcom,sm8450-inline-crypto-engine', 'qcom,sm8550-inline-crypto-engine', 'qcom,sm8650-inline-crypto-engine', 'qcom,sm8750-inline-crypto-engine', 'qcom,x1e80100-inline-crypto-engine']
   	from schema $id: http://devicetree.org/schemas/crypto/qcom,inline-crypto-engine.yaml
>> arch/arm64/boot/dts/qcom/sm8150-microsoft-surface-duo.dtb: /soc@0/crypto@1d90000: failed to match any schema with compatible: ['qcom,sm8150-inline-crypto-engine', 'qcom,inline-crypto-engine']
--
   arch/arm64/boot/dts/qcom/sm8150.dtsi:3999.27-4073.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8150.dtsi:4094.27-4149.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8150b.dtsi:163.9-178.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@c440000/pmic@3: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8150-mtp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clock-names: ['core_clk', 'bus_aggr_clk', 'iface_clk', 'core_clk_unipro', 'ref_clk', 'tx_lane0_sync_clk', 'rx_lane0_sync_clk', 'rx_lane1_sync_clk'] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-mtp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clocks: [[46, 157], [46, 3], [46, 156], [46, 169], [42, 0], [46, 168], [46, 166], [46, 167]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-mtp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): reg: [[0, 30949376, 0, 9472]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-mtp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): 'reg-names' is a required property
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-mtp.dtb: crypto@1d90000 (qcom,sm8150-inline-crypto-engine): compatible:0: 'qcom,sm8150-inline-crypto-engine' is not one of ['qcom,eliza-inline-crypto-engine', 'qcom,hawi-inline-crypto-engine', 'qcom,kaanapali-inline-crypto-engine', 'qcom,maili-inline-crypto-engine', 'qcom,milos-inline-crypto-engine', 'qcom,nord-inline-crypto-engine', 'qcom,qcs8300-inline-crypto-engine', 'qcom,sa8775p-inline-crypto-engine', 'qcom,sc7180-inline-crypto-engine', 'qcom,sc7280-inline-crypto-engine', 'qcom,shikra-inline-crypto-engine', 'qcom,sm8450-inline-crypto-engine', 'qcom,sm8550-inline-crypto-engine', 'qcom,sm8650-inline-crypto-engine', 'qcom,sm8750-inline-crypto-engine', 'qcom,x1e80100-inline-crypto-engine']
   	from schema $id: http://devicetree.org/schemas/crypto/qcom,inline-crypto-engine.yaml
>> arch/arm64/boot/dts/qcom/sm8150-mtp.dtb: /soc@0/crypto@1d90000: failed to match any schema with compatible: ['qcom,sm8150-inline-crypto-engine', 'qcom,inline-crypto-engine']
--
   arch/arm64/boot/dts/qcom/sm8150.dtsi:3999.27-4073.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8150.dtsi:4094.27-4149.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8150b.dtsi:163.9-178.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@c440000/pmic@3: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano-bahamut.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clock-names: ['core_clk', 'bus_aggr_clk', 'iface_clk', 'core_clk_unipro', 'ref_clk', 'tx_lane0_sync_clk', 'rx_lane0_sync_clk', 'rx_lane1_sync_clk'] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano-bahamut.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clocks: [[2, 157], [2, 3], [2, 156], [2, 169], [43, 0], [2, 168], [2, 166], [2, 167]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano-bahamut.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): reg: [[0, 30949376, 0, 9472]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano-bahamut.dtb: crypto@1d90000 (qcom,sm8150-inline-crypto-engine): compatible:0: 'qcom,sm8150-inline-crypto-engine' is not one of ['qcom,eliza-inline-crypto-engine', 'qcom,hawi-inline-crypto-engine', 'qcom,kaanapali-inline-crypto-engine', 'qcom,maili-inline-crypto-engine', 'qcom,milos-inline-crypto-engine', 'qcom,nord-inline-crypto-engine', 'qcom,qcs8300-inline-crypto-engine', 'qcom,sa8775p-inline-crypto-engine', 'qcom,sc7180-inline-crypto-engine', 'qcom,sc7280-inline-crypto-engine', 'qcom,shikra-inline-crypto-engine', 'qcom,sm8450-inline-crypto-engine', 'qcom,sm8550-inline-crypto-engine', 'qcom,sm8650-inline-crypto-engine', 'qcom,sm8750-inline-crypto-engine', 'qcom,x1e80100-inline-crypto-engine']
   	from schema $id: http://devicetree.org/schemas/crypto/qcom,inline-crypto-engine.yaml
>> arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano-bahamut.dtb: /soc@0/crypto@1d90000: failed to match any schema with compatible: ['qcom,sm8150-inline-crypto-engine', 'qcom,inline-crypto-engine']
--
   arch/arm64/boot/dts/qcom/sm8150.dtsi:3999.27-4073.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8150.dtsi:4094.27-4149.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8150b.dtsi:163.9-178.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@c440000/pmic@3: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano-griffin.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clock-names: ['core_clk', 'bus_aggr_clk', 'iface_clk', 'core_clk_unipro', 'ref_clk', 'tx_lane0_sync_clk', 'rx_lane0_sync_clk', 'rx_lane1_sync_clk'] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano-griffin.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): clocks: [[2, 157], [2, 3], [2, 156], [2, 169], [43, 0], [2, 168], [2, 166], [2, 167]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano-griffin.dtb: ufshc@1d84000 (qcom,sm8150-ufshc): reg: [[0, 30949376, 0, 9472]] is too short
   	from schema $id: http://devicetree.org/schemas/ufs/qcom,ufs.yaml
>> arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano-griffin.dtb: crypto@1d90000 (qcom,sm8150-inline-crypto-engine): compatible:0: 'qcom,sm8150-inline-crypto-engine' is not one of ['qcom,eliza-inline-crypto-engine', 'qcom,hawi-inline-crypto-engine', 'qcom,kaanapali-inline-crypto-engine', 'qcom,maili-inline-crypto-engine', 'qcom,milos-inline-crypto-engine', 'qcom,nord-inline-crypto-engine', 'qcom,qcs8300-inline-crypto-engine', 'qcom,sa8775p-inline-crypto-engine', 'qcom,sc7180-inline-crypto-engine', 'qcom,sc7280-inline-crypto-engine', 'qcom,shikra-inline-crypto-engine', 'qcom,sm8450-inline-crypto-engine', 'qcom,sm8550-inline-crypto-engine', 'qcom,sm8650-inline-crypto-engine', 'qcom,sm8750-inline-crypto-engine', 'qcom,x1e80100-inline-crypto-engine']
   	from schema $id: http://devicetree.org/schemas/crypto/qcom,inline-crypto-engine.yaml
>> arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano-griffin.dtb: /soc@0/crypto@1d90000: failed to match any schema with compatible: ['qcom,sm8150-inline-crypto-engine', 'qcom,inline-crypto-engine']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
