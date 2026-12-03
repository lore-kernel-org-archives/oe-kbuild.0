Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332587;
	b=Fl6F+eK6NckujYfDdWFbrmaVNq1aB7vOK86szNmeT5QhRyjADFY7zkhmEAOVYE1a8xmt
	 BTTgP7DM87J4FkjtxiFV/wiCKuXeJGsCUHkQLIkXeF1mdLDiAxaJzqQAyCeK5mUxsb1EJ
	 C3cGiO9olp3htkp7Nwv/+zGjAxq4dYvVpdwhENieCySAxho2CqA77VQ7HTq9iKoR4sb8J
	 snPpTqXtkdiqcoeB1dtkkRAEBg8bdX6z7zCxv1m3NyIJnEqyv1gL+hAVQC3N0M/XjWPh6
	 cc0Q5YXV+2WAjmj5aXA64kLDprHfu6yYUnwy16LrmItJtW33gmW6m+EHxsFnpNl1ueQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332587;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RCCE7vj74RUBVd4wBhFFXbGVFpks5aniwlMWB7UQp3o=;
	b=i8L+63X5BTWhss+jCgdCEqeLNrE2WdMXB1LgBhSeib3Pa3mfBJShQ8E10K8fk4U0zRpe
	 KVlgHu36mkxx49Zijpig95GytRMf9Qve1hWtMG518sNQW+FbOrAfZUJ4KGc8yBikDwUYS
	 M897Z2+L5VYqZmswShyUaGI9Pd4SvkxlAAVXF4+U2V4rhGSsQVeo4Rry2PoS5pCnyyzHP
	 c8Rscaapfd7CsZ3u8F3Wv9ugyrxZHM7fXlPcbsWfzSgz7dueGsgHhC1Wqq85IxD7JIEze
	 Ms/2G036KNr5yLicDlq+KIwLk+kdKZRGZUt08sFz/QGUuuoOux5d34bpGSSvePywNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BMvd7Cem;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F373606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 21:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F373606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BMvd7Cem
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796332588; x=1827868588;
  h=date:from:to:cc:subject:message-id;
  bh=RCCE7vj74RUBVd4wBhFFXbGVFpks5aniwlMWB7UQp3o=;
  b=BMvd7CemS+I73rsjq5i1P3QFHbP1kYGd+FxZiKJuTGNdevQOhmxLEzFU
   3MyGkufSeGnzEWicEPhSkdiFdVLokAn+5Rod2rpb8uLlX5AvUffsdIHos
   rNNxr/qwrXIevmL/vo1zPTC8uBdRbrXuLxokYSkBo0Lpg7/Rm3/WE1pFw
   fkJs5zFxxOMT+WHo5DbcNCJzpHEIIwViQdB082jk2h0LDddloYYpbNeP+
   RsASbq2QoZpgeXF1fRIP548WCwMtXC2y7YWQQciNuqE0G6w9Q5mAnz1fe
   MGbrgBnrJFoikrweRrpVQpnhy4cVwQDP2FXgcLnNSH3qO9OezERrRCQH+
   Q==;
X-CSE-ConnectionGUID: E9Orwz2yR6ehod7XiSvIzA==
X-CSE-MsgGUID: LYnFrWO7Q4OOtfCVaK3KXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5324929"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5324929"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:16:26 -0800
X-CSE-ConnectionGUID: W/JaBJNNTZSdqYDNHVWoSA==
X-CSE-MsgGUID: kDW1roYKQQuVdVc5ATDpKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13948468"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 13:16:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZEAA-000000003xu-3R4W;
	Thu, 03 Dec 2026 21:16:22 +0000
