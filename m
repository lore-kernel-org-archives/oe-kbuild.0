Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520329;
	b=EOopg7zHkMwJqkr8ai3bOEHCyKjcwRhHrxkl7V6WVPhtlufknMuupgNPvU6U/R34ZZzJ
	 cIRo4316r3sO3/uCJnoy0aB4dC/hePaJurdliuim9mjHftlnvOgVH7ir5Mn/Zb2VYVseu
	 DLZ6TLWZcurq9VIJ+FA4yB7MwvE9dsJJchA/1Ce+vtw2ralEMgSEEYMOw9G/QRKzP8Heu
	 5LGG+4U8uNlMFJj1OF+SeY63t/dzEgQADTPSkqZB/j4eHhRLGYB8OtGdoc3h9XADHbDic
	 w7TzWpkead0/IKzBUjPNLs0DyqxlX1ihAnm2Gb+2vwS862BmQbQY3rBQRCDhJu6AlpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520329;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=k/bqJbFALPFms5dBxi157noRuWUE3NDCofbfdKADxB4=;
	b=suWtaBh3YyZHrFjgvlzKYpekNFMUGC/tqZwcDMHq2SHWsPYFeMYcD7l2YvegEf7MngiK
	 YHHafUjYuMK+P3qnpUn+0QfIpCS/zAUTvLOKRIu1GWMHlHL2JHGb2j0A6U2HQXSygjue+
	 A3H1tl0xdDCvHSZMgAfdvpPcuiwv5ivHK/FOFuEw34yuGnPHmTDzhk4iEvONNpZ7vO9SF
	 /RlJzaYvbZxDss4nZiu6F01l/laQ+UkPu9y64/7/1Ovgsr/9VKJXov5y9CmucZmF5qTj0
	 IQCa9OhcuJlpwF8uSTb6UQC6uDyTkwDDgmu/wztgMZ6BuOb20nlPtylWtYKysuMT2ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ob7qFO5h;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98383606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 04:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98383606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ob7qFO5h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798520329; x=1830056329;
  h=date:from:to:cc:subject:message-id;
  bh=k/bqJbFALPFms5dBxi157noRuWUE3NDCofbfdKADxB4=;
  b=Ob7qFO5h+RyMI3/u4VJoQiYAg9aZEkHRnhJm6GeIQP5wUCeKyBj47H6U
   xjXVBDsrJa58J0efmjHwR1jiKuFnvjRF35inEVFOA9Ob6dGJdij4b4wPB
   /Yj7Et/EUFYy6S9ITDwpovfemG+OdX2C/k9IVTWvzkf5T9mOjJgMJrFJW
   jtmeU6ZBHJ1ZOAewe2LVbg9qwxI3QM+TQpgOC1RygEot8cKSBlcA8oSiL
   Kp3KXHAQRUSmEyBGGuUYh0j3trG88qHbYetdbahaCbltRSB6OTrrvFWuP
   LtZE254eRpYZIwMUnGoIzGz80fbPgJ7nJYJ2vm3olZUf3xfKahrcpU7C2
   Q==;
X-CSE-ConnectionGUID: D1Cn6Vy8TXyl7kz8AQs3cg==
X-CSE-MsgGUID: IvSbkSY/S5+Q4XDI91dKCg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7338346"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7338346"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 20:58:47 -0800
X-CSE-ConnectionGUID: qz3n455nQxihsNDLbdjg6Q==
X-CSE-MsgGUID: l4rCJBItRQyayDjqinY4Ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20068807"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 28 Dec 2026 20:58:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiPIK-0000000044C-1E10;
	Tue, 29 Dec 2026 04:58:44 +0000
Date: Tue, 29 Dec 2026 05:58:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: net/wireless/reg.c:2480:1-20: reg_leave_invalid_chans_wk()
 asserts &wiphy->mtx is held but lacks __must_hold(&wiphy->mtx) or
 __must_hold_shared(&wiphy->mtx); check prototype
Message-ID: <20261229055720.0s3z7il6-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Johannes Berg <johannes.berg@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: f4e72e3758072d7b063e0d8b93419eb915b69c2c wifi: cfg80211: reduce RTNL holding in regulatory enforcement
date:   4 months ago
:::::: branch date: 11 hours ago
:::::: commit date: 4 months ago
config: mips-randconfig-r2107-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229055720.0s3z7il6-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: f4e72e375807 ("wifi: cfg80211: reduce RTNL holding in regulatory enforcement")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229055720.0s3z7il6-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> net/wireless/reg.c:2480:1-20: reg_leave_invalid_chans_wk() asserts &wiphy->mtx is held but lacks __must_hold(&wiphy->mtx) or __must_hold_shared(&wiphy->mtx); check prototype

vim +2480 net/wireless/reg.c

f4e72e3758072d Johannes Berg  2026-09-04  2474  
f4e72e3758072d Johannes Berg  2026-09-04  2475  void reg_leave_invalid_chans_wk(struct wiphy *wiphy, struct wiphy_work *work)
f4e72e3758072d Johannes Berg  2026-09-04  2476  {
f4e72e3758072d Johannes Berg  2026-09-04  2477  	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wiphy);
f4e72e3758072d Johannes Berg  2026-09-04  2478  	struct wireless_dev *wdev;
f4e72e3758072d Johannes Berg  2026-09-04  2479  
f4e72e3758072d Johannes Berg  2026-09-04 @2480  	lockdep_assert_held(&wiphy->mtx);
f4e72e3758072d Johannes Berg  2026-09-04  2481  
f4e72e3758072d Johannes Berg  2026-09-04  2482  	list_for_each_entry(wdev, &rdev->wiphy.wdev_list, list) {
f4e72e3758072d Johannes Berg  2026-09-04  2483  		if (reg_wdev_chan_valid(wiphy, wdev))
f4e72e3758072d Johannes Berg  2026-09-04  2484  			continue;
f4e72e3758072d Johannes Berg  2026-09-04  2485  
f4e72e3758072d Johannes Berg  2026-09-04  2486  		/*
f4e72e3758072d Johannes Berg  2026-09-04  2487  		 * Tearing down NAN needs the RTNL for closing NAN_DATA
f4e72e3758072d Johannes Berg  2026-09-04  2488  		 * interfaces, handle that separately.
f4e72e3758072d Johannes Berg  2026-09-04  2489  		 */
f4e72e3758072d Johannes Berg  2026-09-04  2490  		if (wdev->iftype == NL80211_IFTYPE_NAN)
f4e72e3758072d Johannes Berg  2026-09-04  2491  			schedule_work(&rdev->reg_leave_nan_wk);
f4e72e3758072d Johannes Berg  2026-09-04  2492  		else
f4e72e3758072d Johannes Berg  2026-09-04  2493  			cfg80211_leave_locked(rdev, wdev, -1);
f4e72e3758072d Johannes Berg  2026-09-04  2494  	}
0e8ec738a71ee4 Miri Korenblit 2026-03-18  2495  }
ad932f046fbe98 Arik Nemtsov   2014-11-27  2496  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
