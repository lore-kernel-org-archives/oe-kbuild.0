Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242046;
	b=UnEOc++d5fbs8SCXLaOO4BIPKATLoH+hxzUBtKvm6+34fZw9VF3O8idrYNJ3tFkGt7PT
	 ge3RlKZ76YMCm8uW3fKd6r4V+tg2j3rJ8sLtiFFpJieB2Waugu3EDjyv3+MBEWIMoTAJ5
	 KUE+H6GzW7wlEG6wdXZ1KYBoXBDXcaBewFcvceLu821eLQ93/BxtgyP/nW9+ON+sCqh8V
	 XNkM8RctS4qYc81EYsbj8v9hnWC5JgGqtdW1aMpgwc6YNORtX1Cs2Ixy3YsdRTyZj08z1
	 Gq3sbVWaNRzqRvY3+3FdhLNmqX1uwFa4jy0WuKeRe0pup90Utc6D28cQzlPNH9SV/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242046;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9nOdiX0eaMd58s8tCpnfETJoJaOiWm6sXF5OldalJX8=;
	b=XG/FFrKEkkLdJeZNd/eqwWt5oLzhXVnkqtAAUOrSlSNlptK7At/hkYfog+6LBm0e48cu
	 9DSs76jMn0BS5qDgyrKYGkPP7yg1pB8LsUVfVhmX3zuz30eFLw3Rc/TsMnWMQzM3u8FlL
	 H/5MmnBfjjeLecVez+eHmJXP7KZPPh1Y5X+n8mA7BsAjMGVpH6evDlNg72oFz3XiFwLaD
	 4tTmq3OgipHIq694pfrnnhcwqmbz4KgplBK7f8P2ur5gUnuuyy44nOrwMgmKVVloKKCi5
	 C5QJdsXBVOzqESn6+amBi/S0T0lYUqxLbJf4A30bEjP7cm1pWQo6TTZKr+tgkIUUR6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UKmg6wQN;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB17606A33E
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 09:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB17606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UKmg6wQN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797242046; x=1828778046;
  h=date:from:to:cc:subject:message-id;
  bh=9nOdiX0eaMd58s8tCpnfETJoJaOiWm6sXF5OldalJX8=;
  b=UKmg6wQNA+zLW2XEsVQmQry0l8S8EKwv4i5RRVblBS6ny8LAdpSELAz0
   HdwxlgRpOZuCyZq4fkm5+bJyTK6DtxaOXiOlSI3jwSeFu3YcmclgrsmHy
   b/h9pDEqFLMr9ByvMiDYr9VpTMJtbMaId7quXl/krIoNsNTt+7kI6x4dd
   y/YmeOHty71CKNvZ9pX03aBFKcfDUqsYmyjHyq7VDJ4rFE+BSUvKyDzft
   hWyQJTDhQ1Fp8Www+jgrNTipEM7h/BcFl8scF4tYVSptbWvii7aIZE6S/
   OSpdPvqm096dCso/hD1xWTO8PrKWpH1lB358sqRwyHF1MkK04JQumjfRR
   w==;
X-CSE-ConnectionGUID: /tDSATlFSXW64wy4xGPrSg==
X-CSE-MsgGUID: dLWjSZfBQNSjIPaksA/bMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6251978"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6251978"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:54:03 -0800
X-CSE-ConnectionGUID: xT+CUOWLTUqerDlF5+a8jQ==
X-CSE-MsgGUID: nseYjEx4TJawa3OmV9whNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="8094784"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 14 Dec 2026 01:54:02 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd2kp-000000002pd-43FP;
	Mon, 14 Dec 2026 09:53:59 +0000
Date: Mon, 14 Dec 2026 10:53:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 278/433]
 arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb:
 soundwire@6a80000 (qcom,soundwire-v3.1.0): 'oneOf' conditional failed, one
 must be fixed:
Message-ID: <20261214104415.szJIVNbb-lkp@intel.com>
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
TO: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   457855803966543b2fa0d6407e87df50820ec572
commit: 066500bcc1f9d3e68896841d396fc10d8952add0 [278/433] arm64: dts: qcom: mahua-t14s: enable WCD9378 headset codec
:::::: branch date: 6 hours ago
:::::: commit date: 11 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214104415.szJIVNbb-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214104415.szJIVNbb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214104415.szJIVNbb-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: codec@6a70000 (qcom,glymur-lpass-rx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro'] is too long
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'oneOf' conditional failed, one must be fixed:
   	'qcom,ports-sinterval-low' is a required property
   	'qcom,ports-sinterval' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): '#sound-dai-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'qcom,ports-offset1' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'qcom,ports-offset2' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): Unevaluated properties are not allowed ('num-lanes', 'qcom,multi-master-mode', 'qcom,multi-master-peer' were unexpected)
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): qcom,multi-master-mode: b'dependent\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): qcom,multi-master-peer: b'\x00\x00\x00\xe2\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): Unevaluated properties are not allowed ('num-lanes', 'qcom,multi-master-mode', 'qcom,multi-master-peer' were unexpected)
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): qcom,multi-master-mode: b'primary\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): qcom,multi-master-peer: b'\x00\x00\x00\xec\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
