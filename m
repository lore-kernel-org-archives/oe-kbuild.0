Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839227;
	b=tVT38zx88PNkbOU4LwS61ttEv7rwHzcH1udGCZeS6PNLURMmsCPtx1pzQ8Avx9vKB/dF
	 x5EQDk+MTCfHgDUwbyxBHjoswh5vGZr2bscU5MBeuI+JbJ3meH8NLFgfehoYBJ3H051RY
	 Jgs/qf0A+7weXKGNn7KngirfulzUqxX53dkwelSf1F/g11bqVtGmGI25rDTZZ3SCJ08gG
	 y/lBeoJnew8knD7rjb6WD/Manv8LyaN43DXVPikLiGXZ3RMyIXV4c0uejPwtO+Ox1Quv+
	 NaFi/2y92srV7wYNBipOk8CIWKjmN65qf5n7WGr9btg3PLsHv3A6/MsaYo5+n/7BhLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839227;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=Kzq2S8NTVugYN/Kcom7lK8fLQ4M0x4PTU83F6Eq0/bo=;
	b=bYNlP1W9VAHq77asQqnf6DrTVWu/bGDxKCDdZP+68TEl6CrZ0e97jm7H3WhmflBkqc3F
	 ich9zPbxubTXAilxWkFixMaT6vMF8CwrDi1/dpiH3MdBp4VjUQ1naUfjrrn2AeQxffHJ4
	 V7uD6LP4/UWUwM0mOc9ML/HAfi8oZZQCbrp0UYNf1APsqwyPwXuk5zVwUn4733rcu+upE
	 4KnMSU0JTCe2R7Ifpm3dW01/BYsrcorC8fg+53OGl+H23w1pKeuchmQv6ftu3TvFKHuHP
	 UYD5l5Hq/FmJ31DeKV5eeOWiQq8oocCtbzJ0J7OktoouTZ19502MPSXA80+brVGArlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xt5y0aQ1;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E60606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 07:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xt5y0aQ1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797839227; x=1829375227;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Kzq2S8NTVugYN/Kcom7lK8fLQ4M0x4PTU83F6Eq0/bo=;
  b=Xt5y0aQ19SA/xz3yyPX0/aIegqdYdSnGNLeKkComwuA5QdkhgXS6CwL/
   hB1Cck1zVJUbPnTTU53kOS/ig8mDv942OWKrQF/wqmkgdamCQRsttHm4o
   FQjXEVrk62IRZ2pF2/Djiw4+kGpu+yegIanxCT4RjHn7mWj22FY6M77wM
   ozG8PhCGvs9YacZ1r3ZUX61xurP16HoVfRuJMl6OvV0WVfYXuhvkc/+58
   c18MI4cctmmyb5iI/hQrSWcFfIoB4vNvotMLxhsBOmMMGppsmi8a/QyrD
   3tcYwFEAm8J6kTlajc9xWRgJ4MpzWqJ/hKd6Sc2FAsIbwJ37N3J4G5bX6
   w==;
X-CSE-ConnectionGUID: v20eIkmPQt+CW7676WGTbQ==
X-CSE-MsgGUID: 2RuLSYM4RRCIkk/grHrlig==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6926443"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6926443"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:47:06 -0800
X-CSE-ConnectionGUID: xzyB3p0TQDmHzm8fr1HL8g==
X-CSE-MsgGUID: GHH3HAKnS72OkXDLsvrTyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18741622"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 20 Dec 2026 23:47:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfY6p-000000000Lz-2AFg;
	Mon, 21 Dec 2026 07:47:03 +0000
Date: Mon, 21 Dec 2026 08:46:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3 01/12] dt-bindings: iio: adc: add stm32mp2 mdf filter
Message-ID: <20261221084459.xwSkIejw-lkp@intel.com>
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
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261215-upstream_mdf_v2-v3-1-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-1-62589170d6fd@foss.st.com>
TO: Olivier Moysan <olivier.moysan@foss.st.com>
TO: Olivier Moysan <olivier.moysan@foss.st.com>
TO: Jonathan Cameron <jic23@kernel.org>
TO: David Lechner <dlechner@baylibre.com>
TO: "Nuno Sá" <nuno.sa@analog.com>
TO: Andy Shevchenko <andy@kernel.org>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Maxime Coquelin <mcoquelin.stm32@gmail.com>
TO: Alexandre Torgue <alexandre.torgue@foss.st.com>
TO: Stephen Boyd <sboyd@kernel.org>
TO: Brian Masney <bmasney+clk@redhat.com>
TO: Jerome Brunet <jbrunet+clk@baylibre.com>
TO: Philipp Zabel <p.zabel@pengutronix.de>
TO: Sumit Semwal <sumit.semwal@linaro.org>
TO: "Christian König" <christian.koenig@amd.com>
TO: Philipp Stanner <phasta@kernel.org>
TO: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
TO: Liam Girdwood <lgirdwood@gmail.com>
TO: Mark Brown <broonie@kernel.org>
TO: Jaroslav Kysela <perex@perex.cz>
TO: Takashi Iwai <tiwai@suse.com>
CC: linux-iio@vger.kernel.org
CC: linux-stm32@st-md-mailman.stormreply.com
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: linux-clk@vger.kernel.org
CC: linux-media@vger.kernel.org
CC: dri-devel@lists.freedesktop.org

Hi Olivier,

kernel test robot noticed the following build warnings:

[auto build test WARNING on d922ed738439e1d5b4701df7f4cdd49a09925624]

url:    https://github.com/intel-lab-lkp/linux/commits/Olivier-Moysan/dt-bindings-iio-adc-add-stm32mp2-mdf-filter/20261215-183806
base:   d922ed738439e1d5b4701df7f4cdd49a09925624
patch link:    https://lore.kernel.org/r/20261215-upstream_mdf_v2-v3-1-62589170d6fd%40foss.st.com
patch subject: [PATCH v3 01/12] dt-bindings: iio: adc: add stm32mp2 mdf filter
:::::: branch date: 6 days ago
:::::: commit date: 6 days ago
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261221/20261221084459.xwSkIejw-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221084459.xwSkIejw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221084459.xwSkIejw-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml: properties:clock-output-names: Additional properties are not allowed ('uniqueItems' was unexpected)
   	from schema $id: http://devicetree.org/meta-schemas/string-array.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
