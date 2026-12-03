Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332587;
	b=IvlPDPtwBMHNQ3bLD6t0coz1KieA54xQPW/MpU+Ka1ZByKtOe7aX5xJ6XQ9jFqnQwf0a
	 wYjZjhWoaihmv3CgXXrx1Gi0XN6/nVAfXku75TqupQ2XccaYR243/EtClL48u3ZDE3dT9
	 JLcS0uVoR8DaJePPgyZDF5zZXbL8dm3PdQNi8qoDFwRl3sR9NV2DfUkack2jdM1Ou3Alk
	 9jNn6rtLpCjNAyLOUj95NqnLa9X5LJkbsKJv+OSHC4DdYzgH2JFX/Dy3hXP3JqjNSwWhX
	 ZqaEGgmIOc+OiCUkU22+fWtp4glXUET1vPoeOWCxwlJmjK5WhHNp43emtYS9xCFmL+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332587;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Bt5leteXgqdQUmmU5gQuqP7N5LeyHZ8XkdLrr3f1E7Q=;
	b=WEhqXL9c2eqEbiYsYwlZFXhaZffM4DiUGuOhsi0ut5FcFdJeZAm++nRsTpqJcz86ZEH3
	 dYTqweFxr7k+Crxk9ysunyvnVQkh2j1kEu3GTAtAZinb6mwVh706oXCDAu1rE0/HnH2yF
	 PM/l/Jq4IlApJy3MFHhMq6/Pyrd85wjkdp9UPgFBIA8thSp6mdg8t7kSffqLJdJ/uuqjc
	 FYyhNxkuNzpT1XX8T1e3QRue7YCYn219T5NGBYb04aeIrucION80fPWSP9MhZjEyHyJWb
	 suFtXSo9Br0byAsoPYfQzmAWJgye89oACgKKKyV3mJid2lHRlAZlINSml+12MdJ7X6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q7xswXoU;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EA1606A32C
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 21:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28EA1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q7xswXoU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796332587; x=1827868587;
  h=date:from:to:cc:subject:message-id;
  bh=Bt5leteXgqdQUmmU5gQuqP7N5LeyHZ8XkdLrr3f1E7Q=;
  b=Q7xswXoUZXcMnqJUIHAMdBeFHx8zBieUX0xyVxqn7MYv8S2sbTv8if39
   t8zWMnC1LjtxiKXBuONVPEiqg1ErD9qpRMp9CB8Bcw1rtbiaY/myMKRJW
   D9n35UfsCv7R2c2YuiwaFiWsrzLqfj4bt5UYPnRAVZzvmrtMoV/3nc/cd
   tYbZgTj157mu+L8ZB1/hO6kMyF9nLqIEloxS5+9NpB6i/63ll5oZ//7Sn
   vQwhfKW0B2+Nwz5FarhrpYdVKZ2gYtXO8kE19XxVUSV8KthqP8tnzNcNI
   exNLOakimLhePmGdf32A5JMT7wA/Zz+JKyzPqnDR1gfiDLJETBNQpo7mk
   Q==;
X-CSE-ConnectionGUID: jk4SJ2MUTOuyekud4+nJew==
X-CSE-MsgGUID: lDHf+cG7R5CgW/G8NsVBEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5324928"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5324928"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:16:26 -0800
X-CSE-ConnectionGUID: HRcuCg32QcGHoFWNzrYjjw==
X-CSE-MsgGUID: nOTn2BSXQvS/+IxVLSCeQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13948466"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 13:16:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZEAA-000000003xw-3eiT;
	Thu, 03 Dec 2026 21:16:22 +0000
Date: Thu, 03 Dec 2026 22:16:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/iio/accel/bma220_spi.c:32:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203221504.5thSCCxz-lkp@intel.com>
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
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 4a719f182674d30f060dde7414ba7d265fb0388c iio: accel: bma220: add open firmware table
date:   1 year, 1 month ago
:::::: branch date: 4 hours ago
:::::: commit date: 1 year, 1 month ago
config: m68k-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203221504.5thSCCxz-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203221504.5thSCCxz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4a719f182674 ("iio: accel: bma220: add open firmware table")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203221504.5thSCCxz-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/accel/bma220_spi.c:32:9: sparse: sparse: Initializer entry defined twice
   drivers/iio/accel/bma220_spi.c:33:9: sparse:   also defined here

vim +32 drivers/iio/accel/bma220_spi.c

bf2a5600a3ebc9 Tiberiu Breana 2016-05-05  30  
4a719f182674d3 Petre Rodan    2025-10-05  31  static const struct of_device_id bma220_of_spi_match[] = {
4a719f182674d3 Petre Rodan    2025-10-05 @32  	{ .compatible = "bosch,bma220" },
4a719f182674d3 Petre Rodan    2025-10-05  33  	{ }
4a719f182674d3 Petre Rodan    2025-10-05  34  };
4a719f182674d3 Petre Rodan    2025-10-05  35  MODULE_DEVICE_TABLE(of, bma220_of_spi_match);
4a719f182674d3 Petre Rodan    2025-10-05  36  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
