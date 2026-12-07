Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635182;
	b=wKe57QAaTaOlFx2z2/rfAz+3UypGRTymzc/qw03QD97MiJ3vac4Ttc+2sSZgbsQbBggd
	 nIK9zT6JXVHTIC4ItJyLVNiq2VuFWNblB48NAbPOEDNu187CHvkEfijZ6XXIHs1N0NXIH
	 sQKe0gxy17uVAcOSeOjefan0ag3guAB0/Z17HAd9OwMDnLGJWWt/Mo2ksXINS8rQa/do3
	 jPcpZueHaMMKXdD4mSV/VlEPqaeYvNLnbuEjcbTkLsVLEWQpqh5a041c8OxqPrXG/qNfz
	 6jZSJDxrCC3vkDHQ+fb6cQhSNPwtWwPfIce8LG6yJH7xrbc2G1srwtVrQXFJwBvLsKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635182;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=k+1pMrtb3R9GaKYuk/6xTg2pA3GQP3F6DxRsJ3JHRZw=;
	b=em0F40uEWh/Ks80eKPdz4JMBkSepVaOZj5JKfFH455kcKKb3M+H4lwxKs/SjzGoKhKkl
	 uYNyy0E6daOFZJDHsUHnf+U8L4dPHg0GqiLCgz0vvv5Q1oFQrXereHoPRNpwhcrFteTpM
	 O5pB10it1qZpUCeq0uEyWE1R+JAFZaDGZWOOjPdfV3rTFo1wHBGQZaM0XIZDxNA0JNKtk
	 YzHhNvlITR/iEZyQbsvzarlP7KqkT5r2QjDwM72Dfdc5VX24uVUpr3RX99G7P9DQyKsCi
	 GvF/Ha25zFCMKTT2cbv9APTpNv2YLzPdwQJp9arWG5e4jX24aKhrTRUf8ZD19zqMQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="TKDdEP/x";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12E3606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 09:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TKDdEP/x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796635182; x=1828171182;
  h=date:from:to:cc:subject:message-id;
  bh=k+1pMrtb3R9GaKYuk/6xTg2pA3GQP3F6DxRsJ3JHRZw=;
  b=TKDdEP/x4rTm+R5BIkIp6pV6Fu250zBr1YjzFzzeeQGhSQhDGM+4uT8r
   RHh8jZnZP9k1ihJpw2GR5q8Vl3g1T7PyJCCgjTAmCayiCPQ5gHauB2C08
   1U4BTZ/DaoVvr3S/3U8xsorAasyhJHs9Lqn8m4yjzBYvJmkaN4nO2jYnK
   kGHqrDUK1MUWNwCvP0BKlnDzsgUkzjuOjDqUceO+Bh5DAMwCN4Y+S4z53
   OhAllADdw8vpRR9Cwkb+1YsJRTZk+j2/26j7HtmxCPql4iZ7j39vV78AY
   TnhjypAqEvF8jd76SPYPUb2kMyA3ooKAW/J1CzSDRToe41T1WEy9H6LLQ
   w==;
X-CSE-ConnectionGUID: nk4RHF1aRU+mqwrC/HP5Nw==
X-CSE-MsgGUID: wwFjnmXhSluugeOZHrvKLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5480153"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5480153"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:19:41 -0800
X-CSE-ConnectionGUID: s7I+4JpFSMOazCywG6LYLg==
X-CSE-MsgGUID: d4/A0TTURRayZfaQIGWxtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14572004"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 07 Dec 2026 01:19:40 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaUsj-000000005Ti-46xs;
	Mon, 07 Dec 2026 09:19:37 +0000
Date: Mon, 07 Dec 2026 10:19:11 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 277/364]
 arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@6a80000
 (qcom,soundwire-v3.1.0): 'oneOf' conditional failed, one must be fixed:
