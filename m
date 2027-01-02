Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876568;
	b=mQw6e6q38SVaEMF3a4lmm+KC0eGsc3Be4aaDxbdIm7qjQzRGpJkoOQxL/+Q5AizBLc4U
	 t1ZxGSiSOTINYABODr3wWGieML3lJpCeMY0amai7DXXVCGJ5e5KEMbtKMBGR5iTV6pokk
	 ekAK5obRqTtUSCpFd7AUQMxwRZlu3zEwihe0zH0xQbV19fTtQGu1fLXITLaNbe2P/XzKy
	 I4ensyi/GM3rKAY3jROUEcPqe+vbprRWq+JXtPvtAhnXMtGocwst8P/TpX9ZtfjUN2Nq7
	 +CNOfWsCM+Q4/cMCdoEK4hSpp1kZqr+HLj0kCgCuftVR2KlOH/QWa//+z05CGqQpGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876568;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=2EL/LaIiREkI4hUIYBhy4xDHFcY6astlaa3JXEn2PzI=;
	b=wj58BtIxUa1OImEi5pADaaaFzmXDEPnEgPq/e+yXOBw398maRb3AS7HcN9yJLlHBK/J3
	 yzW3pCKWT+bpb2areA2IauiMWir5iB3RlDP8SwYX4yOSnxsox0LuoZJbABhE0gB4knUxH
	 dV97ESceGm0A8wKA+Ydmxs8wQAOmNE+VLziYqwMiQcb2FL+8jyHqr+OfBPmmvoTkSC0jL
	 lsM31JZqz9Uj8tzF/svgGsXWUN2FKFClmialbomIP+GWOnYrCaW2OhtZwnyNA4HJkbj8M
	 3+lXxDlF4fACDdKbHXWx33Go6F5IN64jW3PvLLMDcMC/THRH5mm25s9OYLagXyOArlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZRmF55y3;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D74606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 07:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZRmF55y3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798876567; x=1830412567;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=2EL/LaIiREkI4hUIYBhy4xDHFcY6astlaa3JXEn2PzI=;
  b=ZRmF55y3DdxxDna0bI5SqjSKvktlcTpausTndT1ypoDFGGi7gA21uClG
   0R00QLLH9xqr6NJfCZlTnsvSYt71h3srYk6E3HfJy4VvD3D7O0P/hPR2v
   EQsAd/O/imbxq9uFzrn3LGVIWh9+cB9ZQ8e1pKl8EynBKZtL4ge3/skHz
   1lyozNgNHbwAcFRKxv05wt2POqhrkGdnbxGlTbKmLFSlycGbejuzeLkAK
   lXaLpaCQKs6EKk37O1Jj/EZ1BxL7ftS/3cRr5rvViElUeEr5L2MlcEID+
   rVuCvOMA0SeqJ62yTkjM/F9efYjFe2FD8jZlsPlAi5NS/N4CPKEdjLThL
   w==;
X-CSE-ConnectionGUID: 4/wTewiXTqyi159iVDdHIw==
X-CSE-MsgGUID: diUqM+EtTgiJBFIVm/xNCA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7657947"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7657947"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:56:07 -0800
X-CSE-ConnectionGUID: Q3dWx3SNRCa3VVGJ3iCSpQ==
X-CSE-MsgGUID: 2YSSqd+2RHqUZt9srJe7jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21036416"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 01 Jan 2027 23:56:06 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjty7-000000001Br-2tkl;
	Sat, 02 Jan 2027 07:56:03 +0000
Date: Sat, 2 Jan 2027 08:55:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v2] HID: add Lenovo Legion M600s battery driver
Message-ID: <20270102085334.dvLrZoGV-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261226023231.514759-1-listout@listout.xyz>
References: <20261226023231.514759-1-listout@listout.xyz>
TO: Brahmajit Das <listout@listout.xyz>
TO: jikos@kernel.org
TO: bentiss@kernel.org
CC: linux-input@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Hi Brahmajit,

kernel test robot noticed the following build warnings:

[auto build test WARNING on hid/for-next]
[also build test WARNING on linus/master v7.4 next-20261229]
[cannot apply to linux-review/Brahmajit-Das/HID-add-Lenovo-Legion-M600s-battery-driver/20261225-233121]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Brahmajit-Das/HID-add-Lenovo-Legion-M600s-battery-driver/20261226-080231
base:   https://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git for-next
patch link:    https://lore.kernel.org/r/20261226023231.514759-1-listout%40listout.xyz
patch subject: [PATCH v2] HID: add Lenovo Legion M600s battery driver
:::::: branch date: 7 days ago
:::::: commit date: 7 days ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102085334.dvLrZoGV-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102085334.dvLrZoGV-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/hid/hid-lenovo-legion-mouse.c:87:1-20: legion_mouse_cmd() asserts &lm->lock is held but lacks __must_hold(&lm->lock) or __must_hold_shared(&lm->lock)
>> drivers/hid/hid-lenovo-legion-mouse.c:136:1-20: legion_mouse_update_battery() asserts &lm->lock is held but lacks __must_hold(&lm->lock) or __must_hold_shared(&lm->lock)

