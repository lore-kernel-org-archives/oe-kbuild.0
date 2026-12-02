Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191130;
	b=gzRVUbwakMpx6wNoMXshYIai5rqTbu+SeLSIVPyysKrsya5ywY2tzJXPY1QQIwvAas3j
	 +SFil0XVlyboyVsaKAOTEgX53+VfL4CvAfiawoRNGYNScNT8xyGs+1gd5K51exeRxTvk5
	 k5rZvU1KmeNDTnBgk/tHJ31OXnoNLdHnn5KFhtT0HhSjEAuf8PoB5UCEDUL3WXL9sMooN
	 eZ2P5FZDrTQiCrQ3AApYMyZJfzOZN2qAr4rgkH15Q54gBc7huFNUliOEyMB7MGwPXkByI
	 +iWfgrZB+7ZJdsRTVFtgNTQK0BRhfzu/u5IrfYlejAfbnuUsokS40sdj9+uwNft0EGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191130;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=RcoaRpGgHmf0jeCtAVtjnHXZOCl4FgYBns427J1CjX4=;
	b=fia57lDk4R24xVNFkrFghgtZ3ZCY2vj2TxRIpXrcPZs0LE+Vj313Pj1/lSnILpPOwmiu
	 zno4RTNSG7axBMNyEpvZVKjH0w5VcCesXHrm4R/q687Gw2nSxdSWyjCI8tJ5ViHQ4BCgp
	 co7JYrgvPoi6a61sexJd1jrqfjnGFelivdXyfbB2wentZydbvjuaSTfL54PVegkP8nuxl
	 Fy7wk2rhZuwehoyt7cAoy3jFbr/UP2st1jbbPCRvKNfVzdJB0ZESvulVcDW+HqqalxUQ/
	 1qGC+sY1c+xNCkYsu+xYtWqtRinRa10xzvoxMhDaxDDD5yNc7SfMd7qNBuFukwR0Qfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hwOO3Q8y;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12788606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 05:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12788606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hwOO3Q8y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796191130; x=1827727130;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=RcoaRpGgHmf0jeCtAVtjnHXZOCl4FgYBns427J1CjX4=;
  b=hwOO3Q8ySIwx5w2yzEMBvVKQNe5v6AofeTiUjTm2jPTqVXHo/nwueRrn
   x0PwgDSQT0RDAK58h+AG6l2Z7P/PLm+P5r3XvvvBmHdG0q/o68T49nKCC
   bSOfSzZOmrDtAcSCnUuiXw9xci1mu2Wgh1qm0IEJStLmVrrldVaIMFDSp
   +qXueoTJaiqtPGNKNSeiLRjbQLk7VzLxLwtHJEdmxp/nh6LttdrJG0BBp
   LfdS8QrdB9VPy/JTniwoW9rbNVMj4jLUA7URW9tndHgkkAsLa4Eu9OSOL
   wD3roKekqTYdXsCPORRPlc0b4a9adFoUjzt99PrOIc/30GU3G/eWRW6Zw
   A==;
X-CSE-ConnectionGUID: 7P26xcUaRYuCVk4iWLkV0A==
X-CSE-MsgGUID: vXTCok4AQT2moltydd5dFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5008832"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5008832"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:58:49 -0800
X-CSE-ConnectionGUID: /Lg4SRJEQVO7cPPs53cHPQ==
X-CSE-MsgGUID: PgN4dIe8TK27ARWUO1AWmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13599641"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 01 Dec 2026 21:58:47 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYdMb-000000002pC-1kPR;
	Wed, 02 Dec 2026 05:58:45 +0000
Date: Wed, 2 Dec 2026 06:57:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v7 05/14] nvme-keyring: link addtional keyring into .nvme
 keyring
Message-ID: <20261202065309.Fox0PFPW-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261126-dhchap-keyring-v4-v7-5-ee438ffea527@kernel.org>
References: <20261126-dhchap-keyring-v4-v7-5-ee438ffea527@kernel.org>
TO: Hannes Reinecke <hare@kernel.org>
TO: Keith Busch <kbusch@kernel.org>
TO: Jens Axboe <axboe@kernel.dk>
TO: Christoph Hellwig <hch@lst.de>
TO: Sagi Grimberg <sagi@grimberg.me>
TO: Hannes Reinecke <hare@suse.de>
TO: Chaitanya Kulkarni <kch@nvidia.com>
TO: Eric Biggers <ebiggers@kernel.org>
TO: David Howells <dhowells@redhat.com>
TO: Jarkko Sakkinen <jarkko@kernel.org>
TO: Jonathan Corbet <corbet@lwn.net>
TO: Shuah Khan <skhan@linuxfoundation.org>
TO: Randy Dunlap <rdunlap@infradead.org>
TO: Kees Cook <kees@kernel.org>
TO: "Gustavo A. R. Silva" <gustavoars@kernel.org>
CC: linux-nvme@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: keyrings@vger.kernel.org
CC: linux-doc@vger.kernel.org
CC: linux-hardening@vger.kernel.org

Hi Hannes,

kernel test robot noticed the following build errors:

[auto build test ERROR on 68099cf27253a8c89d703a282d3d811446d9453b]

