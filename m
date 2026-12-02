Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203494;
	b=0VzwdKg6atJRkGytaDj3YKvinrtDsjPCSamXpOgeJeYHon2AOMY32V2xDL2i/62O3BQm
	 cmfB+9RPGW7DdpZFX4QAnMuSp0tRlGtRXixTWOOVEGWgOsMX5Um2tLFv7AUjO1pxj4Onn
	 inE6N6nqNObQFOzSqCGgJ7Hm9jFThORR3qdcHn9c0YypDGNQFw1VsLbcvHTkGy52GVO5u
	 Moi+nT6qOUbJ/t3h0BReq9ATWpR6c3uNiq2NforViy6cFCd6RHD36c8ErK1Ht5KkZzWfo
	 MSPRaTECqbQheVNGuMmNHIC06Xv8ByhSK0Vfi0ZCOipkMvvi8cxu6cJax2TVAWCWKVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203494;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=khIzccMapD4kR+n5FUs4fWRMX1fTCpkFhaaITdpSgGM=;
	b=4nfudPxRgqKNBDHpZ+KL6Apxdm3xFQ6FgaFXkNUNReSTTU5TFV5Q+Jzpw3OUw22vs+IW
	 9T88Re6ORLhEPpB0iQCGogDVAs57lfPnGg/um/xQ839thcPiB+84s68aljv7NTc57moCs
	 LeWWiQ6yQ/Uh5M3QytuLgyFvvGYEETJRdIggmhzCHIUXuFryCjl1CWDmuuIpz5qoZMRVh
	 4Yv5wlTCR5SpkoCDBmvaHStL2ugdnOVozcAKXiC59kxFLVaiJ6cM4MGedJuoQbwLiPRu3
	 6VXT7zqJNaZ6HINsI8aRmnJIrNd7GJaXUvD7S3M47Cqh347ErAr2ZDbwHKc2ZUDpGfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TiMWC5qX;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F2C606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 09:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TiMWC5qX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796203493; x=1827739493;
  h=date:from:to:cc:subject:message-id;
  bh=khIzccMapD4kR+n5FUs4fWRMX1fTCpkFhaaITdpSgGM=;
  b=TiMWC5qXB2h7jWnjEYx2HmWpmqT/jApxzADWIRiX3enNadhAO8OH2f99
   Im6/w2uU9rC2KKalPe5u46ijzXL7ZjNa9OvsPSH50nLAvT4GyGzUhdguo
   N/s5UVkt4t9jdz1ERr445nz3lrCs57oAe4mJn+PEiDuTMF9MHd3C7vJgD
   cKW583TtL7JcipNrrlcXLs3R8LT2DTetIlEH0VgcG5sFdjqvEcX0WbWZm
   gCiu9PS2DjpHUGIaC+o6nuXK0NlU2UgHiNyEHvSvKEChRnqtuu6laqPOR
   C6cEwGaoIJzaCT+LJOT7nYhzt4y49bKBuW5FPlCbdvjHw806Qi4raYIXL
   A==;
X-CSE-ConnectionGUID: al9mxiYfQVOOGlhwM9K2gw==
X-CSE-MsgGUID: J2hZ0iyxQtirUOZHheJepQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5122027"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5122027"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 01:24:03 -0800
X-CSE-ConnectionGUID: tN3Hl79JREaCxjqO0WKyaA==
X-CSE-MsgGUID: voSUuomBSg+YeO/JZyo4Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13425007"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 02 Dec 2026 01:24:02 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYgZE-000000002u6-1zuZ;
	Wed, 02 Dec 2026 09:24:00 +0000
Date: Wed, 02 Dec 2026 10:23:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: sound/soc/codecs/cs42xx8-spi.c:77:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261202102311.XSgskJ5E-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: sound/soc/codecs/cs42xx8-spi.c:77:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Chancel Liu <chancel.liu@nxp.com>
CC: Mark Brown <broonie@kernel.org>
CC: Charles Keepax <ckeepax@opensource.cirrus.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 3158f585f4f25cb88415bf39786aaced87c98ee1 ASoC: cs42xx8: Add SPI bus support for CS42448/CS42888 codec
date:   6 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 6 months ago
config: i386-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202102311.XSgskJ5E-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202102311.XSgskJ5E-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3158f585f4f2 ("ASoC: cs42xx8: Add SPI bus support for CS42448/CS42888 codec")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202102311.XSgskJ5E-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/codecs/cs42xx8-spi.c:77:9: sparse: warning: Initializer entry defined twice
   sound/soc/codecs/cs42xx8-spi.c:78:9: sparse:   also defined here

vim +77 sound/soc/codecs/cs42xx8-spi.c

3158f585f4f25c Chancel Liu 2026-06-03  74  
3158f585f4f25c Chancel Liu 2026-06-03  75  static const struct of_device_id cs42xx8_of_match[] = {
3158f585f4f25c Chancel Liu 2026-06-03  76  	{ .compatible = "cirrus,cs42448", .data = &cs42448_data, },
3158f585f4f25c Chancel Liu 2026-06-03 @77  	{ .compatible = "cirrus,cs42888", .data = &cs42888_data, },
3158f585f4f25c Chancel Liu 2026-06-03  78  	{ /* sentinel */ }
3158f585f4f25c Chancel Liu 2026-06-03  79  };
3158f585f4f25c Chancel Liu 2026-06-03  80  MODULE_DEVICE_TABLE(of, cs42xx8_of_match);
3158f585f4f25c Chancel Liu 2026-06-03  81  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
