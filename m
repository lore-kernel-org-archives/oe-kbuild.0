Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012688;
	b=tcZJ+2+5VoQRf9r72EgGu88jwTzu0l+EosOnMZ/aDvxDJhvLxwubdt7s9AOGXU9Drhe2
	 pTxHQ1yq2KUsLrAkHDFYvcgs/a6kbEuvwYWMpun31s0mtwSGw7cI7FYZNQl5faFMJDMUc
	 CrHbL4Q9tRp2sdAMjq/iWoDCKsJIN/nWarktdMdb+cqDftl9kcLMRQ5PBs3DhHZN4WrKI
	 7GXYUg3QK2Tobww/QTKkeT8ieOkPysk6iZZAhLQq6Cn8/EEsMsQqb7s/m/DqiMTW3fqhI
	 SPkfJrJcSEdzoPHiiB82Yxu0EXrY+GU3ZAugi2C26lxmPnJUQOQJcTk4exq0jdta4ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012688;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Bz+quEgFzadvemAUjabk+MJeIy8cx8IFrYMFPGYaTbk=;
	b=HpKYZd9PyARjYZCkRh30osSZC+Mv6h+HdMyk+s1r0Qz4RcxfY1sVWUhb4/RH1PGsFpD0
	 8T7BiCDefgKGggy0teRSnjMRZuAiwB0dAZtyaruoMg4LxSwiKtxjCrbJNlKbtvSP1Hh+l
	 6MeNyie8OMq+uu273jcu1qTsssSTiuPM1uk7ZB84/ZlCTwtn5I7YlHx/J7cyrYkDJ+Hit
	 j86Y4QYL1xvRLanyF3OcAICzNgOy1g1oRPEAFBuqTE+lEjWocz2rOgBt2atW58soXpmYl
	 Nc4WIJ7BW36WrYrsbvA8jPEuqlASe16QnVJdBSVUv1Aa1N9uQYWDzHF84VxBrVs7P6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lU5tYY54;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B4C606A31C
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 04:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B4C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lU5tYY54
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796012687; x=1827548687;
  h=date:from:to:cc:subject:message-id;
  bh=Yd58HdHERff1ZH+LqRnpPNb8Q/pVsjppVmhikq3IcjM=;
  b=lU5tYY54mCIv8MhZtanXVzGObywg3Mlx3SEaoTUvUe0t7ZwvsNHIsOQD
   fzMK5sTD6G169vrbqpJASv9ezaNqK683M8nah1WmJrTkMnD7FfJDyIe0n
   CvzcCkAUCt2+W1PQhBC5eWeUo6BXkOJGnuYt3hxQtKLTLRTkiFjzWOQaA
   13dzUyC/ygHq3NBP/fq3NDQThT81icoV5fGZtQcNLlrMKzmP9lvdHpm7+
   TZ5OU2VLxzk+joBZ6SysFlwJvgQWiQV1eauaBDsyB2gQVLOn6YfGytRzX
   v2iAVtAGeTnkE+QWy7MOfRb91aNcsiyGB0l2HO8qoLiWgvojwHwHCS/Sg
   w==;
X-CSE-ConnectionGUID: G1mM3IWQQUyI6UG3QU8rHQ==
X-CSE-MsgGUID: 62b2tqtHRz+uZMsvhw+RpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4721773"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4721773"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 20:24:47 -0800
X-CSE-ConnectionGUID: N+zkC7WzTaukFR1idN2cGQ==
X-CSE-MsgGUID: 0ZOLuAu3TCG1aznk0CHqPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12835876"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:24:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXswV-000000001Go-0FvJ;
	Mon, 30 Nov 2026 04:24:43 +0000
Date: Mon, 30 Nov 2026 05:23:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [asahilinux:bits/240-isp 11/104]
 drivers/media/platform/apple/avd/avd-inst.h:141:41: error: implicit
 declaration of function 'FIELD_PREP'
Message-ID: <20261130051715.szfRhLt8-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: sofus <sofus.c@icloud.com>
CC: Janne Grunau <j@jannau.net>

Hi sofus,

FYI, the error/warning still remains.

tree:   https://github.com/AsahiLinux/linux bits/240-isp
head:   a8d695c590dce32e51a585ee96711819849e01be
commit: d0352139c245fdd54bce14b5de508b45ccdf5b8a [11/104] media: apple: avd: define static values and bitmasks
:::::: branch date: 13 hours ago
:::::: commit date: 4 weeks ago
config: s390-randconfig-2004-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130051715.szfRhLt8-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130051715.szfRhLt8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130051715.szfRhLt8-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/media/platform/apple/avd/avd-h264.c:24:
   drivers/media/platform/apple/avd/avd-h264.c: In function 'stream_refs':
>> drivers/media/platform/apple/avd/avd-inst.h:141:41: error: implicit declaration of function 'FIELD_PREP' [-Werror=implicit-function-declaration]
     141 | #define AVD_REF_NUM(v)                  FIELD_PREP(GENMASK(31, 28), v)
         |                                         ^~~~~~~~~~
   drivers/media/platform/apple/avd/avd-inst.h:195:41: note: in definition of macro 'push'
     195 | #define push(inst, name) push(avd, ctx, inst)
         |                                         ^~~~
   drivers/media/platform/apple/avd/avd-h264.c:127:22: note: in expansion of macro 'AVD_REF_NUM'
     127 |                 push(AVD_REF_NUM(run->num_valid - 1)
         |                      ^~~~~~~~~~~
   cc1: some warnings being treated as errors
--
   In file included from drivers/media/platform/apple/avd/avd-hevc.c:25:
   drivers/media/platform/apple/avd/avd-hevc.c: In function 'stream_refs':
>> drivers/media/platform/apple/avd/avd-inst.h:141:41: error: implicit declaration of function 'FIELD_PREP' [-Werror=implicit-function-declaration]
     141 | #define AVD_REF_NUM(v)                  FIELD_PREP(GENMASK(31, 28), v)
         |                                         ^~~~~~~~~~
   drivers/media/platform/apple/avd/avd-inst.h:195:41: note: in definition of macro 'push'
     195 | #define push(inst, name) push(avd, ctx, inst)
         |                                         ^~~~
   drivers/media/platform/apple/avd/avd-hevc.c:125:22: note: in expansion of macro 'AVD_REF_NUM'
     125 |                 push(AVD_REF_NUM(decode->num_active_dpb_entries - 1)
         |                      ^~~~~~~~~~~
   cc1: some warnings being treated as errors


vim +/FIELD_PREP +141 drivers/media/platform/apple/avd/avd-inst.h

d0352139c245fdd sofus 2026-08-02  140  
d0352139c245fdd sofus 2026-08-02 @141  #define AVD_REF_NUM(v)			FIELD_PREP(GENMASK(31, 28), v)
d0352139c245fdd sofus 2026-08-02  142  #define AVD_REF_FLAG_CONST		FIELD_PREP(BIT(24), 1)
d0352139c245fdd sofus 2026-08-02  143  #define AVD_REF_FLAG_LONG(v)		FIELD_PREP(BIT(17), !!(v))
d0352139c245fdd sofus 2026-08-02  144  #define AVD_REF_DELTA_POC(v)		FIELD_PREP(GENMASK(16, 0), v)
d0352139c245fdd sofus 2026-08-02  145  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
