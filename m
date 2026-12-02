Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216951;
	b=1W0geFPzc8BdFQF7qSSCcuvN5AiYEELIj1w4TyKAwVG6aAlyW1maU8k8UvavqPvbj6I9
	 At3/v3MhU9BDoP6GrOBWM6P/HIGr9+17S/ktRJlGpLVH5iCc4PYeI886NfH+QxdgTIDoL
	 J4Ozz9/rLDSdSdHZdjIRWGAYzo05KEtrRitsO+4Roj2+gnVqP6sZ4OM74DywiI7W+8cHX
	 /wDtNn3qB9uSbCx2mcE5wqhHu6/nbUWTRVu6FSVOtgiez7TtFc60zXP1ep/3zq17Nw0+N
	 82LXvSLNySNQYM+cNqh/nG7OXkMjhDICqton3zDDK/VxMVa/U2Cg0dgl4tEf/GMf5Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216951;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wROomDPeDvYazOnfVdwxEnl6/dHEQX7kp16Vh0rY2Bs=;
	b=pHvyIuohmRUDbZv9g9engo6dpA5I0khIfCNgt1HwwvNP1UF8JYOFC3RLX3evOqz6lQmC
	 sZMgDvTVEsuFE+so95MpLXT9Nce5YKz/3WdbU8H4LvYVazbLSvenKTTOF23+EST7HK8Sq
	 HV27+pwjnDSz83uqLIXw5/vmETFTeWJAG2yfu2MQbLgVuQ5UjOWCI7Ey8sSl5yCx5BxND
	 umFIp/+bb5AkSnuRSbQ2ImFC4KS7ayC0shsQnTXkWiJCl8fXujVLQx4WbA2dbjkqOzxwd
	 z0+k9pGMRtNJxVgg3TB5N+K9KXPTYcPGunVyYAsMwCvxtvA38HGhZBP5cOokxFrubXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FeI5xyE0;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A30E606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 13:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A30E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FeI5xyE0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796216951; x=1827752951;
  h=date:from:to:cc:subject:message-id;
  bh=wROomDPeDvYazOnfVdwxEnl6/dHEQX7kp16Vh0rY2Bs=;
  b=FeI5xyE05cbUzUeTODQu2z8z+EsQFxggWSgW0oyBDHAuQhm8eCD5mXVt
   BtrBYs2HvBC1oxQXsTqxO93EHchKYT0z6/k7z5Pu3wB3UUr3mPEVK8dNy
   WzTdeC3QOy0xE+cWHMw03Q3CszpdJ3oGVXJAMQd8AtMav9ZJUYnnPIueX
   1hU9Tmh1j9UCmmEkPO8lyEzf2E216YYo5UDEk0dCM3saNe/lbzIH0HDIG
   O1vN1PKm53LvVitabwNt2vXAXUhYscG/ZOp19NyeFvnowPtKXrKK+rYZh
   1hdjDiMTawtFuTHA+xR6qIjxiBVcwWOYU0ycWmIbWfGFB08bsMfWNZ5v6
   Q==;
X-CSE-ConnectionGUID: RDpNOmqnSSy4+ptoV2N0Pw==
X-CSE-MsgGUID: vWZvb7gLQe2uG5euthOuNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5211993"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5211993"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 05:09:10 -0800
X-CSE-ConnectionGUID: rKVcJsynTgG7jcxcoG/NjQ==
X-CSE-MsgGUID: PO2byHyORWaQ/NIjUS/tXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13750892"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 05:09:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYk54-000000002zu-2lVy;
	Wed, 02 Dec 2026 13:09:06 +0000
