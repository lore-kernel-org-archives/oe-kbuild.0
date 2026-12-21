Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870663;
	b=KtYoYT2TtTq4FFywWSnfqoukOXFKHUy1GWgIHxdEGcQ6MTiNBghh3ZvA9QlZWvvD7vnH
	 M4ige5sQ1xLk8CoyXd+siQvFWbF/4lXxxdyzos97GpZ59SP2xSRc+SQ4DChNrd97tVi+F
	 jLU8llLqkCHuKkcu2wOOHDH2pcfRWNlQtTQXn3YTzKeaAD5z3v113OTBcf0yidZET+EMe
	 kelva1CNU3FqfC13jV5v1Ub7EpSteCFf+DtXcqmtDC6HLn74ce9q/WjQdBmMcjJjxDjdx
	 25sDUMin5Xfwl/34RNjbzplatKdQHOcDyk1A0S5iXi4npLqbKeldLCUiqVBbhCFv9uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870663;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=7DpYwhLY3nTAkVOLx5oiU4rscxF0P45DSCtkMjc48xk=;
	b=rSgDmJetCkIjdTX6hEYyRUwpBfveoWDT2uBw3l1hpX3JanqSISUz8WB0bZEPbw2dhQyR
	 Aw0IV/B21prOHriW7U/DZ2Rb1s1CxtkVSu0uFWU2Uaf+/xGgiUJ6j2qzmtv5MIAAV5NQ7
	 uxjJEVCsz91gg0fByVtUVJy8WCBGA+nQDjs9pJ0kErmLrK9rEbzlghjJ9nxK+slUaxOVq
	 D/SSSQzUj7rGjPUfL8lDtVjT/ge85B1zFlrkwZWQX2jlljmm+C+yGwf6pZ/MC2vmCSagg
	 OFle0NqER38h1TGKuHbEQ2UFPIcjU8xOp97FBWIDW3ybyeZgADFM1mVrgLHgJrMfD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="fvN/jeU8";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F87606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 16:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fvN/jeU8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797870663; x=1829406663;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=7DpYwhLY3nTAkVOLx5oiU4rscxF0P45DSCtkMjc48xk=;
  b=fvN/jeU8PNdXS0QrKL78GT4MdhVMAwoPAVELry6roLmCQaHeJx7FTtRt
   rApRktPnwRHHwAqKkVGscdolaWwvX60w9OqhEx+ByR+MP9sQqK3Lxq8AD
   BOhYv7jpux/srWnwD+BWHp+i9tLMonCOuYcUjAn91HnCdcoyg0DuMHGOh
   mvC0ptB8eXAx8MhdP4EiEcS13HePkPPM1tM5fUkBBlMmTjEFMxEXDgmXw
   +VZ3m74QNWcUwe/kwTSM2UCuaDlhIsnclup873AUZLWbiHfBMb2PInS5j
   d4Dn5BDbdAw2ERmgU/aO/pWgc+mEIAXdoygHk9TzwR6hhU/VTt7UcKKYg
   Q==;
X-CSE-ConnectionGUID: PkrcSVi/RC2r5vi3xnXHvQ==
X-CSE-MsgGUID: 9MyPaJABTqKDkh/Uf+x9Fg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6989658"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6989658"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 08:31:03 -0800
X-CSE-ConnectionGUID: c6Npo721T1qY71LC3hd8MA==
X-CSE-MsgGUID: Gkm0wVE5TYGydnuAWHVApQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19042030"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 21 Dec 2026 08:31:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfgHr-000000000RX-1Z7K;
	Mon, 21 Dec 2026 16:30:59 +0000
Date: Mon, 21 Dec 2026 17:30:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 5/5] power: supply: max17042_battery: Read the
 temperature from an io-channel
Message-ID: <20261221172946.wJAiquT4-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
TO: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
TO: Sebastian Reichel <sre@kernel.org>
CC: Hans de Goede <hansg@kernel.org>
CC: Krzysztof Kozlowski <krzk@kernel.org>
CC: Marek Szyprowski <m.szyprowski@samsung.com>
CC: Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>
CC: Purism Kernel Team <kernel@puri.sm>
CC: Rob Herring <robh@kernel.org>
CC: Conor Dooley <conor+dt@kernel.org>
CC: "André Draszik" <andre.draszik@linaro.org>
CC: linux-pm@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Erik Peterson <emcp@enser.io>

