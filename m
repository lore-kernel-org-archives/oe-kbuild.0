Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440981;
	b=RxwvDdCtsY9TYkK0oAktV4elm8u3S0r4OAB43r/4SupKK7P2NL3BqqbOfdSL0qwR5lPg
	 Vi7asMUYZkI/5BXWJa/z7oxajagKSrMmMKWMLs54QgDRjJoqTz9GgoDqk4byboxr4eFXi
	 rXPzYgfkqn6oRXuwq3LsSU6sk/NaHKuosQLlQG4wncBOn+ogbvwB7kQDvZjWpb87SPhE2
	 RoVaxhhDh0z2tuuNd1BOLtba+YSY9irLqKCmcb62MLwHMULAITYdIXnUNDZx3Gu2Ghcc8
	 R/mjcoK++YwJQe3WGW8368Nne7ZSaE9NcccfjKXaBLcVFsPnSiRzg4hNviMdBQWtiBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440981;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ROa8rE9OAP0j8Hwgu1UqkVPC84DFjlgjpkiQAlR3bR0=;
	b=nyzdTJv2kBXapgSWJs5HPzNt5ZK/IIZHlIkl7Pcrve5Vj57OV3Dhpl78PpOxRJN8jopN
	 KdB8Xd72MeknwvxIpqbmeb0O6NN+24y157nZrkwWUFhXaMTv/Ete1++FiMRmnhckbIPQW
	 5Idd3wscJwcSWx08jqrtfuYk4gRr65m7MzPvnncXTg+Vo/LuyXZbaih0Hhom4km6fpsR0
	 SPiKbPenLoCcQRgWdTxheDK712uI27+3Sf2echm0aKIXaHt4g/H4IxOUYwKHVgdsksf07
	 nVB4mO2GUTnlw/JmBXNX2951E1Z/Qt0TVfUdaUCXf+NX+sSTM+RxGnNCVs/u0ilF9rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DUaf+zkH;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618C7606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 06:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 618C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DUaf+zkH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798440980; x=1829976980;
  h=date:from:to:cc:subject:message-id;
  bh=ROa8rE9OAP0j8Hwgu1UqkVPC84DFjlgjpkiQAlR3bR0=;
  b=DUaf+zkHLDMilYynMphTe6WAbot9A4NR2o9qCNLGkd6TvVwUlWxK6Lbo
   EMMbDq0mMzA7QghgsSbwe0M0EjAmKX2P2bv/timalaGwWy5ILF0n5g19P
   FVUzE9/e4YrfoG2Rh0DH/nPGTxzzD01VtLRjXU4tC9XTVaU/PILopcpcv
   bvDHed4c0SH81lL8WJpi1twSvS0NNsIn9UnviTRjT4aXUV1+0HBvyLkao
   T+Goesihk9LGfERUc9qoe7ILObK+GSmVm7V6xgO77nr18eOo6RM9rGCeA
   43Dc0obwpmpNMc41c6C6AgmcC6uto32yhUr8rDtgJCA7xoA47nqjyBsJk
   A==;
X-CSE-ConnectionGUID: NSEG9WOIRDCShhb/81AK3w==
X-CSE-MsgGUID: Bq9O0zkqTQS2UKbs7mGh/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7319281"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7319281"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 22:56:18 -0800
X-CSE-ConnectionGUID: GnE0V4s2RyWOF7ok8rDLcA==
X-CSE-MsgGUID: xk6nyqOrR86G/F9j7e606Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20238047"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 27 Dec 2026 22:56:18 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xi4eV-000000003ed-1tI5;
	Mon, 28 Dec 2026 06:56:15 +0000
Date: Mon, 28 Dec 2026 07:55:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/scsi/leapraid/leapraid_os.c:185:1-20:
 leapraid_issue_tm() asserts &adapter->driver_cmds.tm_cmd.mutex is held but
 lacks __must_hold(&adapter->driver_cmds.tm_cmd.mutex) or
 __must_hold_shared(&adapter->driver_cmds.tm_cmd.mutex); check prototype
Message-ID: <20261228075211.y6nyHgxo-lkp@intel.com>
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
TO: Dongdong Hao <doubled@leap-io-kernel.com>
CC: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
CC: Damien Le Moal <dlemoal@kernel.org>
CC: Hannes Reinecke <hare@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 5597088c9e79c94905367c580bb3ff21136b084a scsi: leapraid: Add new SCSI driver
date:   5 months ago
:::::: branch date: 4 days ago
:::::: commit date: 5 months ago
config: arm-randconfig-r2111-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228075211.y6nyHgxo-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 14.4.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228075211.y6nyHgxo-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/scsi/leapraid/leapraid_os.c:185:1-20: leapraid_issue_tm() asserts &adapter->driver_cmds.tm_cmd.mutex is held but lacks __must_hold(&adapter->driver_cmds.tm_cmd.mutex) or __must_hold_shared(&adapter->driver_cmds.tm_cmd.mutex); check prototype