vim +87 drivers/hid/hid-lenovo-legion-mouse.c

258f7b60e4f362 Brahmajit Das 2026-12-26   80  
258f7b60e4f362 Brahmajit Das 2026-12-26   81  static int legion_mouse_cmd(struct legion_mouse *lm, u8 cmd, u8 *resp)
258f7b60e4f362 Brahmajit Das 2026-12-26   82  {
258f7b60e4f362 Brahmajit Das 2026-12-26   83  	unsigned long flags;
258f7b60e4f362 Brahmajit Das 2026-12-26   84  	u8 *buf;
258f7b60e4f362 Brahmajit Das 2026-12-26   85  	int ret;
258f7b60e4f362 Brahmajit Das 2026-12-26   86  
258f7b60e4f362 Brahmajit Das 2026-12-26  @87  	lockdep_assert_held(&lm->lock);
258f7b60e4f362 Brahmajit Das 2026-12-26   88  
258f7b60e4f362 Brahmajit Das 2026-12-26   89  	/* leading 0 = unnumbered report, stripped by the transport */
258f7b60e4f362 Brahmajit Das 2026-12-26   90  	buf = kzalloc(LEGION_REPORT_LEN + 1, GFP_KERNEL);
258f7b60e4f362 Brahmajit Das 2026-12-26   91  	if (!buf)
258f7b60e4f362 Brahmajit Das 2026-12-26   92  		return -ENOMEM;
258f7b60e4f362 Brahmajit Das 2026-12-26   93  	buf[1] = cmd;
258f7b60e4f362 Brahmajit Das 2026-12-26   94  
258f7b60e4f362 Brahmajit Das 2026-12-26   95  	/* usbhid does not resume an autosuspended device for output reports */
258f7b60e4f362 Brahmajit Das 2026-12-26   96  	ret = hid_hw_power(lm->hdev, PM_HINT_FULLON);
258f7b60e4f362 Brahmajit Das 2026-12-26   97  	if (ret < 0) {
258f7b60e4f362 Brahmajit Das 2026-12-26   98  		kfree(buf);
258f7b60e4f362 Brahmajit Das 2026-12-26   99  		return ret;
258f7b60e4f362 Brahmajit Das 2026-12-26  100  	}
258f7b60e4f362 Brahmajit Das 2026-12-26  101  
258f7b60e4f362 Brahmajit Das 2026-12-26  102  	spin_lock_irqsave(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  103  	reinit_completion(&lm->resp_done);
258f7b60e4f362 Brahmajit Das 2026-12-26  104  	lm->pending_cmd = cmd;
258f7b60e4f362 Brahmajit Das 2026-12-26  105  	spin_unlock_irqrestore(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  106  
258f7b60e4f362 Brahmajit Das 2026-12-26  107  	ret = hid_hw_output_report(lm->hdev, buf, LEGION_REPORT_LEN + 1);
258f7b60e4f362 Brahmajit Das 2026-12-26  108  	kfree(buf);
258f7b60e4f362 Brahmajit Das 2026-12-26  109  	if (ret < 0)
258f7b60e4f362 Brahmajit Das 2026-12-26  110  		goto out;
258f7b60e4f362 Brahmajit Das 2026-12-26  111  
258f7b60e4f362 Brahmajit Das 2026-12-26  112  	if (!wait_for_completion_timeout(&lm->resp_done,
258f7b60e4f362 Brahmajit Das 2026-12-26  113  					 msecs_to_jiffies(LEGION_CMD_TIMEOUT_MS))) {
258f7b60e4f362 Brahmajit Das 2026-12-26  114  		ret = -ETIMEDOUT;
258f7b60e4f362 Brahmajit Das 2026-12-26  115  		goto out;
258f7b60e4f362 Brahmajit Das 2026-12-26  116  	}
258f7b60e4f362 Brahmajit Das 2026-12-26  117  
258f7b60e4f362 Brahmajit Das 2026-12-26  118  	spin_lock_irqsave(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  119  	memcpy(resp, lm->resp, sizeof(lm->resp));
258f7b60e4f362 Brahmajit Das 2026-12-26  120  	spin_unlock_irqrestore(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  121  	ret = 0;
258f7b60e4f362 Brahmajit Das 2026-12-26  122  
258f7b60e4f362 Brahmajit Das 2026-12-26  123  out:
258f7b60e4f362 Brahmajit Das 2026-12-26  124  	spin_lock_irqsave(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  125  	lm->pending_cmd = 0;
258f7b60e4f362 Brahmajit Das 2026-12-26  126  	spin_unlock_irqrestore(&lm->rx_lock, flags);
258f7b60e4f362 Brahmajit Das 2026-12-26  127  	hid_hw_power(lm->hdev, PM_HINT_NORMAL);
258f7b60e4f362 Brahmajit Das 2026-12-26  128  	return ret;
258f7b60e4f362 Brahmajit Das 2026-12-26  129  }
258f7b60e4f362 Brahmajit Das 2026-12-26  130  
258f7b60e4f362 Brahmajit Das 2026-12-26  131  static void legion_mouse_update_battery(struct legion_mouse *lm)
258f7b60e4f362 Brahmajit Das 2026-12-26  132  {
258f7b60e4f362 Brahmajit Das 2026-12-26  133  	u8 resp[8];
258f7b60e4f362 Brahmajit Das 2026-12-26  134  	int ret;
258f7b60e4f362 Brahmajit Das 2026-12-26  135  
258f7b60e4f362 Brahmajit Das 2026-12-26 @136  	lockdep_assert_held(&lm->lock);
258f7b60e4f362 Brahmajit Das 2026-12-26  137  
258f7b60e4f362 Brahmajit Das 2026-12-26  138  	/*
258f7b60e4f362 Brahmajit Das 2026-12-26  139  	 * Rate-limit queries rather than successes: a sleeping mouse does not
258f7b60e4f362 Brahmajit Das 2026-12-26  140  	 * answer, and every property read would otherwise wait for the timeout.
258f7b60e4f362 Brahmajit Das 2026-12-26  141  	 */
258f7b60e4f362 Brahmajit Das 2026-12-26  142  	if (lm->queried && time_before(jiffies, lm->last_query + LEGION_CACHE_TIME))
258f7b60e4f362 Brahmajit Das 2026-12-26  143  		return;
258f7b60e4f362 Brahmajit Das 2026-12-26  144  
258f7b60e4f362 Brahmajit Das 2026-12-26  145  	lm->queried = true;
258f7b60e4f362 Brahmajit Das 2026-12-26  146  	lm->last_query = jiffies;
258f7b60e4f362 Brahmajit Das 2026-12-26  147  
258f7b60e4f362 Brahmajit Das 2026-12-26  148  	ret = legion_mouse_cmd(lm, LEGION_CMD_BATTERY, resp);
258f7b60e4f362 Brahmajit Das 2026-12-26  149  	if (ret) {
258f7b60e4f362 Brahmajit Das 2026-12-26  150  		/* mouse asleep or out of range: keep the last known values */
258f7b60e4f362 Brahmajit Das 2026-12-26  151  		hid_dbg(lm->hdev, "battery query failed: %d\n", ret);
258f7b60e4f362 Brahmajit Das 2026-12-26  152  		return;
258f7b60e4f362 Brahmajit Das 2026-12-26  153  	}
258f7b60e4f362 Brahmajit Das 2026-12-26  154  
258f7b60e4f362 Brahmajit Das 2026-12-26  155  	hid_dbg(lm->hdev, "battery response: %*ph\n", (int)sizeof(resp), resp);
258f7b60e4f362 Brahmajit Das 2026-12-26  156  
258f7b60e4f362 Brahmajit Das 2026-12-26  157  	if (resp[1] != LEGION_STATUS_OK ||
258f7b60e4f362 Brahmajit Das 2026-12-26  158  	    FIELD_GET(LEGION_BATT_CAPACITY, resp[4]) > 100)
258f7b60e4f362 Brahmajit Das 2026-12-26  159  		return;
258f7b60e4f362 Brahmajit Das 2026-12-26  160  
258f7b60e4f362 Brahmajit Das 2026-12-26  161  	lm->charging = resp[4] & LEGION_BATT_CHARGING;
258f7b60e4f362 Brahmajit Das 2026-12-26  162  	lm->capacity = FIELD_GET(LEGION_BATT_CAPACITY, resp[4]);
258f7b60e4f362 Brahmajit Das 2026-12-26  163  	lm->voltage_mv = get_unaligned_le16(&resp[2]);
258f7b60e4f362 Brahmajit Das 2026-12-26  164  	lm->valid = true;
258f7b60e4f362 Brahmajit Das 2026-12-26  165  }
258f7b60e4f362 Brahmajit Das 2026-12-26  166  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
