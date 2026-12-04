Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346698;
	b=q/tYgh8M+v/PnmKJCPXAPQJ6PZ/3Gm8TxQNqlVwTthgJbxiXrY4p7qbcyoF0v8n7Fdam
	 BRjl8dDKwfOftKnpeQjHN+aBckFSDmnH1Jd5jT1bWeP253F/ObMhZMBJSAVCgAZit2IYH
	 Bagvo1QI0QbhVXRktpIi+qGzBPOugJzKf3fGfXwFOE1w9nBc9UKvMp+zfKYy+aq45ZVb+
	 uz2/GRP/L226CS4hrAJAZ1U/3TM2qJE9K40WKMQuNE/Wm1jYT7aFs7mxNpE4rdmkczncS
	 uDS40gdzv17ueFhkFcDrShAdxFIARtbILerFQU15EcpQA29or5YdwueOoI/CX8v3kGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346698;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Tiuuon5andO5dAw3cfZPOqNu6Uy7rvbUnX26hG6VrTU=;
	b=LgnMHeP0o7Z273wUkdxpbOg/GL6SHIjDPvvtHBZGdL4JyiwLIXks8IAsuEHV9mU4jvx9
	 /FYO+X/y1y8WeGK8t+c2w35nQNC8BTz8/7+uzlN8Da9yzZ8FCNR732fSZnZXeHV/6EW1/
	 RUhEZAEWFCn3enw3N/0YJmhQxY/eG4/J1g7tWAwJFpCWbakrPNOKINRWzpU8pvTqjpNOm
	 loODEYtbxKHXVtvfwsGm7DdjG3iTtsC97TaKLe4eqaxBvLjhoy78aGy7dCzOxxhmsCx9h
	 3mTeuHrDbauuHdxvbRbK1DNwQ0pE0TyJHA8lMEyfSCl/8xpvpVOvw4OTXEIcNA5DuuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPDoEPSk;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB4A606A32C
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 01:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB4A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPDoEPSk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796346698; x=1827882698;
  h=date:from:to:cc:subject:message-id;
  bh=6Ohd3rZQG+rdEoL32qgYkxLndvgSLoirSFcGBiGN7MI=;
  b=cPDoEPSkdIJklmw4HmnSdCt71pnU3XtlB7Rm0VYnYwx/Qh1ZviWRn4W9
   qFShH6mmPLnFPQwmXnEWzgQg+e22+ojXhfmB0ewfw+YVHb3tV1C7/gUc2
   YTm3gdvCDmNdSlJ5B6jf3pk4CfEoz03iPnkwkYBWEUpW20QCrqiGfUrn1
   V9ULBB0jDqi+l5+uK2mhA2JU81uy4jYg8Dp21zygTTq3UffEBsOmUOhkq
   n4eQRntVSnILVn0T07uwEFa9gS+FjlVFOe/oBfzUaml77gTcUY2eYKx90
   ahDojWJpJ8Aoch0LPrwHFOSmQc3XJQ01JoNa1eMgdBaNL96E+fpiQvtA3
   A==;
X-CSE-ConnectionGUID: O9j8UgkqQuWARimpOfjgTg==
X-CSE-MsgGUID: GyCOCxrkRtijnzFcn76tMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="44798"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="44798"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:11:36 -0800
X-CSE-ConnectionGUID: r5g2zbE5SrepbBRsG8A++w==
X-CSE-MsgGUID: 1uOjmkG/Ss2W2HBqdHLs4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15598312"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 17:11:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHpk-0000000046i-3JaZ;
	Fri, 04 Dec 2026 01:11:32 +0000
Date: Fri, 04 Dec 2026 02:11:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/accel/qaic/qaic_ssr.c:102:29: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261204020236.BNhTccEt-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jeffrey Hugo <jhugo@codeaurora.org>
CC: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
CC: Pranjal Ramajor Asha Kanojiya <quic_pkanojiy@quicinc.com>
CC: Troy Hanson <quic_thanson@quicinc.com>
CC: Aswin Venkatesan <aswivenk@qti.qualcomm.com>
CC: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
CC: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 9675093acea04c7b51ac3a646c7d0ba376b000d6 accel/qaic: Implement basic SSR handling
date:   1 year, 1 month ago
:::::: branch date: 8 hours ago
:::::: commit date: 1 year, 1 month ago
config: openrisc-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204020236.BNhTccEt-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204020236.BNhTccEt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9675093acea0 ("accel/qaic: Implement basic SSR handling")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204020236.BNhTccEt-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/accel/qaic/qaic_ssr.c:102:29: sparse: sparse: Initializer entry defined twice
   drivers/accel/qaic/qaic_ssr.c:102:29: sparse:   also defined here
   drivers/accel/qaic/qaic_ssr.c:141:29: sparse: sparse: Initializer entry defined twice
   drivers/accel/qaic/qaic_ssr.c:141:29: sparse:   also defined here
   drivers/accel/qaic/qaic_ssr.c:181:16: sparse: sparse: Initializer entry defined twice
   drivers/accel/qaic/qaic_ssr.c:181:16: sparse:   also defined here

