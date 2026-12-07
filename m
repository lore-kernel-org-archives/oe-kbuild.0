Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655777;
	b=qvBJ/YoolmYX67Bj9UnCks3r2IeoKaWawwd1/Box+ygJ3b7aQ11j1SDNxLZObo9q4Ihr
	 4eY8h0mEIik/u0EHpkX1QelZW4ok5+byEk8uKqelFH1siWsmCv+08ZfYcd7L129r6gmAf
	 Ma9Irk3iskSYqWuNsMhKtHGLZbkdPM4SIZx8p2BcgcjldQlpyIqXC0uJ/AbOMu7xfFa3U
	 ePNzLWtYJ51Gdpkp1YruisSvBAefZq5WW9Jd1HsVzaoZcljrFbZ8jcnCPtEsNFOgMFHA8
	 hpR3Xx+7aNdH7CZT5cJ85rXhGXrBVgy5G6We533YAWEk17Fdb7XWUSVJyenZdVzwrOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655777;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PHykLwMmRfsj6lkaOrtcRzY5jgaktW4vCTkOs0Fe1Nc=;
	b=J6IY1OFtVeh0VXFNeQvSL96cpEW9BMck3xkjt+lyQY7FTZGm94HX3r12X/ceU6/hEPoO
	 OJDt1m3CxMSx2x/mDIBaRltBGX/CbkGxfnfbWHJTKr+w4HobvGAM+VnDv8BMV3vAV7odm
	 o80HXZeFVgJxQJr9SHrsg5rXZpMH8xQ/9U0gOnNatBd/uXGO/X7WdQ017x11tKXw+K8Ov
	 xPPji7xpUZbG3p3SHEDVmhDjFUmBH8m3dQAk8sqfxQHQKjCLOFmI3CE9vALSqdI2egeGu
	 zApZvr7IqRZ/jQGLtGRyt08B+s9sEc02/sJq2NNGFfALOx7tpIgvfqxrnRcvAHGpidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m9i7dBwf;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01635606A695
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 15:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01635606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m9i7dBwf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796655766; x=1828191766;
  h=date:from:to:cc:subject:message-id;
  bh=PHykLwMmRfsj6lkaOrtcRzY5jgaktW4vCTkOs0Fe1Nc=;
  b=m9i7dBwfU7ekiBjsw8r8REXcMjIi0Fdd5dbQkbiya2EhWDixs1HO3A4B
   MmTOrWcJx7DFnrG+O8M9enMPztkLRZZDw3jWCJl1CowRw2pXbUWw6whWa
   ZfMdeoG7cOH0xL1SHul4byyQ9IbJFf2niwCxYJARgldH0kh6bYNkyq9pX
   pIVKgarX25xt0k7F5mZIhqB9YZi/l7NbsvdKp+ixBcevj3G8h9IR0y8f3
   gCe2tnvYkBUrQyz04wkrZprRcsbGyKbGAosSeWsbe1O2lJXmhIR6MAYeQ
   KjRcn4Py8TSKTLrfkMw5iyErZPihJLLwwMyJzQztnk8cbBhJznW0y8GEo
   Q==;
X-CSE-ConnectionGUID: sN7qiq/MTGSq1EsznxARPg==
X-CSE-MsgGUID: 3Z1mXuF0TIyB7ooleYXBFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5587390"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5587390"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:02:46 -0800
X-CSE-ConnectionGUID: utolHw3fTDGNfqKkz9Yl7A==
X-CSE-MsgGUID: +fO2AVgTQVSmvhKjXSd78w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16470889"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 07 Dec 2026 07:02:44 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaaEk-000000005YA-0gcj;
	Mon, 07 Dec 2026 15:02:42 +0000
Date: Mon, 07 Dec 2026 16:02:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 237/364]
 arch/arm64/boot/dts/qcom/apq8096-db820c.dtb: /soc@0/syscon@9a10000: failed to
 match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
Message-ID: <20261207155801.n5fwToGJ-lkp@intel.com>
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
:::::: branch date: 35 hours ago
:::::: commit date: 5 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207155801.n5fwToGJ-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207155801.n5fwToGJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207155801.n5fwToGJ-lkp@intel.com/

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
