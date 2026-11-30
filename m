Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044696;
	b=U9vpb8u0F4uua+6Jy2WViIiR4Ct6BzzkvKl9Bx/5K4CVJcwvN0aiPWSVj2rc9BAKVjDJ
	 1cCp8LB5IFOZSEO5sB85FcMnnXY0+/HFtI35yLw1rnrLb7qvRSF1XyqBMxV0ebC3bIKJH
	 uvrZJOdop2zJmx7vpUOEDiTYz9Srr2OFQWKRcBkEzawtcczX0LCY6YgFAm9vNH/2J4Zlj
	 gofCQMCgOHh0JnHQdojY0VqGtBIrP4w4kSdc6KqxEIRXqvfuPmt/8uJL+1mXVqFEPMU0/
	 eRd7+xS+rhJFC6+SpDQUYolhf7G1rPUQUkPZb40Xein8kFSfs+BlHirY6K80dG1pnNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044696;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=b0TPvDn5g7ucgghP0GbbKseazULIzSzZ5k0FBrJ+UWQ=;
	b=XLD1SxsKnW2bJJ63kwa2XcpkJCizos5A2jDO+qeJ6Q6lm2nARUzdcvgEDEJwO4z7pwoa
	 +RjSiR9dfjsPGXJOQVFkyTK2h8Lkn9jfn1Y/sRY4dHvNHOEk//dGWMQzghgWYbsT/MnY/
	 BMy8KpcO1GHCXxiw6c1brh64MbFxU3SK9wFv04UrS/JVeyZFvIjvyPGvO+qaZmRkT5aFX
	 39I0MR36qWOFQS6sueox4cjgTQUumv4DJB7O6UUV53SALY/hvzpxRoXpBQhtV2qnetIit
	 EyTkUa5JvPhWTNS6wwMkZ4IwdCKTuEeHKUr+ukkEMM/KQknGtDcWcM95uRIseASGYHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MipG3TSH;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD96606A32A
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 13:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD96606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MipG3TSH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796044696; x=1827580696;
  h=date:from:to:cc:subject:message-id;
  bh=b0TPvDn5g7ucgghP0GbbKseazULIzSzZ5k0FBrJ+UWQ=;
  b=MipG3TSHlTQMe45BsZ8YzSmxvbaErrU+0PMuf2Jqz/IXyX61k8K5uchE
   eA51Zxbmk23Wk5GfV41Ib8pLbwCGqlHJE5Y2R3A5m9HjW4P4UM8ZnAMlb
   +2SMpMPksjHDCwaZzJG7OBVxFHvd6xQQ79pyPvDofVMkufu2ASTdtFQLb
   KBlvQkmtGTOQ+2falOjTadwtvpP7cdooA9beXPsUfXU/75z05haUP8i/l
   WkaFysny1kVOrBZCW5Grnez2lsAiIBXgMX8HSg2vg+IL2FJLMaKWYIDVS
   nBSlPwj/A1YCCmgaMBFVnxAhu6BqMd7lc8mACSwqSWemtUC30OPNO9xlz
   Q==;
X-CSE-ConnectionGUID: FzvbFIa4RKyiaSpdjrHlng==
X-CSE-MsgGUID: 3+VAD9LiQTaE0F4YeSvGAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4871279"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4871279"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:18:15 -0800
X-CSE-ConnectionGUID: 4ZX+8cysSQ60whJ3uvLYHg==
X-CSE-MsgGUID: 1JvsRMNBRbWMGzJ04jY1nQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12966039"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 30 Nov 2026 05:18:13 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY1Gl-000000001NO-1t1P;
	Mon, 30 Nov 2026 13:18:11 +0000
Date: Mon, 30 Nov 2026 14:17:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: sound/soc/codecs/simple-amplifier.c:91:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261130141334.NLACnoiZ-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: sound/soc/codecs/simple-amplifier.c:91:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Herve Codina <herve.codina@bootlin.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
commit: 2c562adb159ea3f4e5fdf4074e512ae369b4c22b ASoC: simple-amplifier: Remove CONFIG_OF flag and of_match_ptr()
date:   7 months ago
:::::: branch date: 15 hours ago
:::::: commit date: 7 months ago
config: x86_64-randconfig-2302-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130141334.NLACnoiZ-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130141334.NLACnoiZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2c562adb159e ("ASoC: simple-amplifier: Remove CONFIG_OF flag and of_match_ptr()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130141334.NLACnoiZ-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/codecs/simple-amplifier.c:91:9: sparse: warning: Initializer entry defined twice
   sound/soc/codecs/simple-amplifier.c:92:9: sparse:   also defined here

vim +91 sound/soc/codecs/simple-amplifier.c

85825d5e886912 sound/soc/codecs/dio2125.c          Jerome Brunet 2017-03-06  88  
8d881bb6216d28 sound/soc/codecs/simple-amplifier.c Jerome Brunet 2018-06-26  89  static const struct of_device_id simple_amp_ids[] = {
85825d5e886912 sound/soc/codecs/dio2125.c          Jerome Brunet 2017-03-06  90  	{ .compatible = "dioo,dio2125", },
8ed237e83ce9ff sound/soc/codecs/simple-amplifier.c Jerome Brunet 2018-06-26 @91  	{ .compatible = "simple-audio-amplifier", },
85825d5e886912 sound/soc/codecs/dio2125.c          Jerome Brunet 2017-03-06  92  	{ }
85825d5e886912 sound/soc/codecs/dio2125.c          Jerome Brunet 2017-03-06  93  };
8d881bb6216d28 sound/soc/codecs/simple-amplifier.c Jerome Brunet 2018-06-26  94  MODULE_DEVICE_TABLE(of, simple_amp_ids);
85825d5e886912 sound/soc/codecs/dio2125.c          Jerome Brunet 2017-03-06  95  

:::::: The code at line 91 was first introduced by commit
:::::: 8ed237e83ce9ff4b3964a6b096beb1cbd3397d5a ASoC: simple-amplifer: add simple-amplifier compatible

:::::: TO: Jerome Brunet <jbrunet@baylibre.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
