Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798834315;
	b=wZlKyBiaN7gNhEQ8tStEYm9Kx4TdRLCXiw52ZcDhYkxPR2xHl34D+ra0hlobWsp0rAGb
	 FSVOLvi1njO3AE36fUefpF20PHVv+h3m0n69AK5fhI/b4kzMrF7UhjCZICZlxKO1svXrA
	 0NID5XTOUb2RDOG+hXZFZY/6qaTjO88Kwk3AXpprhVu4Ow144a/WmPiop7Wb0uRvSL+R4
	 gmD3qJXJz1ziesnbd46BRr4wCCyIK1Oj1phCswvg+yyqikGzEOyV8G116SKgnptt/UIi7
	 JPT32rme1UCfjXjhYjDCSbepkHIEqeP6zwaBdOTKZjvVd/4jH+qUgiKWPhm9KHAACaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798834315;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eV50lwaq33dmBOfB3mdzfhNnWa5WJOXEaqbRgNM1eP4=;
	b=Yup2/n5VqP7FdowWrbvmArqbI6QhYbwgxYNp9qFeFWWoC0MCRYw/TGqGD3DPrsuB46nx
	 baX66m/GPjAAgIx4DiFOG3kXaSuz/Tf7brUadHcsyA+R1eWBaitrmRe/eHKyQGarXfKwk
	 9QtnSmsd48zvTkaGvbEr0sX9S2hZb9jx9ZGeRGSPh/vmUphccsYUBOV5QMLv3CR7sXOb8
	 bQ5lDtRz/H4u+M4SKsj9wHmG7chB1+aU7kGqq8eZ/Vy3W6q1N25fzq89jI6O8un9Gd+ym
	 Hl0EXzJdk/BdvetMbcE+jJGdnh9j3U732JHKLxJdvrqoe+pMb5Mmbl3h133+/rYTyYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YHJhepzE;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C39A606A685
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 20:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C39A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YHJhepzE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798834316; x=1830370316;
  h=date:from:to:cc:subject:message-id;
  bh=5ItQButgcbcEh7U6E3Ia+1HeHOKMzZzyGfRUT+P93ro=;
  b=YHJhepzE0fM8BluZ7nY7rUMjc4FD7/yJQfGp7DoyUPREBt0U8237+SmT
   M9sdjT1nk3W6L698je7lpM5EcVoNuTv9wdzKVOju1a0N9AVX5nKKh9uCO
   hsplAcGTnNSmJ0A7jGeZDMRrPR/Iwws9TSrSowKZPh5O78dxrC5VE420X
   mJ+faJdRhC3w1sNu7aMv3NaG+1GpsVuzer4xlnnH52RcLINvl/MgXmRLf
   egd1PZnIEHrbpVOAADp6+0O0aaXoZZ7z3s/yzdRzh+iUkKpNGhh3+g0y6
   ELGCrBZXThkT1PBnx7stXbJ4Tf1uktngPYHd2Q8BqRI/RbedgGB1CgRX5
   Q==;
X-CSE-ConnectionGUID: DKOTPR+gR0mNNfOFI3VFvQ==
X-CSE-MsgGUID: Ym72I0ueQKGbV1/+G3ZfFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="424990"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="424990"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 12:11:54 -0800
X-CSE-ConnectionGUID: /9E3JlQaTHWh8Pb7AXywTg==
X-CSE-MsgGUID: Qv95sj24Rp2fpC1CVZVmeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21164404"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 01 Jan 2027 12:11:52 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjiyc-0000000011P-3FaO;
	Fri, 01 Jan 2027 20:11:50 +0000
Date: Fri, 01 Jan 2027 21:11:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [krzk-github:track/x1e-t14s-v7.4 4/11]
 arch/arm64/boot/dts/qcom/glymur-crd.dtb: embedded-controller@76
 (qcom,glymur-crd-ec): '#thermal-sensor-cells' is a required property
Message-ID: <20270101211012.FDdPtpN4-lkp@intel.com>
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
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20270101/20270101211012.FDdPtpN4-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101211012.FDdPtpN4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270101211012.FDdPtpN4-lkp@intel.com/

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
