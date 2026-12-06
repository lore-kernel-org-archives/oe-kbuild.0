Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556540;
	b=ol9TCHDU/Pjm5T+OKLaBsE+aaOir1CbTEG3+0zR+jqrTchUhu19ZwZtJSpLLt+MVYk6g
	 3Dmr/0WjPhgy7IAPwRVD0VTIoxlFlDHnUPFV62P5eSyJN8k054C8YWO6fJe+K16NAmodQ
	 CVeA6NBaaTexK7HEldk40Er0phYg++ntvW6OtcNiNMguXZMHeww7pWLwh+YoFmn0zcwLb
	 Wv6OVN+J075iTVm2aCihe+HKV68ZmT/B0BZ6BsaVr0C0l5HfESV+12qjMZceXgXZBIABy
	 FYjObfWMTcxaK3Ug7G9LYGYR8rCaG6tavaNvqIoPJEECXhmNFFJAxkAq9lS0ZCIB5Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556540;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oiA/33ZlG3Aa+mRAtube2+/WCnGy7U+T734OqCU1GKU=;
	b=tj4XuPRfBN+6bjOPexILC+GeB2HpRNoZbeNHSiie6IVypzsxFCZz8aiBtPcdqLyZEcVJ
	 gvqHOp8iBCifFkCQIRWnCkJ2HONa01Vj2S7rIijKGs4m5fkUVOq8k+0EgCucRHEOUnxWS
	 Q+yKyQY1e92yZMVmpvbH4Sx7mRj+UQE774wYeY1AYihgbi4EcDOpI0n6oHO1KfCRkiEqB
	 VreFlBzHCoGsCPa/urRrh+D+zCDqwxOcuSFhZulXaPvaauRogBrzKX/SnkWL3a/Q3vt4q
	 xJueMh5UC7+ERxNUXcgfgFncr3EOuujMict+ViffhUZH3QM+2yWuViItZHZV4B9jrcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QAp8zB5J;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62508606A685
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62508606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QAp8zB5J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556539; x=1828092539;
  h=date:from:to:cc:subject:message-id;
  bh=oiA/33ZlG3Aa+mRAtube2+/WCnGy7U+T734OqCU1GKU=;
  b=QAp8zB5JY/93qCcvlnGMU6NZdV3DnnIw1cm8vSq4Y3IvCCNVB0LK+J63
   PEoaJRLPl5mL5S5F67whuG902QoymPUBj0zmNKNP5BO5jc2I9gTlpWV8f
   6Iw5+CXZt2ZlSjGN7cbPzA2iLe85RmnWnsGnAFge+XSxuCgrPjnEREuO+
   s3jBkmhVBSgjEVbz9tMZA/WTiXliwf96bk9qct1+jfZ8wSFeRk84R9+rO
   msZWBmH+AP6ET6H65nFT1PCXHuxl1keRBGJQ3SUOgIIAA8CEHPIzeBog+
   Mqpss1Gis9yq/+aFIrd76wSRS19C9facBAT/wbdiRR1Y+c4OEcKH6ZKli
   A==;
X-CSE-ConnectionGUID: k5u7O2sGSU6dzDa8bxW9sQ==
X-CSE-MsgGUID: 2OY/KV/ZQfWGnWnHhGs9EQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393308"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393308"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: woSUmvZgRe+iqqLMS6HesQ==
X-CSE-MsgGUID: PbyMvUieROOmrqsbksi+4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930816"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004wR-41x3;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 237/292]
 arch/arm64/boot/dts/qcom/msm8996-mtp.dtb: /soc@0/syscon@9a10000: failed to
 match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
Message-ID: <20261204213108.OqwaX639-lkp@intel.com>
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
TO: "Rob Herring (Arm)" <robh@kernel.org>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Krzysztof Kozlowski <krzk@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   59a04ef66f4e975e2101f23af56ea31f20db17b5
commit: c63952ebc90cfbfc15ff06480a0426c08b16e539 [237/292] arm64: dts: qcom: Add MSM8996 SAW3 syscon compatible
:::::: branch date: 3 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261204/20261204213108.OqwaX639-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204213108.OqwaX639-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204213108.OqwaX639-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1052.26-1103.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@994000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1122.26-1173.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@996000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996-mtp.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996-mtp.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
>> arch/arm64/boot/dts/qcom/msm8996-mtp.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1052.26-1103.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@994000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1122.26-1173.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@996000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8994.dtsi:131.9-150.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@400f000/pmic@1: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996-oneplus3.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996-oneplus3.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
>> arch/arm64/boot/dts/qcom/msm8996-oneplus3.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1052.26-1103.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@994000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1122.26-1173.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@996000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8994.dtsi:131.9-150.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@400f000/pmic@1: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
>> arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1122.26-1173.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@996000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8994.dtsi:131.9-150.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@400f000/pmic@1: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pmi8994.dtsi:40.20-48.5: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@400f000/pmic@3/pwm: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996.dtsi:3334.27-3349.5: Warning (avoid_unnecessary_addr_size): /soc@0/i2c@7577000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone-dora.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone-dora.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
>> arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone-dora.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1052.26-1103.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@994000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1122.26-1173.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@996000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8994.dtsi:131.9-150.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@400f000/pmic@1: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pmi8994.dtsi:40.20-48.5: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@400f000/pmic@3/pwm: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone-kagura.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone-kagura.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
>> arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone-kagura.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1052.26-1103.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@994000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1122.26-1173.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@996000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8994.dtsi:131.9-150.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@400f000/pmic@1: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pmi8994.dtsi:40.20-48.5: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@400f000/pmic@3/pwm: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone-keyaki.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone-keyaki.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
>> arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone-keyaki.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   arch/arm64/boot/dts/qcom/msm8996-xiaomi-gemini.dtb: panel@0 (jdi,fhd-r63452): 'power-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/display/panel/panel-simple-dsi.yaml
   arch/arm64/boot/dts/qcom/msm8996-xiaomi-gemini.dtb: usb@6af8800 (qcom,msm8996-dwc3): 'extcon' does not match any of the regexes: '^pinctrl-[0-9]+$', '^usb@[0-9a-f]+$'
   	from schema $id: http://devicetree.org/schemas/usb/qcom,dwc3.yaml
   arch/arm64/boot/dts/qcom/msm8996-xiaomi-gemini.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996-xiaomi-gemini.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'vdd-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996-xiaomi-gemini.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
