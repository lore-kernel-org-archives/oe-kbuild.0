Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798747462;
	b=j0pnt/gSeOCT2F6w8VyxxTTHo66jIe23lJ1T6ew1YN2Nl7D1FQIn+ip5u7oz4/6Kw/vz
	 3phCjpF/r4o2jWI7Pcd3tjdcELPPtSjilM7qO7l0H2S8Q0wr7NyQXrZaEyoo2sr9FxEXg
	 Wp7XgzsWATaB4NmsxNOId6xhuJS2QPZ/ukwyYVSj7xOjV5hpb5IltwcfsGlXKDtGJ+pN4
	 uesnz52Tzbe50yFUmMejNLlDyZk19CK9RAGbymJdxmSsyXNP+eKh/4gPTSPWtBfQ7AXJ1
	 6sDYWZlxYiD8t1eAeeySQHPCwLlbCWYvfjk5SpFu8KJvwJi1ZPuJOsFzn2d4SuB2REQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747462;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Rqx0uNKHIEagtoGPvgXEjd0KO417lf7kosysaRGQ6kk=;
	b=SUXS4jBQZDXwUzroYZI2U6nu7f0TrSzET6ckQ/oxqgKW/FTNiwW7YXX3iJQOCj/SKV/W
	 6HShPN/Bz8rCIeYrTKkvbWuf/8uLv0pyoBwy0r9PwgmXdyEeUFbM6aeROb9zHrbVtuGfs
	 GKg+kmACnBDFQKO9NyRQhEaVWKxoj+Pg/Q6b8UlAfJuwWFYv5lytqmmhihpXTXUNycqS0
	 Q+5B0rzQr96XS8D4bTHuHCUAy/J4TwS61SBuvxDe6hg5Vi2Ib3gj3HKiQU1RcdH10nYAC
	 Md7kPcrIKZRAxuSss6Xdk6ND3CfB9OtuHbRo9APMark4MTrMteTFQkRn0gfrOWoC85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="G/Nnk43G";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF0C606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 20:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G/Nnk43G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798747461; x=1830283461;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Rqx0uNKHIEagtoGPvgXEjd0KO417lf7kosysaRGQ6kk=;
  b=G/Nnk43GkFfpmLHDkfkM2YDz03R1GLyR4CZrquni7+K2KUNl+Nb/r+dg
   SNfyXyeiBKWAGye2qliFBeSIqEJsqQlN3YxIZnQZpbG3ozkt/MXGCFjX1
   ifSwcSAOPAO0Xisxb7thbvKhSg7SQfed+kYVJSXb0VbERSSKYirqWmnOV
   +RGRLTCXomtZ7kB69Z+VR6TPm3kjB376UqeXdAu03QbsPf8p8OIWfJUEh
   NE0UbvAYBeCaDzwOWuEZJqe/QgrfqbTvFeKDTI0kfk0Dwvcv6pj272ZhA
   90ziy41P5CEmmgoa6YuN54X84Xy9foIob54klDNnUBis/s016vOt36aNj
   g==;
X-CSE-ConnectionGUID: PQ/awL/YS6KSjZWuuBvJfg==
X-CSE-MsgGUID: gmRlNKU4QQG4e7jJGwwYTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7669835"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7669835"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 12:01:22 -0800
X-CSE-ConnectionGUID: 1QVWQh5CS/OmmWWltFKtUg==
X-CSE-MsgGUID: uhrhSbNuSqazYL7tY/yRaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21121917"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 31 Dec 2026 12:01:20 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjMKr-000000000ad-1jBk;
	Thu, 31 Dec 2026 20:01:17 +0000
Date: Thu, 31 Dec 2026 21:00:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v13 09/19] spi: cadence-quadspi: add PHY tuning support
Message-ID: <20261231210000.Pexe3gWI-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261231042344.2052320-10-s-k6@ti.com>
References: <20261231042344.2052320-10-s-k6@ti.com>
TO: Santhosh Kumar K <s-k6@ti.com>
TO: broonie@kernel.org
TO: robh@kernel.org
TO: krzk+dt@kernel.org
TO: conor+dt@kernel.org
TO: miquel.raynal@bootlin.com
TO: richard@nod.at
TO: vigneshr@ti.com
TO: pratyush@kernel.org
TO: mwalle@kernel.org
TO: takahiro.kuwano@infineon.com
TO: marex@denx.de
TO: computersforpeace@gmail.com
CC: linux-spi@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: linux-mtd@lists.infradead.org
CC: praneeth@ti.com
CC: sebin.francis@ti.com
CC: u-kumar1@ti.com
CC: srikanth.boyapally@amd.com
CC: m-shah@ti.com
CC: s-k6@ti.com

Hi Santhosh,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 7fb701e686ca2395cb196a473617499557d0e56c]

url:    https://github.com/intel-lab-lkp/linux/commits/Santhosh-Kumar-K/spi-dt-bindings-add-spi-max-post-config-frequency-hz-property/20261231-095326
base:   7fb701e686ca2395cb196a473617499557d0e56c
patch link:    https://lore.kernel.org/r/20261231042344.2052320-10-s-k6%40ti.com
patch subject: [PATCH v13 09/19] spi: cadence-quadspi: add PHY tuning support
:::::: branch date: 16 hours ago
:::::: commit date: 16 hours ago
config: i386-randconfig-2100-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231210000.Pexe3gWI-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231210000.Pexe3gWI-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/spi/spi-cadence-quadspi.c:2745:23-25: WARNING opportunity for max()
>> drivers/spi/spi-cadence-quadspi.c:2723:22-24: WARNING opportunity for min()

vim +2745 drivers/spi/spi-cadence-quadspi.c

