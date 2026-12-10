Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875520;
	b=ZnXvbHbE32kGuTibEKEKnIHnEmP7dAmeFV81syPJ9BHJbGP23Ou4x5eodNLiYQNDaAgt
	 Dokl9tEl0fj+F7KX5SMNW4cy/Eu2GCz8YG4raHPrACFwjHCVxDP0EDmOm+VpDvrdTGIYU
	 PFB1Gj2JiuyL7KN7Yxdemv8WSctvqFl4KY7JVVJRUzAx2pV7BgTNy0okoF+z+A1zJdUXI
	 lL/MRMZtEMaV5DbEgJCPZnoS69idTMJZUd8H8I9CllqCg22d98FWGwRHYgzBZCni31zYq
	 iV3+A0pua+shHlD/6ErAXFZ6jwzyM02vWRBnk7noyKsToepd3cgnRPpVCp46HatQgWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tmtJ9m7qem3wgNrGzgnseBdtU7WvGPYlcHwYeTlrlsQ=;
	b=XcRPOO6LQs9V3PV8Nc6BHX4ZS3dcB54FrHOY8i1plsaMvlbm4c6QoHfS85aXkwdMZpkK
	 IxfHSXsFO7GBk7ZGt3QXuYYCP0C20N6AItgQNmiHRV1f8dyXvFURmpk6UsC/IEzorkBqy
	 r9xt0FdV+/figPdV2aDlCDFZtpvO9ARtAwiKiN+FEHl5oITc5nb61og46IMworM4O6Fn9
	 91nHAwZa6NthBmt9H5j72DOtTKCJdlseyWVZgzdn87sLpxWp05F8gPLkSaZxwMkg+Vr4l
	 vEvDN6DRWjzAit5DmhLNBRha4f7ST7oZ5Y0aRlX84tUQwNMZQB5lFX8mTGi61OVGbPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ipI2VMY7;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07F0606A31D
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 04:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ipI2VMY7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796875520; x=1828411520;
  h=date:from:to:cc:subject:message-id;
  bh=bzI3uALk3nhQ/B8ZsiN/LoAdD8CuBL0PJNUK9X2Rw0g=;
  b=ipI2VMY78Pd17FPt394dBzxI/GWboG6SdWKGNitdSiZGdqx85SjXPcV8
   y3qwX9Y0f7O3MZkV8tm7oQPwJPqFA9TDGZhEDVCFD4tjMoCpB1iH59iTB
   E3xOTx1kI8fgowaMbr+qE9rAE4Wqz9XArqzdmaiRa//MNwL32gwMRqb+m
   0sADQ6fvAVTrtAmdue8SWnajPVq05ad18p0jg13/j+dGw9gOeyMODGsJ/
   3YDwjZc7CIXipzBFoOb+X86YEVvlEFsMQ3w9dS60MWsni/7QsU0Qf5aLz
   Wog/VV315Th6Wfw6/OqQKmiL//5iWwY+QHr2XHDBkoE39L17tYDhzqUic
   Q==;
X-CSE-ConnectionGUID: rMw4ZvTEQbuRZsnjJpL9bQ==
X-CSE-MsgGUID: nkO6WdtGQqiBR7xaKbRs/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="90533"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="90533"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:05:20 -0800
X-CSE-ConnectionGUID: ksJ7oXC7SE6LaS0AbLCXxQ==
X-CSE-MsgGUID: /AFLWLJcRuqSklXdy8I1ZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="6971331"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 09 Dec 2026 20:05:18 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbVP9-000000001RX-3Ivv;
	Thu, 10 Dec 2026 04:05:15 +0000
Date: Thu, 10 Dec 2026 05:04:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [broonie-ci:asoc-7.5 369/409] sound/soc/fsl/fsl_easrc.c:1945
 fsl_easrc_get_firmware() error: we previously assumed 'easrc_priv->fw' could
 be null (see line 1936)
Message-ID: <20261210050330.ceag4fSB-lkp@intel.com>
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
TO: Shengjiu Wang <shengjiu.wang@nxp.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/ci.git asoc-7.5
head:   0c5408aee439f4037bd317ccefff1962f1e5f9b6
commit: 47a98dada1b7d6be61d079bca402e98cb6d1e3d8 [369/409] ASoC: fsl_easrc: retain and release the firmware image
:::::: branch date: 4 hours ago
:::::: commit date: 10 hours ago
config: s390-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210050330.ceag4fSB-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261210050330.ceag4fSB-lkp@intel.com/