Date: Wed, 02 Dec 2026 14:09:05 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hid/hid-lenovo-go.c:295:18: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261202140440.0ZQcstIf-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/hid/hid-lenovo-go.c:295:18: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "Derek J. Clark" <derekjohn.clark@gmail.com>
CC: Jiri Kosina <jikos@kernel.org>
CC: Mark Pearson <mpearson-lenovo@squebb.ca>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: d69ccfcbc9551988190895bc125a8bf709aa5931 HID: hid-lenovo-go: Add Lenovo Legion Go Series HID Driver
date:   9 months ago
:::::: branch date: 20 hours ago
:::::: commit date: 9 months ago
config: alpha-randconfig-r2311-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202140440.0ZQcstIf-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 14.4.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202140440.0ZQcstIf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d69ccfcbc955 ("HID: hid-lenovo-go: Add Lenovo Legion Go Series HID Driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202140440.0ZQcstIf-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hid/hid-lenovo-go.c:295:18: sparse: warning: Initializer entry defined twice
   drivers/hid/hid-lenovo-go.c:295:18: sparse:   also defined here

vim +295 drivers/hid/hid-lenovo-go.c

d69ccfcbc95519 Derek J. Clark 2026-03-10  280  
d69ccfcbc95519 Derek J. Clark 2026-03-10  281  static int mcu_property_out(struct hid_device *hdev, u8 id, u8 command,
d69ccfcbc95519 Derek J. Clark 2026-03-10  282  			    u8 index, enum dev_type device, u8 *data, size_t len)
d69ccfcbc95519 Derek J. Clark 2026-03-10  283  {
d69ccfcbc95519 Derek J. Clark 2026-03-10  284  	unsigned char *dmabuf __free(kfree) = NULL;
d69ccfcbc95519 Derek J. Clark 2026-03-10  285  	u8 header[] = { GO_OUTPUT_REPORT_ID, id, command, index, device };
d69ccfcbc95519 Derek J. Clark 2026-03-10  286  	size_t header_size = ARRAY_SIZE(header);
d69ccfcbc95519 Derek J. Clark 2026-03-10  287  	int timeout = 50;
d69ccfcbc95519 Derek J. Clark 2026-03-10  288  	int ret;
d69ccfcbc95519 Derek J. Clark 2026-03-10  289  
d69ccfcbc95519 Derek J. Clark 2026-03-10  290  	if (header_size + len > GO_PACKET_SIZE)
d69ccfcbc95519 Derek J. Clark 2026-03-10  291  		return -EINVAL;
d69ccfcbc95519 Derek J. Clark 2026-03-10  292  
d69ccfcbc95519 Derek J. Clark 2026-03-10  293  	guard(mutex)(&drvdata.cfg_mutex);
d69ccfcbc95519 Derek J. Clark 2026-03-10  294  	/* We can't use a devm_alloc reusable buffer without side effects during suspend */
d69ccfcbc95519 Derek J. Clark 2026-03-10 @295  	dmabuf = kzalloc(GO_PACKET_SIZE, GFP_KERNEL);
d69ccfcbc95519 Derek J. Clark 2026-03-10  296  	if (!dmabuf)
d69ccfcbc95519 Derek J. Clark 2026-03-10  297  		return -ENOMEM;
d69ccfcbc95519 Derek J. Clark 2026-03-10  298  
d69ccfcbc95519 Derek J. Clark 2026-03-10  299  	memcpy(dmabuf, header, header_size);
d69ccfcbc95519 Derek J. Clark 2026-03-10  300  	memcpy(dmabuf + header_size, data, len);
d69ccfcbc95519 Derek J. Clark 2026-03-10  301  
d69ccfcbc95519 Derek J. Clark 2026-03-10  302  	dev_dbg(&hdev->dev, "Send data as raw output report: [%*ph]\n",
d69ccfcbc95519 Derek J. Clark 2026-03-10  303  		GO_PACKET_SIZE, dmabuf);
d69ccfcbc95519 Derek J. Clark 2026-03-10  304  
d69ccfcbc95519 Derek J. Clark 2026-03-10  305  	ret = hid_hw_output_report(hdev, dmabuf, GO_PACKET_SIZE);
d69ccfcbc95519 Derek J. Clark 2026-03-10  306  	if (ret < 0)
d69ccfcbc95519 Derek J. Clark 2026-03-10  307  		return ret;
d69ccfcbc95519 Derek J. Clark 2026-03-10  308  
d69ccfcbc95519 Derek J. Clark 2026-03-10  309  	ret = ret == GO_PACKET_SIZE ? 0 : -EINVAL;
d69ccfcbc95519 Derek J. Clark 2026-03-10  310  	if (ret)
d69ccfcbc95519 Derek J. Clark 2026-03-10  311  		return ret;
d69ccfcbc95519 Derek J. Clark 2026-03-10  312  
d69ccfcbc95519 Derek J. Clark 2026-03-10  313  	ret = wait_for_completion_interruptible_timeout(&drvdata.send_cmd_complete,
d69ccfcbc95519 Derek J. Clark 2026-03-10  314  							msecs_to_jiffies(timeout));
d69ccfcbc95519 Derek J. Clark 2026-03-10  315  
d69ccfcbc95519 Derek J. Clark 2026-03-10  316  	if (ret == 0) /* timeout occurred */
d69ccfcbc95519 Derek J. Clark 2026-03-10  317  		ret = -EBUSY;
d69ccfcbc95519 Derek J. Clark 2026-03-10  318  
d69ccfcbc95519 Derek J. Clark 2026-03-10  319  	reinit_completion(&drvdata.send_cmd_complete);
d69ccfcbc95519 Derek J. Clark 2026-03-10  320  	return 0;
d69ccfcbc95519 Derek J. Clark 2026-03-10  321  }
d69ccfcbc95519 Derek J. Clark 2026-03-10  322  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