vim +102 drivers/accel/qaic/qaic_ssr.c

9675093acea04c Jeff Hugo 2025-10-31   74  
9675093acea04c Jeff Hugo 2025-10-31   75  static void ssr_worker(struct work_struct *work)
9675093acea04c Jeff Hugo 2025-10-31   76  {
9675093acea04c Jeff Hugo 2025-10-31   77  	struct ssr_resp *resp = container_of(work, struct ssr_resp, work);
9675093acea04c Jeff Hugo 2025-10-31   78  	struct ssr_hdr *hdr = (struct ssr_hdr *)resp->data;
9675093acea04c Jeff Hugo 2025-10-31   79  	struct ssr_debug_transfer_info_rsp *debug_rsp;
9675093acea04c Jeff Hugo 2025-10-31   80  	struct qaic_device *qdev = resp->qdev;
9675093acea04c Jeff Hugo 2025-10-31   81  	struct ssr_event_rsp *event_rsp;
9675093acea04c Jeff Hugo 2025-10-31   82  	struct dma_bridge_chan *dbc;
9675093acea04c Jeff Hugo 2025-10-31   83  	struct ssr_event *event;
9675093acea04c Jeff Hugo 2025-10-31   84  	u32 ssr_event_ack;
9675093acea04c Jeff Hugo 2025-10-31   85  	int ret;
9675093acea04c Jeff Hugo 2025-10-31   86  
9675093acea04c Jeff Hugo 2025-10-31   87  	le32_to_cpus(&hdr->cmd);
9675093acea04c Jeff Hugo 2025-10-31   88  	le32_to_cpus(&hdr->len);
9675093acea04c Jeff Hugo 2025-10-31   89  	le32_to_cpus(&hdr->dbc_id);
9675093acea04c Jeff Hugo 2025-10-31   90  
9675093acea04c Jeff Hugo 2025-10-31   91  	if (hdr->len > SSR_RESP_MSG_SZ)
9675093acea04c Jeff Hugo 2025-10-31   92  		goto out;
9675093acea04c Jeff Hugo 2025-10-31   93  
9675093acea04c Jeff Hugo 2025-10-31   94  	if (hdr->dbc_id >= qdev->num_dbc)
9675093acea04c Jeff Hugo 2025-10-31   95  		goto out;
9675093acea04c Jeff Hugo 2025-10-31   96  
9675093acea04c Jeff Hugo 2025-10-31   97  	dbc = &qdev->dbc[hdr->dbc_id];
9675093acea04c Jeff Hugo 2025-10-31   98  
9675093acea04c Jeff Hugo 2025-10-31   99  	switch (hdr->cmd) {
9675093acea04c Jeff Hugo 2025-10-31  100  	case DEBUG_TRANSFER_INFO:
9675093acea04c Jeff Hugo 2025-10-31  101  		/* Decline crash dump request from the device */
9675093acea04c Jeff Hugo 2025-10-31 @102  		debug_rsp = kmalloc(sizeof(*debug_rsp), GFP_KERNEL);
9675093acea04c Jeff Hugo 2025-10-31  103  		if (!debug_rsp)
9675093acea04c Jeff Hugo 2025-10-31  104  			break;
9675093acea04c Jeff Hugo 2025-10-31  105  
9675093acea04c Jeff Hugo 2025-10-31  106  		debug_rsp->hdr.cmd = cpu_to_le32(DEBUG_TRANSFER_INFO_RSP);
9675093acea04c Jeff Hugo 2025-10-31  107  		debug_rsp->hdr.len = cpu_to_le32(sizeof(*debug_rsp));
9675093acea04c Jeff Hugo 2025-10-31  108  		debug_rsp->hdr.dbc_id = cpu_to_le32(event->hdr.dbc_id);
9675093acea04c Jeff Hugo 2025-10-31  109  		debug_rsp->ret = cpu_to_le32(1);
9675093acea04c Jeff Hugo 2025-10-31  110  
9675093acea04c Jeff Hugo 2025-10-31  111  		ret = mhi_queue_buf(qdev->ssr_ch, DMA_TO_DEVICE,
9675093acea04c Jeff Hugo 2025-10-31  112  				    debug_rsp, sizeof(*debug_rsp), MHI_EOT);
9675093acea04c Jeff Hugo 2025-10-31  113  		if (ret) {
9675093acea04c Jeff Hugo 2025-10-31  114  			pci_warn(qdev->pdev, "Could not send DEBUG_TRANSFER_INFO_RSP %d\n", ret);
9675093acea04c Jeff Hugo 2025-10-31  115  			kfree(debug_rsp);
9675093acea04c Jeff Hugo 2025-10-31  116  		}
9675093acea04c Jeff Hugo 2025-10-31  117  		return;
9675093acea04c Jeff Hugo 2025-10-31  118  	case SSR_EVENT:
9675093acea04c Jeff Hugo 2025-10-31  119  		event = (struct ssr_event *)hdr;
9675093acea04c Jeff Hugo 2025-10-31  120  		le32_to_cpus(&event->event);
9675093acea04c Jeff Hugo 2025-10-31  121  		ssr_event_ack = event->event;
9675093acea04c Jeff Hugo 2025-10-31  122  
9675093acea04c Jeff Hugo 2025-10-31  123  		switch (event->event) {
9675093acea04c Jeff Hugo 2025-10-31  124  		case BEFORE_SHUTDOWN:
9675093acea04c Jeff Hugo 2025-10-31  125  			set_dbc_state(qdev, hdr->dbc_id, DBC_STATE_BEFORE_SHUTDOWN);
9675093acea04c Jeff Hugo 2025-10-31  126  			qaic_dbc_enter_ssr(qdev, hdr->dbc_id);
9675093acea04c Jeff Hugo 2025-10-31  127  			break;
9675093acea04c Jeff Hugo 2025-10-31  128  		case AFTER_SHUTDOWN:
9675093acea04c Jeff Hugo 2025-10-31  129  			set_dbc_state(qdev, hdr->dbc_id, DBC_STATE_AFTER_SHUTDOWN);
9675093acea04c Jeff Hugo 2025-10-31  130  			break;
9675093acea04c Jeff Hugo 2025-10-31  131  		case BEFORE_POWER_UP:
9675093acea04c Jeff Hugo 2025-10-31  132  			set_dbc_state(qdev, hdr->dbc_id, DBC_STATE_BEFORE_POWER_UP);
9675093acea04c Jeff Hugo 2025-10-31  133  			break;
9675093acea04c Jeff Hugo 2025-10-31  134  		case AFTER_POWER_UP:
9675093acea04c Jeff Hugo 2025-10-31  135  			set_dbc_state(qdev, hdr->dbc_id, DBC_STATE_AFTER_POWER_UP);
9675093acea04c Jeff Hugo 2025-10-31  136  			break;
9675093acea04c Jeff Hugo 2025-10-31  137  		default:
9675093acea04c Jeff Hugo 2025-10-31  138  			break;
9675093acea04c Jeff Hugo 2025-10-31  139  		}
9675093acea04c Jeff Hugo 2025-10-31  140  
9675093acea04c Jeff Hugo 2025-10-31  141  		event_rsp = kmalloc(sizeof(*event_rsp), GFP_KERNEL);
9675093acea04c Jeff Hugo 2025-10-31  142  		if (!event_rsp)
9675093acea04c Jeff Hugo 2025-10-31  143  			break;
9675093acea04c Jeff Hugo 2025-10-31  144  
9675093acea04c Jeff Hugo 2025-10-31  145  		event_rsp->hdr.cmd = cpu_to_le32(SSR_EVENT_RSP);
9675093acea04c Jeff Hugo 2025-10-31  146  		event_rsp->hdr.len = cpu_to_le32(sizeof(*event_rsp));
9675093acea04c Jeff Hugo 2025-10-31  147  		event_rsp->hdr.dbc_id = cpu_to_le32(hdr->dbc_id);
9675093acea04c Jeff Hugo 2025-10-31  148  		event_rsp->event = cpu_to_le32(ssr_event_ack);
9675093acea04c Jeff Hugo 2025-10-31  149  
9675093acea04c Jeff Hugo 2025-10-31  150  		ret = mhi_queue_buf(qdev->ssr_ch, DMA_TO_DEVICE, event_rsp, sizeof(*event_rsp),
9675093acea04c Jeff Hugo 2025-10-31  151  				    MHI_EOT);
9675093acea04c Jeff Hugo 2025-10-31  152  		if (ret)
9675093acea04c Jeff Hugo 2025-10-31  153  			kfree(event_rsp);
9675093acea04c Jeff Hugo 2025-10-31  154  
9675093acea04c Jeff Hugo 2025-10-31  155  		if (event->event == AFTER_POWER_UP) {
9675093acea04c Jeff Hugo 2025-10-31  156  			qaic_dbc_exit_ssr(qdev);
9675093acea04c Jeff Hugo 2025-10-31  157  			set_dbc_state(qdev, hdr->dbc_id, DBC_STATE_IDLE);
9675093acea04c Jeff Hugo 2025-10-31  158  		}
9675093acea04c Jeff Hugo 2025-10-31  159  
9675093acea04c Jeff Hugo 2025-10-31  160  		break;
9675093acea04c Jeff Hugo 2025-10-31  161  	default:
9675093acea04c Jeff Hugo 2025-10-31  162  		break;
9675093acea04c Jeff Hugo 2025-10-31  163  	}
9675093acea04c Jeff Hugo 2025-10-31  164  
9675093acea04c Jeff Hugo 2025-10-31  165  out:
9675093acea04c Jeff Hugo 2025-10-31  166  	ret = mhi_queue_buf(qdev->ssr_ch, DMA_FROM_DEVICE, resp->data, SSR_RESP_MSG_SZ, MHI_EOT);
9675093acea04c Jeff Hugo 2025-10-31  167  	if (ret)
9675093acea04c Jeff Hugo 2025-10-31  168  		kfree(resp);
9675093acea04c Jeff Hugo 2025-10-31  169  }
9675093acea04c Jeff Hugo 2025-10-31  170  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
