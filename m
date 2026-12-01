Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085708;
	b=GP14BhNoC107EdEt5h7962BNmc0kYD1jIgPiFOrwFyhiP3G+0pst/27xqsFl+fI+KbKe
	 mpt/jpte6XKGsAjvFcvRCqUHCxQh/FKcgIcMEn9jPL6byPwNyxJ12+/r2L/0sTy8Y2g2j
	 yoGygiC7S2LLi0VikD+dh4fHki3/15BQeNo2UjU7h+ph/7BBQQQuDCrSLsJhcxm0OWMcL
	 ZztoJ8EeIAFlzANpTLJLGtdlKWuxapZpf9Ab6a958kW4QguPThir/BvqBaSA/K9OJAUVg
	 +5YIjA0qGAcLh4wlDYYmvs7fG5ktjVhxtD7sVLJpMShyONf5dj/nqQOUO7dvJaKWurw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085708;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hI6fzioUAPg6E3d0Osa/qVce9PkYJHknfr75FqTzcPk=;
	b=qRXbjnSu+E6R5+mMVDcImQ2+EqOIoQApYJ9KKbT6CFvni0hNCP/4Mym1dIFB3y+5z7kM
	 QHZtp8aOuhuWJC5jGGyTVQeHmAb526NBZZBFcsMte4x+Hw94xwOI15nQt40Vx3S2ztiLS
	 zeZWBJHqBYfi6cM/S3Uix0Bxfp/bOcfpZoZHOA0UOsMQs2Jsj+MYySOzRuasoDij/qmY2
	 hSRaKe5XzqY6qtaenMYLWkoIW8Hcmtm7srpFh8Pds/EAO7cGT8HrBUiA6dXek9GhAVKBw
	 WfEA8KeWmdG2EbZTnl1wkzt5OVoPRYSsjCrJz1F0TpIHzlzr2XsxOvOzvcg3JyftyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QWK6T/HT";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA945606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 00:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA945606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QWK6T/HT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085708; x=1827621708;
  h=date:from:to:cc:subject:message-id;
  bh=hI6fzioUAPg6E3d0Osa/qVce9PkYJHknfr75FqTzcPk=;
  b=QWK6T/HTDekv/XspmsS2N0CgRKncV+AQqVbM0FGCzNR0dUf5uVQPLTm2
   OyVfyQYhG46lLZ62dvqmEDk89vyV+PcM9ybAMIu5cgQHxgVJM/DRRMS6w
   dgNM25JhMqGE8jSwOygDKkqEPRyIAt3dadmYr9+bJts7S7Z47zHnR/GG1
   JAXk5f+cvIP+m3xp+UXdwpycDRVioY0Y2fL5bkxLSCX/11NhbLuvVtUKS
   FPXRweTFdDbk3RRmjQGmycsaw+mzBtnJcAFJsV4eBNDTtgVmtURaOybuT
   83cau0dwlHHJYr8q5i2/HqTN8Wg3vsY5DCjkz+g5w8Xbgo12/UhmTRmxo
   g==;
X-CSE-ConnectionGUID: +G7ojSHMSCaxzbPXqUSsCA==
X-CSE-MsgGUID: 1eQU3A6XSsajz2D2CxjWpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4944114"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4944114"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:41:47 -0800
X-CSE-ConnectionGUID: FFCaXkfmRB60m2ULVYTJwA==
X-CSE-MsgGUID: 2JEvt7HYSRa0xYyIFmjmBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13483831"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 30 Nov 2026 16:41:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYBwF-000000001XA-2yjQ;
	Tue, 01 Dec 2026 00:41:43 +0000
Date: Tue, 01 Dec 2026 01:41:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hid/hid-oxp.c:681:9: sparse: warning: Initializer
 entry defined twice
