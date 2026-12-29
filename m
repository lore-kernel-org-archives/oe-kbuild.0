Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528374;
	b=ByNbXnxtuDFgTDMg1XKMjwP2lUZEYqki0qn5/yntTx8q3kaF6d9v89Os+nIpAmuxZXbF
	 2ebVUrj85Vdq7LpZdnpt5rMeV8TbehTFqgCJ11dunOomSkDivBGrK1wFU50OnKnfk0uy/
	 QqMgf86798bllkJ+0ML3/DmIHMPouaPhi7wlVotO3oC+L/WX57SxuHq5h5+cseRgSmDQj
	 F/kI5cBk31y4+VPr/bJ5AcY7o7iilvt3viZFkWYF57u0eKAAUK08KSeMiopy41kbJdFHH
	 3mjmFyFpfrhGxtK3D6M5xVheiV0pgqf3BRwF63cWfaD69Uih0/XxsJTcBFesJe2udKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528374;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=IrL737aGo4MIJ6Ri2xIG30+rZM1pE+XGgE+ujjuiDQw=;
	b=Kq1nKOX01nQinI7S6lberqXfIQ+PkZOVH0ADu/HAawRC326xtZL2oKx2A7iF8y1lH63F
	 Ivl0DWeBihtLl14+I0tj4Ss7QXJn3G3VGCY5FGlQOP5YMCLJ0qKQ1HyBEuOKniLGpa7Rz
	 h0uHmLFXAzVm4O8cCVS61hilA6uVJesuStSD9O6w+F3D9A5FdZs7tbidzFB4hYHzDKyZd
	 yxzWuOL+DZgVSj/FlVwpIifqDA7ua1Ccn9Zp0MmiOqGnWCsX9Jtgo7gHLbAGjQtE2uKCe
	 fiY8FyOlSfKMTYAUJKroCHQy7TyJM/KvCNxBiDBI/cIrtRMnB88ORSmgJ5AnWRbhBzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwE7+kJa;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1B0606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 07:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwE7+kJa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798528373; x=1830064373;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=IrL737aGo4MIJ6Ri2xIG30+rZM1pE+XGgE+ujjuiDQw=;
  b=mwE7+kJaJ8/KGQ8aC30bznKTYuZ2toMRY8/prEkpWiX4Pa5PHGy3r3Ex
   1RXRafzolMy6ftpR91rWtabM6FZfSbwtaNoqS9jlMpCtRcK1eknggREQe
   7eoRZWITYbUAGDUK8JIDuppxXB1fS17CRtGm9Kidu7m3UzQDaVUbbgi5/
   xkwIXylKE5/GkJ/2wPeiXjKj2ldemJ/RGNmuDL03vRgYSb6T7wdOxvX7K
   00N6ALbV1NbN8+I07JlN2+a+23VMqUFC7C/dPZ9ME8gOcwQevsIcasXJh
   0ntewh6lg83Vc5rqDG6AVoeOszQvCC9OxDHeaJ2bKDuY4o8lQ3BBmywYN
   g==;
X-CSE-ConnectionGUID: RsLzPcMDR3iryTsz7t4XMw==
X-CSE-MsgGUID: tIljrcGUQrKRNJ38Y75rGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7371492"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7371492"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 23:12:52 -0800
X-CSE-ConnectionGUID: Nl8TPfXXSKCPF8qb6jKt7Q==
X-CSE-MsgGUID: WyVbfA4EQHSQqKuMMFKB/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="18218623"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 28 Dec 2026 23:12:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiRO4-0000000047b-3egT;
	Tue, 29 Dec 2026 07:12:48 +0000
Date: Tue, 29 Dec 2026 08:12:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/3] ARM: dts: aspeed: ast2400: Drop redundant
 faraday,ftgmac100 fallback
Message-ID: <20261229080710.It7xPzo3-lkp@intel.com>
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
Content-Transfer-Encoding: quoted-printable

::::::=20
:::::: Manual check reason: "dtcheck: binding changes may go via different =
trees"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261221-b4-fix-ftgmac100-compat-v1-1-a29287f9f764@aspeedtech=
=2Ecom>
References: <20261221-b4-fix-ftgmac100-compat-v1-1-a29287f9f764@aspeedtech.=
com>
TO: Jacky Chou <jacky_chou@aspeedtech.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Joel Stanley <joel@jms.id.au>
TO: Andrew Jeffery <andrew@codeconstruct.com.au>
TO: Ryan Chen <ryan_chen@aspeedtech.com>
TO: Billy Tsai <billy_tsai@aspeedtech.com>
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-aspeed@lists.ozlabs.org
CC: Jacky Chou <jacky_chou@aspeedtech.com>

