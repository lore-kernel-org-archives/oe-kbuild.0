Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556601;
	b=FTcel/Rr1j/2F7XQcVidwaADXit6v6RL3aZClUbLZfioM73NEiQ8DoLYedX6ShfnSL6j
	 oUqjdQgr+JcCuqs6WWRCGoukCg0BA4McvkEYQ1XOUdMm4PNzWXemeKHzKMZcLhaPxOjAI
	 t1fZ0rubDHXC1R0f5/EyZwtMK0JY9ZCl3wJ/se8lupX7/d9OuuQ2tCFV2R5OQdt5WZIaf
	 DxU7ec8sNYmhbMs2fKTQJCiC1AbLkQobEMl3kyhrkTZCluHcVCtxG1GKvVcsPo7mZDaSB
	 5tDWbIgajc7GeDYSOAyO9dNZGqzj36yxD1eAadNkicANAgxa5gFUSlje8k/rBcd8E4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=K1eLzPNEjwo4wUY3WisnDqR7QQNdaEqzIBP3gDqLbQs=;
	b=WGQM3fMo+pAlpic1ZtyfCB6poecMTzbP7WKZTQZatF2uTR51s4TQIBhqQR9uGmM+/i8M
	 zyXeh9mBewoguKudeRNjI6zbAenOtABd/+pg+o2yep8ZNS34HqAY3zPyXVviv0QehHTj3
	 FsINCpXd4rb6NZ1NfJ8EhVMGwW/9fG1oMsS4o7/gXdynSwmBzBSKsR4+Gw+MhyzplQm8I
	 XdZRD3gM7RYUnmc2+BBBw19vhpg8u08RcTyY0HMEAtMCaDVI3y1AuOxLwkDFGFYqjQG1G
	 LfEL1Tht9x3rthAvTjYO2oKurl3pRlWzfBVzh7hvRyAlYm0oCVKAHDf2XnBarEKo3Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gRwETXgB;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9472606A335
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9472606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gRwETXgB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556601; x=1828092601;
  h=date:from:to:cc:subject:message-id;
  bh=K1eLzPNEjwo4wUY3WisnDqR7QQNdaEqzIBP3gDqLbQs=;
  b=gRwETXgB8yqX76jmsUeS3tmnX/G3dSfNk5+OfAI65QUR1qf4/Jr/Tl2k
   fHNLfk0GpOkOM5grF/nZbTltfX2XkZ2a8Ax/yWvbjrN8i/3RtWRiplgu5
   AlK2vxzZ2IBA/iG9hcR15QoENeW68zr1DBCkvGiCikoeJ9RL3/VKHfMmw
   MkZX3oOOcJHGbIDTM+Wn51fLrKmDtoWnU72Q9yF7H0rUHND0luP0wr4tu
   qAi0o66VWkAB235Ct7jGjguDkS4vzacOgIp77wc+Z150OUpArdikJXi82
   KZdEHpUaoc9pJ+Qu31KfFcE4ZHaBVtOEoGqhksfwHKlxzoLX5qSitLwaE
   w==;
X-CSE-ConnectionGUID: 8XqYgAdGQ+qXS2cgZRBZxA==
X-CSE-MsgGUID: a4usRVqLSCuXQixGW/sAdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455598"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455598"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: HOUnTN0vSnCSG4j/r9PAcA==
X-CSE-MsgGUID: SNO3K/deS5Sj5dAtf0lSUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693646"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yx-23fJ;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [legion:dynfont 4/7] drivers/tty/vt/dynfont.c:543
 firmware_store() warn: 'fw' from request_firmware() not released on lines:
 541.
Message-ID: <20261205162905.SqV4F0oO-lkp@intel.com>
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
TO: Alexey Gladkov <legion@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/legion/linux.git dynfont
head:   040961707bdb26d0fdcbe118beb6ac621351e9ff
commit: de1634f4e9a1f9bc1d09b51f7a60292c414ef176 [4/7] vt: add experimental dynfont dynamic console font driver
:::::: branch date: 3 hours ago
:::::: commit date: 3 hours ago
config: hexagon-randconfig-2200-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205162905.SqV4F0oO-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261205162905.SqV4F0oO-lkp@intel.com/

smatch warnings:
drivers/tty/vt/dynfont.c:543 firmware_store() warn: 'fw' from request_firmware() not released on lines: 541.

vim +/fw +543 drivers/tty/vt/dynfont.c

de1634f4e9a1f9 Alexey Gladkov 2026-12-04  510  
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  511  static ssize_t firmware_store(struct device *dev, struct device_attribute *attr,
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  512  			      const char *buf, size_t count)
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  513  {
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  514  	const struct firmware *fw;
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  515  	char name[sizeof(dynfont_loaded_name)];
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  516  	char *trimmed;
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  517  	int ret;
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  518  
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  519  	if (count >= sizeof(name))
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  520  		return -EINVAL;
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  521  
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  522  	memcpy(name, buf, count);
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  523  	name[count] = '\0';
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  524  	trimmed = strim(name);
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  525  
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  526  	if (!trimmed[0] || !strcmp(trimmed, "none")) {
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  527  		guard(mutex)(&dynfont_mutex);
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  528  		dynfont_unload_locked(true);
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  529  		pr_info("unloaded firmware, restored default console fonts\n");
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  530  		return count;
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  531  	}
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  532  
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  533  	ret = request_firmware(&fw, trimmed, dev);
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  534  	if (ret) {
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  535  		pr_err("failed to load firmware '%s': %d\n", trimmed, ret);
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  536  		return ret;
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  537  	}
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  538  
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  539  	ret = dynfont_apply_firmware(fw, trimmed);
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  540  	if (ret)
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  541  		return ret;
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  542  
de1634f4e9a1f9 Alexey Gladkov 2026-12-04 @543  	return count;
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  544  }
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  545  static DEVICE_ATTR_RW(firmware);
de1634f4e9a1f9 Alexey Gladkov 2026-12-04  546  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
