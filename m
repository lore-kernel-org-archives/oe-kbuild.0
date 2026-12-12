Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058964;
	b=Qi6adqKMmZxwc3OLgBVu8i4p9ig3yzNVRSVb/sNluCMWgGHP8Zaeeb0dnOdJiKHSkrvC
	 r+b725fRWYLTZ3IVpxxUSX5WFtnv6hI5lMw8AJbvqqIfqKuxew1j0bdbzTFlE0RQ73Oi1
	 35YPwVysUTTgj1tcGu6AlK4UBRaE/uzsprwyC2F47pj0dvAgetpnkipfULmgApuJYYU65
	 spUykcle44sxAtq/K4S7N8NM+Ix7BDCQxQ+MXAdUitfxjRZt4nqLaBlOrjTRjTww8nHFJ
	 PkAz3haR+KOmVuE77qzei62+xpEBQeZUCmPA6SMtmM6ZVRIsZ7YteDHHM3t/66xlG9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058964;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=espBRyAYv+wPJAUZne5L8W2Z6bnzYS5/B0YS1MPL3xg=;
	b=SNUkFBJ1a/WxYimtTStiNqz1MVl9JMJ9VJmnWpWQzumkTvf/rwxrKJsRRimM9UQ4zowd
	 2LnrADxlyGPJ4dN9Z5a/CD10qvYgqTFU1JJj7RsyWWJfVOBjJBlowgrz/euDsByw0uqEG
	 nJreDGOKMbviw+j48KPSmwf8QFlVCZqYGEE1lh2Y4x9QsmUfw2WVFYtVmkxBHZ4PqdjQ3
	 7aFf1n08yyLQHZF4x/pMwIO13Sgl5D4I4PqlYL4l5tPIuoH9nLXRR9g8NIo3W3flWStCC
	 AMsBA8bR62IjuK5IEvlAj+e81QxLIpTOGTIKFCaVjMXDRSylStmja5YU2ATuf6wxQew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D1QJpuSQ;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6595C606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 07:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6595C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D1QJpuSQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797058964; x=1828594964;
  h=date:from:to:cc:subject:message-id;
  bh=5C0qVcl3cpmXjyS35TyTrYAyUKGfNlt2UgGiz1h1Ows=;
  b=D1QJpuSQEo9oz3IQa/RSBDkZ7/6u//cX3d5D7L9Ldf3AGusenTtizYRG
   a44s1yBv6369kioiGq0NMLZVZoaYpvtreKJTmuyAl9N/KZS+fJK3GJ3sY
   v8cOlOpXO4VxTdxEXCRTqXoh1oBT78zTOCCa+TnmDpJI0AdQtPReU3rMz
   EPUC+Lct/dJTZruO2TgFXwwqCFq6YdDoM/wDApU9frWQSFttbn3rHM9eO
   gW3RiT2cqL8cIvDzVO9ha/RyHYNzS9bWNytwUIVaUPpmNiVXd2TVtlAg7
   JvLHFcouHMrZyXHQ5sUAYMnmj6bLYvoVVjOH0Q+iO9eo6QsmSnMDFE6J9
   w==;
X-CSE-ConnectionGUID: oSsXgmFpQvuDU+Y1uQpGNg==
X-CSE-MsgGUID: 926wWiOPQYWxrOOZpsxu1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="110130"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="110130"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 23:02:43 -0800
X-CSE-ConnectionGUID: pBJ6tzdRQwS2YyKvG6ivKw==
X-CSE-MsgGUID: G9BAO9d5QEKqle1zvMD/sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16252511"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 11 Dec 2026 23:02:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcH7v-0000000027W-3qzr;
	Sat, 12 Dec 2026 07:02:39 +0000
Date: Sat, 12 Dec 2026 08:02:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 278/406]
 arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb:
 soundwire@6a80000 (qcom,soundwire-v3.1.0): 'oneOf' conditional failed, one
 must be fixed:
Message-ID: <20261212075842.igWzwuT1-lkp@intel.com>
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
commit: 066500bcc1f9d3e68896841d396fc10d8952add0 [278/406] arm64: dts: qcom: mahua-t14s: enable WCD9378 headset codec
:::::: branch date: 13 hours ago
:::::: commit date: 9 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212075842.igWzwuT1-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212075842.igWzwuT1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212075842.igWzwuT1-lkp@intel.com/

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
