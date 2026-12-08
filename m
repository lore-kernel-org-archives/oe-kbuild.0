Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704810;
	b=g6mYHI436St3PsNtLwnbzbvxmebDuDi2t3Q82yKp7TXEnUSrr8HAcrDVQZQqTp6zeYQq
	 /CaG4t3Fp3fuXy8t5y0AxkbHRqjvVKfJIun0wRLRQlAfQWSg7+YPrfcLUt7UzHVcywFeL
	 ToEpWiEv9upbLP4nzZcQHFHYsoi5vs0x9k7G5lW+OnbxjIMyCDOQJgrljblL8ez/mF6nJ
	 HlAooUlfnd33jAasKNtF23rkFX+3NBZTeDAl2IsaicyqG4YJhcFbPyx41EK2fQ4su+MBo
	 b9JxWEKqU+21Xcc9YdBGmWJFxsAtpe7c3/fV4WGnH+6cLaYk9fB+ap4C+0ck41gq6Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704810;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yacHeHmqu4WwfcBU9WS5pm2l5dr4kX/ynXoUJ8MOvjw=;
	b=pnIXIL7vjAgxFxSpuZ5fNNkxs6uQ+QNNkLLfBk1cvaN5076o5bWRUYkRbp0X8efmQkSD
	 13yO28biITFnKCkQ9tE4I7Iypmk3/saqe073uZuEfPfz7dS7SJAwble/bUZqQr3vwMAh+
	 XWov3zLaLPTyQeO6QVPYntqvkrIMV3MxEjkt205KIpnIPZw3gLh3Va2yyx2FtKJszblOO
	 fSYa/ObjnKfNP54C0jUx64lZrfRnqIl+OTo2UICqTsdXGPaD5er7BJPYydTqBAL5G/W2F
	 8a5u/jBzvJ7cczo0xyuqFJzfb7XRPgyoNGETXoVps5ZfGKzFgTPqwPr1DR/3N0vh1Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SHzAn68p;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF88C606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 04:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF88C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SHzAn68p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796704810; x=1828240810;
  h=date:from:to:cc:subject:message-id;
  bh=yacHeHmqu4WwfcBU9WS5pm2l5dr4kX/ynXoUJ8MOvjw=;
  b=SHzAn68pIRfKaSlaHM/r7BBrXkTELKaOa3QFXHbftEK3FOtPqSykMy+8
   nDnfQ40wfkZrb4An/LvwDK2UUeNfs+RsXaNtFcgvIBhbO8/HU9LmDy5wU
   K6YpggFZFb/yBiMiVC0sDXdWdS7ZE1b+QkIgMyu6ZADDFnXuoG6hFte2W
   40SOHoC0X7/NYasw1judgAkKKCq+u1zh+Lf1jTF6d5lgvYgmol5t/72CJ
   S7Pb/0/ymJAGYONhvQes5WaTYx8RFR9y+mxW26rlRAjFyvVLRsnvotdN3
   oD4OFhBM0fJptyJ0OVJte7UOHTTOQcLWZjrZoy+mVZ0vEEhIvG54f8Two
   g==;
X-CSE-ConnectionGUID: zjDRSDhkTNS6ntUlSGBMdA==
X-CSE-MsgGUID: 1EV4Iv2zRISGTqeUNDywuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5657860"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5657860"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 20:40:09 -0800
X-CSE-ConnectionGUID: 9AdNH7cORXWF3si2l7E5vQ==
X-CSE-MsgGUID: Ii5LUjfDRA6wrBJLMl19iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14898068"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 07 Dec 2026 20:40:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xamzl-000000005m4-2VzJ;
	Tue, 08 Dec 2026 04:40:05 +0000
Date: Tue, 08 Dec 2026 05:39:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 277/386]
 arch/arm64/boot/dts/qcom/glymur-crd.dtb: soundwire@6a80000
 (qcom,soundwire-v3.1.0): 'oneOf' conditional failed, one must be fixed:
Message-ID: <20261208053000.MUVexb8O-lkp@intel.com>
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
head:   6c353dcfe604092f223c2b4f133925a1c4a9d07b
commit: a22a0b50b191648cc24d63706d480d2121da4af9 [277/386] arm64: dts: qcom: glymur-crd: enable WCD9378 headset codec
:::::: branch date: 5 hours ago
:::::: commit date: 5 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261208/20261208053000.MUVexb8O-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208053000.MUVexb8O-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208053000.MUVexb8O-lkp@intel.com/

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
