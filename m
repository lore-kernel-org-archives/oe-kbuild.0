Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591721;
	b=qwntxFAmNHU3ZuR5rGK8ulRj8+RbZrPTPo672xtTisELadQuXSkz+cBAWZFC3f8ri9ta
	 MygkKH6p/43ytI0Nf68/NSAsdg4d+kNhtowD6ewixWRv3nMqGvbyzgC4LeygWsatE2Ds0
	 mq6gAcTTTbtPde24ipxDtWUh6QdM8AEG7wt+nVQHnVU0axGBeBPwtuh57jg0+GTI+00yN
	 ml5QEI4eWZzeaHLf6zq+AXwvvmcbOVxN8mlVIJdAMmJd6geXD/UCr1mRudIb5NL8WC8NV
	 gwx5ygxapwj5+zOYtTmXDfDcSugohtq/VkClWlQU3urJRoiBSoVjyNEj6CyalVYVD1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591721;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=fE/YEOnKr2LfJmaijo/661t0ztDWccghTcUNd1BITn0=;
	b=gkmunFfU+AskrWI/k/yUXrkGneGds3037G1eCO0VZnwJi0GwTOspMzp2uPZkNIEQHB4O
	 8SPjuT7dJFZFW+h8V5EEUt775PXZekvEETce4BB3R2YMSTGEkyV6wTNMhhudtPZhEFjvQ
	 Ebnn9dD8TJNqLzc12yk0E3K1TqZ2RJcZAK3iW9I44JD92pt2wMSX7PvqPPMpsWSSv1ifl
	 1pFjDfgQmS+JmEiPdLbpopq3q2ZgHRsjdj0FfP8H+Yxp5zGqRW4sX/vs1DD5+CP1Ya3Rl
	 mQYKXEpKJlKWmIKXDycKTyCIc21VSL1qna4L+Xn/QuemwhY7i1RcxYFrTOcTlJDauyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mn7lCz81;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE81606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 21:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mn7lCz81
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796591719; x=1828127719;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=q3N71yWpSOwIVkLj7rQ4EVRwGugIav9bsvtz5SzEZO8=;
  b=Mn7lCz814IHcMpjeleRN9uj7NiGiXfcFY+ZmJPXyM3axnFUrZDdA6twO
   NClM7neuPk2eynNuzZbaz2te2fEsEWwh4rJFwEbHOiLP0i8PsDwJ2bniZ
   htNBTwVCzkxhBNCc154+kPTPKi8RnVVYNwSYcL0/sqlNJa28c/+Z6KxmU
   gjVt9Z7fkF1xq93JisXfeHEWlNjJTXWhdF0ucl99/w6B171ZRJA6LS4/a
   aPRBHCL9WsoxMETLuGDGMelwYijY0vOrxLqDWyspG2zPggbcWFjs1i+1V
   q6I78WCzLBDZl3oUcfsgAgMo8cUI3rqs8EYzKF1plaWZby35E/oDDQrUt
   Q==;
X-CSE-ConnectionGUID: de/tcHiFTUOwSRCvHYb84A==
X-CSE-MsgGUID: I8SmSeJOTqCywlSJdEol9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="144736"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="144736"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 13:15:19 -0800
X-CSE-ConnectionGUID: pz5w6PL4QYOtroCiCa73VQ==
X-CSE-MsgGUID: n4wHuh7TTli0SN0jJg/Waw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14695868"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 06 Dec 2026 13:15:18 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaJZj-00000001oQj-1oy9;
	Sun, 06 Dec 2026 21:15:15 +0000
Date: Mon, 7 Dec 2026 05:15:05 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH linux-next 08/33] clk: mediatek: mt8516: Keep clock
 descriptors alive
Message-ID: <20261207051001.H1yP06Ol-lkp@intel.com>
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
:::::: Manual check reason: "linux-review patch is more than 7 days old, verify it wasn't already superseded"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261129014745.3375923-9-akkun11.open@gmail.com>
References: <20261129014745.3375923-9-akkun11.open@gmail.com>
TO: Akari Tsuyukusa <akkun11.open@gmail.com>
TO: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
TO: Stephen Boyd <sboyd@kernel.org>
TO: Brian Masney <bmasney+clk@redhat.com>
TO: Jerome Brunet <jbrunet+clk@baylibre.com>
TO: Matthias Brugger <matthias.bgg@gmail.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: Akari Tsuyukusa <akkun11.open@gmail.com>
CC: "Chen-Yu Tsai" <wenst@chromium.org>
CC: Miles Chen <miles.chen@mediatek.com>
CC: linux-clk@vger.kernel.org
CC: linux-mediatek@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: devicetree@vger.kernel.org

Hi Akari,

kernel test robot noticed the following build warnings:

[auto build test WARNING on next-20261126]

url:    https://github.com/intel-lab-lkp/linux/commits/Akari-Tsuyukusa/clk-mediatek-Skip-common-MMIO-mapping-for-PLL-only-controllers/20261129-104713
base:   next-20261126
patch link:    https://lore.kernel.org/r/20261129014745.3375923-9-akkun11.open%40gmail.com
patch subject: [PATCH linux-next 08/33] clk: mediatek: mt8516: Keep clock descriptors alive
:::::: branch date: 8 days ago
:::::: commit date: 8 days ago
config: parisc-allmodconfig (https://download.01.org/0day-ci/archive/20261207/20261207051001.H1yP06Ol-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207051001.H1yP06Ol-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207051001.H1yP06Ol-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x8 (section: .data) -> uart0_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x30 (section: .data) -> ahb_infra_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x58 (section: .data) -> msdc0_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x80 (section: .data) -> uart1_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0xa8 (section: .data) -> msdc1_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0xd0 (section: .data) -> pmicspi_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0xf8 (section: .data) -> qaxi_aud26m_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x120 (section: .data) -> aud_intbus_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x148 (section: .data) -> nfi2x_pad_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x170 (section: .data) -> nfi1x_pad_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x198 (section: .data) -> usb_78m_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x1c0 (section: .data) -> spinor_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x1e8 (section: .data) -> msdc2_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x210 (section: .data) -> eth_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x238 (section: .data) -> aud1_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x260 (section: .data) -> aud2_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x288 (section: .data) -> aud_engen1_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x2b0 (section: .data) -> aud_engen2_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x2d8 (section: .data) -> i2c_parents (section: .init.rodata)
>> WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x300 (section: .data) -> aud_i2s0_m_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x328 (section: .data) -> aud_i2s0_m_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x350 (section: .data) -> aud_i2s0_m_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x378 (section: .data) -> aud_i2s0_m_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x3a0 (section: .data) -> aud_i2s0_m_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x3c8 (section: .data) -> aud_i2s0_m_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x3f0 (section: .data) -> aud_i2s0_m_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x418 (section: .data) -> pwm_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x440 (section: .data) -> spi_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x468 (section: .data) -> aud_spdifin_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x490 (section: .data) -> uart2_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x4b8 (section: .data) -> bsi_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x4e0 (section: .data) -> dbg_atclk_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x508 (section: .data) -> csw_nfiecc_parents (section: .init.rodata)
WARNING: modpost: drivers/clk/mediatek/clk-mt8516.ko: section mismatch in reference: top_muxes+0x530 (section: .data) -> nfiecc_parents (section: .init.rodata)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