smatch warnings:
sound/soc/fsl/fsl_easrc.c:1945 fsl_easrc_get_firmware() error: we previously assumed 'easrc_priv->fw' could be null (see line 1936)

vim +1945 sound/soc/fsl/fsl_easrc.c

47a98dada1b7d6be Shengjiu Wang 2026-12-09  1923  
955ac624058f9117 Shengjiu Wang 2020-04-16  1924  static int fsl_easrc_get_firmware(struct fsl_asrc *easrc)
955ac624058f9117 Shengjiu Wang 2020-04-16  1925  {
955ac624058f9117 Shengjiu Wang 2020-04-16  1926  	struct fsl_easrc_priv *easrc_priv;
955ac624058f9117 Shengjiu Wang 2020-04-16  1927  	const struct firmware **fw_p;
955ac624058f9117 Shengjiu Wang 2020-04-16  1928  	u32 pnum, inum, offset;
955ac624058f9117 Shengjiu Wang 2020-04-16  1929  	const u8 *data;
955ac624058f9117 Shengjiu Wang 2020-04-16  1930  	int ret;
955ac624058f9117 Shengjiu Wang 2020-04-16  1931  
955ac624058f9117 Shengjiu Wang 2020-04-16  1932  	if (!easrc)
955ac624058f9117 Shengjiu Wang 2020-04-16  1933  		return -EINVAL;
955ac624058f9117 Shengjiu Wang 2020-04-16  1934  
955ac624058f9117 Shengjiu Wang 2020-04-16  1935  	easrc_priv = easrc->private;
47a98dada1b7d6be Shengjiu Wang 2026-12-09 @1936  	if (easrc_priv->fw)
47a98dada1b7d6be Shengjiu Wang 2026-12-09  1937  		return 0;
47a98dada1b7d6be Shengjiu Wang 2026-12-09  1938  
955ac624058f9117 Shengjiu Wang 2020-04-16  1939  	fw_p = &easrc_priv->fw;
955ac624058f9117 Shengjiu Wang 2020-04-16  1940  
955ac624058f9117 Shengjiu Wang 2020-04-16  1941  	ret = request_firmware(fw_p, easrc_priv->fw_name, &easrc->pdev->dev);
955ac624058f9117 Shengjiu Wang 2020-04-16  1942  	if (ret)
955ac624058f9117 Shengjiu Wang 2020-04-16  1943  		return ret;
955ac624058f9117 Shengjiu Wang 2020-04-16  1944  
955ac624058f9117 Shengjiu Wang 2020-04-16 @1945  	data = easrc_priv->fw->data;
955ac624058f9117 Shengjiu Wang 2020-04-16  1946  
955ac624058f9117 Shengjiu Wang 2020-04-16  1947  	easrc_priv->firmware_hdr = (struct asrc_firmware_hdr *)data;
955ac624058f9117 Shengjiu Wang 2020-04-16  1948  	pnum = easrc_priv->firmware_hdr->prefil_scen;
955ac624058f9117 Shengjiu Wang 2020-04-16  1949  	inum = easrc_priv->firmware_hdr->interp_scen;
955ac624058f9117 Shengjiu Wang 2020-04-16  1950  
955ac624058f9117 Shengjiu Wang 2020-04-16  1951  	if (inum) {
955ac624058f9117 Shengjiu Wang 2020-04-16  1952  		offset = sizeof(struct asrc_firmware_hdr);
955ac624058f9117 Shengjiu Wang 2020-04-16  1953  		easrc_priv->interp = (struct interp_params *)(data + offset);
955ac624058f9117 Shengjiu Wang 2020-04-16  1954  	}
955ac624058f9117 Shengjiu Wang 2020-04-16  1955  
955ac624058f9117 Shengjiu Wang 2020-04-16  1956  	if (pnum) {
955ac624058f9117 Shengjiu Wang 2020-04-16  1957  		offset = sizeof(struct asrc_firmware_hdr) +
955ac624058f9117 Shengjiu Wang 2020-04-16  1958  				inum * sizeof(struct interp_params);
955ac624058f9117 Shengjiu Wang 2020-04-16  1959  		easrc_priv->prefil = (struct prefil_params *)(data + offset);
955ac624058f9117 Shengjiu Wang 2020-04-16  1960  	}
955ac624058f9117 Shengjiu Wang 2020-04-16  1961  

:::::: The code at line 1945 was first introduced by commit
:::::: 955ac624058f91172b3b8820280556e699e1e0ff ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers

:::::: TO: Shengjiu Wang <shengjiu.wang@nxp.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
