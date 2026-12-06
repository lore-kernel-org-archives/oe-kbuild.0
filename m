Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556540;
	b=TInuaf5KronWvHpgBqMD26PEWB3ZRXiCJd17aoCtIFPu7qg7SplMyUwr+UiKBQD3CJ3B
	 7Dtq9Bq9FaG91W4f+fnjAp6fSZb7fdAAGi+qHsBGw51fsxCnDsGo8n5zbID+OVWy0yty4
	 Z5KB0sSZt/S9qYqAkOH58m95Xtz5uzWPm8s2ZIvvIRWEFGXTBO8w4CHkw1yes/dBzlYWH
	 sZb1Dvtxl1XV8mCG+vPLPnhMXGjuLwZ6+6waCScqEChhqKEvWpD2aFjLpgFF85tAwAMuS
	 wuyRqDKuGC1mrAjHfsYQrI/rYqZGVjolwaGvhtilTWyqHd4vYYz2YOWDKg4xw86ZmgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556540;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mx/O/FZqDQwosz9ZjiimiHquVVnjSZ6VTVFWptKwRek=;
	b=ZFEM8bZeCjgUwRQGICcUIVo+ClMTqmREUxCrBXOFxTN+1XVT24BDDuShWG2M0AUDg00C
	 YhjwgMivJPCcCFU5VmOYu7m/VXEfsSkFcL5GMYuFXt6MYCNXQZQbQ6/xgjYTVaWYrIlx8
	 G0cKsHccZ1qFnXYUy/+eo/jxQGTMuxo1IlgAs25H3KRB+sbg6JPYEfj+6GwhmsPDdAwKx
	 Q1c8xP0JmQob7vJDAHwJVYZYTvh5jeURtVB1H6H8QjI/xaBJNitK9EwJ7gEaW507QZv2Z
	 uCNPlH3iYYTqPxkPLh4MzO/EwY0KGrlQ+MgTmZ8KCMKbL6sYtqAvGa0AkQaJW1tV31g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBnFSpuI;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C560606A6A5
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C560606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBnFSpuI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556540; x=1828092540;
  h=date:from:to:cc:subject:message-id;
  bh=mx/O/FZqDQwosz9ZjiimiHquVVnjSZ6VTVFWptKwRek=;
  b=kBnFSpuIX4gqHaJNwvoCuELtvwqyeNzjFqTv0SxUb3kQQtDGhpb7Hmjv
   hpcNyk+JbwBL9w226MdryePyZE799tM68eyds3TBzRRW2B8jtVSIfHAHB
   H9eCSZAfsvj091AZkiKDxtl2q/o5ZDijz7snnUtxYEWBfJDLLFUmhVnP2
   PyRPxQp35EKZl5hei6CcmAEEHMkdereVfzbQ8VzGhGkCLH3jigrXYKmv+
   kMeRdZQpcIduZiQyEOgDMVUtTwdylampuMpgMlP4zBfchX7GLTVPZZSho
   OC0YuvCqkLUmofR0FMmTin/UV5yOEEEikbWHwFAKL7Pj6MSVJRbAk/JFt
   w==;
X-CSE-ConnectionGUID: 6Wb1Q1FiQfqOzCmLRkISWA==
X-CSE-MsgGUID: 86F/gNN6SpKo1hgTFhKjvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393309"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393309"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: rvlzpFsxRpet+bB2F80F0A==
X-CSE-MsgGUID: QJDepoDsSFSvBl3N7AqjJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930818"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004wU-03pQ;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 238/363]
 arch/arm64/boot/dts/qcom/sa8155p-adp.dtb: ufshc@1d84000 (qcom,sm8150-ufshc):
 clock-names: ['core_clk', 'bus_aggr_clk', 'iface_clk', 'core_clk_unipro',
 'ref_clk', 'tx_lane0_sync_clk', 'rx_lane0_sync_clk', 'rx_lane1_sync_clk'] is
 too short
Message-ID: <20261205065831.XgzSZq81-lkp@intel.com>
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
head:   286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
commit: 0f4c79d8042b659986784c4a5e9fe7a2352cdb41 [238/363] arm64: dts: qcom: sm8150: use standalone ICE for UFS
:::::: branch date: 7 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205065831.XgzSZq81-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205065831.XgzSZq81-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205065831.XgzSZq81-lkp@intel.com/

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
