Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004339;
	b=1dH01i+p1g9rpqZa6+ZMj6+6UwxoCu2NF+y2OKTMj9+R6rwKSp2G59TLqWf5QFHVtF1p
	 HOvpKE6CfR9kyNUYa0IV+/fsfbOexlydHLxUlX8pAOFFYDmezygXltZu5YKZBe8vS6x5r
	 XFIXRlFe313YFhtRW5OmFhoQnlkLNN+NIVdV1ZxanoCaY/jtypHnxEEkcrIfslwJtpbEW
	 bVsFQwJcqoYdjl88Fxp2JJTyx/ttqo17Ih5iNx+jQMQer5kLcGpw/sPduFItUFu8UgnYQ
	 iktwLnAVBMlycJ8F8ke1gVtqiFidFtRom41JoLstkXFHNJnQzh5gvxfan7RHyPDTeTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004339;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=J6RxtJ9aUq+ULciNpsr8Ex4CvHKsqDKnDEkrk79ZPgY=;
	b=h6cqNKXTAYhJNG30aeBXavyK2Di38fGy3lLEx/PJqAk0EVF06T47zKBNgpnk9qf8jwXA
	 KAgH2Uvu/AOA8O/AK4829FTOcNdi8Xgk0QKO7WQ1ixnBzN4jER02hfhoBjR2iEeOJCfD4
	 j/YETXd92K72YCf6xXlNNEvouDtBYx53HF/tRT6r+Hr4CZ47Y2GPkYDzx372tKKDO5kNF
	 428BBTKUYq+5D1S/ufsgg5+3V3KNhLKJm/XVnGPDyEWKU96RqKuMrClOAw9uZQ06XTtxD
	 GTQHb60ALQe0u5ZmxuB2xJK84qy+jTjkwO899ZDZPNgmx8x2eNuufqyLlvWVwLHH5oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ZtAxQB3/";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB883606A327
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 15:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB883606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZtAxQB3/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797004339; x=1828540339;
  h=date:from:to:cc:subject:message-id;
  bh=J6RxtJ9aUq+ULciNpsr8Ex4CvHKsqDKnDEkrk79ZPgY=;
  b=ZtAxQB3/MRkq+K3WMJG1z7oAwpPrFj2wkL2E5kSOqRUiDVbPATzx9aRt
   8e2nrgy70CXg2PG5ekM81AQjR4Qvhq8xDtD3AOnIgKQpyyqyvVcWGj7ER
   ESvXkxkRV619m+t8BAQH0ZrlEK0iqIHcy2KXbDz4bYQ7ffrdhsl2Xz2+A
   VxDPnhJgS0ZbJI4cWaj0aENUVLPrRxsL8oSbSmGxfC5m9HH8lhGbwekPn
   IxgseKy+Iur61BKYaICpTcbhxA8ntvg5AgFKzx0GsYSQmvI8R69iHFdNA
   //nbxhu+qJLQL8Wp/YE0VfEuix/gosOxXmAPZm18xIjJwgfHkJqUq84z4
   g==;
X-CSE-ConnectionGUID: rt+xjhySQlePcW9Hy4nPkg==
X-CSE-MsgGUID: THqNDbW+QRqXwXdrsjxaQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6074768"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6074768"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:52:18 -0800
X-CSE-ConnectionGUID: XU6qUaD9RYSrFMJVQ/p21w==
X-CSE-MsgGUID: SBi5op2iSXmKuFkze7Jb2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="17538969"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 11 Dec 2026 07:52:17 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc2ut-000000001vX-15jp;
	Fri, 11 Dec 2026 15:52:15 +0000
Date: Fri, 11 Dec 2026 16:51:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 237/392]
 arch/arm64/boot/dts/qcom/apq8096-db820c.dtb: /soc@0/syscon@9a10000: failed to
 match any schema with compatible: ['qcom,msm8996-saw3-cbf', 'syscon']
Message-ID: <20261211164749.ukMesnFm-lkp@intel.com>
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
head:   f7d8239eb155e913506043f3bc2113e0939a4855
commit: c63952ebc90cfbfc15ff06480a0426c08b16e539 [237/392] arm64: dts: qcom: Add MSM8996 SAW3 syscon compatible
:::::: branch date: 2 hours ago
:::::: commit date: 9 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261211/20261211164749.ukMesnFm-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211164749.ukMesnFm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211164749.ukMesnFm-lkp@intel.com/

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