Message-ID: <20261207101157.cnqLWoFZ-lkp@intel.com>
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
head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
commit: a22a0b50b191648cc24d63706d480d2121da4af9 [277/364] arm64: dts: qcom: glymur-crd: enable WCD9378 headset codec
:::::: branch date: 29 hours ago
:::::: commit date: 4 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207101157.cnqLWoFZ-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207101157.cnqLWoFZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207101157.cnqLWoFZ-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: codec@6a70000 (qcom,glymur-lpass-rx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro'] is too long
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'oneOf' conditional failed, one must be fixed:
   	'qcom,ports-sinterval-low' is a required property
   	'qcom,ports-sinterval' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): '#sound-dai-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'qcom,ports-offset1' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'qcom,ports-offset2' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): Unevaluated properties are not allowed ('num-lanes', 'qcom,multi-master-mode', 'qcom,multi-master-peer' were unexpected)
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): qcom,multi-master-mode: b'dependent\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): qcom,multi-master-peer: b'\x00\x00\x00\xf6\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): Unevaluated properties are not allowed ('num-lanes', 'qcom,multi-master-mode', 'qcom,multi-master-peer' were unexpected)
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): qcom,multi-master-mode: b'primary\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): qcom,multi-master-peer: b'\x00\x00\x01\x00\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: codec@6a70000 (qcom,glymur-lpass-rx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro'] is too long
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'oneOf' conditional failed, one must be fixed:
   	'qcom,ports-sinterval-low' is a required property
   	'qcom,ports-sinterval' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): '#sound-dai-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'qcom,ports-offset1' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'qcom,ports-offset2' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): Unevaluated properties are not allowed ('num-lanes', 'qcom,multi-master-mode', 'qcom,multi-master-peer' were unexpected)
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): qcom,multi-master-mode: b'dependent\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): qcom,multi-master-peer: b'\x00\x00\x00\xf6\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): Unevaluated properties are not allowed ('num-lanes', 'qcom,multi-master-mode', 'qcom,multi-master-peer' were unexpected)
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): qcom,multi-master-mode: b'primary\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): qcom,multi-master-peer: b'\x00\x00\x01\x00\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: codec@6a70000 (qcom,glymur-lpass-rx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro'] is too long
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'oneOf' conditional failed, one must be fixed:
   	'qcom,ports-sinterval-low' is a required property
   	'qcom,ports-sinterval' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): '#sound-dai-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'qcom,ports-offset1' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'qcom,ports-offset2' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): Unevaluated properties are not allowed ('num-lanes', 'qcom,multi-master-mode', 'qcom,multi-master-peer' were unexpected)
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): qcom,multi-master-mode: b'dependent\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): qcom,multi-master-peer: b'\x00\x00\x00\xd7\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): Unevaluated properties are not allowed ('num-lanes', 'qcom,multi-master-mode', 'qcom,multi-master-peer' were unexpected)
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): qcom,multi-master-mode: b'primary\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): qcom,multi-master-peer: b'\x00\x00\x00\xe1\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: codec@6a70000 (qcom,glymur-lpass-rx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro'] is too long
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'oneOf' conditional failed, one must be fixed:
   	'qcom,ports-sinterval-low' is a required property
   	'qcom,ports-sinterval' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): '#sound-dai-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'qcom,ports-offset1' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): 'qcom,ports-offset2' is a required property
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): Unevaluated properties are not allowed ('num-lanes', 'qcom,multi-master-mode', 'qcom,multi-master-peer' were unexpected)
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): qcom,multi-master-mode: b'dependent\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: soundwire@6a80000 (qcom,soundwire-v3.1.0): qcom,multi-master-peer: b'\x00\x00\x00\xe5\x00\x00\x00\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): Unevaluated properties are not allowed ('num-lanes', 'qcom,multi-master-mode', 'qcom,multi-master-peer' were unexpected)
   	from schema $id: http://devicetree.org/schemas/soundwire/qcom,soundwire.yaml
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): qcom,multi-master-mode: b'primary\x00' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: soundwire@7630000 (qcom,soundwire-v3.1.0): qcom,multi-master-peer: b'\x00\x00\x00\xef\x00\x00\x00\x05' is not of type 'object', 'integer', 'array', 'boolean', 'null'
   	from schema $id: http://devicetree.org/schemas/dt-core.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
