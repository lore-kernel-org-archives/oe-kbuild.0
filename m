Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064384;
	b=inLvOzrKF/Fp/9MDq/hUwNx2W0fFc9veA6k8f1YVoaam+wGg7YWpFJ/7/BdluEUkmbJb
	 POdfy/yf0mXqMrWorxunKW/1gjwNHpGENDsUbpphEoy38Tag5TDnjXIR3uo/sXsV/lOAA
	 cuRquUt3lsYXhKkrd0DaPDiNyuxSa90IH+jGu3fAPnwla001Jb342rSCbd1t7lIHLy2t0
	 /JhUewQJUMoadirdbyxV4UCLTY00EiDM296a1BtPcCP/MOHWwYURE/HYo5Pimwyr+1opp
	 h1hUrulc4rIncO/TXF325gkF99N0ST9PuGB8TKp5vo1Go5/QccYGGr3437YqQcn8rIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064384;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PlyyuiRxrK46FUoHWuUbQOGv5/ga5x/gwoGsGq+Tl6E=;
	b=dF9cjI9m9erHqbiZmYjUPKaY/gCvXXoZvvbNrnMTWhV5DJMnqRA1I9t9PcEPT3DRklT7
	 0PAWdHkI8A9rUohyid4q3N1aa0vNzoXmQ3ttY0H5m8gbmqiVwi9uGqucp0F9mneiShUd9
	 TNNN3GFCt4OAyv0OZbOaHweRMaGjDug9+pBZnbpiTuT86nkdF0l7VLPb6Uei2tkibO515
	 logTNdJ13gDwFHIyWcdSW0kMbbxlxpz8V37Z+t3/y+mfOqjIrXQglH4KwzYQDP3rlW3TM
	 dlpcuB+TijiNXC7a+wsKkGtfabb8wIfENbGYVrtKGQqq4u20VzAHUYvjW3+Dsmkk7tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ihH1p4bA;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F728606A31A
	for <oe-kbuild@lists.linux.dev>; Wed, 23 Dec 2026 22:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F728606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ihH1p4bA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798064382; x=1829600382;
  h=date:from:to:cc:subject:message-id;
  bh=LHe1srZPJfDe398EQ/1COKFqlQ/oI0impPEa6QvrHlA=;
  b=ihH1p4bAZWsbWwN4K4FyUWL2l5mMc3jSblwnyP9DSFFuuJLmFRdzyXc+
   S/g7fFZpYV8OqcMpqqrmrKnwhrW4tX7U166sblCGf05a2eosngHlLYd2E
   X/aAnFyzU74LIcxZhr4NpgvvSxr60F0nvE2sxKdb/97i6gQrAlD1UmwIJ
   p9GDrDOeW1WBjXuX99vMmjF8FWe+ahTM+uDFuT92iXK4v10AH7z+c6ZZs
   v2tpUfDYj6dLRgsne522grcmooJ7Htly8yVjh/PqSfvQH2vIOr4W3FpkZ
   Cptb92hhTsBJaSGfEnlCymXfXlhVH8arqx6lZIQ+dUP4uAE51tqL73jcX
   g==;
X-CSE-ConnectionGUID: vLQ/dwr5S92bHhgv5eRdPg==
X-CSE-MsgGUID: NUypZvLmQNuCsZdsVpUP+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1090529"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1090529"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:19:42 -0800
X-CSE-ConnectionGUID: fXf+KVM7RmytDQp8NDi2OA==
X-CSE-MsgGUID: /PLILM4KTz2ImyyFs6u9Hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="21107932"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 14:19:41 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgUgM-000000001V9-0UEu;
	Wed, 23 Dec 2026 22:19:38 +0000
Date: Wed, 23 Dec 2026 23:19:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android15-6.6 18/18]
 drivers/base/power/domain.c:428 genpd_dev_pm_set_performance_state() error:
 'genpd' dereferencing possible ERR_PTR()
Message-ID: <20261223231349.Phe0JVRV-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: b0882fabc49919f137b1683af811b7acf4693347 [18/18] UPSTREAM: PM: domains: Implement the ->set_performance_state() callback for genpd
:::::: branch date: 17 hours ago
:::::: commit date: 2 years, 10 months ago
config: arm64-randconfig-2200-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223231349.Phe0JVRV-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261223231349.Phe0JVRV-lkp@intel.com/

New smatch warnings:
drivers/base/power/domain.c:428 genpd_dev_pm_set_performance_state() error: 'genpd' dereferencing possible ERR_PTR()

Old smatch warnings:
drivers/base/power/domain.c:823 genpd_dev_pm_start() error: 'genpd' dereferencing possible ERR_PTR()

vim +/genpd +428 drivers/base/power/domain.c

5937c3ce21228d3 Ulf Hansson 2021-06-03  421  
b0882fabc49919f Ulf Hansson 2023-09-25  422  static int genpd_dev_pm_set_performance_state(struct device *dev,
b0882fabc49919f Ulf Hansson 2023-09-25  423  					      unsigned int state)
b0882fabc49919f Ulf Hansson 2023-09-25  424  {
b0882fabc49919f Ulf Hansson 2023-09-25  425  	struct generic_pm_domain *genpd = dev_to_genpd(dev);
b0882fabc49919f Ulf Hansson 2023-09-25  426  	int ret = 0;
b0882fabc49919f Ulf Hansson 2023-09-25  427  
b0882fabc49919f Ulf Hansson 2023-09-25 @428  	genpd_lock(genpd);
b0882fabc49919f Ulf Hansson 2023-09-25  429  	if (pm_runtime_suspended(dev)) {
b0882fabc49919f Ulf Hansson 2023-09-25  430  		dev_gpd_data(dev)->rpm_pstate = state;
b0882fabc49919f Ulf Hansson 2023-09-25  431  	} else {
b0882fabc49919f Ulf Hansson 2023-09-25  432  		ret = genpd_set_performance_state(dev, state);
b0882fabc49919f Ulf Hansson 2023-09-25  433  		if (!ret)
b0882fabc49919f Ulf Hansson 2023-09-25  434  			dev_gpd_data(dev)->rpm_pstate = 0;
b0882fabc49919f Ulf Hansson 2023-09-25  435  	}
b0882fabc49919f Ulf Hansson 2023-09-25  436  	genpd_unlock(genpd);
b0882fabc49919f Ulf Hansson 2023-09-25  437  
b0882fabc49919f Ulf Hansson 2023-09-25  438  	return ret;
b0882fabc49919f Ulf Hansson 2023-09-25  439  }
b0882fabc49919f Ulf Hansson 2023-09-25  440  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