Hi Jacky,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 87b69755cfd30f028f8f8822a7f1ea88036f7d88]

url:    https://github.com/intel-lab-lkp/linux/commits/Jacky-Chou/ARM-dts-a=
speed-ast2400-Drop-redundant-faraday-ftgmac100-fallback/20261221-130919
base:   87b69755cfd30f028f8f8822a7f1ea88036f7d88
patch link:    https://lore.kernel.org/r/20261221-b4-fix-ftgmac100-compat-v=
1-1-a29287f9f764%40aspeedtech.com
patch subject: [PATCH 1/3] ARM: dts: aspeed: ast2400: Drop redundant farada=
y,ftgmac100 fallback
:::::: branch date: 8 days ago
:::::: commit date: 8 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261229/2=
0261229080710.It7xPzo3-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5=
222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261229/20261229080710.It7xPzo3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261229080710.It7xPzo3-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-delta-ahe50dc.dtb: ethernet@1e660000=
 (aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must be =
fixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
>> arch/arm/boot/dts/aspeed/aspeed-bmc-delta-ahe50dc.dtb: ethernet@1e680000=
 (aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must be =
fixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
   arch/arm/boot/dts/aspeed/aspeed-bmc-delta-ahe50dc.dtb: gpio@1e780000 (as=
peed,ast2400-gpio): gpio-line-names: ['', '', '', '', '', '', '', '', '', '=
', '', '', '', '', '', '', 'RESET_PEER_N', 'HEARTBEAT_OUT', '', '', '', '',=
 '', '', '', '', '', '', '', '', '', '', 'DOOM_N', '', '', '', '', 'LED_PWR=
_BLUE', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '',=
 '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''=
, 'BMC_ID', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '',=
 '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''=
, '', '', '', '', '', '', '', '', '', '', 'LED_GREEN', '', 'LED_RED', '', '=
', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', =
'', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '',=
 '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''=
, '', '', '', '', '', '', '', '', '', '', '', 'HEARTBEAT_IN', 'BOARDREV0', =
'BOARDREV1', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''=
, '', '', '', '', ''] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/aspeed,ast2400-gpio=
=2Eyaml
   arch/arm/boot/dts/aspeed/aspeed-bmc-delta-ahe50dc.dtb: /ahb/apb/lpc@1e78=
9000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2400-l=
hc']
   arch/arm/boot/dts/aspeed/aspeed-bmc-delta-ahe50dc.dtb: leds (gpio-leds):=
 'heartbeat', 'panic' do not match any of the regexes: '(^led-[0-9a-f]$|led=
)', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/leds/leds-gpio.yaml
--
   arch/arm/boot/dts/aspeed/facebook-bmc-flash-layout.dtsi:9.11-12.4: Warni=
ng (unique_unit_address_if_enabled): /ahb/spi@1e620000/flash@0/partitions/u=
-boot@0: duplicate unit-address (also used in node /ahb/spi@1e620000/flash@=
0/partitions/flash0@0)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-galaxy100.dtb: ethernet@1e6=
60000 (aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one mus=
t be fixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
>> arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-galaxy100.dtb: ethernet@1e6=
80000 (aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one mus=
t be fixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
   arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-galaxy100.dtb: /ahb/apb/lpc=
@1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2=
400-lhc']
--
   arch/arm/boot/dts/aspeed/facebook-bmc-flash-layout.dtsi:9.11-12.4: Warni=
ng (unique_unit_address_if_enabled): /ahb/spi@1e620000/flash@0/partitions/u=
-boot@0: duplicate unit-address (also used in node /ahb/spi@1e620000/flash@=
0/partitions/flash0@0)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-wedge40.dtb: ethernet@1e660=
000 (aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must =
be fixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
>> arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-wedge40.dtb: ethernet@1e680=
000 (aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must =
be fixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
   arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-wedge40.dtb: /ahb/apb/lpc@1=
e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast240=
0-lhc']
--
   arch/arm/boot/dts/aspeed/facebook-bmc-flash-layout.dtsi:9.11-12.4: Warni=
ng (unique_unit_address_if_enabled): /ahb/spi@1e620000/flash@0/partitions/u=
-boot@0: duplicate unit-address (also used in node /ahb/spi@1e620000/flash@=
0/partitions/flash0@0)
>> arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-wedge100.dtb: ethernet@1e66=
0000 (aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must=
 be fixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
>> arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-wedge100.dtb: ethernet@1e68=
0000 (aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must=
 be fixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
   arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-wedge100.dtb: /ahb/apb/lpc@=
1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast24=
00-lhc']
--
>> arch/arm/boot/dts/aspeed/aspeed-bmc-microsoft-olympus.dtb: ethernet@1e66=
0000 (aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must=
 be fixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
>> arch/arm/boot/dts/aspeed/aspeed-bmc-microsoft-olympus.dtb: ethernet@1e68=
0000 (aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must=
 be fixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
   arch/arm/boot/dts/aspeed/aspeed-bmc-microsoft-olympus.dtb: /ahb/apb/lpc@=
1e789000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast24=
00-lhc']
   arch/arm/boot/dts/aspeed/aspeed-bmc-microsoft-olympus.dtb: leds (gpio-le=
ds): 'bmc_heartbeat', 'fault', 'identify', 'power_amber', 'power_green' do =
not match any of the regexes: '(^led-[0-9a-f]$|led)', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/leds/leds-gpio.yaml
--
>> arch/arm/boot/dts/aspeed/aspeed-bmc-opp-palmetto.dtb: ethernet@1e660000 =
(aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must be f=
ixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
>> arch/arm/boot/dts/aspeed/aspeed-bmc-opp-palmetto.dtb: ethernet@1e680000 =
(aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must be f=
ixed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
   arch/arm/boot/dts/aspeed/aspeed-bmc-opp-palmetto.dtb: /ahb/apb/lpc@1e789=
000/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2400-lh=
c']
   arch/arm/boot/dts/aspeed/aspeed-bmc-opp-palmetto.dtb: leds (gpio-leds): =
'heartbeat', 'identify', 'power' do not match any of the regexes: '(^led-[0=
-9a-f]$|led)', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/leds/leds-gpio.yaml
   arch/arm/boot/dts/aspeed/aspeed-bmc-opp-palmetto.dtb: /gpio-fsi/cfam@0,0=
/hub@3400: failed to match any schema with compatible: ['ibm,fsi-master-hub=
']
--
>> arch/arm/boot/dts/aspeed/aspeed-bmc-opp-vesnin.dtb: ethernet@1e660000 (a=
speed,ast2400-mac): compatible: 'oneOf' conditional failed, one must be fix=
ed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
>> arch/arm/boot/dts/aspeed/aspeed-bmc-opp-vesnin.dtb: ethernet@1e680000 (a=
speed,ast2400-mac): compatible: 'oneOf' conditional failed, one must be fix=
ed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
   arch/arm/boot/dts/aspeed/aspeed-bmc-opp-vesnin.dtb: /ahb/apb/lpc@1e78900=
0/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2400-lhc']
   arch/arm/boot/dts/aspeed/aspeed-bmc-opp-vesnin.dtb: /ahb/apb/bus@1e78a00=
0/i2c@1c0/w83795g@2f: failed to match any schema with compatible: ['nuvoton=
,w83795g']
   arch/arm/boot/dts/aspeed/aspeed-bmc-opp-vesnin.dtb: leds (gpio-leds): 'a=
larm_red', 'alarm_yel', 'heartbeat', 'id_blue', 'power_green', 'power_red' =
do not match any of the regexes: '(^led-[0-9a-f]$|led)', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/leds/leds-gpio.yaml
--
>> arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-q71l.dtb: ethernet@1e660000 (=
aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must be fi=
xed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
>> arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-q71l.dtb: ethernet@1e680000 (=
aspeed,ast2400-mac): compatible: 'oneOf' conditional failed, one must be fi=
xed:
   	['aspeed,ast2400-mac'] is too short
   	'faraday,ftgmac100' was expected
   	from schema $id: http://devicetree.org/schemas/net/faraday,ftgmac100.ya=
ml
   arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-q71l.dtb: /ahb/apb/lpc@1e7890=
00/lhc@a0: failed to match any schema with compatible: ['aspeed,ast2400-lhc=
']
   arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-q71l.dtb: /ahb/apb/bus@1e78a0=
00/i2c@300/i2c-mux@70/i2c@0/psu@59: failed to match any schema with compati=
ble: ['pmbus']
   arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-q71l.dtb: /ahb/apb/bus@1e78a0=
00/i2c@300/i2c-mux@70/i2c@1/psu@58: failed to match any schema with compati=
ble: ['pmbus']
   arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-q71l.dtb: /ahb/apb/bus@1e78a0=
00/i2c@300/i2c-mux@70/i2c@2/psu@58: failed to match any schema with compati=
ble: ['pmbus']
   arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-q71l.dtb: /ahb/apb/bus@1e78a0=
00/i2c@300/i2c-mux@70/i2c@3/psu@59: failed to match any schema with compati=
ble: ['pmbus']
   arch/arm/boot/dts/aspeed/aspeed-bmc-quanta-q71l.dtb: leds (gpio-leds): '=
heartbeat', 'identify', 'power' do not match any of the regexes: '(^led-[0-=
9a-f]$|led)', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/leds/leds-gpio.yaml

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
