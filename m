Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143779;
	b=ESenRofPbxKCoJIZZx0qMZLqvv+sr4s3ZAl5kzSRxycNteuFksLhr3HNYbn1cGvMGtTm
	 m7kJMK4y9ET19qC2ZSAnpnUlwfZDdrdJZuayeFymN7L0lX+QK6YqZ5+M1Zcb19zsShZFK
	 D6oHrVTG3oAF0feVP04CcJusUnqQUL6/XJluVDsDAro4G0nsb8LbJtiFRoJWFPoAr37ph
	 xR9gN+E8pD8Ho7TIQfzFaHvl0Zr1mdS8DxUXTPurpt8nu3iojn25+ja/1kwJRkRHOKPcg
	 nZWrucFuxZxGUdjcE/6XyqGJg2ewFXGvrzaskGnZkGpD7bFQnjzku+IBKI+Ir1WLaiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lvDyrmBBSXJJydq5GjzTawPhnCtD6HNl7hTQXeYYWeg=;
	b=yO7Gg+bZXVNBBJ/9GE0uO0iRvd6sKgcuU2HjAwhw79paQ1gmGkScps2UhqVE4Hu3E/SN
	 vjiKvplZsC5FqSNCUzfNFMpI7JO36xOM6GJMXqUM2hE9Gdel/OqUYfanKJVlXOSo2c0W6
	 a1GWpTIH9kQda3zjAl8TFwZJ3BtrPt0JIOLYVcBgPV0ITnrYBlxfxPssyBRco6OxTNlpZ
	 I7AnpGUJ8TP/vPtMYiMDaSBMCYyj+V29qtlgp0dBMABH7e+yncxX18YPOGz1M+0cJ5qPn
	 3xjJI6kG8Qy5ftBkO3O9Oko5U/FRSY0rtcfDFa9wKUE6SWgQUZcE41zUExAEdBghlNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="OaVwng/7";
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122B1606A33D
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 16:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122B1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OaVwng/7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796143778; x=1827679778;
  h=date:from:to:cc:subject:message-id;
  bh=lvDyrmBBSXJJydq5GjzTawPhnCtD6HNl7hTQXeYYWeg=;
  b=OaVwng/7t4MS6J9jh9wI0DA/y37DVuFOzPcXV/0HKYwiC7LSzS+VVBiz
   k5+3AisUcXd9NP2n+9XJjdjbTJqSWozVEAi5ah2BS9yCQvEa/AimgJ6re
   kka44ORKG3HGoR0XS4DMWa3HRJf+AXGzLKIXrxNMFlIlsJO//JBbJmnG5
   SamzwH45uuZwFod/6i/KAGHZ8NL0wZLe7MvjMGUsSDDhG0yD0abhMJEkz
   j3rTOPGHcKXUJSP3ki91RHW0LKZ6kctnlU/cBvic7+XbYvRGqtNGLQxoU
   7saSOFJ0r+TXXUnHZES/X3Xwm37uYDMMkAdrydUiHzh1MaITic9X/PMkW
   Q==;
X-CSE-ConnectionGUID: fnc1ZYlzRIG1xWWUxU38Bg==
X-CSE-MsgGUID: atHEOsz0RGqBf+2/OxZa4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4917905"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4917905"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:49:37 -0800
X-CSE-ConnectionGUID: 7Vvq+UGDT0OA2xGB98CF9A==
X-CSE-MsgGUID: Xu/9KfGsTuC2G/ZOWWhGeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13225770"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 01 Dec 2026 08:49:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYR2s-0000000023m-2crR;
	Tue, 01 Dec 2026 16:49:34 +0000
Date: Tue, 01 Dec 2026 17:48:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpib/agilent_82357a/agilent_82357a.c:233:20: sparse:
 warning: Initializer entry defined twice
Message-ID: <20261201174804.YXISmcz2-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/gpib/agilent_82357a/agilent_82357a.c:233:20: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Dave Penkler <dpenkler@gmail.com>

Hi Dave,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: e6ab504633e4c06e35377ecf3c8cbc304de79858 staging: gpib: Destage gpib
date:   1 year ago
:::::: branch date: 20 hours ago
:::::: commit date: 1 year ago
config: i386-randconfig-2300-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201174804.YXISmcz2-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201174804.YXISmcz2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e6ab504633e4 ("staging: gpib: Destage gpib")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201174804.YXISmcz2-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpib/agilent_82357a/agilent_82357a.c:233:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:233:20: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:258:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:258:19: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:306:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:306:20: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:337:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:337:19: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:378:23: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:378:23: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:448:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:448:20: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:480:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:480:19: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:562:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:562:20: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:655:23: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:655:23: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:1146:36: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:1146:36: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:1199:31: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:1199:31: sparse:   also defined here
   drivers/gpib/agilent_82357a/agilent_82357a.c:1498:16: sparse: warning: Initializer entry defined twice
   drivers/gpib/agilent_82357a/agilent_82357a.c:1498:16: sparse:   also defined here
