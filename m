Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804399;
	b=MrMgamF6LKa9r0zZs8mDjYKqAcnxNslX+94OPHLY13Yboq+VfrMX6kEi4Kz4W7mqByWP
	 y9A+facBdd3GQYw3a5srrtHrdlwSXGb/O79oeGW70r2CsQkiJO4d9gtJXrQcV07n2/9cd
	 +Q29D5ZzCfwy3jpLNRDKDApNVJGbVd3r2nvg91Ntmzg/ASglCE+TcTwH7cfZv1W9eBi8r
	 +YOwwdusVP1a52dOpJE7lxhhMdQHvE/4+7GHDVJLGi5aqFEDnbX8rgFM16HJwJ0ECWKH7
	 gsfAQz+bWR89x0OrSSwPozcHM2/+D19nUB2yffsucaZSUkFelAc1Dvrj18DYP51dbNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804399;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=cR+NL2TZ3QY3QpvCn9XQ13BUOS2du7e3Trx26ew26Wk=;
	b=jPfi7KoQ0wK0H7q7JHO8DD4w28FXHDdzHGOcnoRcTnnciByuhJHvNnhL3YDWRGvHIX91
	 Enh3h4vC4Qvmnq97BWYJc3R6Li3eKWOpoRfk0a9OZohk211kNIAXkOjMzteSgbq0YyeeE
	 Shtn6Flzt8J6MFiaJ04ovAOp9+KisArdO1gWfT3qxCA4WGr+YnRrubOwpLyGYaXglSGTM
	 NS7TVHw7TBIfZXXkMlg+hvPo8ZGS+2uLzhwAR757iRcaDMOpu6iHvhGMk+EpU+pThPCjq
	 2mteKxF6+02OAxyzAMHlX9JMEd7qDtHeQ2Z9z5BAeNJwHNJfPclkCXl7gR7QreT9n6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jb2UGGDk;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D6A606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 22:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jb2UGGDk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797804398; x=1829340398;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=cR+NL2TZ3QY3QpvCn9XQ13BUOS2du7e3Trx26ew26Wk=;
  b=Jb2UGGDk/VT9PbWa4Ty+xAJHV59B56gFueNQjCALfVObPjuOBUqFQ9Ii
   Wtls3n4bhIzpFJdakNCOx7hlAbx3cdN6P+TVJ36fWzePJ86ZBA7pfLC1p
   SGPrbmBwBCK6TKrADGkIrUQFRJ/Wm6pA2rW446eLfacHLRNhXBxCe6vkM
   160uVxWDSEBMpRCfCu8lgOc021QKY6ktJMtJ2aluOpQ/Up6UthkIr6Ntp
   dVcAQ4z/RwCmObzcPSf5OO7+bSQWKeRA2YwXIXgn3dsQXI6L1FM1v/IK0
   BOD23gIY8kuUhoTvTBXcowcFu3DnMRUBoLhEx3D1yKQW73snR3d71dIY7
   A==;
X-CSE-ConnectionGUID: Gu8OoGStQPaWCvY0e7oXzw==
X-CSE-MsgGUID: gd4Vnxh0SZ2no1p0IwHG7g==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6805280"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6805280"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 14:06:38 -0800
X-CSE-ConnectionGUID: Ha7RwuGsSFe0XxypI8LpzA==
X-CSE-MsgGUID: TPMYxOdwTG+uA0jD5Q0vMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="20205394"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 20 Dec 2026 14:06:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfP34-000000000D9-0ZZO;
	Sun, 20 Dec 2026 22:06:34 +0000
Date: Sun, 20 Dec 2026 23:05:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/2] arm64: dts: renesas: r9a09g056: Add IVC and ISP nodes
Message-ID: <20261220225756.Yz6dWbfM-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261216195910.3028043-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261216195910.3028043-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
TO: Prabhakar <prabhakar.csengg@gmail.com>
TO: Geert Uytterhoeven <geert+renesas@glider.be>
TO: Magnus Damm <magnus.damm@gmail.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: linux-renesas-soc@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: Prabhakar <prabhakar.csengg+renesas@gmail.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>
CC: Fabrizio Castro <fabrizio.castro.jz@renesas.com>
CC: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi Prabhakar,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linux-review/Prabhakar/dt-bindings-media-renesas-r9a09g057-ivc-Add-RZ-V2N-support/20261216-194727]

url:    https://github.com/intel-lab-lkp/linux/commits/Prabhakar/arm64-dts-renesas-r9a09g056-Add-IVC-and-ISP-nodes/20261216-195909
base:   https://github.com/intel-lab-lkp/linux Prabhakar/dt-bindings-media-renesas-r9a09g057-ivc-Add-RZ-V2N-support/20261216-194727
patch link:    https://lore.kernel.org/r/20261216195910.3028043-2-prabhakar.mahadev-lad.rj%40bp.renesas.com
patch subject: [PATCH 1/2] arm64: dts: renesas: r9a09g056: Add IVC and ISP nodes
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261220/20261220225756.Yz6dWbfM-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220225756.Yz6dWbfM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220225756.Yz6dWbfM-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: isp-input@16040000 (renesas,r9a09g056-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
