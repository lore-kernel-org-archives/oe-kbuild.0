Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231900;
	b=bMFCWh3HXAo1/XZt8mXa714q+m6L7faAwio0ebf0vOuQvWXS24Vu+8sHDoFO7DbjjUf6
	 ppD8Ctj8S+za99F4JXkdk6xo8iaG45NOnI4sPQPOsoFjtTl67PWT9kPObdSuLPF7anO5p
	 5/dMUt2qLtGAP4NqdcQkybRzo3ttfr3OxILpMn8H34mi3DaKlHKCJhMH+kpEuU8FagAUp
	 Ozh3dMv3RiS7G/qFj/JJJL7n3YPcARblgwd4nm0o8wY9O7hLMB1LlGX5PLsxTTecAPyhv
	 v/DWi+GIVlezF1TE6zPJ3Pq41bA9w8a2PoZs21NGT/MTizP1kKD1hRor8lDU0Qn1ybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231900;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vDaVWSW8G4RN9v+3Vh0AjZIYKQPdExx77JiFrtgO+Q8=;
	b=C7Lrft0+vxNYDAZQ9DfXVYcJAcVJXBtGq2q+1S1UrDCfuDeRhsxZhBlp/h1/gI1/rwui
	 SBCQdTg2dX8bNcM6h1GN5w0wxaH9gPxETkCir0igJ/L97w0S7r+bnW7UdHxsKs/PmPSBO
	 3+xK2GJMaGclHUzksxa/h5+trTDJGT7wi3/ofsMMXkZ0WVo6NaUTqqhO/EXVJ6RcXk27y
	 5LncsBDZlXonamvpuYSLU+KIKNtqMtc7WXvxlc6FYarfDIveIyQqLpagdrb0nOXlfzPJx
	 k6ZER4Du3qgIhWdukg36YNYXRijEgTjLsoTlR+aoUi7kru6cx7wKhaJD0BHZe92V/oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="lTM/tnqz";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2004A606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 17:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2004A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lTM/tnqz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796231900; x=1827767900;
  h=date:from:to:cc:subject:message-id;
  bh=vDaVWSW8G4RN9v+3Vh0AjZIYKQPdExx77JiFrtgO+Q8=;
  b=lTM/tnqzPvyW9k174MRPPhggLRn56lSmMDkf1vqUI/rd05SX243LgFnl
   5R0f+DpwYSzT5i84+He+Dvo8L1ph8okquAxab6fZAUscWqOEm+sC9cW7T
   AC0RpiDpRJV8senBR8OICAap8AXs0oP6MtoUk1p2ZXQN8JL78KmP4q1LM
   IiErTfpHr1fQGBCQR3zuIFWubLWVUAnaDJkBXU1A1wtAX2y7OThfsrBFC
   0KwlYz5A9F76l7Agt7lND2bxp5FvBgGBmBBIeH1sr0/fs1kzKLooX34+5
   gUxG1xjzQGPE5GlG0VGkt5D9Qsx08HXv0r1oxFAtFO/GGQfGhlxNFpcfe
   g==;
X-CSE-ConnectionGUID: XCV2s2xgTQ6ewWaw/pGX0A==
X-CSE-MsgGUID: rhIo1BFxQT+7eOtSQ5LihQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5129581"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5129581"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 09:18:19 -0800
X-CSE-ConnectionGUID: unpyv5a6TzSfYxLcYNOwRw==
X-CSE-MsgGUID: /zOcQ4OsRZGZSUOHxpodLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15547921"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 02 Dec 2026 09:18:18 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYnyB-0000000036U-3i1b;
	Wed, 02 Dec 2026 17:18:15 +0000
Date: Wed, 02 Dec 2026 18:18:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android15-6.6 2/2]
 drivers/ufs/core/ufshcd.c:5399 ufshcd_uic_cmd_compl() error: we previously
 assumed 'cmd' could be null (see line 5389)
Message-ID: <20261202180943.L851oR7y-lkp@intel.com>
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
head:   ae01bac6d1d443381b039cd00c15a94501dd6c94
commit: 4c0eff913df7b0583209fdaff1b33ff8c913dbaa [2/2] FROMLIST: scsi: ufs: core: Make ufshcd_uic_cmd_compl() easier to read
:::::: branch date: 14 hours ago
:::::: commit date: 2 years, 3 months ago
config: x86_64-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202180943.L851oR7y-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261202180943.L851oR7y-lkp@intel.com/

New smatch warnings:
drivers/ufs/core/ufshcd.c:5399 ufshcd_uic_cmd_compl() error: we previously assumed 'cmd' could be null (see line 5389)

Old smatch warnings:
drivers/ufs/core/ufshcd.c:9203 ufshcd_setup_clocks() warn: 'clki->clk' from clk_prepare_enable() not released on lines: 9183.

vim +/cmd +5399 drivers/ufs/core/ufshcd.c

