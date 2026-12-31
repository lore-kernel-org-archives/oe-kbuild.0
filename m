Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700097;
	b=un3zKmFDfYm7W2GDsOynOuELfOkYjHetfjpPRN6W0qYKJ5jbdoLQnmvfiPhxIgZLyLb6
	 qBldqoU41jAhJSYQUl89gYx5V+5c9wjgkd/zr+6ZCRgelCTbcwPKsvtw5zqiky/SGWWYW
	 SYNihsRrCHzkZQUX/2BjWEqmuMJqEngYU5HpHXmjwXQQjnwpRjLXhf6NOePn8/bNLQdv2
	 Boi3C02EcNLtS7fV6LtiiFMD2w0eeEKb56i7sBY4ZtWk6s2TUzNL7Wj1ZDgXyNVFoaBOQ
	 JPsoIOquQMG9FTslBkSpwaAadg6aghmiojd6Qrw4dXm12fbCzxzr4JY67olenn+hoOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700097;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=R/mJz34Vu8IiJoEeNiTteow0DHApJqcslni1O1+42Bk=;
	b=slhhB+7x5pY7oRekzbbBkdkFHghHyh3MwEYD+GRXAGE/U0ZAp3PNLtBlNsQlzFYW91e1
	 //kdq5Kjn6yv/qzDZZRxZFBP9lnoot7RDXRfr1SOKIjBrdx6InSzdCzmauoPl8q5DKjOc
	 zaDXEAHS0XBtKsM4bm4UhEiZneE+FncT89th9OXUpIB1syii7aVLfmSGUoAMmP3msG2+2
	 0BfcM99KGrydlZ9wAKkavGr3+ZDEu41s1lwS+wwPtiGvz9fBTQZrjgFRNBZzn2u65heR9
	 543xDoaSngmOEk+PcnTaOUI8qcvpzovO52MngPs+XUwmlEZev0PpYTWbYHswGUnMhxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kif2BnR6;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F90C606A686
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 06:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F90C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kif2BnR6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798700097; x=1830236097;
  h=date:from:to:cc:subject:message-id;
  bh=R/mJz34Vu8IiJoEeNiTteow0DHApJqcslni1O1+42Bk=;
  b=kif2BnR6BRgHIDLmoEPlxKvp96q10Sg5bbO/U4eeVXdSinPU/HB4Tj0E
   XcHqBfz/lG330ZiYQNgtd9JWHLJZC3tM+odFjBTp/6k4EwJ2u0ed2O3+6
   hAniCBVLkRFu5z5k6tcZTZqEAqM2h4KzGGdRjlytWbdzyZeZev5BqPNX6
   xQfi8j8ZjgghlDlz42CxfLSSlocKz5LblqViv94FHgimPKinvHhQsz1bM
   4mDKMLuwep0FjTSj0dwpsXjeumEvdiM5rYH4r/J7oFW6iK/+eJNHbWXI0
   qZYSHo8a9o2OvDU59m8rZX7aX1qISagm8KPGEBjcvRUJSUVlAh+C6w2Dy
   Q==;
X-CSE-ConnectionGUID: L3LTXodFR1SPKOg++Pvdzg==
X-CSE-MsgGUID: 7PJ6AP0KQXaN7g2gUedrOw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7580625"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7580625"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:54:55 -0800
X-CSE-ConnectionGUID: 8REcyYshSWeQq4ipm1lfJA==
X-CSE-MsgGUID: 2iEp47cgRI6GAcuxOHipMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22811031"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Dec 2026 22:54:54 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjA3o-000000000Jz-0sx9;
	Thu, 31 Dec 2026 06:54:52 +0000
Date: Thu, 31 Dec 2026 07:54:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [krzk-github:track/x1e-t14s-v7.4 4/11]
 arch/arm64/boot/dts/qcom/glymur-crd.dtb: embedded-controller@76
 (qcom,glymur-crd-ec): '#thermal-sensor-cells' is a required property
Message-ID: <20261231074501.9vrh210t-lkp@intel.com>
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
TO: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>

tree:   https://github.com/krzk/linux track/x1e-t14s-v7.4
head:   7c9964d7d4d3ecbd06f0a914fcd899e23f34d616
commit: 3b2aca14fe1d04b403d76e50d395dfc24a0ce38e [4/11] dt-bindings: embedded-controller: qcom,hamoa-crd-ec: Add thermal sensors
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261231/20261231074501.9vrh210t-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231074501.9vrh210t-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231074501.9vrh210t-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: embedded-controller@76 (qcom,glymur-crd-ec): '#thermal-sensor-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/embedded-controller/qcom,hamoa-crd-ec.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
>> arch/arm64/boot/dts/qcom/glymur-qcb.dtb: embedded-controller@76 (qcom,glymur-qcb-ec): '#thermal-sensor-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/embedded-controller/qcom,hamoa-crd-ec.yaml
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: embedded-controller@76 (qcom,glymur-crd-ec): '#thermal-sensor-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/embedded-controller/qcom,hamoa-crd-ec.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
