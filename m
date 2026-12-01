Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162762;
	b=Vc6E8CYJ7hU03PPEt4ikWQDaS3seDX5nuHZZ4u8u+L13HFzQql3IjuFXU8EPmp3GHbTw
	 iwuNo/gUM0eLECBBT9z4qUF3weKhGeFKvR0FBHh94X0kFNXYpNy17Sf/aO8EE8f70eosQ
	 p+kOulxB8qVBuGgggqa2lwOIW7pWefZzBBlrk9X8stBVwQbAff8lu2pPwrfWEJIJPBC9s
	 e1nHEYp7wFgYNANisJusEl3or2PpUp/V7gfb/1KcAh/5Rt/x0HP3bkpvVNP1Q25bNkf4/
	 HfbU1uaUoyJPwYihkQCnWLq1GDGMBpV33z/oI4C1V20sEerG8me5g18BTSGdjhLLaoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162762;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3ooAxQp+R5RrqkxQJWYd0CiBZi6vAf74gwe3uIPgvts=;
	b=HgWNPrDo3ua+yoTxYxUhlrZYaDhuEnE6Zzt25UrdiJaTczhai/M+x1vy7k4xcyXy1NcY
	 jxmhEDTN6xhLabeGMY7CWrZ48PoN9ZmUxvq97JlB5v4AJRD6fSatvFgoVHxok7Swhmw4u
	 XtrfZ9CXO/KZOI695rklr52aIjsBgKqsV1tG4oZQXpvB4x1QXFo6jnqaRQ/YIAxq/YeMF
	 QccKgI2ZqJxNDKeJ/UV1YwkUXtLMd8dELzh9EY5QehS3qsDP3g+TGyfj0vYdweT2ytWXr
	 iQoENqRH1o0LxkxjpJtNr3/CbQway84qOC849cSyHsj/WpXao9VjqZi9PyKsxogBR+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vck3vbck;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722BB606A320
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 22:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 722BB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vck3vbck
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796162762; x=1827698762;
  h=date:from:to:cc:subject:message-id;
  bh=3ooAxQp+R5RrqkxQJWYd0CiBZi6vAf74gwe3uIPgvts=;
  b=Vck3vbckA6HS0t60ZcoWZzArLtqZejn9vyVVIyNWr/KkDdFk/X773y6P
   gDr4sWk/NaGhQefBPdC25BHVxrzQyFsZQcIufoFBC7qH2verf736sYSOh
   9/qtoGNqWShaNERPc9I7YCjQxAQ4eAyH+2exZsILxGfVaE/aUeaYVCwkR
   oYCOyQT89cqXwF1lXnbAjvpVZ+czEns1jb7qbdp56t7Am2xZ1UlwHMnnG
   59ABtqHtBShWBJ/6mavxurVGtnH5LdDOgePGc0eH6Khvd7cbCJjX8NLH5
   0RorNXvByU9ArVceXuUiG5FpH7+2xgazDn7kAVma/Cd1hhatTM3wlBoXc
   Q==;
X-CSE-ConnectionGUID: 6e7YBhI4SEG1H758FcVJoQ==
X-CSE-MsgGUID: vkTWFJJXQFqFLvubL8kSiw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5059583"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5059583"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 14:06:01 -0800
X-CSE-ConnectionGUID: rcvAv05JQi2wDQzB1s/SbQ==
X-CSE-MsgGUID: 7bvOP1w/SauifzjsaiKuVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13907614"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 01 Dec 2026 14:06:00 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYVz3-000000002SE-23eb;
	Tue, 01 Dec 2026 22:05:57 +0000
Date: Tue, 01 Dec 2026 23:05:35 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [xilinx-xlnx:zynqmp/soc 13/13]
 drivers/firmware/xilinx/zynqmp-pm.c:151 zynqmp_pm_query_data() warn: missing
 error code? 'ret'
Message-ID: <20261201225625.TnadVIHU-lkp@intel.com>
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
CC: git@amd.com
TO: Ronak Jain <ronak.jain@amd.com>
CC: Michal Simek <monstr@monstr.eu>
CC: Jay Buddhabhatti <jay.buddhabhatti@amd.com>

tree:   https://github.com/Xilinx/linux-xlnx zynqmp/soc
head:   bafc431c518cfb180906c53c12558bac700c67dd
commit: bafc431c518cfb180906c53c12558bac700c67dd [13/13] drivers: firmware: xilinx: Split PM EEMI and core APIs in firmware
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: arm64-randconfig-2200-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201225625.TnadVIHU-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261201225625.TnadVIHU-lkp@intel.com/

