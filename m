Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251009;
	b=MrYaXSon+BDZzTowTtsqqb7zHYiuCNbKezopOdhARuVzV0ZUCPed2wKQAjCP3N/bRKpT
	 7iuVW09xDJL0jYuy5YT3OUor6yF0B1/pWVaYThPAvGg9DQMvRhSeW7iNm1P+fV1gQl39m
	 EtsmybifuuXljv0CrzjbAFdWmkAksZQARZ8lNwBuFXeI05XRZdTmLEld/qldlsfNeeT6A
	 yyzhqpbKTeTAZ+u6Yzn1552r7Zzry/EhfAcoFlbyjsppqWca5AB9n5H2FNtiUAfK4AZpm
	 HdMdRhJUqNH1UZPMecXMkM8epRX0HYBr//TohyzIe53grulJOJ2bfT8+uuH9Xg8ijrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251009;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=c1fU/nNw8S+3Gzpnp7ITMqzBvGvsB6BoxJ8FFwfOF84=;
	b=FEynxdLnS2HCRLGLZMDN1WpneuGCqnTx2kr0t3n4WsM2QTV6/RPQTF2Ls+XOhTCejP2Q
	 JD+zuBWyE3aR98+MpMSzlPnYhf0TASYl/4bvZYBng4Q50rPCZseXwtmiM4zv4lM9HO8I6
	 pRl3Po6RO2bMFPoJiIQxm2jnDnu3VYzp78DF9Z1A2M6Yn3O8oNY++dbL5sMxhCW7dZ4G/
	 5MElR7P7ifPk8T64PL+uL0qyJr8De86bq6NDyetjMyPuWaI/lkJFYdWClSWvHo2Gmnsw1
	 HjiVb8jP5N0InRCiUhv6C1j8u0DKYeoT5BZbrbIuopK7TMYlcGbKaXMSsDNKayE4BrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cWlg69lN;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44F1606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 02:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cWlg69lN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798251008; x=1829787008;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=c1fU/nNw8S+3Gzpnp7ITMqzBvGvsB6BoxJ8FFwfOF84=;
  b=cWlg69lNVW1Jz1L17Yg1fukCRQ/letcx4ITILQ14Pvrm0c4EMCRGqzuN
   XYpgmexxpYxjsa+t3sRxKUGSQudsQc0IpZmJozdgtfd4MHblt77S6Gdtr
   MEqYEwe0mpf+AXudSo1B+m7XInZq1DJHmn1laQmQvh00wyrO9QQhehsmp
   aHIF61GEJecawA/jrLRFunAgGvM2xMb1kVB3gSUpGbfofh2RJtxpWTYAu
   71PDdxk1kWdVMyTBC4Io3gwO1Ea/K7qlvGbhvnwua68xVUPhOmSvpeUOz
   VpYgoM+15vpC8xiEuXwZuJBg3ryBB8JQCn5ikcbCHi6ohX78x7VxtKDLE
   g==;
X-CSE-ConnectionGUID: 2fJCfhagRY2NgX3btQ0ULg==
X-CSE-MsgGUID: jOUigzUUQg+6AVy60fHE/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7362870"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7362870"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 18:10:07 -0800
X-CSE-ConnectionGUID: ftx4d4lMRNWgvUE3O1w0Lg==
X-CSE-MsgGUID: wuOOGkyiQgqnJNhoL8PJGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="19700185"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 25 Dec 2026 18:10:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhHES-000000002kN-019n;
	Sat, 26 Dec 2026 02:10:04 +0000
Date: Sat, 26 Dec 2026 03:09:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v6 24/25] arm64: dts: qcom: mahua-t14s: add WSA speaker
 protection VI feedback
Message-ID: <20261226030622.1cLpNPLx-lkp@intel.com>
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
In-Reply-To: <20261216080323.19893-25-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-25-srinivas.kandagatla@oss.qualcomm.com>
TO: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
TO: Mark Brown <broonie@kernel.org>
CC: Liam Girdwood <lgirdwood@gmail.com>
CC: Jaroslav Kysela <perex@perex.cz>
CC: Takashi Iwai <tiwai@suse.com>
CC: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
CC: "Pierre-Louis Bossart" <pierre-louis.bossart@linux.dev>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Konrad Dybcio <konradybcio@kernel.org>
CC: Abel Vesa <abelvesa@kernel.org>
CC: Rob Herring <robh@kernel.org>
CC: Krzysztof Kozlowski <krzk@kernel.org>
CC: Conor Dooley <conor+dt@kernel.org>
CC: Jonathan Corbet <corbet@lwn.net>
CC: Randy Dunlap <rdunlap@infradead.org>
CC: Shuah Khan <skhan@linuxfoundation.org>
CC: William <william@mantly.vip>
CC: linux-sound@vger.kernel.org
CC: linux-arm-msm@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: alsa-devel@alsa-project.org
CC: linux-doc@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

Hi Srinivas,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 6acc849bd56d47d079a88f59356c55ee317e8e08]

url:    https://github.com/intel-lab-lkp/linux/commits/Srinivas-Kandagatla/ASoC-soc-core-bump-MAX_DEFAULT_CH_MAP_SIZE-to-18/20261216-080259
base:   6acc849bd56d47d079a88f59356c55ee317e8e08
patch link:    https://lore.kernel.org/r/20261216080323.19893-25-srinivas.kandagatla%40oss.qualcomm.com
patch subject: [PATCH v6 24/25] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
:::::: branch date: 10 days ago
:::::: commit date: 10 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261226/20261226030622.1cLpNPLx-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226030622.1cLpNPLx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261226030622.1cLpNPLx-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: sound (qcom,glymur-sndcard): wsa-dai-link:codec:sound-dai: [[420, 0], [421, 0], [422, 0], [218, 0], [420, 1], [421, 1], [422, 12], [422, 13], [218, 2]] is too long
   	from schema $id: http://devicetree.org/schemas/sound/qcom,sm8250.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
