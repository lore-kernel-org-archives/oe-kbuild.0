Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798179148;
	b=Ti1W3xSnT2Yvi8/euaNhfRIIGhov3Ao3mFRIW2t+fp5zY+nhBlkP5Ztb5pYoIvUk7EDG
	 93cRlLXNyX8dLH8NEpXuI1Q+GI2g52Nz65R5qxuqpGVMjNw//8BGP2zG6xsbioyblRKpG
	 ituc3w/QnzlEXVMmYi7pnrg/ZNT5O1tOqirF0XEfVy+cM8yQpgCcf3/jkvMsKW3W7uOxw
	 w3SH2qHTUNAg/sUOV3/6s1M8iBG7mDJjvabK16IOnphR7XDoHJYk2t8VoVKyURijvsKoV
	 9iC7LqGXjliDsiTRlZ2uGyJYZ/fKkETndTAhjVpIyZEtlMpK391NYe53WXxzd0PzKDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798179148;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=H+kZUn7P0mkk2oGLcAAG3sf5PcdOhjZyDOcFiLkti8I=;
	b=ORUX6Z+nYJ+vyZadbs9Sl5N7uwsbag4rfKRL1IWW0b9h3/K5F7GYqamOfvt8Q/hCtHEi
	 p//BXu8KEi0JZIjkYBbP4WwU7ZwXFxX+ex4k6M/RXf4nMPIeW+S4D/I0I3zDh2dWHzUEp
	 mrNZeJH7hmDffD7T3sO+sKQcgLxvbpAqqTlF+zIHpULgUIkf0xQvc/IMDPunPSud9t3R5
	 oMXaJTo+rCB2m4bzb5543AsliWUFqpSbveTwlETuo4IsmP36uHgmpM0kv5U3gAMV+P8W4
	 gDVOpHftuia56ZNQAQfCHDADL7oon4f/oYRYi+XMJcnXuNfPnSD7mZ1Znj+gm22WQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dzf9qoFH;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE42606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 06:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dzf9qoFH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798179147; x=1829715147;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=H+kZUn7P0mkk2oGLcAAG3sf5PcdOhjZyDOcFiLkti8I=;
  b=dzf9qoFHElIuNJijPXAzE0iTb6qBI1KKTMDIquiWQelZv6z1H371SgvH
   0vqDYwBIM8wO8GEBIFW4b1mX9WDT8osz3AntmZx28Ef0ve10ZpbMMHQZj
   mYju7Vj8+cwicXKl0nGZhdLk/duZwlLL6iE32C4+APwsUDaVYEvwYOuKe
   k+xyysEBnan2pN+LBDmZPTTwf9Nfp4xcyI+rp82N+N4XXbkrSKqYIhpgV
   8hIM0jDcWfjoCv+e2kGrAh7beaZSBMj3HYxMgOv7uwRUhogChy0taVwGH
   uwIhAQMMdN0enRN21wGi4wF/Nn7KZ0XSIkWnaaQ2ijIAVGMheqyftMSI6
   Q==;
X-CSE-ConnectionGUID: NHzDNzTxQ3iyq2zhyuA2dA==
X-CSE-MsgGUID: g8kc85sZTMiwHIHHs5vqQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7163665"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7163665"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 22:12:27 -0800
X-CSE-ConnectionGUID: BIb6oXkoRpi+L8RCwPStmg==
X-CSE-MsgGUID: kNyHel2DQjiNO/o8P9Owag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19686418"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 24 Dec 2026 22:12:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgyXP-000000002Dv-2Mhh;
	Fri, 25 Dec 2026 06:12:23 +0000
Date: Fri, 25 Dec 2026 07:12:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
Message-ID: <20261225071038.tI5fC7i4-lkp@intel.com>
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
In-Reply-To: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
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
CC: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
CC: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

Hi Srinivas,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 6acc849bd56d47d079a88f59356c55ee317e8e08]

url:    https://github.com/intel-lab-lkp/linux/commits/Srinivas-Kandagatla/ASoC-soc-core-bump-MAX_DEFAULT_CH_MAP_SIZE-to-18/20261216-080259
base:   6acc849bd56d47d079a88f59356c55ee317e8e08
patch link:    https://lore.kernel.org/r/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com
patch subject: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
:::::: branch date: 9 days ago
:::::: commit date: 9 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261225/20261225071038.tI5fC7i4-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225071038.tI5fC7i4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225071038.tI5fC7i4-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: sound (qcom,glymur-sndcard): wsa-dai-link:codec:sound-dai: [[455, 0], [456, 0], [457, 0], [238, 0], [455, 1], [456, 1], [457, 12], [457, 13], [238, 2], [458, 0], [459, 0], [460, 0], [244, 0], [458, 1], [459, 1], [460, 12], [460, 13], [244, 2]] is too long
   	from schema $id: http://devicetree.org/schemas/sound/qcom,sm8250.yaml
--
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: sound (qcom,glymur-sndcard): wsa-dai-link:codec:sound-dai: [[429, 0], [430, 0], [431, 0], [221, 0], [429, 1], [430, 1], [431, 12], [431, 13], [221, 2], [432, 0], [433, 0], [434, 0], [227, 0], [432, 1], [433, 1], [434, 12], [434, 13], [227, 2]] is too long
   	from schema $id: http://devicetree.org/schemas/sound/qcom,sm8250.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
