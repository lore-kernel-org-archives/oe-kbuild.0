Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050260;
	b=mPqtmQU+PeBlohmLFzgT9FUjz4hcDL/FGPGTaJ0Cx95m0Qg6uJOsg1Idk/zK9wvitFwq
	 An+JylGebEdidCntN1ws8SQtlJNos/Lw3ifyyvP5P5Pg9tSpxwK+h9BHnHNfOVk5exAbw
	 M8bFFyXZ4AAGU35HbPWXuh38NDqXAqLcwQKcNuwYW9xDKnJCknA53YFaFtCc+vvGdCxXT
	 rmHxXBzgrSBqjHgtaVy590H+7f2ZZcZxPt0NxXdwiMh/bMP7eswxXZNvEWeFXgpA22Eg8
	 RTjvYk0h43Uufl2Ck540V/psi6wrO74fvrYWb50yJ22S42ZRX7zxw/M1Wjp36qaRpXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050260;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NcSovyZ6lDN127XTcEIqo+VxVYvbjgnyLo6uGt9LfyY=;
	b=eeUcPt8mTjb0EBTASdi1w/WpyvkPJZK4TMdprAWVI1eyUoG9j5lhjEKT/Di3muPcXGAp
	 rasyQCl9XyI6wSr+PCclV6g5NPBy5YHWneBpgF7t+JU5j2s6Jrbvm2wGm9Vz1e38MYEHS
	 rHr4T4azXFGe+8eQfWduJOX8ehwanqEbFDhneIt/e75qCCif6sxXj5ifcP6E0wlNkdmv8
	 4ViQnYsI7CFxOl5doGsTcUALxXuCs0wCg4vRdHXiX7aNWebE0UqfMKJoTkNWV+wdTR4n/
	 5xBX92rahT3Mu9i0eE0qS0Qp/3ctIxPXHk9C/3Byzj0OYkrddJphvpJ6B9D1I+g0Urg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M87IP5X4;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C052A606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 04:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C052A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M87IP5X4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797050259; x=1828586259;
  h=date:from:to:cc:subject:message-id;
  bh=NcSovyZ6lDN127XTcEIqo+VxVYvbjgnyLo6uGt9LfyY=;
  b=M87IP5X4ZfGC7vmGz8UyO3tftzgnuCqqmd++WdbvQOFS7RiwepiIWYH6
   0OscLTVOkQ+pDqFXf4PjiYrDin/tEI5YYKLhJQ8Kmhws/j6QTZqwPZamh
   eR448JVjynTtugrm2N+SZc9S60lfMDJbkAXsb0z7C1me/LhOi7+zyX4cb
   P/eMfeRS+lXXTHo7eeUEHiGxArdw0pnBFtqfYt7knwlinqwXMO936ICeX
   KdRj5ETkuwRKccjO8HHW33l0DoZrfvWZuCBAk1NDeZK0kXEbFlaWrVksx
   j9Uokx4TkGXBYaD8eXdXnNeBDEcn+igbzfY4JxTuosmlqh7NIx0Ej+WJi
   w==;
X-CSE-ConnectionGUID: 92PlXF+tT8KRObsTLnmcOw==
X-CSE-MsgGUID: CrI+PMDuTqOWXBjQxMuF8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5957642"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5957642"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:37:39 -0800
X-CSE-ConnectionGUID: henGvyfBStyPp5rp4oN68w==
X-CSE-MsgGUID: vb+mh97gRU6/CObcpBUofg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16051563"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 11 Dec 2026 20:37:38 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcErX-0000000026R-32Ql;
	Sat, 12 Dec 2026 04:37:35 +0000
Date: Sat, 12 Dec 2026 05:37:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 238/406]
 arch/arm64/boot/dts/qcom/sa8155p-adp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc):
 clock-names: ['core_clk', 'bus_aggr_clk', 'iface_clk', 'core_clk_unipro',
 'ref_clk', 'tx_lane0_sync_clk', 'rx_lane0_sync_clk', 'rx_lane1_sync_clk'] is
 too short
Message-ID: <20261212052855.eU2iWxxo-lkp@intel.com>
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
head:   90a44fb36062b767370792952417b1bf5ba729dd
commit: 0f4c79d8042b659986784c4a5e9fe7a2352cdb41 [238/406] arm64: dts: qcom: sm8150: use standalone ICE for UFS
:::::: branch date: 10 hours ago
:::::: commit date: 9 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212052855.eU2iWxxo-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212052855.eU2iWxxo-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212052855.eU2iWxxo-lkp@intel.com/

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
