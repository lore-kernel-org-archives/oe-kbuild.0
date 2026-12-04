Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346697;
	b=AQ4VjVieoNEzlFni/kWw/vi2e+Ork4mHb2N35M/svRwGeEmAByrrRVoUc4kmr3A5MBNM
	 5nn/qpDumdfXws/5zBkwX/9AzwzZzJstWt84FWeBhZ7OHL5N2pb2atnQSl6uspFcx88bn
	 vBDyyWF7WIL/ujWLvTFhR1oxNeBghxzrRn7TIYm5S0WwWOK7aNrtq2qWxoQDU4QzzcZdT
	 jwKfQTJkImi3lgDfXCFwwoOXvMjYXwRi3cnaYJLsUdG7BRh+wHGyLaL4Ji8ls4aEM8D+5
	 teBhqw+UPy3X0IJJJ/LzjsoKpA4ju9IFAeIZxg1H+PfTUdVf771kgRmgo45Lw5HDE8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346697;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OBU0pziA0FkaZQYdOmQP/2fuqf9ItE+ZCMgh9CTk1P4=;
	b=IBhxp1Wo4R2hKletyKH+p18uv/vR6AH7enA+/6dE0+vm9+SC4cZXgVCMtDNLBcruiUDo
	 QKxdGVhKX40sqAgjbQxyiYE2WSKbQv1ro+1fXZNCR5heUdqfsW9oLK7QrBbjwr/nv3tBl
	 VppdV4eUDqREsp80b+6HN0+nMXE/GEu1GgJNRwmywGzScKfVUqgluiDM4yhNMuekWmNbF
	 N0nT+VYQJErS66TFdW8i1ENluV7eZEDhmRvp+S/B+D+V4FqnxeCbZKHiS+zWGBouX5t3X
	 nyHtELT2+uMbjQ+qirAa4z6UXdeW4HY0ZQtBTYTLJQa/fGVYo7cliKB69GCHnR7xbHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NoEbCHFt;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34609606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 01:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34609606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NoEbCHFt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796346696; x=1827882696;
  h=date:from:to:cc:subject:message-id;
  bh=BkEbN1YuAYwHeE1kUlBFbnDNZRJfWHgt+9zPPVGUs5w=;
  b=NoEbCHFtrs9fsuDlt2sjrCKw58zf2B+S0V67SvXXA+JmqO0SsNoD+yZI
   ErL+iv6unEbkAqIDCA8jbm0mCwfe9eDfFzh8YpAEE0l+Eyic3dI8qRwc9
   +ckcmcnrgEHZL2icxH88Yajfl/rBTwUPLZbL7s8Jwl13ItjiL7iGiT+IN
   QKDtkai0x0TJijFcfnRAaSxCrOLPYOw8ei/Uuc0r6zzSpmi7JN4x7YRzZ
   zcGTlk4ZkXajYPbBQD+2uI+/mE5be8WOiUZFmF0/Y+eJrWARJBqtbWAdC
   Bw+5Sd7aBgomjKH1lzqTEXasT6HQOv+J66NmHn9H2Fs2QV5yv7KdzpoIz
   A==;
X-CSE-ConnectionGUID: TrA2iRI0R6WY7JgH+0kS5w==
X-CSE-MsgGUID: 1mSjSlisRvy1CWKVbXneEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="44795"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="44795"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:11:36 -0800
X-CSE-ConnectionGUID: BLKILw5ZSzu21PY889I8Uw==
X-CSE-MsgGUID: 5eNl0P8mQBq3txU2FMyY2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15598307"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 17:11:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHpk-0000000046k-3Uzs;
	Fri, 04 Dec 2026 01:11:32 +0000
Date: Fri, 04 Dec 2026 02:11:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: sound/soc/sophgo/cv1800b-tdm.c:698:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261204020242.5IotiyRv-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "Anton D. Stavinskii" <stavinsky@gmail.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: ea0fb91c02c14748ae525dd547ede7b4a6535d09 ASoC: sophgo: add CV1800B I2S/TDM controller driver
date:   10 months ago
:::::: branch date: 8 hours ago
:::::: commit date: 10 months ago
config: arm64-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204020242.5IotiyRv-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204020242.5IotiyRv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ea0fb91c02c1 ("ASoC: sophgo: add CV1800B I2S/TDM controller driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204020242.5IotiyRv-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/sophgo/cv1800b-tdm.c:698:9: sparse: sparse: Initializer entry defined twice
   sound/soc/sophgo/cv1800b-tdm.c:699:9: sparse:   also defined here

vim +698 sound/soc/sophgo/cv1800b-tdm.c

ea0fb91c02c147 Anton D. Stavinskii 2026-01-20  696  
ea0fb91c02c147 Anton D. Stavinskii 2026-01-20  697  static const struct of_device_id cv1800b_i2s_of_match[] = {
ea0fb91c02c147 Anton D. Stavinskii 2026-01-20 @698  	{ .compatible = "sophgo,cv1800b-i2s" },
ea0fb91c02c147 Anton D. Stavinskii 2026-01-20  699  	{ /* sentinel */ }
ea0fb91c02c147 Anton D. Stavinskii 2026-01-20  700  };
ea0fb91c02c147 Anton D. Stavinskii 2026-01-20  701  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
