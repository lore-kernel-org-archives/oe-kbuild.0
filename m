Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252486;
	b=X/hOAtfwNzvhUFoy0E+Ghv8Cy/1cshLkBwxneXo4NgLk6awxAFiZj7YKmSKx1UXzS4b9
	 3njfHRgV56qgdb28WRapgEErp0uWtXSypICtHGvg/Aijkr9BM3i7kbyQKZXiF6RN6EWVc
	 fCUMW6ug32tL2byBQ/mURJ533flnc88p8smJV5uLRFhXETQX9EzyM/IUPQo2H8UvcRLnL
	 bWcficTF0zRDWuDB/J8HmEqJs+KOprkq899JvNnZ9pzF0SwfPTm7+zHSfoKP5gcA5HODa
	 4nk59h4v43WttnHc7YAOpa0PozLK6fV257mYEOoXWaaLr0QAnvusqttmzQ/RzNbgA3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252486;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BLzXSYhWMoDmQ3d6vPefF6hnAjfqERgaS8DqBLkO9jY=;
	b=UYodIBwDJIJAXsO4eWHZZhzOeOzuuch2Z/OClPkERv6oecMbZgzGw0k5pPOxmtdYMxfh
	 T1vIY2EhRN4d+M/LGJkwH0gEbm3RUE1I3Zm6X/MbVzLj8gabvTrlRUUNPLRw2e1NvB+VL
	 FtOrYDtqRsan11eDOG19AoawgnkvLdzomYBOo+0oJbNIwh6Qb2qNKrXWILjF5xCNQHIo3
	 BYRmS8dcN7jpTLeRrdT2YNnItubCzChxiwR6f7QVMrPZu+SglLfNb1BMI59/7YJmPk+Kx
	 33hcNEQO9xnNYT6AgGkbd2v75fJWwP8BprtYAq6Wkagic6T75QHcsEaph59zG148WcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KmFlmreX;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B98A606A31D
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 12:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B98A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KmFlmreX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797252486; x=1828788486;
  h=date:from:to:cc:subject:message-id;
  bh=BLzXSYhWMoDmQ3d6vPefF6hnAjfqERgaS8DqBLkO9jY=;
  b=KmFlmreXLDVcTqdJEFQmUdw7Lm29y4aNzLo8uIlbgT5ceqE3tXGBUGF6
   itqCDebemDD7FaMKG7MUzdkB/oBZF5YrxdRZ7jC0wudZQU2uDApx0SQ+Z
   0SuTaUwny3BGgbXUyypnpOStVJoGFiaykFhAIfI9Vq93SEQk3WkOHfvbA
   hR5edAFt2LUkHh/NJQwNWapYfTZ7hMvyvUvilV3LLqnLL/358hSaP9Lmd
   K4SVnrMWZycMEehGu/N6PevORS4gLyRr50+DsjxucFkI3z47HqpaHsONa
   /fHkAXRfc0yFnOfcI4sSzOZIwaSoybHB0Jqk/vrcZnAiH2Oa8NyDYekkP
   A==;
X-CSE-ConnectionGUID: FwaqIWMFQfynBUreJLR/lQ==
X-CSE-MsgGUID: +KjC77Z+RgmPZ+1wqKkGsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6390861"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6390861"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:48:06 -0800
X-CSE-ConnectionGUID: 6/HIUbPGTsap7DaMboATHA==
X-CSE-MsgGUID: GvM5qfODQNKTHoU1dIIM0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16832753"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 14 Dec 2026 04:48:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd5TG-000000002sb-3dcB;
	Mon, 14 Dec 2026 12:48:02 +0000
Date: Mon, 14 Dec 2026 13:47:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 420/433]
 arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb:
 wifi-bt-connector (qcom,pcie-m2-1620-lga-connector): compatible:0:
 'pcie-m2-e-connector' was expected
Message-ID: <20261214134248.RUx483Ya-lkp@intel.com>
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
TO: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   457855803966543b2fa0d6407e87df50820ec572
commit: 48e524c4ed6236617a2cba2c5fabfeaee1aac834 [420/433] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe WiFi/BT M.2 connector
:::::: branch date: 9 hours ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214134248.RUx483Ya-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214134248.RUx483Ya-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214134248.RUx483Ya-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: clock-controller@aaf0000 (qcom,glymur-videocc): clocks: [[45, 0], [45, 1], [46]] is too long
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: wifi-bt-connector (qcom,pcie-m2-1620-lga-connector): compatible:0: 'pcie-m2-e-connector' was expected
   	from schema $id: http://devicetree.org/schemas/connector/pcie-m2-e-connector.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: wifi-bt-connector (qcom,pcie-m2-1620-lga-connector): compatible: ['qcom,pcie-m2-1620-lga-connector', 'pcie-m2-e-connector'] is too long
   	from schema $id: http://devicetree.org/schemas/connector/pcie-m2-e-connector.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /wifi-bt-connector: failed to match any schema with compatible: ['qcom,pcie-m2-1620-lga-connector', 'pcie-m2-e-connector']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