url:    https://github.com/intel-lab-lkp/linux/commits/Hannes-Reinecke/nvme-auth-modify-nvme_auth_transform_key-to-return-status/20261126-151219
base:   68099cf27253a8c89d703a282d3d811446d9453b
patch link:    https://lore.kernel.org/r/20261126-dhchap-keyring-v4-v7-5-ee438ffea527%40kernel.org
patch subject: [PATCH v7 05/14] nvme-keyring: link addtional keyring into .nvme keyring
:::::: branch date: 6 days ago
:::::: commit date: 6 days ago
config: i386-randconfig-2003-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202065309.Fox0PFPW-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202065309.Fox0PFPW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202065309.Fox0PFPW-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/nvme/host/tcp.c:15:
   include/linux/nvme-keyring.h:47:5: warning: no previous prototype for 'nvme_keyring_unlink' [-Wmissing-prototypes]
      47 | int nvme_keyring_unlink(struct key *keyring)
         |     ^~~~~~~~~~~~~~~~~~~
   drivers/nvme/host/tcp.c: In function 'nvme_tcp_alloc_admin_queue':
>> drivers/nvme/host/tcp.c:2419:70: error: passing argument 1 of 'nvme_tls_psk_default' from incompatible pointer type [-Wincompatible-pointer-types]
    2419 |                         pskid = nvme_tls_psk_default(ctrl->opts->host->nqn,
         |                                                      ~~~~~~~~~~~~~~~~^~~~~
         |                                                                      |
         |                                                                      char *
   include/linux/nvme-keyring.h:30:61: note: expected 'struct key *' but argument is of type 'char *'
      30 | static inline key_serial_t nvme_tls_psk_default(struct key *keyring,
         |                                                 ~~~~~~~~~~~~^~~~~~~
>> drivers/nvme/host/tcp.c:2419:33: error: too few arguments to function 'nvme_tls_psk_default'
    2419 |                         pskid = nvme_tls_psk_default(ctrl->opts->host->nqn,
         |                                 ^~~~~~~~~~~~~~~~~~~~
   include/linux/nvme-keyring.h:30:28: note: declared here
      30 | static inline key_serial_t nvme_tls_psk_default(struct key *keyring,
         |                            ^~~~~~~~~~~~~~~~~~~~
   include/linux/nvme-keyring.h: At top level:
   include/linux/nvme-keyring.h:43:12: warning: 'nvme_keyring_link' defined but not used [-Wunused-function]
      43 | static int nvme_keyring_link(struct key *keyring)
         |            ^~~~~~~~~~~~~~~~~
   include/linux/nvme-keyring.h:39:20: warning: 'nvme_keyring_name' defined but not used [-Wunused-function]
      39 | static const char *nvme_keyring_name(void)
         |                    ^~~~~~~~~~~~~~~~~


vim +/nvme_tls_psk_default +2419 drivers/nvme/host/tcp.c

3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2409  
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2410  static int nvme_tcp_alloc_admin_queue(struct nvme_ctrl *ctrl)
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2411  {
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2412  	int ret;
be8e82caa68599 Hannes Reinecke 2023-08-24  2413  	key_serial_t pskid = 0;
be8e82caa68599 Hannes Reinecke 2023-08-24  2414  
363895767fbfa0 Hannes Reinecke 2024-07-22  2415  	if (nvme_tcp_tls_configured(ctrl)) {
adf22c520b5ec4 Hannes Reinecke 2023-08-24  2416  		if (ctrl->opts->tls_key)
adf22c520b5ec4 Hannes Reinecke 2023-08-24  2417  			pskid = key_serial(ctrl->opts->tls_key);
e88a7595b57f2a Hannes Reinecke 2025-02-24  2418  		else if (ctrl->opts->tls) {
83137991c12380 Hannes Reinecke 2026-11-26 @2419  			pskid = nvme_tls_psk_default(ctrl->opts->host->nqn,
be8e82caa68599 Hannes Reinecke 2023-08-24  2420  						      ctrl->opts->subsysnqn);
be8e82caa68599 Hannes Reinecke 2023-08-24  2421  			if (!pskid) {
be8e82caa68599 Hannes Reinecke 2023-08-24  2422  				dev_err(ctrl->device, "no valid PSK found\n");
ef184b8844bf98 Guixin Liu      2023-12-31  2423  				return -ENOKEY;
be8e82caa68599 Hannes Reinecke 2023-08-24  2424  			}
be8e82caa68599 Hannes Reinecke 2023-08-24  2425  		}
363895767fbfa0 Hannes Reinecke 2024-07-22  2426  	}
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2427  
be8e82caa68599 Hannes Reinecke 2023-08-24  2428  	ret = nvme_tcp_alloc_queue(ctrl, 0, pskid);
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2429  	if (ret)
ef184b8844bf98 Guixin Liu      2023-12-31  2430  		return ret;
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2431  
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2432  	ret = nvme_tcp_alloc_async_req(to_tcp_ctrl(ctrl));
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2433  	if (ret)
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2434  		goto out_free_queue;
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2435  
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2436  	return 0;
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2437  
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2438  out_free_queue:
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2439  	nvme_tcp_free_queue(ctrl, 0);
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2440  	return ret;
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2441  }
3f2304f8c6d6ed Sagi Grimberg   2018-12-03  2442  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