Message-ID: <20261201013244.ahc3jd8C-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/hid/hid-oxp.c:681:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "Derek J. Clark" <derekjohn.clark@gmail.com>
CC: Jiri Kosina <jikos@kernel.org>
CC: Zhouwang Huang <honjow311@gmail.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: 252c4bf1d9316ee57f60cef93b9ce37da10307be HID: hid-oxp: Add Second Generation RGB Control
date:   7 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 7 months ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201013244.ahc3jd8C-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201013244.ahc3jd8C-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 252c4bf1d931 ("HID: hid-oxp: Add Second Generation RGB Control")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201013244.ahc3jd8C-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hid/hid-oxp.c:681:9: sparse: warning: Initializer entry defined twice
   drivers/hid/hid-oxp.c:689:9: sparse:   also defined here

vim +681 drivers/hid/hid-oxp.c

252c4bf1d9316e Derek J. Clark 2026-04-18  663  
252c4bf1d9316e Derek J. Clark 2026-04-18  664  static const struct dmi_system_id oxp_hybrid_mcu_list[] = {
252c4bf1d9316e Derek J. Clark 2026-04-18  665  	{
252c4bf1d9316e Derek J. Clark 2026-04-18  666  		.ident = "OneXPlayer Apex",
252c4bf1d9316e Derek J. Clark 2026-04-18  667  		.matches = {
252c4bf1d9316e Derek J. Clark 2026-04-18  668  			DMI_MATCH(DMI_SYS_VENDOR, "ONE-NETBOOK"),
252c4bf1d9316e Derek J. Clark 2026-04-18  669  			DMI_MATCH(DMI_PRODUCT_NAME, "ONEXPLAYER APEX"),
252c4bf1d9316e Derek J. Clark 2026-04-18  670  		},
252c4bf1d9316e Derek J. Clark 2026-04-18  671  		.driver_data = &quirk_hybrid_mcu,
252c4bf1d9316e Derek J. Clark 2026-04-18  672  	},
252c4bf1d9316e Derek J. Clark 2026-04-18  673  	{
252c4bf1d9316e Derek J. Clark 2026-04-18  674  		.ident = "OneXPlayer G1 AMD",
252c4bf1d9316e Derek J. Clark 2026-04-18  675  		.matches = {
252c4bf1d9316e Derek J. Clark 2026-04-18  676  			DMI_MATCH(DMI_SYS_VENDOR, "ONE-NETBOOK"),
252c4bf1d9316e Derek J. Clark 2026-04-18  677  			DMI_MATCH(DMI_PRODUCT_NAME, "ONEXPLAYER G1 A"),
252c4bf1d9316e Derek J. Clark 2026-04-18  678  		},
252c4bf1d9316e Derek J. Clark 2026-04-18  679  		.driver_data = &quirk_hybrid_mcu,
252c4bf1d9316e Derek J. Clark 2026-04-18  680  	},
252c4bf1d9316e Derek J. Clark 2026-04-18 @681  	{
252c4bf1d9316e Derek J. Clark 2026-04-18  682  		.ident = "OneXPlayer G1 Intel",
252c4bf1d9316e Derek J. Clark 2026-04-18  683  		.matches = {
252c4bf1d9316e Derek J. Clark 2026-04-18  684  			DMI_MATCH(DMI_SYS_VENDOR, "ONE-NETBOOK"),
252c4bf1d9316e Derek J. Clark 2026-04-18  685  			DMI_MATCH(DMI_PRODUCT_NAME, "ONEXPLAYER G1 i"),
252c4bf1d9316e Derek J. Clark 2026-04-18  686  		},
252c4bf1d9316e Derek J. Clark 2026-04-18  687  		.driver_data = &quirk_hybrid_mcu,
252c4bf1d9316e Derek J. Clark 2026-04-18  688  	},
252c4bf1d9316e Derek J. Clark 2026-04-18  689  	{},
252c4bf1d9316e Derek J. Clark 2026-04-18  690  };
252c4bf1d9316e Derek J. Clark 2026-04-18  691  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