Date: Thu, 03 Dec 2026 22:16:21 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hid/hid-oxp.c:681:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203221323.gr1GjbFg-lkp@intel.com>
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
TO: "Derek J. Clark" <derekjohn.clark@gmail.com>
CC: Jiri Kosina <jikos@kernel.org>
CC: Zhouwang Huang <honjow311@gmail.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 252c4bf1d9316ee57f60cef93b9ce37da10307be HID: hid-oxp: Add Second Generation RGB Control
date:   7 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 7 months ago
config: arm64-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203221323.gr1GjbFg-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203221323.gr1GjbFg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 252c4bf1d931 ("HID: hid-oxp: Add Second Generation RGB Control")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203221323.gr1GjbFg-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hid/hid-oxp.c:681:9: sparse: sparse: Initializer entry defined twice
   drivers/hid/hid-oxp.c:689:9: sparse:   also defined here

vim +681 drivers/hid/hid-oxp.c

252c4bf1d9316ee Derek J. Clark 2026-04-18  663  
252c4bf1d9316ee Derek J. Clark 2026-04-18  664  static const struct dmi_system_id oxp_hybrid_mcu_list[] = {
252c4bf1d9316ee Derek J. Clark 2026-04-18  665  	{
252c4bf1d9316ee Derek J. Clark 2026-04-18  666  		.ident = "OneXPlayer Apex",
252c4bf1d9316ee Derek J. Clark 2026-04-18  667  		.matches = {
252c4bf1d9316ee Derek J. Clark 2026-04-18  668  			DMI_MATCH(DMI_SYS_VENDOR, "ONE-NETBOOK"),
252c4bf1d9316ee Derek J. Clark 2026-04-18  669  			DMI_MATCH(DMI_PRODUCT_NAME, "ONEXPLAYER APEX"),
252c4bf1d9316ee Derek J. Clark 2026-04-18  670  		},
252c4bf1d9316ee Derek J. Clark 2026-04-18  671  		.driver_data = &quirk_hybrid_mcu,
252c4bf1d9316ee Derek J. Clark 2026-04-18  672  	},
252c4bf1d9316ee Derek J. Clark 2026-04-18  673  	{
252c4bf1d9316ee Derek J. Clark 2026-04-18  674  		.ident = "OneXPlayer G1 AMD",
252c4bf1d9316ee Derek J. Clark 2026-04-18  675  		.matches = {
252c4bf1d9316ee Derek J. Clark 2026-04-18  676  			DMI_MATCH(DMI_SYS_VENDOR, "ONE-NETBOOK"),
252c4bf1d9316ee Derek J. Clark 2026-04-18  677  			DMI_MATCH(DMI_PRODUCT_NAME, "ONEXPLAYER G1 A"),
252c4bf1d9316ee Derek J. Clark 2026-04-18  678  		},
252c4bf1d9316ee Derek J. Clark 2026-04-18  679  		.driver_data = &quirk_hybrid_mcu,
252c4bf1d9316ee Derek J. Clark 2026-04-18  680  	},
252c4bf1d9316ee Derek J. Clark 2026-04-18 @681  	{
252c4bf1d9316ee Derek J. Clark 2026-04-18  682  		.ident = "OneXPlayer G1 Intel",
252c4bf1d9316ee Derek J. Clark 2026-04-18  683  		.matches = {
252c4bf1d9316ee Derek J. Clark 2026-04-18  684  			DMI_MATCH(DMI_SYS_VENDOR, "ONE-NETBOOK"),
252c4bf1d9316ee Derek J. Clark 2026-04-18  685  			DMI_MATCH(DMI_PRODUCT_NAME, "ONEXPLAYER G1 i"),
252c4bf1d9316ee Derek J. Clark 2026-04-18  686  		},
252c4bf1d9316ee Derek J. Clark 2026-04-18  687  		.driver_data = &quirk_hybrid_mcu,
252c4bf1d9316ee Derek J. Clark 2026-04-18  688  	},
252c4bf1d9316ee Derek J. Clark 2026-04-18  689  	{},
252c4bf1d9316ee Derek J. Clark 2026-04-18  690  };
252c4bf1d9316ee Derek J. Clark 2026-04-18  691  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
