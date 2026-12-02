Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176833;
	b=tDi8KIxAZN6Iaj5uPrpHyNLJ7HJROTq2BgNeu6u7ldCUFnv92dCbucAPXv4R0UHkV3/d
	 QFp/Xd2BtrflzBjx8DB71Sad5PomTPOtOcEbzUKVETy1EMXu30yKLIK2YzfffyXsURXS/
	 t4zC+G18wJpSfmEUxTM0sv1XNpFm/iaKGh2E/+NI+GLup+gudeqtCqAfv41cCcRnSbJZv
	 IQNuq+EFB5c7/zab4loCUSt73La18OGkcDKJTnFAnEQqZfq7YCAs/kvl/oxHAzOxttlnp
	 qWohn/yBfqajbFUobkjV4SP98lwggUZae1/eQOGC7bQxASi75zF7VaTWy40GK1LE4+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176833;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=njW9uiv2WPWOtzFhIHMqJoHnQdwnbH99riBQqkEXVss=;
	b=LJJCTaanpg7Vb4Gn2sXRCG/ZbaA4sVaL3zjnD9lM6bv/hD3KWLkTsTcUmq0KIdDwx4LL
	 EH/MfeQtWYI9wW2FHNK2tvwxVrGw1oE8sGMaDnCNyBlg8Nx2Bsxm50Std0zXy3MTrMOrA
	 CcyLwfJnffxJAmNIEG2nV6LINguCfofC1K6/lSCFWmp4zw5/GWl55vOYzquFp7ah1GqBC
	 nRJ+k5b2cpX68pnorIKodhU3g9yhyEf5KBmjHYiznul9rvfeq+TnImVThf2eb8B6R1lp/
	 hX2jQlFAWGymW+4uOI8WQDZ8UZp7RvXrq+qocl0hz4G9ivNc5NG7g78H3zIEumTNUGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HXJvfM8f;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAF1606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 02:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HXJvfM8f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796176832; x=1827712832;
  h=date:from:to:cc:subject:message-id;
  bh=njW9uiv2WPWOtzFhIHMqJoHnQdwnbH99riBQqkEXVss=;
  b=HXJvfM8fE6u9fqmLNx5gVFIhHGNOIB1xCZu7xy8vjxde11aeff/ZTSoO
   54eC3LRc+CxaV956UwhjLgsq1tEvUlSGSg9utdl4yfjoBXqb1bzBoyOnK
   XcxsEEAeNR6jsENeHTDyYqiSgS81y+19KCw/+YKwN5QKwhou1eiQaQ6JG
   Wb7X/Hj1TKkDidX/W8qHk5Ntu209t3YuRPzqJwtLGrDlmaBDua+w5d/ns
   E/bORy5riEtsbT7vn83pNXzdTo547y0ThBYic1/F7By/KG7oLpOejLWrE
   +e2TmommWwwgC0q2qKLDT3vCGD+4PRyT+XRzNBFL6fxMaHTdZGJwhqaJl
   A==;
X-CSE-ConnectionGUID: 1DrTJvC1RISLUloiPesZIQ==
X-CSE-MsgGUID: aU9fJg92TO+vLrORjpkGNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5087713"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5087713"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:00:31 -0800
X-CSE-ConnectionGUID: xpaVbhn0SzWg+Fe+XdpLKg==
X-CSE-MsgGUID: OB33yP0gSSeI+CYK9z+4zQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13386712"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 01 Dec 2026 18:00:31 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYZe0-000000002de-1hfR;
	Wed, 02 Dec 2026 02:00:28 +0000
Date: Wed, 02 Dec 2026 03:00:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hid/hid-steelseries.c:559:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261202025119.0F8KSPVb-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/hid/hid-steelseries.c:559:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: David Glushkov <david.glushkov@sntiq.com>
CC: Jiri Kosina <jikos@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 2346d6997b70dae1f8302fd029aa422e28112eaa HID: steelseries: Add MSI Raider A18 HX A9WJG RGB support
date:   5 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 5 months ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202025119.0F8KSPVb-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202025119.0F8KSPVb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2346d6997b70 ("HID: steelseries: Add MSI Raider A18 HX A9WJG RGB support")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202025119.0F8KSPVb-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hid/hid-steelseries.c:559:9: sparse: warning: Initializer entry defined twice
   drivers/hid/hid-steelseries.c:566:9: sparse:   also defined here

vim +559 drivers/hid/hid-steelseries.c

6596be621703192 Christian Mayer 2025-01-12  557  
2346d6997b70dae David Glushkov  2026-06-05  558  static const struct dmi_system_id steelseries_msi_rgb_dmi_table[] = {
2346d6997b70dae David Glushkov  2026-06-05 @559  	{
2346d6997b70dae David Glushkov  2026-06-05  560  		.matches = {
2346d6997b70dae David Glushkov  2026-06-05  561  			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
2346d6997b70dae David Glushkov  2026-06-05  562  			DMI_MATCH(DMI_PRODUCT_NAME, "Raider A18 HX A9WJG"),
2346d6997b70dae David Glushkov  2026-06-05  563  			DMI_MATCH(DMI_BOARD_NAME, "MS-182L"),
2346d6997b70dae David Glushkov  2026-06-05  564  		},
2346d6997b70dae David Glushkov  2026-06-05  565  	},
2346d6997b70dae David Glushkov  2026-06-05  566  	{ }
2346d6997b70dae David Glushkov  2026-06-05  567  };
2346d6997b70dae David Glushkov  2026-06-05  568  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
