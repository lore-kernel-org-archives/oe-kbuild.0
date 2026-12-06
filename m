Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=yePdeLT+sZqGz9uTFZpGqQBShjIY7+Cgm48MxvONdyioJ72CpTtL+Oneq3WSyb8qpE39
	 ieGsvak+0YIoGXaDvsZcOAE0HpOQ8Vat9pyH7WZm4kXFvumcNu08s2IqvfW5YSwmE4i/D
	 xV8Q0A0+WqTn//NScM/ntrHi9OifwepVOVPCx/srip0rSQHGnBSchUWbw1LJkpxqjOX/W
	 8Np/MD2sfx5JNmIhP2nWXalLRGXve8/gj2pEtsr1IhPhkkAVKm55EtvDru2H2pwsOh2Tf
	 jFI+5qLDBCeXS347/lIE9ptJf1xVzkG9DT95td4mbUqPqT/4tmLtXIDOwNHbSH0odbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eoY7p28Gn6fpSGIAcS9+BnaoaoXhYJCBkyr4sR/b1Ko=;
	b=DfKN19nq0lyNhfOzE4LymNIcz+UzFa7pJb/E/lNPcZvxjg3dwpUdP70thjoyRzohlW1F
	 fkOZvOh4an0pzcZ8aQYXfC7BNiMc9s+NwA+vCPyh5ysT44A6rVxJOQA41YmbvLYc7UZj9
	 iqsa2xV7IpZCst+rsI3i68aTJiouaZVvgdPqSbOlXbAr+pfINDiOKP3Ow+t/eZVDVKgs5
	 iPgoCV42HhXodrVolds9c4pRLMWQrlF+SAWOy7QfDUDkaNvevjq4b+/otpuRKtpIAeAkT
	 ln/ikgCwGURcRJWC3UCzHa5IVmuCLdczjGAEXkoxPbiEG++kYTOcQWjPg+LYLJHYgGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kElK3a+2;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E64606A333
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E64606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kElK3a+2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556537; x=1828092537;
  h=date:from:to:cc:subject:message-id;
  bh=eoY7p28Gn6fpSGIAcS9+BnaoaoXhYJCBkyr4sR/b1Ko=;
  b=kElK3a+21Hwnfqu97zwW/Y1zwJzX/M3OaFZShd99ZTGce5SODZLutmCV
   T4BqGSzlmz/EW2JprNo0Vhg7WRPuJ7g/7l4ukEKtTt7Q90IuNHTCZ+02w
   SuS5je4ca7q/ULaWIAauuWRfJZJCGVIwdx5UNR0MIRvUEfDlBvYBmF9KC
   wFEJ4WLHbr5HmK1oXXYl1MeerucDnNZlzhGujcNf5gBU3N1QqgQOy7VVf
   K3vUxARsXp87TMBLot2xUCYXBXkwqVPxYEWViAEHMQ8pelkUE5YmolOex
   lElgdsC6lwQkb7w/0XKUI96EDRV5TwXgwLlvyoJ+d8oau4GqtYAWQXBkm
   A==;
X-CSE-ConnectionGUID: KhVueNKcSzafbiVKpEu1wQ==
X-CSE-MsgGUID: GNfKOcIfRKyGS6Zr3Wj4fg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498698"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498698"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: FPktmXirS+airnPBkWEUWw==
X-CSE-MsgGUID: 49vKyLekSBavylUsEkqGLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804105"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004wO-3qmx;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 195/363]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any
 schema with compatible: ['asus,zenbook-a14-ux3407na-ec']
Message-ID: <20261205015527.9pb9pNVX-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
commit: 2622886dcb5fcc519cd8e697e35c476c1b46392f [195/363] arm64: dts: qcom: glymur-zenbook-a14: Add Embedded Controller
:::::: branch date: 2 hours ago
:::::: commit date: 3 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205015527.9pb9pNVX-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205015527.9pb9pNVX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205015527.9pb9pNVX-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any schema with compatible: ['asus,zenbook-a14-ux3407na-ec']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
