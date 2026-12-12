Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049061;
	b=apamZNC0MkkzL8hNgXcRZ7XGflicxBF1C00dRnfwkspNvsZDMhPrxVAum/aRFEZQwmNv
	 5tqKBLN1Jy58mqvPFTBxlflNlupDymgx07He9IUb8LgImO8I22UCWZNGIshLU5OQ1f+MO
	 v2c7Wm9wqBwSyAeMjWMXk/y+8pJGWaqo5tmhGs95hzpfaHI7UbWEPeihmzoiXPKdmhFUz
	 7di4gUYj3n+A6oTao0AVluMuZH/aVw1aD7YD986FLGVxhS63jNDmf8QHzX1VEA0OCra1T
	 wG4HnHw4t2YMVVdh8arkDDcxtRRQExZ4IW93eYGyLJGuNinnpHnIvjyspMHVT7bpq3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049061;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=aoMXt8l8D+1j4MXWJkc9h34UbSKRfLZoj1kqSjA1nuY=;
	b=rFojtojy3Z1kJH26DLD5Hm3BjLN8zsJl11N0b1fM8wZqZ6ctiikREDHSXmB4YsFLB9pv
	 g7PePAgEnfVm+dbELzMCw+tEm6MnOTYe2MXofpj1rg3kvb12ya39op10uowKa6StYagTM
	 Q/i9G33qFLzagDcGXxbhYOCnHxojbw46GVmKYAKP2xUuNIZf5iORE7h/sUNyg4XtEHtRf
	 8NGDB9X/oFy7kNbydcOjKRokiWOMA3r5W1EcIl1JhM6mkdoDxs6G7PgW0AGxL5lcTFJkC
	 r3KNIYtZ++hkKB3h4zH6FVmtPgg1ZM3awEm7qWZaVkXsXblU25UqkLqYdujicPHwRqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kX2rE3kw;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355E6606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 04:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 355E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kX2rE3kw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797049060; x=1828585060;
  h=date:from:to:cc:subject:message-id;
  bh=aoMXt8l8D+1j4MXWJkc9h34UbSKRfLZoj1kqSjA1nuY=;
  b=kX2rE3kwfsVJe06TNkhSGQAZn9TNQ8jpubfQMLUx+rLJpn5Oh5HBI7pm
   UExyWKS3TGdyN2YF7MWQwjRnT30r/6DGklvbnFlnlqx9t1VrZeSa0xBir
   I0I6ZwqkoVQuCbdfS5r+ObkudSgrDTiA17FaAnIl6P/R08U1ukNumv/a9
   cRaeLZMtuKrQriKa0iyJvfjPB28Tr6Y4vtu1XbJ/wDX3t/mgojjv4nKtP
   UrpuaPq8KlVLMBfIStOWdmGzQ8tLhyQxtJpP3pGJjMjcWjg8NE8r2Xi2S
   zB2yZRCvEffARWUIOA4j1aQ5IxStfwu62bBR7d8EmVJwAEAWwob4xYHoM
   A==;
X-CSE-ConnectionGUID: 4EFjTJcTTpWcSU//iU69fQ==
X-CSE-MsgGUID: 8WffmkphSmWt93cTy5xURA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6091679"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6091679"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:17:39 -0800
X-CSE-ConnectionGUID: TOJjQ4ijQNaHsnyqAkXqjA==
X-CSE-MsgGUID: aHtrS/cwS9+pwH0fFJ2GrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16004412"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 20:17:37 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcEYB-0000000026J-2F5w;
	Sat, 12 Dec 2026 04:17:35 +0000
Date: Sat, 12 Dec 2026 05:16:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 276/406]
 arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dtb:
 /soc@0/clock-controller@6a94000: failed to match any schema with compatible:
 ['qcom,glymur-lpassaudiocc']
Message-ID: <20261212050922.bBJ55v5o-lkp@intel.com>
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
head:   90a44fb36062b767370792952417b1bf5ba729dd
commit: 3625c55003e924a4899cb8038a3be00e52008afb [276/406] arm64: dts: qcom: glymur: add LPASS macros and RX/TX SoundWire
:::::: branch date: 10 hours ago
:::::: commit date: 9 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212050922.bBJ55v5o-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212050922.bBJ55v5o-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212050922.bBJ55v5o-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/glymur-qcb.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-qcb.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/kalambo-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/mahua-qcb.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-tx-macro.yaml
   arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/codec@6a90000: failed to match any schema with compatible: ['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro']
>> arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/clock-controller@6a94000: failed to match any schema with compatible: ['qcom,glymur-lpassaudiocc']
>> arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/clock-controller@7680000: failed to match any schema with compatible: ['qcom,glymur-lpasscc']
   arch/arm64/boot/dts/qcom/mahua-qcb.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
   arch/arm64/boot/dts/qcom/mahua-qcb.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-qcb.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-qcb.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