smatch warnings:
drivers/firmware/xilinx/zynqmp-pm.c:151 zynqmp_pm_query_data() warn: missing error code? 'ret'

vim +/ret +151 drivers/firmware/xilinx/zynqmp-pm.c

76582671eb5d006 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  113  
59ecdd778879f17 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  114  /**
59ecdd778879f17 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  115   * zynqmp_pm_query_data() - Get query data from firmware
59ecdd778879f17 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  116   * @qdata:	Variable to the zynqmp_pm_query_data structure
59ecdd778879f17 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  117   * @out:	Returned output value
59ecdd778879f17 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  118   *
59ecdd778879f17 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  119   * Return: Returns status, either success or error+reason
59ecdd778879f17 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  120   */
6366c1bac3149c6 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2020-04-24  121  int zynqmp_pm_query_data(struct zynqmp_pm_query_data qdata, u32 *out)
59ecdd778879f17 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  122  {
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  123  	int ret, i = 0;
bafc431c518cfb1 drivers/firmware/xilinx/zynqmp-pm.c Ronak Jain 2026-11-27  124  	u32 sip_svc_version;
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  125  	u32 ret_payload[PAYLOAD_ARG_CNT] = {0};
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  126  
bafc431c518cfb1 drivers/firmware/xilinx/zynqmp-pm.c Ronak Jain 2026-11-27  127  	/* Get SiP SVC version number */
bafc431c518cfb1 drivers/firmware/xilinx/zynqmp-pm.c Ronak Jain 2026-11-27  128  	ret = zynqmp_pm_get_sip_svc_version(&sip_svc_version);
bafc431c518cfb1 drivers/firmware/xilinx/zynqmp-pm.c Ronak Jain 2026-11-27  129  	if (ret)
bafc431c518cfb1 drivers/firmware/xilinx/zynqmp-pm.c Ronak Jain 2026-11-27  130  		return ret;
bafc431c518cfb1 drivers/firmware/xilinx/zynqmp-pm.c Ronak Jain 2026-11-27  131  
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  132  	if (sip_svc_version >= SIP_SVC_PASSTHROUGH_VERSION) {
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  133  		ret = zynqmp_pm_invoke_fw_fn(PM_QUERY_DATA, ret_payload, 4,
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  134  					     qdata.qid, qdata.arg1,
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  135  					     qdata.arg2, qdata.arg3);
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  136  		/* To support backward compatibility */
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  137  		if (!ret && !ret_payload[0]) {
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  138  			/*
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  139  			 * TF-A passes return status on 0th index but
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  140  			 * api to get clock name reads data from 0th
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  141  			 * index so pass data at 0th index instead of
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  142  			 * return status
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  143  			 */
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  144  			if (qdata.qid == PM_QID_CLOCK_GET_NAME ||
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  145  			    qdata.qid == PM_QID_PINCTRL_GET_FUNCTION_NAME)
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  146  				i = 1;
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  147  
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  148  			for (; i < PAYLOAD_ARG_CNT; i++, out++)
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  149  				*out = ret_payload[i];
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  150  
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19 @151  			return ret;
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  152  		}
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  153  	}
f9627312e207216 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  154  
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  155  	ret = zynqmp_pm_invoke_fn(PM_QUERY_DATA, out, 4, qdata.qid,
92fb71333d5737d drivers/firmware/xilinx/zynqmp.c    Ronak Jain 2024-09-19  156  				  qdata.arg1, qdata.arg2, qdata.arg3);
f9627312e207216 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  157  
f9627312e207216 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  158  	/*
f9627312e207216 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  159  	 * For clock name query, all bytes in SMC response are clock name
f9627312e207216 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  160  	 * characters and return code is always success. For invalid clocks,
f9627312e207216 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  161  	 * clock name bytes would be zeros.
f9627312e207216 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  162  	 */
f9627312e207216 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  163  	return qdata.qid == PM_QID_CLOCK_GET_NAME ? 0 : ret;
f9627312e207216 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  164  }
6366c1bac3149c6 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2020-04-24  165  EXPORT_SYMBOL_GPL(zynqmp_pm_query_data);
f9627312e207216 drivers/firmware/xilinx/zynqmp.c    Rajan Vaja 2018-09-12  166  

:::::: The code at line 151 was first introduced by commit
:::::: 92fb71333d5737d0296fb968a653dfda4b225175 firmware: xilinx: add support for new SMC call format

:::::: TO: Ronak Jain <ronak.jain@amd.com>
:::::: CC: Michal Simek <michal.simek@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
