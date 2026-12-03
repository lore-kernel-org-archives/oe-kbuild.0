Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310970;
	b=ZhlvMWddwjJvCpMj5YIFaQYYb6UJJ/AlAmHADCs7m3I9xpP1iOcnqT3OEuS3F0PfC5Vo
	 50NaVSlAUp67AzxxI01QsLw6RSR+sLO0e1Ei5zUUWPzGubvnrrdkIjsyRn0Gbzf934Sqr
	 /hwvZt8V2xetU59D2V0V6VRQ25YOlStYmAA+v9Fmkh6jYVnbZGz805w1+6uBPh0WzhLVn
	 guHuk5NG0wRUCECqO/DkRS6rqAyWUm12bKAnpxyZWTXuxeBowFZ5YMx6tfOpef69FDFA3
	 s9vC/sK+dM9ewTv5vbyU30xuXO6cdf7YAdhWcaBj1P3ArRSRZr3AVeRd52bFxaz5kKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310970;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oJ4Jlt/ifDlkbewxCKJF19M101+7KFIwBQAzn10i26E=;
	b=O6NbcOMtyjGl+D2VfEo0gdCQu4B00X/IEayZKyowafOZ08X92lbvIVIQKJI29SL027xn
	 EULZKBEQsDjFg3SuC0eW0z7tRlXTrG4gb/u5OqAEX5TX1lYyYzOK2Wz/8VrjHCU0PRFLi
	 GodSYUjdSR0LXO/YtHqqQCW/FehC3P/72WI+USjbsJJQU7pGgwy6KfkxH3bUzgMRDOddT
	 Ow80iU9lGZJCCcEAejwLcYzFjqvLnT04nmYyfZHoVawn81O9WXWweyWUpZDKNh36tbcHw
	 W2jgBAA187ifqFxE1v2vaRUA63GJQcIccv8DgJRzKFLwtVKqk53EonKGBaxqySx0gSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NlTrIAxO;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC42606A335
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 15:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC42606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NlTrIAxO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796310969; x=1827846969;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=oJ4Jlt/ifDlkbewxCKJF19M101+7KFIwBQAzn10i26E=;
  b=NlTrIAxO3jvkvYNS+bVqZ8IJKROcUx97p5EKTnBt8ws+ovrJg7Ug6/D7
   4zw4PAJUkcHh8lYdCxaxB/9qIw2kmVcf38bd40bp0M61LXpKcAORYIAld
   t+NB/rAu9PO0eMi/ZJjnIA4hbYe/An4eMLO66aXeEVjMuAdbV7cnVH30b
   8aW8yhFKetOTHKXtFpFMlmpptPJskd5OHn7dFKYbEN9LwBAYiJtUKMIuG
   YGDo3FK40aIbKmO+HoqPoctO1rd3NLyzmhu9EqpcRXdOoLfF5K5G5hHOx
   FPVKzllnodcWOdlYoVlL+HrtX420jlKUWAf7y8Cl0excszt8Z/0+MZsBq
   Q==;
X-CSE-ConnectionGUID: UIkXDiISTuWdSpZlhx9KAw==
X-CSE-MsgGUID: Oy5fz0GlTE2ClP3P6yR4+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5246984"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5246984"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:16:09 -0800
X-CSE-ConnectionGUID: eAhRwdV1Q/+Q/295bBmdTw==
X-CSE-MsgGUID: Bb6s8g3yQIKUi8qWE6rptw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14337830"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 07:16:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ8XW-000000003nk-1SkL;
	Thu, 03 Dec 2026 15:16:06 +0000
Date: Thu, 03 Dec 2026 16:15:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/i2c/dw9719.c:365:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203161045.vBkRa1Vu-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

::::::=20
:::::: Manual check reason: "sparse: Initializer entry defined twice"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Val Packett <val@packett.cool>
CC: Hans Verkuil <hverkuil@kernel.org>
CC: "Andr=C3=A9 Apitzsch" <git@apitzsch.eu>
CC: Sakari Ailus <sakari.ailus@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: af14ba3622b031752e1b4b68421d8cfde01e929e media: i2c: dw9719: Add an=
 of_match_table
date:   1 year, 1 month ago
:::::: branch date: 14 hours ago
:::::: commit date: 1 year, 1 month ago
config: sparc-randconfig-r2300-20261203 (https://download.01.org/0day-ci/ar=
chive/20261203/20261203161045.vBkRa1Vu-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203161045.vBkRa1Vu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: af14ba3622b0 ("media: i2c: dw9719: Add an of_match_table")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203161045.vBkRa1Vu-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/i2c/dw9719.c:365:9: sparse: sparse: Initializer entry defi=
ned twice
   drivers/media/i2c/dw9719.c:366:9: sparse:   also defined here

vim +365 drivers/media/i2c/dw9719.c

fed60fc552c8ea8 Daniel Scally 2023-07-08  362 =20
af14ba3622b0317 Val Packett   2025-09-20  363  static const struct of_devic=
e_id dw9719_of_table[] =3D {
af14ba3622b0317 Val Packett   2025-09-20  364  	{ .compatible =3D "dongwoon=
,dw9719" },
af14ba3622b0317 Val Packett   2025-09-20 @365  	{ .compatible =3D "dongwoon=
,dw9761" },
af14ba3622b0317 Val Packett   2025-09-20  366  	{ }
af14ba3622b0317 Val Packett   2025-09-20  367  };
af14ba3622b0317 Val Packett   2025-09-20  368  MODULE_DEVICE_TABLE(of, dw97=
19_of_table);
af14ba3622b0317 Val Packett   2025-09-20  369 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
