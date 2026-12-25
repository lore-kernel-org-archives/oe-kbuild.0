Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173506;
	b=wdzATBMuSHz/+6zxt8Iguom6d7HIuUNsGJZeh/Ht4pPWIvyoIzE4lSb2yxiXw82TEhXz
	 zapLKtx6F1n90Wvfi1Ion5Dwtg+aGSUzZsxGPwhAJ+dBIe4hAo0tRcifCaTb4L820u277
	 72E9M8BRFHsyTj+W1YbIIa8PlEH5cEu1hb81wirzyMN9DXYnY4ry6+hk/MS4suRMACOpo
	 Uo6bni6lyznR83HqTg4hUGseEdWbgfJpoZS7i1Y6BNEV9ix545Ws8Yf0IzH+7WVEulSUn
	 gEbzpmf0sVan17+ctjHxtpqsPD6328R2zMbrHN5hTmfjEbnrW7yRAmkshUY8ev1PdVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173506;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RC3XPT7bTnDebrAw3hgbbHD7B7bQQIDMBOrbEuVUKds=;
	b=ngEO4gTOtxePgLs2yw6McO+ats2fpMPBHGBrZw27rxrpmMtGK9bLxxaTXMw0dMMli2Sd
	 9dQzwU+z4M3f0csvKtJf6HBSatBoviZLQ2V9GYo1C8FcRLQyCtUtmCufiAWAGiOixvcUN
	 Zwamm/Bvg6+fGzkQbjkBjxA4oMGch46wo8/vLI8JWiXOgIFcEmn8HA1xbJ3BRYqBPyzed
	 SQO5FQQFz/eDSm1Gbl+YY09QGV30ufgduCLpJgKijWibne62YkLhc0nMjDR7A2Ikus1IT
	 ot2naAVuUnt+tJ7mlHQ4ekmA3ZxqlhahvVTK5pzvqiX5Gd1N/IY8gyy7swMtDO4qI8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Y7+/e+lU";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87644606A323
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 04:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87644606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y7+/e+lU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798173505; x=1829709505;
  h=date:from:to:cc:subject:message-id;
  bh=RC3XPT7bTnDebrAw3hgbbHD7B7bQQIDMBOrbEuVUKds=;
  b=Y7+/e+lUuYg97JNDdGTpgjAEYM/8GC0EIu3KGOBla7iHjuXe9TSIy38c
   DPigRno84s/DWs2dlq1ee7c/WfeW19HSZNWC5z2zQpO+9i19Nb5x6h1O6
   6xelgzanBtoZtyttWudeFA1dwkqUP4K7ow3zDfgwyr3p1SY6gnzzIYF6L
   pxh6TINo18//fTCEhl48BdTmeoalRVrlslToy+JNojzgWCwcmuVn+6GWw
   Zzu++70SaTSwtApkhMtr6SWUYipU31FtM8A8VrViTY/DJ0vq6E3UQSbuD
   HGZ37Q2KDy0c/zT5/anGng8p2YfLgyBL4r4MGTW5VbR019NtEcE7yB47m
   A==;
X-CSE-ConnectionGUID: fDpGktcCREyyHGVD/NMmRQ==
X-CSE-MsgGUID: N7GqpvBrSDegeecnZpGA8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7289940"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7289940"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 20:38:24 -0800
X-CSE-ConnectionGUID: RQRZgLx7SpK7ib3GqxmR6g==
X-CSE-MsgGUID: S9hf5o6UR9W6R8LJxkDttQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21391842"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 24 Dec 2026 20:38:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgx4P-000000002BN-1IEW;
	Fri, 25 Dec 2026 04:38:21 +0000
Date: Fri, 25 Dec 2026 05:38:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: drivers/net/ethernet/meta/fbnic/fbnic_fw.c:639
 fbnic_fw_parse_bmc_addrs() error: __builtin_memcpy() 'mac_addr' too small (48
 vs s32max)
Message-ID: <20261225053210.gzA3TaFR-lkp@intel.com>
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
TO: Alexander Duyck <alexanderduyck@fb.com>
CC: Jakub Kicinski <kuba@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: f8bbcc780bed158e837f78ff8dc8d27f80d16455 fbnic: Reject a short MAC address attribute from firmware
date:   6 days ago
:::::: branch date: 11 hours ago
:::::: commit date: 6 days ago
config: sparc-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225053210.gzA3TaFR-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: f8bbcc780bed ("fbnic: Reject a short MAC address attribute from firmware")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261225053210.gzA3TaFR-lkp@intel.com/

