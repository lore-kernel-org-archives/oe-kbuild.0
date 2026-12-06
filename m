Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556602;
	b=wNZswwt6DsPq85XnNBo/qvGF7o7xplGqBgMBuMaRRsNGWUjffG0fhr21cXO4y+yXRnZb
	 BA0XwgkZ6gYF6G0/Y7WRX+d1FmOQ2w2loPT9iPoR7vSbQjpITCyVOKpMP6lSRdIBGhZvV
	 6RQufn0UjrILnmDpJq6FyiisZZKM8bq2/9i/SGoB6Mcsj5bb79r0VWKnyWIFJrFlGBgul
	 bRH280wShtRFo57++XjkVd5ekrcatX51TIi4hliLcD5SETtB0xoxPCFpK6YssHiQNW2Qe
	 e+iqrL13qSr8O47VWIig3Na0mKKJ9yPA10T+dq1vQnYWu2BOfVX2gWVeqm1yOZNeJ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556602;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UsYrS9a9z+UvG/QMgRiyANT3x1THpkMO5zxJE04J/TQ=;
	b=XIN7T5Jy+vPY7ny6A5h62BfyYaheajCCM5kUV67/rkgX69s7zwz/pk2OXCaRexaOxLJ1
	 ttXi6Qo3z8kSGi95eXNHIxBPuy1G1f6EFL7JyRCJTKm4S6whCvcCe9+Sni6qFIx1Zcau6
	 ws+O79dho/AZAgHH/SB+M4+9Cjf4j0yRNiWby6qubFxLHp9iOtTA8T67iA2MWm+W1tiVg
	 R53fZP3sDGlg/i+6JB92+nzGQfZxQsUlS7wzm0lVekKpkrbDbjR0ies61NNl81Yqy8jSK
	 ixs4RrpcyxhktoEmyuCya17TwfukNboSE340YQicrMSvrgEoMPAZ2LjJJfiGbiRaUNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LWo+IqHD;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206A6606A687
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 206A6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LWo+IqHD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556602; x=1828092602;
  h=date:from:to:cc:subject:message-id;
  bh=UsYrS9a9z+UvG/QMgRiyANT3x1THpkMO5zxJE04J/TQ=;
  b=LWo+IqHDFz72U15uIyaCO6P+lPQW50hfpOFuwd9NyNj5AI5BDO6dRPN+
   sI1/OnMJ9eS7g9+hRRy9MMpw/QKtyGzLYKDxF3+3/wan8ARP9sY86Xq7G
   a1gHY+kcG+kyR8wciKj28fp4Jaegah/wI+cNy6i9WMoycl1tev9J1ONsP
   gYMqMS5mfx68jrdDMlMfKzPNsxuWB1CoyQSZsjn8+48dSbcfaMGKQQocG
   XLSB3Twx4RkkiQpNt+DhT8/+oQnEyoVE/mPGNjdZRg2toD28KvnKHeLBX
   334V1UnSG3kzWxVGxLo4Sgow95IYN/FnPO/8jskcjPm+/CnIwlNZ+/beB
   Q==;
X-CSE-ConnectionGUID: O1aRlcQ7SY6xXkrLpBGlug==
X-CSE-MsgGUID: JU2qFARGTXOwHXKgUvuWJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455607"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455607"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: Lzn/XIvST1uNPNTwjUz9aQ==
X-CSE-MsgGUID: mg75c8T0TWaUZijlTI5kWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693662"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004zR-3tZD;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 237/364]
 arch/arm64/boot/dts/qcom/apq8096-db820c.dtb: /soc@0/syscon@9a10000: failed to
 match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
Message-ID: <20261206093931.2tTaELqu-lkp@intel.com>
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
head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
commit: c63952ebc90cfbfc15ff06480a0426c08b16e539 [237/364] arm64: dts: qcom: Add MSM8996 SAW3 syscon compatible
:::::: branch date: 4 hours ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261206/20261206093931.2tTaELqu-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206093931.2tTaELqu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206093931.2tTaELqu-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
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
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
