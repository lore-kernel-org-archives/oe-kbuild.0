Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311450;
	b=w51cAf1b+65rH8GF1KiRE1lSOWp3YtkZw+gSexaApK9kJ+2UPROCgs/Rd7uIDmYms5Dh
	 xAbjCO4mdc3LXcpsO4EwZjzJalhiqc5NMx015WcmmGYfYpjf3ia1mlCXHbe2M4TPBVf3F
	 MSq+zCSZOFszKZn5WxExg5A76Y6GqIThUWgf71p/CPLuncbaaPxfNuPFLCD58AuZe6Qhv
	 18ZrFyMuc6HOkiZdfXPtzCrsBhD3dINf2uzxlRQ3P/I5uBgAOc1rxYsK7ELfktAsvK7Oe
	 wkBBQmTiiahXjQNK/MEuWZ+3aM29p8tZrw7zFSKH7uTq2YXRyboJEEOXL2KJiXq7JvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311450;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=fh7r5yaPe0VvCJ9KxyfAEpdUA4lYPjU8228LxB+lrPw=;
	b=Ao04mCt+SSYtdMReW17GW2i4MTSew14mNiXLcwWgWFFab/GvKMz1EoMjp3V0huEtXtcs
	 RySSPySbEcN5NTlSUacWoxO9x+/GiYnzb9xj3chSXLD9uFvRBBO/40zxxYtTOm2pHonxL
	 AJ8HlPmhj7WMwz5TErn2ZNnK0nmEF1tmB5yiHdJ8oQsI04Aic43YrFJT9hHXahlwXloNx
	 nUWoXdS2cIc6VVH9IbxrBRV667VJ4TZLnJMZYtiuZzaIURh2bmQfvWUQTKOIDza1UZUrO
	 tCPvrqGuB2WZ3xfycKHD6UKxPpNQkGoo7jmMiYV/ClRZUcgfz7TCHOmpqwwPlxGLWIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EgS6JC76;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAB8606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 18:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FAB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EgS6JC76
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798311449; x=1829847449;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=fh7r5yaPe0VvCJ9KxyfAEpdUA4lYPjU8228LxB+lrPw=;
  b=EgS6JC760j06z3jxsmVQWi7+zdzWzc89CleY7pWXNNUoU55RuBF+DeZa
   XTOR4aF5IzfRkbM6z0kIG346APEIplclXMhWcjdSW5NVerJUGU7WVa3VU
   O9FaWqWDNljG0aF5eoQWVpH8kebd2ut13ZrhqsnD8ArWCcUWRg69KbfKs
   u8hjvs6OK8YztJAFfohJDuZVykGNe/n3FZ+g5zjCcggObmBHJ+WvudGM5
   rwt+BQffbip3omn/Af0W7vcG1HQFrWy/ZOGuTjmxqz/CFUGSnZaXMSsv6
   YoDn2OwU2ZfRggOB0L0CYcB6zhT0slbgYpjnr3YsxNHd9nd1jibJTf/6T
   g==;
X-CSE-ConnectionGUID: aCmuOd74TD2fbNwuYkwQQQ==
X-CSE-MsgGUID: gSRPiLSHRY6PNimIjujK1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7277832"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7277832"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 10:57:29 -0800
X-CSE-ConnectionGUID: dGxBZMvwS+WXvcJWZK1BSg==
X-CSE-MsgGUID: MpOb9Sn6TKWcj1IC5WmwQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="21844214"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 26 Dec 2026 10:57:28 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhWxJ-0000000033b-3gLd;
	Sat, 26 Dec 2026 18:57:25 +0000
Date: Sat, 26 Dec 2026 19:56:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v6 25/25] arm64: dts: qcom: x1e78100-t14s: add WSA
 speaker protection VI feedback
Message-ID: <20261226194822.Iw2joZpB-lkp@intel.com>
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
In-Reply-To: <20261216080323.19893-26-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-26-srinivas.kandagatla@oss.qualcomm.com>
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
patch link:    https://lore.kernel.org/r/20261216080323.19893-26-srinivas.kandagatla%40oss.qualcomm.com
patch subject: [PATCH v6 25/25] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
:::::: branch date: 10 days ago
:::::: commit date: 10 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261226/20261226194822.Iw2joZpB-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226194822.Iw2joZpB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261226194822.Iw2joZpB-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtb: sound (qcom,x1e80100-sndcard): wsa-dai-link:codec:sound-dai: [[497, 0], [498, 0], [499, 0], [231, 0], [497, 1], [498, 1], [499, 10], [499, 11], [231, 2]] is too long
   	from schema $id: http://devicetree.org/schemas/sound/qcom,sm8250.yaml
--
>> arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-oled.dtb: sound (qcom,x1e80100-sndcard): wsa-dai-link:codec:sound-dai: [[497, 0], [498, 0], [499, 0], [231, 0], [497, 1], [498, 1], [499, 10], [499, 11], [231, 2]] is too long
   	from schema $id: http://devicetree.org/schemas/sound/qcom,sm8250.yaml
--
>> arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-el2.dtb: sound (qcom,x1e80100-sndcard): wsa-dai-link:codec:sound-dai: [[497, 0], [498, 0], [499, 0], [231, 0], [497, 1], [498, 1], [499, 10], [499, 11], [231, 2]] is too long
   	from schema $id: http://devicetree.org/schemas/sound/qcom,sm8250.yaml
--
>> arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s-oled-el2.dtb: sound (qcom,x1e80100-sndcard): wsa-dai-link:codec:sound-dai: [[497, 0], [498, 0], [499, 0], [231, 0], [497, 1], [498, 1], [499, 10], [499, 11], [231, 2]] is too long
   	from schema $id: http://devicetree.org/schemas/sound/qcom,sm8250.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
