Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707876;
	b=PARwkcCnujlsBP8M007IlmgSlsMeFPBea/fx1Los6SbbrnUs1hl+7LR8BmVKEr0Z/Svk
	 LReolugK+N8ohKFxrtD0DMhDH4zJkSAv+mxGb3JtPFbo4dmO2F0V1myQXgQ9v69CtrAMv
	 N49WSo8vNlFj0LfzM4Wi9A0O6VfuCbZnr5E2fhI1rpUsaO1XH2kfPk3eOJMLyWTtVMgZG
	 lZY8ah68bSggUu5Z58g/R7jhBleWIqcsEfVfap90dwXOx0jzX3lDe2xsPJnFC4jHcPNx/
	 dohn8jHeIwKCO2+mKtv1u9JTk5uvjY7WSECAiq6wCSJkpxItwYgAOS155uwD6+FeQgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707876;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=w36GyqvnxlVvT/neTC5wU7SwK6fB7+3gqda4eT3fbPE=;
	b=B/S2r0SepYp2eif+AqXhbR1HJjqyu1GL+IN0fC1/NFq9FuVov7bi/gMV5KVy9A+OZ3e6
	 iAkjvFGYQBuElitkBHPXDV43fpxeL0SQ0YQFo5tVSxnD8fbmcrC7GFEQwWZe2yRIdYs9g
	 a1S+PS+jr7156t7gTONY5kP6xB4YY+Vh/Mx+yP/PgmO4tvxG5c/rojai8K44LtCWAk1bd
	 yA3vFnW0vzGgxK9nMUpFL8DExo12bRrSoYcYo4Xykb/2t+42U7JPDT9f/9qL8eDnnqUHK
	 i+WTVXE1zHIGMGcjIJZdDbLph8zjImNknoZshVmNMLl/Jg8M7OO3ZHb1hw3GRIO4GkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iEhSAeWE;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F45606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 05:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iEhSAeWE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796707875; x=1828243875;
  h=date:from:to:cc:subject:message-id;
  bh=w36GyqvnxlVvT/neTC5wU7SwK6fB7+3gqda4eT3fbPE=;
  b=iEhSAeWECjBPIoHgpEX6D6nBTmOJ4cp40WEKVLDe++iaBSsIC8EMAk/n
   YvRPWbOxJN7u3sefn2ppHA1gr0RVm9l7qpuxA1eDYtig5YNhdnVDtVoei
   Gt0VeCshZ3cBFfw7YkrbpSeR5xRL91TEeg1jiTskI27QHmLbGyjLB5A8s
   JVnVTqJdVvNnEvcJQ6vtOMwA+vOBfLcshzVMNTf3UCHunggC429G59vJK
   6m2xiJJbtsXt7gTf2cEXIL+zl3mfJSq3iK8Y2EvSH6L4jZaaUNfruCeO3
   RFy6jZkmUIXvjcgBJBgc4f/b5JUDUuTPSVe8YJ2ELZV3nZVjjVXGQqBCu
   Q==;
X-CSE-ConnectionGUID: 1zDBANSlR+SMiJG+a6yEyA==
X-CSE-MsgGUID: Y2EXvNmbTYeJEWjT9AeCUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5619740"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5619740"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 21:31:13 -0800
X-CSE-ConnectionGUID: mjwP3pQ8SKiXgdBBHsm12A==
X-CSE-MsgGUID: e6HMYrGGRdKPxnJNzM4zgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15481628"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 07 Dec 2026 21:31:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xannB-000000005nF-2wA7;
	Tue, 08 Dec 2026 05:31:09 +0000
Date: Tue, 08 Dec 2026 06:30:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: sound/soc/sof/amd/acp_asp_mailbox.c:399
 acp7x_load_firmware_carveout() error: we previously assumed 'sdev->basefw.fw'
 could be null (see line 386)
Message-ID: <20261208062618.Kpzdzjxf-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   36727e33dc6a7655d52370afb22696a0b418d70c
commit: cec3598305a6df306fc4eb0c49a72e0f9949c06f ASoC: SOF: amd: add ASP carveout firmware loading for ACP7.B/7.F
date:   8 weeks ago
:::::: branch date: 9 hours ago
:::::: commit date: 8 weeks ago
config: i386-randconfig-2200-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208062618.Kpzdzjxf-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cec3598305a6 ("ASoC: SOF: amd: add ASP carveout firmware loading for ACP7.B/7.F")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261208062618.Kpzdzjxf-lkp@intel.com/

smatch warnings:
sound/soc/sof/amd/acp_asp_mailbox.c:399 acp7x_load_firmware_carveout() error: we previously assumed 'sdev->basefw.fw' could be null (see line 386)

vim +399 sound/soc/sof/amd/acp_asp_mailbox.c

