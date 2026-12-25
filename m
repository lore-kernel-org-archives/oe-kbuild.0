Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178548;
	b=M0X0lsth907kw49SSLxmc55AYZ9+f+lJZ4ZJGdPlUsV22yTP4ayhEDZEgxSDt+WmcHBW
	 KrhrCwexmIU1xJqgC03wMEFcxVejuTPRwGM1qZiVBuHm6Q5idJk1UrU5LIH/7s1LKadMO
	 RigQxZ3Yh9/n7HUgfvgWqJGED79XLKyPtQHNsmWry+1iSRSzU6FbqpawM0n8Gb11mS4H3
	 fPShFme6k0zI7SpQWKhPJ7SL1h+3e0ovBYyiIVhtXBQXwAaGDC9SFucv29jIWM8RP6Zyr
	 OlPD0JknyXySwCUxevEnhePkVccKxRKuuL85tu988j1pEYOGAWoEVYo9evGLrBcU1Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178548;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=hMouJHFhP7SuMMmzCmBxbQF05vekTp+V2Q5rcG8gbDo=;
	b=bOFjdDbP/lUMUAjR2SfOUBtroJc3yZGi/LiG2b0GuyzZBsoRSrGvTCtpTf/JJDXuRAgD
	 iMjOEn5vn/Fj2MQo+VvOn7Od3dhiihC8yY733F2NmwMkevWmhBbybk6vwFFpCJzwULd07
	 AeCrkqNS8wyr4D/7WxMKnDVqrWBWcFTfGTVbPh+Z40Hrk1hM+Dbi+uQGf9MKTQyiBLmR+
	 TELzSrUqotyZnvI4vf3jai1odhmoObuiNZW0vcJczSeVGNvXw1hd03UtUZIUQzWGY5XRW
	 WwesJnYTEjuhP8qu/SsOxrdqqFEa1RPR4LYWwBDT3a3I8PGUVWniMT7VZ7hASMkKsiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="mMloZYx/";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA139606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 06:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA139606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mMloZYx/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798178547; x=1829714547;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=JXwjlCTEdaOfF2mjjQEytN6TxPnKKP5BCi7iVJQZuSI=;
  b=mMloZYx/rYpIiTEpMsMsHIfvOM1+ytTOPNh3noyReuapKojwqSLax9SL
   Fd5Pp+A/xUzWuxpyP8d8hK64vj6u6jrD/xCEO/mhBcbFK/QfRbSvUXz0m
   Nqh2QGDPd8t3TO5cmduHVrltEUbsRfuy8LqNRUC61wPWTauZKywYIDzTz
   yfYqmQCbagJsStDraAvoT5Em8kgc+PfPL4KQuAvDG0ED5KtL5UtY+tiRK
   XLLbZDl5YkOpmdvvnlutf3/K/T8lQsC3eMLDA1TUlCo0hWBl6rwMDnqbq
   gCL8inVwMZFTrZC3Qa6WiaxkLE9/33UuFVQ32fI8zVkMW4Ueh/pKzOujY
   A==;
X-CSE-ConnectionGUID: 753Ny+SpR/q4y27nWkVvYQ==
X-CSE-MsgGUID: V6ndfjsNRdOvG3y3HI6DiA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="266900"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="266900"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 22:02:26 -0800
X-CSE-ConnectionGUID: CyCiAdHgSpmZN3/uUCoMtA==
X-CSE-MsgGUID: Cy9T2HHpSRiqzYNZ/StcKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19981617"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 24 Dec 2026 22:02:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgyNj-000000002Db-1Iw1;
	Fri, 25 Dec 2026 06:02:23 +0000
Date: Fri, 25 Dec 2026 07:01:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/3] ARM: dts: aspeed: ast2400: Drop redundant
 faraday,ftgmac100 fallback
Message-ID: <20261225065301.BGFqlHnq-lkp@intel.com>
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
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261225/2=
0261225065301.BGFqlHnq-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5=
222e489298337fbb5876f8dcaf072c5cca)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261225/20261225065301.BGFqlHnq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225065301.BGFqlHnq-lkp@intel.com/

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
