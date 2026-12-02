Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186746;
	b=qkq1XWumnyE3Nh3hh+iglVUEkAifHsgpqgRJ/TDuG5GVmR6R3diiF8OYhwXyLeA/WUTP
	 UIsiaNnk8s98JRx+UGhzizM8gJ0rkSNjGk2R1xOYWYeq1hXoCiaX1u/RGVbk8FoNHdR8k
	 2Ef594G8Mwx/dAcSA4RfQtxYPwmIUeI48dy+uO99BYfLd1Pj9dXQTH/iqI5cKTIMpDSG1
	 HfLorblNNSSDJIyKyEZHbIadjFPpTUg0gS9QLA+HE9AVJvqdAGRAOrZ1u/9+sUdtLk4lW
	 asleo/5BkCK+sA/3/ECdWz3tk+k0d+V28skPVdApA5NComelsi1F8BVcq5mW3X+NJsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186746;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=N6/kJ4PEEEDehXhQ2w/S6Zxbi7uybhhvh2snZ37GU+U=;
	b=LGfzbj9lovWaVHyJBSIk6Aegl738jUMMqNIyFyNHoNVfl3MW3QBbz6lKkqc/W94kT9WJ
	 sH/ImUm4ycp84vRbRLXihLYmDzuvdXSwH11z1Jxde+eChpWuCzE0O9yLlZuZZ4/1wAKjU
	 mWyaO5Sd5Ikfx7tfUGYmOC7yAlbPZ4E9sBjtHg5gsmPbYk693O+COrPsmh95wwgABh7Qd
	 bumePaSNej7jz02ERDu2wD6M4MZV5JEsZSV4nZESylS22kens86I2xbszdDcipSi2TB1h
	 RVeU4tWuAtGhQ/ZRpgkqr1UfI9wrFPylsz5mSNlgJx1MbIB4VHx3JGANP4wKY5ctmiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U0bUhWOq;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365BD606A32C
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 04:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365BD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U0bUhWOq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796186747; x=1827722747;
  h=date:from:to:cc:subject:message-id;
  bh=N6/kJ4PEEEDehXhQ2w/S6Zxbi7uybhhvh2snZ37GU+U=;
  b=U0bUhWOq3ja7cJgfNgCGjYIojfAcEdRKWaGNWdQhQhKU5rw4HVbGOtSc
   KMx/FMCrCs0q/N5k9ObAvJGA5dNgmKJMADOPOJFWp10ONHbAf86e3lTmk
   00x9tYpsWz4KMpLkVydNUlg68sRBlOBDjWHqsDQe8KvOW9Na/+sTZkZqx
   EQpEVckOuMW3L42eTSUFK1lKI3ruH/2YC0HEu5bQChmmlHU7xSISsoQ8D
   Uf61CTDWOKUeaFbexbNYiMLPLUFLr8V8oGTzwORz/26hPa1nuQzk2j5QL
   K+2YMiWslLCtjyCXvCzTuOvoURtul4nWCY4cR3ArrpZS8JZTYJM0RGrjI
   w==;
X-CSE-ConnectionGUID: K28+rQ7oSvSB3QwQXbaCig==
X-CSE-MsgGUID: 6L84LXXDTsiS8hf8yT7n6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5030928"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5030928"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:45:46 -0800
X-CSE-ConnectionGUID: mqJzta2OT2O8e+M45q/USQ==
X-CSE-MsgGUID: 94WCV9pVSRSB8NIeAfb70g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15048110"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 01 Dec 2026 20:45:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYcDu-000000002lm-3XAm;
	Wed, 02 Dec 2026 04:45:42 +0000
Date: Wed, 02 Dec 2026 05:45:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 6045/13776]
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c:511:59: sparse:
 warning: Using plain integer as NULL pointer
Message-ID: <20261202053807.uwQze16e-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c:511:59: sparse: warning: Using plain integer as NULL pointer"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Dave Stevenson <dave.stevenson@raspberrypi.com>
CC: Florian Fainelli <florian.fainelli@broadcom.com>
CC: Dom Cobley <popcornmix@gmail.com>
CC: Phil Elwell <phil@raspberrypi.com>
CC: Alexander Winkowski <dereference23@outlook.com>
CC: Kieran Bingham <kieran.bingham@ideasonboard.com>
CC: Juerg Haefliger <juerg.haefliger@canonical.com>
CC: Jai Luthra <jai.luthra@ideasonboard.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   d138596e9f822033490b2e577ec2ea64f2aa246c
commit: 6e0a8f1a83473ae9f2a61d5696239464668abc3a [6045/13776] platform/raspberrypi: Add VideoCore shared memory support
:::::: branch date: 13 hours ago
:::::: commit date: 2 weeks ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202053807.uwQze16e-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202053807.uwQze16e-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202053807.uwQze16e-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c:511:59: sparse: warning: Using plain integer as NULL pointer

vim +511 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c

6e0a8f1a83473a Dave Stevenson 2026-11-12  504  
6e0a8f1a83473a Dave Stevenson 2026-11-12  505  int vc_sm_vchi_client_vc_mem_req_reply(struct sm_instance *handle,
6e0a8f1a83473a Dave Stevenson 2026-11-12  506  				       struct vc_sm_vc_mem_request_result *msg,
6e0a8f1a83473a Dave Stevenson 2026-11-12  507  				       uint32_t *cur_trans_id)
6e0a8f1a83473a Dave Stevenson 2026-11-12  508  {
6e0a8f1a83473a Dave Stevenson 2026-11-12  509  	return vc_sm_cma_vchi_send_msg(handle,
6e0a8f1a83473a Dave Stevenson 2026-11-12  510  				       VC_SM_MSG_TYPE_VC_MEM_REQUEST_REPLY,
6e0a8f1a83473a Dave Stevenson 2026-11-12 @511  				       msg, sizeof(*msg), 0, 0, cur_trans_id,

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