cec3598305a6df Vijendar Mukunda 2026-10-13  338  
cec3598305a6df Vijendar Mukunda 2026-10-13  339  int acp7x_load_firmware_carveout(struct snd_sof_dev *sdev)
cec3598305a6df Vijendar Mukunda 2026-10-13  340  {
cec3598305a6df Vijendar Mukunda 2026-10-13  341  	struct snd_sof_pdata *plat_data = sdev->pdata;
cec3598305a6df Vijendar Mukunda 2026-10-13  342  	struct acp_dev_data *adata = plat_data->hw_pdata;
cec3598305a6df Vijendar Mukunda 2026-10-13  343  	struct asp_validate_image_payload *vi_payload;
cec3598305a6df Vijendar Mukunda 2026-10-13  344  	const char *fw_filename;
cec3598305a6df Vijendar Mukunda 2026-10-13  345  	struct page *fw_page;
cec3598305a6df Vijendar Mukunda 2026-10-13  346  	phys_addr_t vi_phys;
cec3598305a6df Vijendar Mukunda 2026-10-13  347  	u64 dest;
cec3598305a6df Vijendar Mukunda 2026-10-13  348  	u32 page_count, dma_size;
cec3598305a6df Vijendar Mukunda 2026-10-13  349  	u32 size_fw_signed;
cec3598305a6df Vijendar Mukunda 2026-10-13  350  	unsigned int order;
cec3598305a6df Vijendar Mukunda 2026-10-13  351  	int ret;
cec3598305a6df Vijendar Mukunda 2026-10-13  352  
cec3598305a6df Vijendar Mukunda 2026-10-13  353  	/*
cec3598305a6df Vijendar Mukunda 2026-10-13  354  	 * Carveout query was already done in amd_sof_acp7x_probe() via
cec3598305a6df Vijendar Mukunda 2026-10-13  355  	 * acp7x_query_asp_carveout(). If ASP did not return a valid carveout
cec3598305a6df Vijendar Mukunda 2026-10-13  356  	 * address, fail immediately - no fallback to legacy path.
cec3598305a6df Vijendar Mukunda 2026-10-13  357  	 */
cec3598305a6df Vijendar Mukunda 2026-10-13  358  
cec3598305a6df Vijendar Mukunda 2026-10-13  359  	/* Program PTEs for the entire carveout region before any DMA into it.
cec3598305a6df Vijendar Mukunda 2026-10-13  360  	 * acp_init() in resume clears the scratch SRAM so PTEs must be reprogrammed
cec3598305a6df Vijendar Mukunda 2026-10-13  361  	 * on every boot including D3->D0 resume.
cec3598305a6df Vijendar Mukunda 2026-10-13  362  	 */
cec3598305a6df Vijendar Mukunda 2026-10-13  363  	ret = acp7x_configure_carveout_pte(sdev);
cec3598305a6df Vijendar Mukunda 2026-10-13  364  	if (ret)
cec3598305a6df Vijendar Mukunda 2026-10-13  365  		return ret;
cec3598305a6df Vijendar Mukunda 2026-10-13  366  
cec3598305a6df Vijendar Mukunda 2026-10-13  367  	/*
cec3598305a6df Vijendar Mukunda 2026-10-13  368  	 * On D3->D0 resume the raw binary is already in the carveout region
cec3598305a6df Vijendar Mukunda 2026-10-13  369  	 * (placed by ASP during the previous VALIDATE_IMAGE call). Skip the
cec3598305a6df Vijendar Mukunda 2026-10-13  370  	 * filesystem load and VALIDATE_IMAGE - go directly to the data binary
cec3598305a6df Vijendar Mukunda 2026-10-13  371  	 * path. acp_dsp_pre_fw_run() will SHA-DMA from the preserved carveout
cec3598305a6df Vijendar Mukunda 2026-10-13  372  	 * address into DSP IRAM.
cec3598305a6df Vijendar Mukunda 2026-10-13  373  	 *
cec3598305a6df Vijendar Mukunda 2026-10-13  374  	 * On first boot fw_code_carveout_addr is 0 so the condition below is
cec3598305a6df Vijendar Mukunda 2026-10-13  375  	 * false and the full firmware load path executes.
cec3598305a6df Vijendar Mukunda 2026-10-13  376  	 */
cec3598305a6df Vijendar Mukunda 2026-10-13  377  	if (adata->fw_code_carveout_addr)
cec3598305a6df Vijendar Mukunda 2026-10-13  378  		goto load_data_binary;
cec3598305a6df Vijendar Mukunda 2026-10-13  379  
cec3598305a6df Vijendar Mukunda 2026-10-13  380  	fw_filename = kasprintf(GFP_KERNEL, "%s/%s",
cec3598305a6df Vijendar Mukunda 2026-10-13  381  				plat_data->fw_filename_prefix, adata->fw_code_bin);
cec3598305a6df Vijendar Mukunda 2026-10-13  382  	if (!fw_filename)
cec3598305a6df Vijendar Mukunda 2026-10-13  383  		return -ENOMEM;
cec3598305a6df Vijendar Mukunda 2026-10-13  384  
cec3598305a6df Vijendar Mukunda 2026-10-13  385  	/* Release any previously loaded firmware before requesting again */
cec3598305a6df Vijendar Mukunda 2026-10-13 @386  	if (sdev->basefw.fw) {
cec3598305a6df Vijendar Mukunda 2026-10-13  387  		release_firmware(sdev->basefw.fw);
cec3598305a6df Vijendar Mukunda 2026-10-13  388  		sdev->basefw.fw = NULL;
cec3598305a6df Vijendar Mukunda 2026-10-13  389  	}
cec3598305a6df Vijendar Mukunda 2026-10-13  390  
cec3598305a6df Vijendar Mukunda 2026-10-13  391  	ret = request_firmware(&sdev->basefw.fw, fw_filename, sdev->dev);
cec3598305a6df Vijendar Mukunda 2026-10-13  392  	kfree(fw_filename);
cec3598305a6df Vijendar Mukunda 2026-10-13  393  	if (ret < 0) {
cec3598305a6df Vijendar Mukunda 2026-10-13  394  		dev_err(sdev->dev, "request_firmware %s failed: %d\n",
cec3598305a6df Vijendar Mukunda 2026-10-13  395  			adata->fw_code_bin, ret);
cec3598305a6df Vijendar Mukunda 2026-10-13  396  		return ret;
cec3598305a6df Vijendar Mukunda 2026-10-13  397  	}
cec3598305a6df Vijendar Mukunda 2026-10-13  398  
cec3598305a6df Vijendar Mukunda 2026-10-13 @399  	page_count = PAGE_ALIGN(sdev->basefw.fw->size) >> PAGE_SHIFT;

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