a45f937110fa6b drivers/scsi/ufs/ufshcd.c Can Guo               2021-05-24  5369  
6ccf44fe4cd7c4 drivers/scsi/ufs/ufshcd.c Seungwon Jeon         2013-06-26  5370  /**
6ccf44fe4cd7c4 drivers/scsi/ufs/ufshcd.c Seungwon Jeon         2013-06-26  5371   * ufshcd_uic_cmd_compl - handle completion of uic command
6ccf44fe4cd7c4 drivers/scsi/ufs/ufshcd.c Seungwon Jeon         2013-06-26  5372   * @hba: per adapter instance
53b3d9c3fdda94 drivers/scsi/ufs/ufshcd.c Seungwon Jeon         2013-08-31  5373   * @intr_status: interrupt status generated by the controller
9333d77573485c drivers/scsi/ufs/ufshcd.c Venkat Gopalakrishnan 2019-11-14  5374   *
3a17fefe0f1960 drivers/ufs/core/ufshcd.c Bart Van Assche       2023-07-27  5375   * Return:
9333d77573485c drivers/scsi/ufs/ufshcd.c Venkat Gopalakrishnan 2019-11-14  5376   *  IRQ_HANDLED - If interrupt is valid
9333d77573485c drivers/scsi/ufs/ufshcd.c Venkat Gopalakrishnan 2019-11-14  5377   *  IRQ_NONE    - If invalid interrupt
6ccf44fe4cd7c4 drivers/scsi/ufs/ufshcd.c Seungwon Jeon         2013-06-26  5378   */
9333d77573485c drivers/scsi/ufs/ufshcd.c Venkat Gopalakrishnan 2019-11-14  5379  static irqreturn_t ufshcd_uic_cmd_compl(struct ufs_hba *hba, u32 intr_status)
6ccf44fe4cd7c4 drivers/scsi/ufs/ufshcd.c Seungwon Jeon         2013-06-26  5380  {
9333d77573485c drivers/scsi/ufs/ufshcd.c Venkat Gopalakrishnan 2019-11-14  5381  	irqreturn_t retval = IRQ_NONE;
4c0eff913df7b0 drivers/ufs/core/ufshcd.c Bart Van Assche       2024-08-21  5382  	struct uic_command *cmd;
9333d77573485c drivers/scsi/ufs/ufshcd.c Venkat Gopalakrishnan 2019-11-14  5383  
a45f937110fa6b drivers/scsi/ufs/ufshcd.c Can Guo               2021-05-24  5384  	spin_lock(hba->host->host_lock);
4c0eff913df7b0 drivers/ufs/core/ufshcd.c Bart Van Assche       2024-08-21  5385  	cmd = hba->active_uic_cmd;
a45f937110fa6b drivers/scsi/ufs/ufshcd.c Can Guo               2021-05-24  5386  	if (ufshcd_is_auto_hibern8_error(hba, intr_status))
a45f937110fa6b drivers/scsi/ufs/ufshcd.c Can Guo               2021-05-24  5387  		hba->errors |= (UFSHCD_UIC_HIBERN8_MASK & intr_status);
a45f937110fa6b drivers/scsi/ufs/ufshcd.c Can Guo               2021-05-24  5388  
4c0eff913df7b0 drivers/ufs/core/ufshcd.c Bart Van Assche       2024-08-21 @5389  	if (intr_status & UIC_COMMAND_COMPL && cmd) {
4c0eff913df7b0 drivers/ufs/core/ufshcd.c Bart Van Assche       2024-08-21  5390  		cmd->argument2 |= ufshcd_get_uic_cmd_result(hba);
4c0eff913df7b0 drivers/ufs/core/ufshcd.c Bart Van Assche       2024-08-21  5391  		cmd->argument3 = ufshcd_get_dme_attr_val(hba);
0f52fcb99ea273 drivers/scsi/ufs/ufshcd.c Can Guo               2020-11-02  5392  		if (!hba->uic_async_done)
4c0eff913df7b0 drivers/ufs/core/ufshcd.c Bart Van Assche       2024-08-21  5393  			cmd->cmd_active = 0;
4c0eff913df7b0 drivers/ufs/core/ufshcd.c Bart Van Assche       2024-08-21  5394  		complete(&cmd->done);
9333d77573485c drivers/scsi/ufs/ufshcd.c Venkat Gopalakrishnan 2019-11-14  5395  		retval = IRQ_HANDLED;
6ccf44fe4cd7c4 drivers/scsi/ufs/ufshcd.c Seungwon Jeon         2013-06-26  5396  	}
53b3d9c3fdda94 drivers/scsi/ufs/ufshcd.c Seungwon Jeon         2013-08-31  5397  
4c0eff913df7b0 drivers/ufs/core/ufshcd.c Bart Van Assche       2024-08-21  5398  	if (intr_status & UFSHCD_UIC_PWR_MASK && hba->uic_async_done) {
4c0eff913df7b0 drivers/ufs/core/ufshcd.c Bart Van Assche       2024-08-21 @5399  		cmd->cmd_active = 0;
57d104c153d3d6 drivers/scsi/ufs/ufshcd.c Subhash Jadavani      2014-09-25  5400  		complete(hba->uic_async_done);
9333d77573485c drivers/scsi/ufs/ufshcd.c Venkat Gopalakrishnan 2019-11-14  5401  		retval = IRQ_HANDLED;
9333d77573485c drivers/scsi/ufs/ufshcd.c Venkat Gopalakrishnan 2019-11-14  5402  	}
aa5c697988b4c7 drivers/scsi/ufs/ufshcd.c Stanley Chu           2020-06-15  5403  
aa5c697988b4c7 drivers/scsi/ufs/ufshcd.c Stanley Chu           2020-06-15  5404  	if (retval == IRQ_HANDLED)
4c0eff913df7b0 drivers/ufs/core/ufshcd.c Bart Van Assche       2024-08-21  5405  		ufshcd_add_uic_command_trace(hba, cmd, UFS_CMD_COMP);
a45f937110fa6b drivers/scsi/ufs/ufshcd.c Can Guo               2021-05-24  5406  	spin_unlock(hba->host->host_lock);
9333d77573485c drivers/scsi/ufs/ufshcd.c Venkat Gopalakrishnan 2019-11-14  5407  	return retval;
6ccf44fe4cd7c4 drivers/scsi/ufs/ufshcd.c Seungwon Jeon         2013-06-26  5408  }
6ccf44fe4cd7c4 drivers/scsi/ufs/ufshcd.c Seungwon Jeon         2013-06-26  5409  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