vim +185 drivers/scsi/leapraid/leapraid_os.c

5597088c9e79c94 Dongdong Hao 2026-08-04  171  
5597088c9e79c94 Dongdong Hao 2026-08-04  172  int leapraid_issue_tm(struct leapraid_adapter *adapter, u16 hdl, uint channel,
5597088c9e79c94 Dongdong Hao 2026-08-04  173  		      uint id, uint lun, u8 type,
5597088c9e79c94 Dongdong Hao 2026-08-04  174  		      u16 target_taskid, u8 tr_method)
5597088c9e79c94 Dongdong Hao 2026-08-04  175  {
5597088c9e79c94 Dongdong Hao 2026-08-04  176  	struct leapraid_scsi_tm_req *scsi_tm_req;
5597088c9e79c94 Dongdong Hao 2026-08-04  177  	struct leapraid_scsiio_req *scsiio_req;
5597088c9e79c94 Dongdong Hao 2026-08-04  178  	struct leapraid_io_req_tracker *io_req_tracker = NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  179  	u16 msix_task;
5597088c9e79c94 Dongdong Hao 2026-08-04  180  	u16 taskid;
5597088c9e79c94 Dongdong Hao 2026-08-04  181  	bool issue_reset = false;
5597088c9e79c94 Dongdong Hao 2026-08-04  182  	u32 db;
5597088c9e79c94 Dongdong Hao 2026-08-04  183  	int rc;
5597088c9e79c94 Dongdong Hao 2026-08-04  184  
5597088c9e79c94 Dongdong Hao 2026-08-04 @185  	lockdep_assert_held(&adapter->driver_cmds.tm_cmd.mutex);
5597088c9e79c94 Dongdong Hao 2026-08-04  186  
5597088c9e79c94 Dongdong Hao 2026-08-04  187  	if (adapter->access_ctrl.shost_recovering ||
5597088c9e79c94 Dongdong Hao 2026-08-04  188  	    adapter->access_ctrl.host_removing ||
5597088c9e79c94 Dongdong Hao 2026-08-04  189  	    adapter->access_ctrl.pcie_recovering) {
5597088c9e79c94 Dongdong Hao 2026-08-04  190  		dev_info(&adapter->pdev->dev,
5597088c9e79c94 Dongdong Hao 2026-08-04  191  			 "%s %s: Host is recovering, skip tm command!\n",
5597088c9e79c94 Dongdong Hao 2026-08-04  192  			 __func__, adapter->adapter_attr.name);
5597088c9e79c94 Dongdong Hao 2026-08-04  193  		return FAILED;
5597088c9e79c94 Dongdong Hao 2026-08-04  194  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  195  
5597088c9e79c94 Dongdong Hao 2026-08-04  196  	db = leapraid_readl(&adapter->iomem_base->db);
5597088c9e79c94 Dongdong Hao 2026-08-04  197  	if (db & LEAPRAID_DB_USED) {
5597088c9e79c94 Dongdong Hao 2026-08-04  198  		dev_info(&adapter->pdev->dev,
5597088c9e79c94 Dongdong Hao 2026-08-04  199  			 "%s Unexpected db status, issuing hard reset!\n",
5597088c9e79c94 Dongdong Hao 2026-08-04  200  			 adapter->adapter_attr.name);
5597088c9e79c94 Dongdong Hao 2026-08-04  201  		dev_info(&adapter->pdev->dev, "%s:%d: call hard_reset\n",
5597088c9e79c94 Dongdong Hao 2026-08-04  202  			 __func__, __LINE__);
5597088c9e79c94 Dongdong Hao 2026-08-04  203  		rc = leapraid_hard_reset_handler(adapter, FULL_RESET);
5597088c9e79c94 Dongdong Hao 2026-08-04  204  		return !rc ? SUCCESS : FAILED;
5597088c9e79c94 Dongdong Hao 2026-08-04  205  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  206  
5597088c9e79c94 Dongdong Hao 2026-08-04  207  	if ((db & LEAPRAID_DB_MASK) == LEAPRAID_DB_FAULT) {
5597088c9e79c94 Dongdong Hao 2026-08-04  208  		dev_info(&adapter->pdev->dev, "%s:%d: call hard_reset\n",
5597088c9e79c94 Dongdong Hao 2026-08-04  209  			 __func__, __LINE__);
5597088c9e79c94 Dongdong Hao 2026-08-04  210  		rc = leapraid_hard_reset_handler(adapter, FULL_RESET);
5597088c9e79c94 Dongdong Hao 2026-08-04  211  		return !rc ? SUCCESS : FAILED;
5597088c9e79c94 Dongdong Hao 2026-08-04  212  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  213  
5597088c9e79c94 Dongdong Hao 2026-08-04  214  	if (type == LEAPRAID_TM_TASKTYPE_ABORT_TASK)
5597088c9e79c94 Dongdong Hao 2026-08-04  215  		io_req_tracker =
5597088c9e79c94 Dongdong Hao 2026-08-04  216  			leapraid_get_io_tracker_from_taskid(adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04  217  							    target_taskid);
5597088c9e79c94 Dongdong Hao 2026-08-04  218  
5597088c9e79c94 Dongdong Hao 2026-08-04  219  	adapter->driver_cmds.tm_cmd.status = LEAPRAID_CMD_PENDING;
5597088c9e79c94 Dongdong Hao 2026-08-04  220  	scsi_tm_req =
5597088c9e79c94 Dongdong Hao 2026-08-04  221  		leapraid_get_task_desc(adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04  222  				       adapter->driver_cmds.tm_cmd.hp_taskid);
5597088c9e79c94 Dongdong Hao 2026-08-04  223  	leapraid_build_tm_req(scsi_tm_req, hdl, lun, type, tr_method,
5597088c9e79c94 Dongdong Hao 2026-08-04  224  			      target_taskid);
5597088c9e79c94 Dongdong Hao 2026-08-04  225  	memset(&adapter->driver_cmds.tm_cmd.reply, 0,
5597088c9e79c94 Dongdong Hao 2026-08-04  226  	       sizeof(struct leapraid_scsi_tm_rep));
5597088c9e79c94 Dongdong Hao 2026-08-04  227  	leapraid_set_tm_flg(adapter, hdl);
5597088c9e79c94 Dongdong Hao 2026-08-04  228  	init_completion(&adapter->driver_cmds.tm_cmd.done);
5597088c9e79c94 Dongdong Hao 2026-08-04  229  	if (type == LEAPRAID_TM_TASKTYPE_ABORT_TASK &&
5597088c9e79c94 Dongdong Hao 2026-08-04  230  	    io_req_tracker &&
5597088c9e79c94 Dongdong Hao 2026-08-04  231  	    io_req_tracker->msix_io < adapter->adapter_attr.rq_cnt)
5597088c9e79c94 Dongdong Hao 2026-08-04  232  		msix_task = io_req_tracker->msix_io;
5597088c9e79c94 Dongdong Hao 2026-08-04  233  	else
5597088c9e79c94 Dongdong Hao 2026-08-04  234  		msix_task = 0;
5597088c9e79c94 Dongdong Hao 2026-08-04  235  	taskid = adapter->driver_cmds.tm_cmd.hp_taskid;
5597088c9e79c94 Dongdong Hao 2026-08-04  236  	leapraid_fire_hpr_task(adapter, taskid, msix_task);
5597088c9e79c94 Dongdong Hao 2026-08-04  237  	wait_for_completion_timeout(&adapter->driver_cmds.tm_cmd.done,
5597088c9e79c94 Dongdong Hao 2026-08-04  238  				    LEAPRAID_TM_CMD_TIMEOUT * HZ);
5597088c9e79c94 Dongdong Hao 2026-08-04  239  	if (!(adapter->driver_cmds.tm_cmd.status & LEAPRAID_CMD_DONE)) {
5597088c9e79c94 Dongdong Hao 2026-08-04  240  		dev_err(&adapter->pdev->dev,
5597088c9e79c94 Dongdong Hao 2026-08-04  241  			"%s: TM cmd timeout, status=0x%x\n",
5597088c9e79c94 Dongdong Hao 2026-08-04  242  			__func__, adapter->driver_cmds.tm_cmd.status);
5597088c9e79c94 Dongdong Hao 2026-08-04  243  		leapraid_log_req_context(adapter, taskid, scsi_tm_req);
5597088c9e79c94 Dongdong Hao 2026-08-04  244  		issue_reset =
5597088c9e79c94 Dongdong Hao 2026-08-04  245  			leapraid_check_reset(
5597088c9e79c94 Dongdong Hao 2026-08-04  246  				adapter->driver_cmds.tm_cmd.status);
5597088c9e79c94 Dongdong Hao 2026-08-04  247  		if (issue_reset) {
5597088c9e79c94 Dongdong Hao 2026-08-04  248  			dev_info(&adapter->pdev->dev,
5597088c9e79c94 Dongdong Hao 2026-08-04  249  				 "%s:%d: call hard_reset\n",
5597088c9e79c94 Dongdong Hao 2026-08-04  250  				 __func__, __LINE__);
5597088c9e79c94 Dongdong Hao 2026-08-04  251  			rc = leapraid_hard_reset_handler(adapter, FULL_RESET);
5597088c9e79c94 Dongdong Hao 2026-08-04  252  			rc = !rc ? SUCCESS : FAILED;
5597088c9e79c94 Dongdong Hao 2026-08-04  253  			goto out_cleanup;
5597088c9e79c94 Dongdong Hao 2026-08-04  254  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  255  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  256  
5597088c9e79c94 Dongdong Hao 2026-08-04  257  	leapraid_sync_irqs(adapter, false);
5597088c9e79c94 Dongdong Hao 2026-08-04  258  
5597088c9e79c94 Dongdong Hao 2026-08-04  259  	switch (type) {
5597088c9e79c94 Dongdong Hao 2026-08-04  260  	case LEAPRAID_TM_TASKTYPE_TARGET_RESET:
5597088c9e79c94 Dongdong Hao 2026-08-04  261  	case LEAPRAID_TM_TASKTYPE_ABRT_TASK_SET:
5597088c9e79c94 Dongdong Hao 2026-08-04  262  	case LEAPRAID_TM_TASKTYPE_LOGICAL_UNIT_RESET:
5597088c9e79c94 Dongdong Hao 2026-08-04  263  		rc = leapraid_tm_post_processing(adapter, hdl, channel, id,
5597088c9e79c94 Dongdong Hao 2026-08-04  264  						 lun, type, target_taskid);
5597088c9e79c94 Dongdong Hao 2026-08-04  265  		break;
5597088c9e79c94 Dongdong Hao 2026-08-04  266  	case LEAPRAID_TM_TASKTYPE_ABORT_TASK:
5597088c9e79c94 Dongdong Hao 2026-08-04  267  		rc = SUCCESS;
5597088c9e79c94 Dongdong Hao 2026-08-04  268  		scsiio_req = leapraid_get_task_desc(adapter, target_taskid);
5597088c9e79c94 Dongdong Hao 2026-08-04  269  		if (le16_to_cpu(scsiio_req->dev_hdl) != hdl)
5597088c9e79c94 Dongdong Hao 2026-08-04  270  			break;
5597088c9e79c94 Dongdong Hao 2026-08-04  271  		dev_err(&adapter->pdev->dev, "%s: Abort failed, hdl=0x%04x\n",
5597088c9e79c94 Dongdong Hao 2026-08-04  272  			adapter->adapter_attr.name, hdl);
5597088c9e79c94 Dongdong Hao 2026-08-04  273  		rc = FAILED;
5597088c9e79c94 Dongdong Hao 2026-08-04  274  		break;
5597088c9e79c94 Dongdong Hao 2026-08-04  275  	case LEAPRAID_TM_TASKTYPE_QUERY_TASK:
5597088c9e79c94 Dongdong Hao 2026-08-04  276  		rc = SUCCESS;
5597088c9e79c94 Dongdong Hao 2026-08-04  277  		break;
5597088c9e79c94 Dongdong Hao 2026-08-04  278  	default:
5597088c9e79c94 Dongdong Hao 2026-08-04  279  		rc = FAILED;
5597088c9e79c94 Dongdong Hao 2026-08-04  280  		break;
5597088c9e79c94 Dongdong Hao 2026-08-04  281  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  282  
5597088c9e79c94 Dongdong Hao 2026-08-04  283  out_cleanup:
5597088c9e79c94 Dongdong Hao 2026-08-04  284  	leapraid_clear_tm_flg(adapter, hdl);
5597088c9e79c94 Dongdong Hao 2026-08-04  285  	adapter->driver_cmds.tm_cmd.status = LEAPRAID_CMD_NOT_USED;
5597088c9e79c94 Dongdong Hao 2026-08-04  286  	return rc;
5597088c9e79c94 Dongdong Hao 2026-08-04  287  }
5597088c9e79c94 Dongdong Hao 2026-08-04  288  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