e0efad13548dffb Santhosh Kumar K 2026-12-31  2114  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2115  static int cqspi_phy_tuning_ddr(struct cqspi_flash_pdata *f_pdata,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2116  				struct spi_mem *mem)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2117  {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2118  	struct cqspi_st *cqspi = f_pdata->cqspi;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2119  	struct device *dev = &cqspi->pdev->dev;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2120  	struct cqspi_phy_setting rxlow, rxhigh, txlow, txhigh;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2121  	struct cqspi_phy_setting srxlow, srxhigh;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2122  	struct cqspi_phy_setting bottomleft, topright, searchpoint;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2123  	struct cqspi_phy_setting gaplow, gaphigh;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2124  	struct cqspi_phy_setting backuppoint, backupcornerpoint;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2125  	int ret, rx_window;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2126  	bool primary = true, secondary = true;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2127  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2128  	/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2129  	 * DDR tuning: 2D search across RX and TX delays for optimal timing.
e0efad13548dffb Santhosh Kumar K 2026-12-31  2130  	 *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2131  	 * Algorithm: Find RX boundaries (rxlow/rxhigh) using TX window search,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2132  	 * find TX boundaries (txlow/txhigh) at fixed RX, define valid region,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2133  	 * locate gaps via binary search, select final point with a fixed
e0efad13548dffb Santhosh Kumar K 2026-12-31  2134  	 * room-temperature offset for one region or a 16-tap margin into the
e0efad13548dffb Santhosh Kumar K 2026-12-31  2135  	 * larger of two.
e0efad13548dffb Santhosh Kumar K 2026-12-31  2136  	 *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2137  	 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2138  	 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2139  	 *              |                                 topright
e0efad13548dffb Santhosh Kumar K 2026-12-31  2140  	 *              |                                    *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2141  	 *              |       xxxxx     ++++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2142  	 *              |       xxxxxx     +++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2143  	 *              |       xxxxxxx     ++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2144  	 *              |       xxxxxxxx     +++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2145  	 *              |       xxxxxxxxx     ++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2146  	 *              |       xxxxxxxxxx     +++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2147  	 *              |       xxxxxxxxxxx     ++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2148  	 *              |       xxxxxxxxxxxx     +++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2149  	 *              |       xxxxxxxxxxxxx     ++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2150  	 *              |       xxxxxxxxxxxxxx     +++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2151  	 *              |       xxxxxxxxxxxxxxx     ++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2152  	 *              |       xxxxxxxxxxxxxxxx     +++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2153  	 *              |       xxxxxxxxxxxxxxxxx     ++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2154  	 *              |       xxxxxxxxxxxxxxxxxx     +++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2155  	 *              |       *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2156  	 *              |  bottomleft
e0efad13548dffb Santhosh Kumar K 2026-12-31  2157  	 *              -----------------------------------------> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2158  	 *              0                                      127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2159  	 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2160  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2161  	f_pdata->use_tuned_phy = true;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2162  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2163  	/* Golden rxlow search: Find lower RX boundary using TX window sweep */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2164  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2165  	/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2166  	 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2167  	 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2168  	 *              |       xxxxx     ++++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2169  	 *              |       xxxxxx     +++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2170  	 *              |       xxxxxxx     ++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2171  	 *              |       xxxxxxxx     +++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2172  	 *              |       xxxxxxxxx     ++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2173  	 *              |       xxxxxxxxxx     +++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2174  	 *              |       xxxxxxxxxxx     ++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2175  	 *              |       |xxxxx|xxxxx     +++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2176  	 *              |       |xxxxx|xxxxxx     ++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2177  	 *      search  |       |xxxxx|xxxxxxx     +++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2178  	 *      rxlow --------->|xxxxx|xxxxxxxx     ++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2179  	 *              |       |xxxxx|xxxxxxxxx     +++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2180  	 *              |       |xxxxx|xxxxxxxxxx     ++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2181  	 *              |       |xxxxx|xxxxxxxxxxx     +++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2182  	 *              |       |     |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2183  	 *              --------|-----|----------------------------> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2184  	 *              0       |     |                          127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2185  	 *                  txlow     txlow
e0efad13548dffb Santhosh Kumar K 2026-12-31  2186  	 *                  start     end
e0efad13548dffb Santhosh Kumar K 2026-12-31  2187  	 *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2188  	 *      |----------------------------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2189  	 *      | Primary | Secondary | Final                              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2190  	 *      | Search  | Search    | Point                              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2191  	 *      |---------|-----------|------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2192  	 *      | Fail    | Fail      | Return Fail                        |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2193  	 *      |---------|-----------|------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2194  	 *      | Fail    | Pass      | Return Fail                        |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2195  	 *      |---------|-----------|------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2196  	 *      | Pass    | Fail      | Return Fail                        |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2197  	 *      |---------|-----------|------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2198  	 *      | Pass    | Pass      | rx = min(primary.rx, secondary.rx) |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2199  	 *      |         |           | tx = primary.tx                    |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2200  	 *      |         |           | read_delay =                       |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2201  	 *      |         |           |         min(primary.read_delay,    |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2202  	 *      |         |           |             secondary.read_delay)  |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2203  	 *      |----------------------------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2204  	 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2205  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2206  	/* Primary rxlow: Sweep TX window to find valid RX lower bound */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2207  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2208  	rxlow.tx = CQSPI_PHY_TX_LOOKUP_LOW_START;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2209  	do {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2210  		dev_dbg(dev, "Searching for Golden Primary rxlow on TX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2211  			rxlow.tx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2212  		rxlow.read_delay = CQSPI_PHY_INIT_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2213  		ret = cqspi_find_rx_low_ddr(f_pdata, mem, &rxlow);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2214  		if (ret != -ENOENT)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2215  			break;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2216  		rxlow.tx += CQSPI_PHY_DDR_SEARCH_STEP;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2217  	} while (rxlow.tx <= CQSPI_PHY_TX_LOOKUP_LOW_END);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2218  	if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2219  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2220  	dev_dbg(dev, "Golden Primary rxlow: RX: %d TX: %d RD: %d\n", rxlow.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2221  		rxlow.tx, rxlow.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2222  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2223  	/* Secondary rxlow: Verify at offset TX for robustness */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2224  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2225  	if (rxlow.tx <= (CQSPI_PHY_TX_LOOKUP_LOW_END - CQSPI_PHY_SEARCH_OFFSET))
e0efad13548dffb Santhosh Kumar K 2026-12-31  2226  		srxlow.tx = rxlow.tx + CQSPI_PHY_SEARCH_OFFSET;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2227  	else
e0efad13548dffb Santhosh Kumar K 2026-12-31  2228  		srxlow.tx = CQSPI_PHY_TX_LOOKUP_LOW_END;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2229  	dev_dbg(dev, "Searching for Golden Secondary rxlow on TX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2230  		srxlow.tx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2231  	srxlow.read_delay = CQSPI_PHY_INIT_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2232  	ret = cqspi_find_rx_low_ddr(f_pdata, mem, &srxlow);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2233  	if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2234  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2235  	dev_dbg(dev, "Golden Secondary rxlow: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2236  		srxlow.rx, srxlow.tx, srxlow.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2237  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2238  	rxlow.rx = min(rxlow.rx, srxlow.rx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2239  	rxlow.read_delay = min(rxlow.read_delay, srxlow.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2240  	dev_dbg(dev, "Golden Final rxlow: RX: %d TX: %d RD: %d\n", rxlow.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2241  		rxlow.tx, rxlow.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2242  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2243  	/* Golden rxhigh search: Find upper RX boundary at fixed TX */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2244  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2245  	/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2246  	 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2247  	 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2248  	 *              |       |xxxx     ++++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2249  	 *              |       |xxxxx     +++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2250  	 *    search    |       |xxxxxx     ++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2251  	 *    rxhigh  --------->|xxxxxxx     +++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2252  	 *    on fixed  |       |xxxxxxxx     ++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2253  	 *    tx        |       |xxxxxxxxx     +++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2254  	 *              |       |xxxxxxxxxx     ++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2255  	 *              |       xxxxxxxxxxxx     +++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2256  	 *              |       xxxxxxxxxxxxx     ++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2257  	 *              |       xxxxxxxxxxxxxx     +++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2258  	 *              |       xxxxxxxxxxxxxxx     ++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2259  	 *              |       xxxxxxxxxxxxxxxx     +++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2260  	 *              |       xxxxxxxxxxxxxxxxx     ++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2261  	 *              |       xxxxxxxxxxxxxxxxxx     +++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2262  	 *              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2263  	 *              -------------------------------------------> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2264  	 *              0                                        127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2265  	 *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2266  	 *      |----------------------------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2267  	 *      | Primary | Secondary | Final                              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2268  	 *      | Search  | Search    | Point                              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2269  	 *      |---------|-----------|------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2270  	 *      | Fail    | Fail      | Return Fail                        |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2271  	 *      |---------|-----------|------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2272  	 *      | Fail    | Pass      | Choose Secondary                   |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2273  	 *      |---------|-----------|------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2274  	 *      | Pass    | Fail      | Choose Primary                     |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2275  	 *      |---------|-----------|------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2276  	 *      | Pass    | Pass      | if (secondary.rx > primary.rx)     |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2277  	 *      |         |           |         Choose Secondary           |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2278  	 *      |         |           | else                               |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2279  	 *      |         |           |         Choose Primary             |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2280  	 *      |----------------------------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2281  	 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2282  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2283  	/* Primary rxhigh: Search at rxlow's TX, decrement from max read_delay */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2284  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2285  	rxhigh.tx = rxlow.tx;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2286  	dev_dbg(dev, "Searching for Golden Primary rxhigh on TX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2287  		rxhigh.tx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2288  	rxhigh.read_delay = CQSPI_PHY_MAX_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2289  	ret = cqspi_find_rx_high_ddr(f_pdata, mem, &rxhigh);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2290  	if (ret == -ENOENT)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2291  		primary = false;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2292  	else if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2293  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2294  	dev_dbg(dev, "Golden Primary rxhigh: RX: %d TX: %d RD: %d\n", rxhigh.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2295  		rxhigh.tx, rxhigh.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2296  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2297  	/* Secondary rxhigh: Verify at offset TX */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2298  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2299  	if (rxhigh.tx <=
e0efad13548dffb Santhosh Kumar K 2026-12-31  2300  	    (CQSPI_PHY_TX_LOOKUP_LOW_END - CQSPI_PHY_SEARCH_OFFSET))
e0efad13548dffb Santhosh Kumar K 2026-12-31  2301  		srxhigh.tx = rxhigh.tx + CQSPI_PHY_SEARCH_OFFSET;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2302  	else
e0efad13548dffb Santhosh Kumar K 2026-12-31  2303  		srxhigh.tx = CQSPI_PHY_TX_LOOKUP_LOW_END;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2304  	dev_dbg(dev, "Searching for Golden Secondary rxhigh on TX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2305  		srxhigh.tx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2306  	srxhigh.read_delay = CQSPI_PHY_MAX_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2307  	ret = cqspi_find_rx_high_ddr(f_pdata, mem, &srxhigh);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2308  	if (ret == -ENOENT)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2309  		secondary = false;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2310  	else if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2311  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2312  	dev_dbg(dev, "Golden Secondary rxhigh: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2313  		srxhigh.rx, srxhigh.tx, srxhigh.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2314  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2315  	if (!primary && !secondary)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2316  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2317  	else if (!primary)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2318  		rxhigh = srxhigh;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2319  	else if (secondary && srxhigh.rx > rxhigh.rx)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2320  		rxhigh = srxhigh;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2321  	dev_dbg(dev, "Golden Final rxhigh: RX: %d TX: %d RD: %d\n", rxhigh.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2322  		rxhigh.tx, rxhigh.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2323  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2324  	primary = true;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2325  	secondary = true;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2326  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2327  	/* If rxlow/rxhigh at same read_delay, search backup at upper TX range */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2328  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2329  	if (rxlow.read_delay == rxhigh.read_delay) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2330  		dev_dbg(dev, "rxlow and rxhigh at the same read delay.\n");
e0efad13548dffb Santhosh Kumar K 2026-12-31  2331  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2332  		/* Backup rxlow: Search at high TX window */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2333  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2334  		/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2335  		 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2336  		 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2337  		 *              |       xxxxx     ++++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2338  		 *              |       xxxxxx     +++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2339  		 *              |       xxxxxxx     ++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2340  		 *              |       xxxxxxxx     +++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2341  		 *              |       xxxxxxxxx     ++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2342  		 *              |       xxxxxxxxxx     +++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2343  		 *              |       xxxxxxxxxxx     ++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2344  		 *              |       xxxxxxxxxxxx     +++++++|++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2345  		 *              |       xxxxxxxxxxxxx     ++++++|++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2346  		 *      search  |       xxxxxxxxxxxxxx     +++++|++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2347  		 *      rxlow --------------------------------->|++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2348  		 *              |       xxxxxxxxxxxxxxxx     +++|++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2349  		 *              |       xxxxxxxxxxxxxxxxx     ++|++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2350  		 *              |       xxxxxxxxxxxxxxxxxx     +|++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2351  		 *              |                               |    |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2352  		 *              --------------------------------|----|-----> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2353  		 *              0                               |    |   127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2354  		 *                                         txhigh    txhigh
e0efad13548dffb Santhosh Kumar K 2026-12-31  2355  		 *                                          start    end
e0efad13548dffb Santhosh Kumar K 2026-12-31  2356  		 *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2357  		 *      |-----------------------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2358  		 *      | Primary | Secondary | Final                         |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2359  		 *      | Search  | Search    | Point                         |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2360  		 *      |---------|-----------|-------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2361  		 *      | Fail    | Fail      | Return Fail                   |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2362  		 *      |---------|-----------|-------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2363  		 *      | Fail    | Pass      | Return Fail                   |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2364  		 *      |---------|-----------|-------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2365  		 *      | Pass    | Fail      | Return Fail                   |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2366  		 *      |---------|-----------|-------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2367  		 *      | Pass    | Pass      | rx =                          |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2368  		 *      |         |           |  min(primary.rx, secondary.rx)|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2369  		 *      |         |           | tx = primary.tx               |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2370  		 *      |         |           | read_delay =                  |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2371  		 *      |         |           |  min(primary.read_delay,      |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2372  		 *      |         |           |      secondary.read_delay)    |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2373  		 *      |-----------------------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2374  		 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2375  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2376  		/* Primary backup: Decrement TX from high window end */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2377  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2378  		backuppoint.tx = CQSPI_PHY_TX_LOOKUP_HIGH_END;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2379  		do {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2380  			dev_dbg(dev,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2381  				"Searching for Backup Primary rxlow on TX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2382  				backuppoint.tx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2383  			backuppoint.read_delay = CQSPI_PHY_INIT_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2384  			ret = cqspi_find_rx_low_ddr(f_pdata, mem, &backuppoint);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2385  			if (ret != -ENOENT)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2386  				break;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2387  			backuppoint.tx -= CQSPI_PHY_DDR_SEARCH_STEP;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2388  		} while (backuppoint.tx >= CQSPI_PHY_TX_LOOKUP_HIGH_START);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2389  		if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2390  			goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2391  		dev_dbg(dev, "Backup Primary rxlow: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2392  			backuppoint.rx, backuppoint.tx, backuppoint.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2393  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2394  		/* Secondary backup: Verify at offset TX */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2395  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2396  		if (backuppoint.tx >=
e0efad13548dffb Santhosh Kumar K 2026-12-31  2397  		    (CQSPI_PHY_TX_LOOKUP_HIGH_START + CQSPI_PHY_SEARCH_OFFSET))
e0efad13548dffb Santhosh Kumar K 2026-12-31  2398  			srxlow.tx = backuppoint.tx - CQSPI_PHY_SEARCH_OFFSET;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2399  		else
e0efad13548dffb Santhosh Kumar K 2026-12-31  2400  			srxlow.tx = CQSPI_PHY_TX_LOOKUP_HIGH_START;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2401  		dev_dbg(dev,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2402  			"Searching for Backup Secondary rxlow on TX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2403  			srxlow.tx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2404  		srxlow.read_delay = CQSPI_PHY_INIT_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2405  		ret = cqspi_find_rx_low_ddr(f_pdata, mem, &srxlow);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2406  		if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2407  			goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2408  		dev_dbg(dev, "Backup Secondary rxlow: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2409  			srxlow.rx, srxlow.tx, srxlow.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2410  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2411  		backuppoint.rx = min(backuppoint.rx, srxlow.rx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2412  		backuppoint.read_delay =
e0efad13548dffb Santhosh Kumar K 2026-12-31  2413  			min(backuppoint.read_delay, srxlow.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2414  		dev_dbg(dev, "Backup Final rxlow: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2415  			backuppoint.rx, backuppoint.tx, backuppoint.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2416  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2417  		if (backuppoint.rx < rxlow.rx) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2418  			rxlow = backuppoint;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2419  			dev_dbg(dev, "Updating rxlow to the one at TX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2420  				backuppoint.tx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2421  		}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2422  		dev_dbg(dev, "Final rxlow: RX: %d TX: %d RD: %d\n", rxlow.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2423  			rxlow.tx, rxlow.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2424  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2425  		/* Backup rxhigh: Search at fixed backup TX */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2426  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2427  		/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2428  		 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2429  		 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2430  		 *              |       xxxxx     +++++++++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2431  		 *              |       xxxxxx     ++++++++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2432  		 *    search    |       xxxxxxx     +++++++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2433  		 *    rxhigh  -------------------------------------->|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2434  		 *    on fixed  |       xxxxxxxxx     +++++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2435  		 *    tx        |       xxxxxxxxxx     ++++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2436  		 *              |       xxxxxxxxxxx     +++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2437  		 *              |       xxxxxxxxxxxx     +++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2438  		 *              |       xxxxxxxxxxxxx     ++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2439  		 *              |       xxxxxxxxxxxxxx     +++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2440  		 *              |       xxxxxxxxxxxxxxx     ++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2441  		 *              |       xxxxxxxxxxxxxxxx     +++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2442  		 *              |       xxxxxxxxxxxxxxxxx     ++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2443  		 *              |       xxxxxxxxxxxxxxxxxx     +++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2444  		 *              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2445  		 *              -------------------------------------------> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2446  		 *               0                                        127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2447  		 *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2448  		 *      |-----------------------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2449  		 *      | Primary | Secondary | Final                         |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2450  		 *      | Search  | Search    | Point                         |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2451  		 *      |---------|-----------|-------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2452  		 *      | Fail    | Fail      | Return Fail                   |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2453  		 *      |---------|-----------|-------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2454  		 *      | Fail    | Pass      | Choose Secondary              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2455  		 *      |---------|-----------|-------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2456  		 *      | Pass    | Fail      | Choose Primary                |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2457  		 *      |---------|-----------|-------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2458  		 *      | Pass    | Pass      | if (secondary.rx > primary.rx)|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2459  		 *      |         |           |         Choose Secondary      |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2460  		 *      |         |           | else                          |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2461  		 *      |         |           |         Choose Primary        |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2462  		 *      |-----------------------------------------------------|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2463  		 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2464  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2465  		/* Primary backup rxhigh: Use backup TX, decrement from max read_delay */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2466  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2467  		dev_dbg(dev, "Searching for Backup Primary rxhigh on TX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2468  			backuppoint.tx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2469  		backuppoint.read_delay = CQSPI_PHY_MAX_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2470  		ret = cqspi_find_rx_high_ddr(f_pdata, mem, &backuppoint);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2471  		if (ret == -ENOENT)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2472  			primary = false;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2473  		else if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2474  			goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2475  		dev_dbg(dev, "Backup Primary rxhigh: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2476  			backuppoint.rx, backuppoint.tx, backuppoint.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2477  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2478  		/* Secondary backup rxhigh: Verify at offset TX */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2479  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2480  		if (backuppoint.tx >=
e0efad13548dffb Santhosh Kumar K 2026-12-31  2481  		    (CQSPI_PHY_TX_LOOKUP_HIGH_START + CQSPI_PHY_SEARCH_OFFSET))
e0efad13548dffb Santhosh Kumar K 2026-12-31  2482  			srxhigh.tx = backuppoint.tx - CQSPI_PHY_SEARCH_OFFSET;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2483  		else
e0efad13548dffb Santhosh Kumar K 2026-12-31  2484  			srxhigh.tx = CQSPI_PHY_TX_LOOKUP_HIGH_START;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2485  		dev_dbg(dev,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2486  			"Searching for Backup Secondary rxhigh on TX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2487  			srxhigh.tx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2488  		srxhigh.read_delay = CQSPI_PHY_MAX_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2489  		ret = cqspi_find_rx_high_ddr(f_pdata, mem, &srxhigh);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2490  		if (ret == -ENOENT)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2491  			secondary = false;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2492  		else if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2493  			goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2494  		dev_dbg(dev, "Backup Secondary rxhigh: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2495  			srxhigh.rx, srxhigh.tx, srxhigh.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2496  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2497  		if (!primary && !secondary)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2498  			goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2499  		else if (!primary)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2500  			backuppoint = srxhigh;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2501  		else if (secondary && srxhigh.rx > backuppoint.rx)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2502  			backuppoint = srxhigh;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2503  		dev_dbg(dev, "Backup Final rxhigh: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2504  			backuppoint.rx, backuppoint.tx, backuppoint.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2505  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2506  		if (backuppoint.rx > rxhigh.rx) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2507  			rxhigh = backuppoint;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2508  			dev_dbg(dev, "Updating rxhigh to the one at TX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2509  				backuppoint.tx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2510  		}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2511  		dev_dbg(dev, "Final rxhigh: RX: %d TX: %d RD: %d\n", rxhigh.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2512  			rxhigh.tx, rxhigh.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2513  	}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2514  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2515  	if (rxhigh.rx < rxlow.rx) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2516  		dev_dbg(dev, "rxhigh below rxlow, no valid RX window\n");
e0efad13548dffb Santhosh Kumar K 2026-12-31  2517  		ret = -ENOENT;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2518  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2519  	}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2520  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2521  	/* Golden txlow: Fix RX at 1/4 of RX window, search TX lower bound */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2522  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2523  	/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2524  	 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2525  	 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2526  	 *              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2527  	 *     rxhigh --------->xxxxx     ++++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2528  	 *              |       xxxxxx     +++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2529  	 *              |       xxxxxxx     ++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2530  	 *              |       xxxxxxxx     +++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2531  	 *              |       xxxxxxxxx     ++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2532  	 *              |       xxxxxxxxxx     +++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2533  	 *              |       xxxxxxxxxxx     ++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2534  	 *              |       xxxxxxxxxxxx     +++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2535  	 *    fix rx    |       xxxxxxxxxxxxx     ++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2536  	 *    1/4 b/w ---------><------->xxxxx     +++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2537  	 *    rxlow and |       xxxx|xxxxxxxxxx     ++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2538  	 *    rxhigh    |       xxxx|xxxxxxxxxxx     +++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2539  	 *              |       xxxx|xxxxxxxxxxxx     ++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2540  	 *      rxlow --------->xxxx|xxxxxxxxxxxxx     +++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2541  	 *              |           |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2542  	 *              ------------|------------------------------> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2543  	 *              0           |                            127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2544  	 *                     search
e0efad13548dffb Santhosh Kumar K 2026-12-31  2545  	 *                      txlow
e0efad13548dffb Santhosh Kumar K 2026-12-31  2546  	 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2547  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2548  	rx_window = rxhigh.rx - rxlow.rx;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2549  	txlow.rx = rxlow.rx + (rx_window / 4);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2550  	dev_dbg(dev, "Searching for Golden txlow on RX = %d\n", txlow.rx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2551  	txlow.read_delay = CQSPI_PHY_INIT_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2552  	ret = cqspi_find_tx_low_ddr(f_pdata, mem, &txlow);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2553  	if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2554  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2555  	dev_dbg(dev, "Golden txlow: RX: %d TX: %d RD: %d\n", txlow.rx, txlow.tx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2556  		txlow.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2557  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2558  	/* Golden txhigh: Same RX as txlow, decrement from max read_delay */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2559  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2560  	/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2561  	 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2562  	 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2563  	 *              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2564  	 *     rxhigh --------->xxxxx     ++++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2565  	 *              |       xxxxxx     +++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2566  	 *              |       xxxxxxx     ++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2567  	 *              |       xxxxxxxx     +++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2568  	 *              |       xxxxxxxxx     ++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2569  	 *              |       xxxxxxxxxx     +++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2570  	 *              |       xxxxxxxxxxx     ++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2571  	 *              |       xxxxxxxxxxxx     +++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2572  	 *    fix rx    |       xxxxxxxxxxxxx     ++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2573  	 *    1/4 b/w --------------------------------><----->
e0efad13548dffb Santhosh Kumar K 2026-12-31  2574  	 *    rxlow and |       xxxxxxxxxxxxxxx     ++++++|+++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2575  	 *    rxhigh    |       xxxxxxxxxxxxxxxx     +++++|+++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2576  	 *              |       xxxxxxxxxxxxxxxxx     ++++|+++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2577  	 *      rxlow --------->xxxxxxxxxxxxxxxxxx     +++|+++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2578  	 *              |                                 |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2579  	 *              ----------------------------------|--------> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2580  	 *              0                                 |      127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2581  	 *                                           search
e0efad13548dffb Santhosh Kumar K 2026-12-31  2582  	 *                                           txhigh
e0efad13548dffb Santhosh Kumar K 2026-12-31  2583  	 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2584  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2585  	txhigh.rx = txlow.rx;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2586  	dev_dbg(dev, "Searching for Golden txhigh on RX = %d\n", txhigh.rx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2587  	txhigh.read_delay = CQSPI_PHY_MAX_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2588  	ret = cqspi_find_tx_high_ddr(f_pdata, mem, &txhigh);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2589  	if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2590  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2591  	dev_dbg(dev, "Golden txhigh: RX: %d TX: %d RD: %d\n", txhigh.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2592  		txhigh.tx, txhigh.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2593  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2594  	/* If txlow/txhigh at same read_delay, search backup at 3/4 RX window */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2595  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2596  	if (txlow.read_delay == txhigh.read_delay) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2597  		/* Backup txlow: Fix RX at 3/4 of RX window */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2598  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2599  		/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2600  		 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2601  		 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2602  		 *              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2603  		 *     rxhigh --------->xxxxx     ++++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2604  		 *              |       xxxxxx     +++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2605  		 *    fix rx    |       xxxxxxx     ++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2606  		 *    3/4 b/w ---------><----->x     +++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2607  		 *    rxlow and |       xxxx|xxxx     ++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2608  		 *    rxhigh    |       xxxx|xxxxx     +++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2609  		 *              |       xxxx|xxxxxx     ++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2610  		 *              |       xxxx|xxxxxxx     +++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2611  		 *              |       xxxx|xxxxxxxx     ++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2612  		 *              |       xxxx|xxxxxxxxx     +++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2613  		 *              |       xxxx|xxxxxxxxxx     ++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2614  		 *              |       xxxx|xxxxxxxxxxx     +++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2615  		 *              |       xxxx|xxxxxxxxxxxx     ++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2616  		 *      rxlow --------->xxxx|xxxxxxxxxxxxx     +++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2617  		 *              |           |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2618  		 *              ------------|------------------------------> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2619  		 *              0           |                            127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2620  		 *                     search
e0efad13548dffb Santhosh Kumar K 2026-12-31  2621  		 *                      txlow
e0efad13548dffb Santhosh Kumar K 2026-12-31  2622  		 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2623  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2624  		dev_dbg(dev, "txlow and txhigh at the same read delay.\n");
e0efad13548dffb Santhosh Kumar K 2026-12-31  2625  		backuppoint.rx = rxlow.rx + ((rx_window * 3) / 4);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2626  		dev_dbg(dev, "Searching for Backup txlow on RX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2627  			backuppoint.rx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2628  		backuppoint.read_delay = CQSPI_PHY_INIT_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2629  		ret = cqspi_find_tx_low_ddr(f_pdata, mem, &backuppoint);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2630  		if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2631  			goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2632  		dev_dbg(dev, "Backup txlow: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2633  			backuppoint.rx, backuppoint.tx, backuppoint.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2634  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2635  		if (backuppoint.tx < txlow.tx) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2636  			txlow = backuppoint;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2637  			dev_dbg(dev, "Updating txlow with the one at RX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2638  				backuppoint.rx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2639  		}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2640  		dev_dbg(dev, "Final txlow: RX: %d TX: %d RD: %d\n", txlow.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2641  			txlow.tx, txlow.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2642  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2643  		/* Backup txhigh: Same RX as backup txlow, decrement from max */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2644  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2645  		/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2646  		 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2647  		 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2648  		 *              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2649  		 *     rxhigh --------->xxxxx     ++++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2650  		 *              |       xxxxxx     +++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2651  		 *    fix rx    |       xxxxxxx     ++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2652  		 *    3/4 b/w ------------------------------><------->
e0efad13548dffb Santhosh Kumar K 2026-12-31  2653  		 *    rxlow and |       xxxxxxxxx     +++++++++++|++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2654  		 *    rxhigh    |       xxxxxxxxxx     ++++++++++|++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2655  		 *              |       xxxxxxxxxxx     +++++++++|++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2656  		 *              |       xxxxxxxxxxxx     ++++++++|++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2657  		 *              |       xxxxxxxxxxxxx     +++++++|++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2658  		 *              |       xxxxxxxxxxxxxx     ++++++|++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2659  		 *              |       xxxxxxxxxxxxxxx     +++++|++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2660  		 *              |       xxxxxxxxxxxxxxxx     ++++|++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2661  		 *              |       xxxxxxxxxxxxxxxxx     +++|++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2662  		 *      rxlow --------->xxxxxxxxxxxxxxxxxx     ++|++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2663  		 *              |                                |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2664  		 *              ---------------------------------|---------> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2665  		 *              0                                |       127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2666  		 *                                               search
e0efad13548dffb Santhosh Kumar K 2026-12-31  2667  		 *                                               txhigh
e0efad13548dffb Santhosh Kumar K 2026-12-31  2668  		 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2669  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2670  		dev_dbg(dev, "Searching for Backup txhigh on RX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2671  			backuppoint.rx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2672  		backuppoint.read_delay = CQSPI_PHY_MAX_RD;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2673  		ret = cqspi_find_tx_high_ddr(f_pdata, mem, &backuppoint);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2674  		if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2675  			goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2676  		dev_dbg(dev, "Backup txhigh: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2677  			backuppoint.rx, backuppoint.tx, backuppoint.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2678  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2679  		if (backuppoint.tx > txhigh.tx) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2680  			txhigh = backuppoint;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2681  			dev_dbg(dev,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2682  				"Updating txhigh with the one at RX = %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2683  				backuppoint.rx);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2684  		}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2685  		dev_dbg(dev, "Final txhigh: RX: %d TX: %d RD: %d\n", txhigh.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2686  			txhigh.tx, txhigh.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2687  	}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2688  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2689  	/* Corner points: Define and verify bottomleft and topright boundaries */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2690  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2691  	/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2692  	 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2693  	 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2694  	 *              |                                 topright
e0efad13548dffb Santhosh Kumar K 2026-12-31  2695  	 *              |                                    *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2696  	 *    rxhigh -----------xxxxx     ++++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2697  	 *              |       xxxxxx     +++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2698  	 *              |       xxxxxxx     ++++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2699  	 *              |       xxxxxxxx     +++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2700  	 *              |       xxxxxxxxx     ++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2701  	 *              |       xxxxxxxxxx     +++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2702  	 *              |       xxxxxxxxxxx     ++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2703  	 *              |       xxxxxxxxxxxx     +++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2704  	 *              |       xxxxxxxxxxxxx     ++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2705  	 *              |       xxxxxxxxxxxxxx     +++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2706  	 *              |       xxxxxxxxxxxxxxx     ++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2707  	 *              |       xxxxxxxxxxxxxxxx     +++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2708  	 *              |       xxxxxxxxxxxxxxxxx     ++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2709  	 *     rxlow -----------xxxxxxxxxxxxxxxxxx     +++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2710  	 *              |       *                            |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2711  	 *              | bottom|left                        |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2712  	 *              --------|----------------------------|---> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2713  	 *              0       |                            | 127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2714  	 *                      |                            |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2715  	 *                      txlow                   txhigh
e0efad13548dffb Santhosh Kumar K 2026-12-31  2716  	 *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2717  	 * Verification: Test point 4 taps inside each corner, adjust
e0efad13548dffb Santhosh Kumar K 2026-12-31  2718  	 * read_delay by one if needed to ensure valid corners for gap search.
e0efad13548dffb Santhosh Kumar K 2026-12-31  2719  	 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2720  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2721  	bottomleft.tx = txlow.tx;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2722  	bottomleft.rx = rxlow.rx;
e0efad13548dffb Santhosh Kumar K 2026-12-31 @2723  	if (txlow.read_delay <= rxlow.read_delay)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2724  		bottomleft.read_delay = txlow.read_delay;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2725  	else
e0efad13548dffb Santhosh Kumar K 2026-12-31  2726  		bottomleft.read_delay = rxlow.read_delay;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2727  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2728  	backupcornerpoint = bottomleft;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2729  	backupcornerpoint.tx += 4;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2730  	backupcornerpoint.rx += 4;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2731  	ret = cqspi_phy_test_setting(f_pdata, mem, &backupcornerpoint);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2732  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2733  	if (ret == -EAGAIN) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2734  		backupcornerpoint.read_delay--;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2735  		ret = cqspi_phy_test_setting(f_pdata, mem, &backupcornerpoint);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2736  	}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2737  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2738  	if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2739  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2740  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2741  	bottomleft.read_delay = backupcornerpoint.read_delay;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2742  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2743  	topright.tx = txhigh.tx;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2744  	topright.rx = rxhigh.rx;
e0efad13548dffb Santhosh Kumar K 2026-12-31 @2745  	if (txhigh.read_delay >= rxhigh.read_delay)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2746  		topright.read_delay = txhigh.read_delay;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2747  	else
e0efad13548dffb Santhosh Kumar K 2026-12-31  2748  		topright.read_delay = rxhigh.read_delay;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2749  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2750  	backupcornerpoint = topright;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2751  	backupcornerpoint.tx -= 4;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2752  	backupcornerpoint.rx -= 4;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2753  	ret = cqspi_phy_test_setting(f_pdata, mem, &backupcornerpoint);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2754  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2755  	if (ret == -EAGAIN) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2756  		backupcornerpoint.read_delay++;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2757  		ret = cqspi_phy_test_setting(f_pdata, mem, &backupcornerpoint);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2758  	}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2759  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2760  	if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2761  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2762  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2763  	topright.read_delay = backupcornerpoint.read_delay;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2764  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2765  	dev_dbg(dev, "topright: RX: %d TX: %d RD: %d\n", topright.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2766  		topright.tx, topright.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2767  	dev_dbg(dev, "bottomleft: RX: %d TX: %d RD: %d\n", bottomleft.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2768  		bottomleft.tx, bottomleft.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2769  	ret = cqspi_phy_find_gaplow_ddr(f_pdata, mem, &bottomleft, &topright,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2770  					&gaplow);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2771  	if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2772  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2773  	dev_dbg(dev, "gaplow: RX: %d TX: %d RD: %d\n", gaplow.rx, gaplow.tx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2774  		gaplow.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2775  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2776  	/* Final point selection: Handle single vs dual passing regions */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2777  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2778  	if (bottomleft.read_delay == topright.read_delay) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2779  		/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2780  		 * Single region: Use midpoint with a room-temperature offset.
e0efad13548dffb Santhosh Kumar K 2026-12-31  2781  		 * Gaplow approximates upper boundary of valid region.
e0efad13548dffb Santhosh Kumar K 2026-12-31  2782  		 *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2783  		 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2784  		 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2785  		 *              |              gaplow (approx. topright)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2786  		 *              |              |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2787  		 *    rxhigh -----------xxxxxxx|          failing
e0efad13548dffb Santhosh Kumar K 2026-12-31  2788  		 *              |       xxxxxxx|           region
e0efad13548dffb Santhosh Kumar K 2026-12-31  2789  		 *              |       xxxxxxx|     <--------------->
e0efad13548dffb Santhosh Kumar K 2026-12-31  2790  		 *              |       xxxxxxx|     +++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2791  		 *              |       xxxxxxxxx     ++++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2792  		 *              |       xxxxxxxxxx     +++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2793  		 *              |       xxxxxxxxxxx     ++++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2794  		 *              |       xxxxxxxxxxxx     +++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2795  		 *              |       xxxxxxxxxxxxx     ++++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2796  		 *              |       xxxxxxxxxxxxxx     +++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2797  		 *              |       xxxxxxxxxxxxxxx     ++++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2798  		 *              |       xxxxxxxxxxxxxxxx     +++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2799  		 *              |       xxxxxxxxxxxxxxxxx     ++++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2800  		 *     rxlow -----------xxxxxxxxxxxxxxxxxx     +++++++
e0efad13548dffb Santhosh Kumar K 2026-12-31  2801  		 *              |       *                            |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2802  		 *              | bottom|left                        |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2803  		 *              --------|----------------------------|---> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2804  		 *              0       |                            | 127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2805  		 *                      |                            |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2806  		 *                      txlow                   txhigh
e0efad13548dffb Santhosh Kumar K 2026-12-31  2807  		 *                             (same read_delay)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2808  		 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2809  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2810  		dev_dbg(dev,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2811  			"bottomleft and topright at the same read delay.\n");
e0efad13548dffb Santhosh Kumar K 2026-12-31  2812  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2813  		topright = gaplow;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2814  		searchpoint.read_delay = bottomleft.read_delay;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2815  		searchpoint.tx =
e0efad13548dffb Santhosh Kumar K 2026-12-31  2816  			bottomleft.tx + ((topright.tx - bottomleft.tx) / 2);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2817  		searchpoint.rx =
e0efad13548dffb Santhosh Kumar K 2026-12-31  2818  			bottomleft.rx + ((topright.rx - bottomleft.rx) / 2);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2819  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2820  		/* Keep the shifted point within the delay range */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2821  		searchpoint.tx = clamp((int)searchpoint.tx +
e0efad13548dffb Santhosh Kumar K 2026-12-31  2822  				       (topright.tx - bottomleft.tx) /
e0efad13548dffb Santhosh Kumar K 2026-12-31  2823  				       CQSPI_PHY_TEMP_OFFSET_DIV,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2824  				       0, CQSPI_PHY_MAX_DELAY);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2825  		searchpoint.rx = clamp((int)searchpoint.rx +
e0efad13548dffb Santhosh Kumar K 2026-12-31  2826  				       (topright.rx - bottomleft.rx) /
e0efad13548dffb Santhosh Kumar K 2026-12-31  2827  				       CQSPI_PHY_TEMP_OFFSET_DIV,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2828  				       0, CQSPI_PHY_MAX_DELAY);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2829  	} else {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2830  		/*
e0efad13548dffb Santhosh Kumar K 2026-12-31  2831  		 * Dual regions: Gap separates two valid regions, choose larger.
e0efad13548dffb Santhosh Kumar K 2026-12-31  2832  		 *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2833  		 *              rx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2834  		 *          127 ^
e0efad13548dffb Santhosh Kumar K 2026-12-31  2835  		 *              |                                 topright
e0efad13548dffb Santhosh Kumar K 2026-12-31  2836  		 *              |                                    *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2837  		 *    rxhigh -----------xxxxx     +++++++++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2838  		 *              |       xxxxxx    <region 2> ++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2839  		 *              |       xxxxxxx     +++++++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2840  		 *              |       xxxxxxxx     ++++++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2841  		 *              |       xxxxxxxxx     +++++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2842  		 *              |       xxxxxxxxxx     ++++++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2843  		 *              |                  failing           |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2844  		 *              |                  region            |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2845  		 *              |       xxxxxxxxxxxxx     +++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2846  		 *              |       xxxxxxxxxxxxxx     ++++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2847  		 *              |       xxxxxxxxxxxxxxx     +++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2848  		 *              |       xxxxxxxxxxxxxxxx     ++++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2849  		 *              |       xxxxxxxxx <region 1>  +++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2850  		 *     rxlow -----------xxxxxxxxxxxxxxxxxx     ++++++|
e0efad13548dffb Santhosh Kumar K 2026-12-31  2851  		 *              |       *                            |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2852  		 *              | bottom|left                        |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2853  		 *              --------|----------------------------|---> tx
e0efad13548dffb Santhosh Kumar K 2026-12-31  2854  		 *              0       |                            | 127
e0efad13548dffb Santhosh Kumar K 2026-12-31  2855  		 *                      |                            |
e0efad13548dffb Santhosh Kumar K 2026-12-31  2856  		 *                      txlow                   txhigh
e0efad13548dffb Santhosh Kumar K 2026-12-31  2857  		 *
e0efad13548dffb Santhosh Kumar K 2026-12-31  2858  		 * Strategy: Compare Manhattan distances from gap boundaries to
e0efad13548dffb Santhosh Kumar K 2026-12-31  2859  		 * corners. Choose corner furthest from gap (larger region).
e0efad13548dffb Santhosh Kumar K 2026-12-31  2860  		 * Apply 16-tap margin inward, scale RX proportionally.
e0efad13548dffb Santhosh Kumar K 2026-12-31  2861  		 */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2862  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2863  		ret = cqspi_phy_find_gaphigh_ddr(f_pdata, mem, &bottomleft,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2864  						 &topright, &gaphigh);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2865  		if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2866  			goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2867  		dev_dbg(dev, "gaphigh: RX: %d TX: %d RD: %d\n", gaphigh.rx,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2868  			gaphigh.tx, gaphigh.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2869  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2870  		if ((abs(gaplow.tx - bottomleft.tx) +
e0efad13548dffb Santhosh Kumar K 2026-12-31  2871  		     abs(gaplow.rx - bottomleft.rx)) <
e0efad13548dffb Santhosh Kumar K 2026-12-31  2872  		    (abs(gaphigh.tx - topright.tx) +
e0efad13548dffb Santhosh Kumar K 2026-12-31  2873  		     abs(gaphigh.rx - topright.rx))) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2874  			/* Topright further: Use Region 2, 16 taps inward */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2875  			searchpoint = topright;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2876  			searchpoint.tx = clamp((int)topright.tx - 16,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2877  					       0, CQSPI_PHY_MAX_DELAY);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2878  			searchpoint.rx = clamp((int)topright.rx -
e0efad13548dffb Santhosh Kumar K 2026-12-31  2879  					       (16 * (topright.rx - bottomleft.rx)) /
e0efad13548dffb Santhosh Kumar K 2026-12-31  2880  					       (topright.tx - bottomleft.tx),
e0efad13548dffb Santhosh Kumar K 2026-12-31  2881  					       0, CQSPI_PHY_MAX_DELAY);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2882  		} else {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2883  			/* Bottomleft further: Use Region 1, 16 taps inward */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2884  			searchpoint = bottomleft;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2885  			searchpoint.tx = clamp((int)bottomleft.tx + 16,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2886  					       0, CQSPI_PHY_MAX_DELAY);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2887  			searchpoint.rx = clamp((int)bottomleft.rx +
e0efad13548dffb Santhosh Kumar K 2026-12-31  2888  					       (16 * (topright.rx - bottomleft.rx)) /
e0efad13548dffb Santhosh Kumar K 2026-12-31  2889  					       (topright.tx - bottomleft.tx),
e0efad13548dffb Santhosh Kumar K 2026-12-31  2890  					       0, CQSPI_PHY_MAX_DELAY);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2891  		}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2892  	}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2893  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2894  	/* Apply and verify final tuning point */
e0efad13548dffb Santhosh Kumar K 2026-12-31  2895  	dev_dbg(dev, "Final tuning point: RX: %d TX: %d RD: %d\n",
e0efad13548dffb Santhosh Kumar K 2026-12-31  2896  		searchpoint.rx, searchpoint.tx, searchpoint.read_delay);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2897  	ret = cqspi_phy_test_setting(f_pdata, mem, &searchpoint);
e0efad13548dffb Santhosh Kumar K 2026-12-31  2898  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2899  	if (ret == -EAGAIN) {
e0efad13548dffb Santhosh Kumar K 2026-12-31  2900  		dev_dbg(dev,
e0efad13548dffb Santhosh Kumar K 2026-12-31  2901  			"Failed to find pattern at final calibration point\n");
e0efad13548dffb Santhosh Kumar K 2026-12-31  2902  		ret = -EINVAL;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2903  	}
e0efad13548dffb Santhosh Kumar K 2026-12-31  2904  	if (ret)
e0efad13548dffb Santhosh Kumar K 2026-12-31  2905  		goto out;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2906  
e0efad13548dffb Santhosh Kumar K 2026-12-31  2907  	f_pdata->phy_setting.read_delay = searchpoint.read_delay;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2908  	f_pdata->phy_setting.rx = searchpoint.rx;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2909  	f_pdata->phy_setting.tx = searchpoint.tx;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2910  out:
e0efad13548dffb Santhosh Kumar K 2026-12-31  2911  	return ret;
e0efad13548dffb Santhosh Kumar K 2026-12-31  2912  }
e0efad13548dffb Santhosh Kumar K 2026-12-31  2913  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