Hi Erik,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1c7085b7b1c1af7a491a7c8275f02acb853e4045]

url:    https://github.com/intel-lab-lkp/linux/commits/Erik-Peterson-via-B4-Relay/power-supply-max17042_battery-Treat-a-missing-platform-IRQ-as-no-IRQ/20261221-074825
base:   1c7085b7b1c1af7a491a7c8275f02acb853e4045
patch link:    https://lore.kernel.org/r/20261221-b4-max17042-v1-5-90ae61a26cc5%40enser.io
patch subject: [PATCH 5/5] power: supply: max17042_battery: Read the temperature from an io-channel
:::::: branch date: 9 hours ago
:::::: commit date: 9 hours ago
config: powerpc-randconfig-2001-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221172946.wJAiquT4-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221172946.wJAiquT4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221172946.wJAiquT4-lkp@intel.com/

All errors (new ones prefixed by >>):

   powerpc-linux-ld: arch/powerpc/sysdev/cpm_common.o: in function `udbg_init_cpm':
   arch/powerpc/sysdev/cpm_common.c:81: undefined reference to `setbat'
   powerpc-linux-ld: drivers/power/supply/max17042_battery.o: in function `max17042_get_temperature':
>> drivers/power/supply/max17042_battery.c:141: undefined reference to `iio_read_channel_processed'
   powerpc-linux-ld: drivers/power/supply/max17042_battery.o: in function `max17042_probe':
>> drivers/power/supply/max17042_battery.c:1512: undefined reference to `devm_iio_channel_get'


vim +141 drivers/power/supply/max17042_battery.c

359ab9f5b154cbd drivers/power/max17042_battery.c        MyungJoo Ham        2011-01-14  133  
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  134  static int max17042_get_temperature(struct max17042_chip *chip, int *temp)
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  135  {
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  136  	int ret;
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  137  	u32 data;
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  138  	struct regmap *map = chip->regmap;
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  139  
157b07494c37a85 drivers/power/supply/max17042_battery.c Erik Peterson       2026-12-21  140  	if (chip->temp_chan) {
157b07494c37a85 drivers/power/supply/max17042_battery.c Erik Peterson       2026-12-21 @141  		ret = iio_read_channel_processed(chip->temp_chan, temp);
157b07494c37a85 drivers/power/supply/max17042_battery.c Erik Peterson       2026-12-21  142  		if (ret < 0)
157b07494c37a85 drivers/power/supply/max17042_battery.c Erik Peterson       2026-12-21  143  			return ret;
157b07494c37a85 drivers/power/supply/max17042_battery.c Erik Peterson       2026-12-21  144  
157b07494c37a85 drivers/power/supply/max17042_battery.c Erik Peterson       2026-12-21  145  		/* millidegree Celsius to tenths of a degree */
157b07494c37a85 drivers/power/supply/max17042_battery.c Erik Peterson       2026-12-21  146  		*temp /= 100;
157b07494c37a85 drivers/power/supply/max17042_battery.c Erik Peterson       2026-12-21  147  		return 0;
157b07494c37a85 drivers/power/supply/max17042_battery.c Erik Peterson       2026-12-21  148  	}
157b07494c37a85 drivers/power/supply/max17042_battery.c Erik Peterson       2026-12-21  149  
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  150  	ret = regmap_read(map, MAX17042_TEMP, &data);
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  151  	if (ret < 0)
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  152  		return ret;
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  153  
c67c06939ee4a24 drivers/power/supply/max17042_battery.c Hans de Goede       2017-04-14  154  	*temp = sign_extend32(data, 15);
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  155  	/* The value is converted into deci-centigrade scale */
df2914e20485564 drivers/power/supply/max17042_battery.c Babanpreet Singh    2026-09-15  156  	*temp = MAX17042_TEMPERATURE_LSB(*temp * 10);
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  157  	return 0;
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  158  }
edd4ab0559316a1 drivers/power/max17042_battery.c        Ramakrishna Pallala 2015-05-24  159  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