>> arch/arm64/boot/dts/qcom/msm8996-xiaomi-gemini.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   	from schema $id: http://devicetree.org/schemas/clock/qcom,msm8996-apcc.yaml
   arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-natrium.dtb: /soc@0/clock-controller@6400000: failed to match any schema with compatible: ['qcom,msm8996pro-apcc', 'qcom,msm8996-apcc']
   arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-natrium.dtb: usb@6af8800 (qcom,msm8996-dwc3): 'extcon' does not match any of the regexes: '^pinctrl-[0-9]+$', '^usb@[0-9a-f]+$'
   	from schema $id: http://devicetree.org/schemas/usb/qcom,dwc3.yaml
   arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-natrium.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-natrium.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'vdd-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-natrium.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
>> arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-natrium.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   	from schema $id: http://devicetree.org/schemas/clock/qcom,msm8996-apcc.yaml
   arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-scorpio.dtb: /soc@0/clock-controller@6400000: failed to match any schema with compatible: ['qcom,msm8996pro-apcc', 'qcom,msm8996-apcc']
   arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-scorpio.dtb: usb@6af8800 (qcom,msm8996-dwc3): 'extcon' does not match any of the regexes: '^pinctrl-[0-9]+$', '^usb@[0-9a-f]+$'
   	from schema $id: http://devicetree.org/schemas/usb/qcom,dwc3.yaml
   arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-scorpio.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-scorpio.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'vdd-supply' is a required property
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-scorpio.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
>> arch/arm64/boot/dts/qcom/msm8996pro-xiaomi-scorpio.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1122.26-1173.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@996000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8994.dtsi:131.9-150.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@400f000/pmic@1: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/apq8096-db820c.dtb: usb@6af8800 (qcom,msm8996-dwc3): 'extcon' does not match any of the regexes: '^pinctrl-[0-9]+$', '^usb@[0-9a-f]+$'
   	from schema $id: http://devicetree.org/schemas/usb/qcom,dwc3.yaml
   arch/arm64/boot/dts/qcom/apq8096-db820c.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/apq8096-db820c.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/apq8096-db820c.dtb: usb@76f8800 (qcom,msm8996-dwc3): 'extcon' does not match any of the regexes: '^pinctrl-[0-9]+$', '^usb@[0-9a-f]+$'
   	from schema $id: http://devicetree.org/schemas/usb/qcom,dwc3.yaml
>> arch/arm64/boot/dts/qcom/apq8096-db820c.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   	from schema $id: http://devicetree.org/schemas/clock/qcom,msm8996-apcc.yaml
   arch/arm64/boot/dts/qcom/apq8096sg-db820c.dtb: /soc@0/clock-controller@6400000: failed to match any schema with compatible: ['qcom,msm8996pro-apcc', 'qcom,msm8996-apcc']
   arch/arm64/boot/dts/qcom/apq8096sg-db820c.dtb: usb@6af8800 (qcom,msm8996-dwc3): 'extcon' does not match any of the regexes: '^pinctrl-[0-9]+$', '^usb@[0-9a-f]+$'
   	from schema $id: http://devicetree.org/schemas/usb/qcom,dwc3.yaml
   arch/arm64/boot/dts/qcom/apq8096sg-db820c.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/apq8096sg-db820c.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/apq8096sg-db820c.dtb: usb@76f8800 (qcom,msm8996-dwc3): 'extcon' does not match any of the regexes: '^pinctrl-[0-9]+$', '^usb@[0-9a-f]+$'
   	from schema $id: http://devicetree.org/schemas/usb/qcom,dwc3.yaml
>> arch/arm64/boot/dts/qcom/apq8096sg-db820c.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
--
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1052.26-1103.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@994000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/msm8996.dtsi:1122.26-1173.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@900000/dsi@996000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/pm8994.dtsi:131.9-150.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@400f000/pmic@1: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/apq8096-ifc6640.dtb: phy@7411000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
   arch/arm64/boot/dts/qcom/apq8096-ifc6640.dtb: phy@7412000 (qcom,msm8996-qusb2-phy): 'power-domains', 'required-opps' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/qcom,qusb2-phy.yaml
>> arch/arm64/boot/dts/qcom/apq8096-ifc6640.dtb: /soc@0/syscon@9a10000: failed to match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