--
>> drivers/gpib/ni_usb/ni_usb_gpib.c:536:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:536:20: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:557:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:557:19: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:619:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:619:20: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:657:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:657:19: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:752:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:752:20: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:786:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:786:19: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:858:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:858:20: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:885:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:885:19: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:961:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:961:20: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:984:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:984:19: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1022:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1022:20: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1043:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1043:19: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1135:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1135:20: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1150:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1150:19: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1229:18: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1229:18: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1256:18: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1256:18: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1368:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1368:20: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1386:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1386:19: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1532:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1532:20: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1558:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1558:19: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1662:31: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1662:31: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1797:18: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1797:18: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1863:18: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1863:18: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1942:19: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1942:19: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:1946:20: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:1946:20: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:2001:18: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:2001:18: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:2162:18: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:2162:18: sparse:   also defined here
   drivers/gpib/ni_usb/ni_usb_gpib.c:2447:16: sparse: warning: Initializer entry defined twice
   drivers/gpib/ni_usb/ni_usb_gpib.c:2447:16: sparse:   also defined here

vim +233 drivers/gpib/agilent_82357a/agilent_82357a.c

4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  212  
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  213  static int agilent_82357a_write_registers(struct agilent_82357a_priv *a_priv,
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  214  					  const struct agilent_82357a_register_pairlet *writes,
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  215  					  int num_writes)
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  216  {
fbae7090f30c1bd drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-11-04  217  	struct usb_device *usb_dev = interface_to_usbdev(a_priv->bus_interface);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  218  	int retval;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  219  	u8 *out_data, *in_data;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  220  	int out_data_length, in_data_length;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  221  	int bytes_written, bytes_read;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  222  	int i = 0;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  223  	int j;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  224  	static const int bytes_per_write = 2;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  225  	static const int header_length = 2;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  226  	static const int max_writes = 31;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  227  
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  228  	if (num_writes > max_writes) {
50a6ed0494bc082 drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2025-02-14  229  		dev_err(&usb_dev->dev, "bug! num_writes=%i too large\n", num_writes);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  230  		return -EIO;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  231  	}
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  232  	out_data_length = num_writes * bytes_per_write + header_length;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18 @233  	out_data = kmalloc(out_data_length, GFP_KERNEL);
fbae7090f30c1bd drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-11-04  234  	if (!out_data)
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  235  		return -ENOMEM;
fbae7090f30c1bd drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-11-04  236  
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  237  	out_data[i++] = DATA_PIPE_CMD_WR_REGS;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  238  	out_data[i++] = num_writes;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  239  	for (j = 0; j < num_writes; j++)	{
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  240  		out_data[i++] = writes[j].address;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  241  		out_data[i++] = writes[j].value;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  242  	}
50a6ed0494bc082 drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2025-02-14  243  
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  244  	retval = mutex_lock_interruptible(&a_priv->bulk_transfer_lock);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  245  	if (retval) {
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  246  		kfree(out_data);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  247  		return retval;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  248  	}
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  249  	retval = agilent_82357a_send_bulk_msg(a_priv, out_data, i, &bytes_written, 1000);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  250  	kfree(out_data);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  251  	if (retval) {
50a6ed0494bc082 drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2025-02-14  252  		dev_err(&usb_dev->dev, "send_bulk_msg returned %i, bytes_written=%i, i=%i\n",
50a6ed0494bc082 drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2025-02-14  253  			retval, bytes_written, i);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  254  		mutex_unlock(&a_priv->bulk_transfer_lock);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  255  		return retval;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  256  	}
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  257  	in_data_length = 0x20;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  258  	in_data = kmalloc(in_data_length, GFP_KERNEL);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  259  	if (!in_data) {
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  260  		mutex_unlock(&a_priv->bulk_transfer_lock);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  261  		return -ENOMEM;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  262  	}
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  263  	retval = agilent_82357a_receive_bulk_msg(a_priv, in_data, in_data_length,
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  264  						 &bytes_read, 1000);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  265  	mutex_unlock(&a_priv->bulk_transfer_lock);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  266  
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  267  	if (retval) {
50a6ed0494bc082 drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2025-02-14  268  		dev_err(&usb_dev->dev, "receive_bulk_msg returned %i, bytes_read=%i\n",
50a6ed0494bc082 drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2025-02-14  269  			retval, bytes_read);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  270  		agilent_82357a_dump_raw_block(in_data, bytes_read);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  271  		kfree(in_data);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  272  		return -EIO;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  273  	}
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  274  	if (in_data[0] != (0xff & ~DATA_PIPE_CMD_WR_REGS)) {
50a6ed0494bc082 drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2025-02-14  275  		dev_err(&usb_dev->dev, "bulk command=0x%x != ~DATA_PIPE_CMD_WR_REGS\n", in_data[0]);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  276  		return -EIO;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  277  	}
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  278  	if (in_data[1])	{
50a6ed0494bc082 drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2025-02-14  279  		dev_err(&usb_dev->dev, "nonzero error code 0x%x in DATA_PIPE_CMD_WR_REGS response\n",
50a6ed0494bc082 drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2025-02-14  280  			in_data[1]);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  281  		return -EIO;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  282  	}
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  283  	kfree(in_data);
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  284  	return 0;
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  285  }
4c41fe886a56c5b drivers/staging/gpib/agilent_82357a/agilent_82357a.c Dave Penkler 2024-09-18  286  

:::::: The code at line 233 was first introduced by commit
:::::: 4c41fe886a56c5b4ef9695243b0ddb9d7d2c432c staging: gpib: Add Agilent/Keysight 82357x USB GPIB driver

:::::: TO: Dave Penkler <dpenkler@gmail.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