New smatch warnings:
drivers/net/ethernet/meta/fbnic/fbnic_fw.c:639 fbnic_fw_parse_bmc_addrs() error: __builtin_memcpy() 'mac_addr' too small (48 vs s32max)

Old smatch warnings:
drivers/net/ethernet/meta/fbnic/fbnic_fw.c:1638 fbnic_fw_xmit_send_logs() warn: sizeof(NUMBER)?

vim +/mac_addr +639 drivers/net/ethernet/meta/fbnic/fbnic_fw.c

20d2e88cc7461b Alexander Duyck 2024-07-12  611  
20d2e88cc7461b Alexander Duyck 2024-07-12  612  static int fbnic_fw_parse_bmc_addrs(u8 bmc_mac_addr[][ETH_ALEN],
20d2e88cc7461b Alexander Duyck 2024-07-12  613  				    struct fbnic_tlv_msg *attr, int len)
20d2e88cc7461b Alexander Duyck 2024-07-12  614  {
20d2e88cc7461b Alexander Duyck 2024-07-12  615  	int attr_len = le16_to_cpu(attr->hdr.len) / sizeof(u32) - 1;
20d2e88cc7461b Alexander Duyck 2024-07-12  616  	struct fbnic_tlv_msg *mac_results[8];
f8bbcc780bed15 Alexander Duyck 2026-12-11  617  	u8 mac_addr[8][ETH_ALEN] = {};
20d2e88cc7461b Alexander Duyck 2024-07-12  618  	int err, i = 0;
20d2e88cc7461b Alexander Duyck 2024-07-12  619  
20d2e88cc7461b Alexander Duyck 2024-07-12  620  	/* Make sure we have enough room to process all the MAC addresses */
20d2e88cc7461b Alexander Duyck 2024-07-12  621  	if (len > 8)
20d2e88cc7461b Alexander Duyck 2024-07-12  622  		return -ENOSPC;
20d2e88cc7461b Alexander Duyck 2024-07-12  623  
20d2e88cc7461b Alexander Duyck 2024-07-12  624  	/* Parse the array */
20d2e88cc7461b Alexander Duyck 2024-07-12  625  	err = fbnic_tlv_attr_parse_array(&attr[1], attr_len, mac_results,
20d2e88cc7461b Alexander Duyck 2024-07-12  626  					 fbnic_fw_cap_resp_index,
20d2e88cc7461b Alexander Duyck 2024-07-12  627  					 FBNIC_FW_CAP_RESP_BMC_MAC_ADDR, len);
20d2e88cc7461b Alexander Duyck 2024-07-12  628  	if (err)
20d2e88cc7461b Alexander Duyck 2024-07-12  629  		return err;
20d2e88cc7461b Alexander Duyck 2024-07-12  630  
f8bbcc780bed15 Alexander Duyck 2026-12-11  631  	/* Parse into a zeroed copy and only store it if every address is valid
f8bbcc780bed15 Alexander Duyck 2026-12-11  632  	 */
f8bbcc780bed15 Alexander Duyck 2026-12-11  633  	for (i = 0; i < len && mac_results[i]; i++) {
f8bbcc780bed15 Alexander Duyck 2026-12-11  634  		err = fbnic_tlv_attr_addr_copy(mac_addr[i], mac_results[i]);
f8bbcc780bed15 Alexander Duyck 2026-12-11  635  		if (err)
f8bbcc780bed15 Alexander Duyck 2026-12-11  636  			return err;
f8bbcc780bed15 Alexander Duyck 2026-12-11  637  	}
20d2e88cc7461b Alexander Duyck 2024-07-12  638  
f8bbcc780bed15 Alexander Duyck 2026-12-11 @639  	memcpy(bmc_mac_addr, mac_addr, len * ETH_ALEN);
20d2e88cc7461b Alexander Duyck 2024-07-12  640  
20d2e88cc7461b Alexander Duyck 2024-07-12  641  	return 0;
20d2e88cc7461b Alexander Duyck 2024-07-12  642  }
20d2e88cc7461b Alexander Duyck 2024-07-12  643  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
