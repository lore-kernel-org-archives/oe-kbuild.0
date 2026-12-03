Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307189;
	b=RcjfFA9xV1OlErzybCP+HlxHFSZUOsngQ5WIMf5sEx8+wuR3+g5tOrJ7ZvsKxWSK4mMX
	 inAF/Ry3TlaaiPfPPAZD1/3LApFZcyb3Y02/hizONO23f6nVt++N0XfcEHwjyDFQMdQho
	 FcjbaFnpWiALOAwE2b+eXiM8gK8B1Y7QS+4tL7wkTxmmGy/lG9sN5C2UQm7OUtKE5TzwU
	 l13Jrnj9gqPml9exg9kPjzSgFz1a7O07Oux1WKj11quaVvOAKmYcUkA+7dv8hdblL8twE
	 D++TZCcCd5XhFWbxjaJcJJapGdiwPsjLH22iPuqjp99jITPcY1LPc2X4ObcL/jARn8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307189;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IL6R5ozCOAcjMT6zXjpvbNm9Kf8PQonzvhn4cMQEweE=;
	b=rtzpskxYn8+8J7d2ls+twtmeNidQlKjj27Giqwd719HLT99Q45NYxyUYj72YiZuqDGNu
	 P7ZuoMloTKvYSeIo1E10M2DGnGY7dNweCUgHGBbNGLhtznmM4KdH/yDEj+HHTvfoZES2h
	 ui7LjNSzERnUmftdyO+AMXpstqg8uQbugMnH8C84yhB1EKMUHHxieKbgPIv9VddsdeLz2
	 dcefFjtMuMeVXSpxOSQKgaF7q48emp82RvkbgoLK0tD3Np15KP2AzRaoWqfLbGCtyV+XT
	 fahqOyLtezoqylDEe5nVSNfX1X4sk09h/Xe+dvHG96HCGPT6UsVe4c5tR/3EslasUTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LmXnOqdO;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D28606A336
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 14:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D28606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LmXnOqdO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796307189; x=1827843189;
  h=date:from:to:cc:subject:message-id;
  bh=IL6R5ozCOAcjMT6zXjpvbNm9Kf8PQonzvhn4cMQEweE=;
  b=LmXnOqdO2VR8CRYgd5Qr5NlNW66nRi1rrzEqb63e8iPCQHcXqTv9eSOZ
   YRYEd6E/ZOhknkJAPUwcoBF4z0txSgmXrFqjAVst0mHU5oCZgVHDoN8rO
   5xodLrqRdiovriN/1pcqCv/Xgq/JXl+WJGuLjLy6qKSfBkMeX6qU0LGGs
   97TnD3GZLvFsiPJDs+rT+EeMyrumfwby4rUDNCywQuBo4plNuEX6KPt3N
   DfxGVCGegy4Shl5khbXDG4NS+sPYC3UYWPejexipRJMH9mc0k+GzljrAm
   qYCNIV8/OSA652ca5EZpAuKK2gyiecN69GXJCK2yOI6DW8T9rpWOExoCv
   g==;
X-CSE-ConnectionGUID: N+e3QTzJSeOMFLlgmjjUbw==
X-CSE-MsgGUID: 08VzwYd2R3mNkiE0VTAvlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5273167"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5273167"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:13:08 -0800
X-CSE-ConnectionGUID: fesUHXrVRHK6Tg5bR5tHlw==
X-CSE-MsgGUID: nCK0sQZsTf+TDDanVutuDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13621235"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 03 Dec 2026 06:13:07 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7YW-000000003mE-15ns;
	Thu, 03 Dec 2026 14:13:04 +0000
Date: Thu, 03 Dec 2026 15:13:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/iio/pressure/abp2030pa_spi.c:43:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203150450.Xq6jI0to-lkp@intel.com>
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
TO: Petre Rodan <petre.rodan@subdimension.ro>
CC: Jonathan Cameron <Jonathan.Cameron@huawei.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 47d323ce1e8934be36ec475b3bed7ad90d15d35d iio: pressure: add Honeywell ABP2 driver
date:   12 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 12 months ago
config: i386-randconfig-2301-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203150450.Xq6jI0to-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203150450.Xq6jI0to-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 47d323ce1e89 ("iio: pressure: add Honeywell ABP2 driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203150450.Xq6jI0to-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/pressure/abp2030pa_spi.c:43:9: sparse: sparse: Initializer entry defined twice
   drivers/iio/pressure/abp2030pa_spi.c:44:9: sparse:   also defined here

vim +43 drivers/iio/pressure/abp2030pa_spi.c

47d323ce1e8934 Petre Rodan 2025-12-07  41  
47d323ce1e8934 Petre Rodan 2025-12-07  42  static const struct of_device_id abp2_spi_match[] = {
47d323ce1e8934 Petre Rodan 2025-12-07 @43  	{ .compatible = "honeywell,abp2030pa" },
47d323ce1e8934 Petre Rodan 2025-12-07  44  	{ }
47d323ce1e8934 Petre Rodan 2025-12-07  45  };
47d323ce1e8934 Petre Rodan 2025-12-07  46  MODULE_DEVICE_TABLE(of, abp2_spi_match);
47d323ce1e8934 Petre Rodan 2025-12-07  47  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
