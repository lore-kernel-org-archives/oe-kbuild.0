Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218055;
	b=w65mNCNq2MQvzk0aZaO7FzmWoqmit169RhdRPDR4tzXhBP45OQwVOK7ZOrCYZgLVLpQg
	 XNgP0GK7z/fsEO6eOHjncT0jZg8G21ONRJTOH0WCgGkhf9UlKHhJvmIZSouIlF/N61QxH
	 m1s1YanNru2dNHVp5OInP1lrFO+giyB69mMGOxOpR4OcU3iQVUmA+T47TvTFVB/zeFjWZ
	 2c5FMOaBTsuMHrBwynBZDEVPo9UEXus01hdYXMhGflrNQbNFmPTG568zXzfUCM7haGkz+
	 zVBN9+XZ8pllM15tN+LJc7eWsDWpB5Bq3Z/7yqnqnGosk26VPytO5oaBqWjI+RBslmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=+i2CfCYOlfxObk3Mn/sYuZ7GiJ+zuJymrM344T0Y3A0=;
	b=0izX4/RmbDRXcaT4OqLd/GqmVqV39c+4VtcNgKCg2C94MOPi/0LTlUa71nJDhv+QzG8Y
	 Z7F6GDMuVUfkotl4eUfwUzaFyagTjWIT1MKKHZ57G5Abnz0bzPICwYE+fr9ZFTBWyN50s
	 N7eksQkgbrDiBHyUOVHaLN8xopMivQKB6naORuUKkBmKXRlBjjBmQlAFJzq5MM1Fpj+ok
	 axL3zOqZ+9ovIAPO9EpZA37cKLHZMdCHucdZIe/hT7mlvcFCs4HD7wgI9olXtVoxifLZt
	 HSn6B3O2R0lTBsAJNjoHPHPwhLSNE+1sJuquNdtEht+liUJETO3+150x2lT3Kg8O24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ju+1dZDN;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCFE606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 17:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ju+1dZDN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798218054; x=1829754054;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=+i2CfCYOlfxObk3Mn/sYuZ7GiJ+zuJymrM344T0Y3A0=;
  b=ju+1dZDNicEXgh8qwFTTlt7Quydi69RjKJhZIcp4Nrq/YP4NNmPbv8OM
   w/qrxtM5HAFfsD7gg4AQwC8M5CPLGn/2EeHcFeg1q/rybTLUf/ZkPc2VF
   Um0WQv6W9tkmDjGcGzkf6iyg8x+JnISTbb8Db5lKpUB/zY8/AqhjRGWGa
   hCz1upGWiN9VV1JhJTgfwbWgO/ffoWIMW5kCi16KLmNnfNY6WQKdIY3ys
   AHZ/Wza75XnWnG7PEkKwY795KmIQuywfww4pzyzsZhM+ihVW2j4kME7Fu
   noU08D2BHgMIXSvsCEN11tnMC9gSM3TncuwkT2CwK35QJ3H51h7S/HVDi
   Q==;
X-CSE-ConnectionGUID: oCptfVk6Qp6nMcQwttOlkA==
X-CSE-MsgGUID: de2raOTpTr2Yoqlg6swdsw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="6890981"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="6890981"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 09:00:53 -0800
X-CSE-ConnectionGUID: jBz/SaWtSkGvXc/zagEbJQ==
X-CSE-MsgGUID: Hb4ssGflSVGIihZ8Af10RQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="21675830"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 25 Dec 2026 09:00:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh8ev-000000002VL-3XET;
	Fri, 25 Dec 2026 17:00:49 +0000
Date: Fri, 25 Dec 2026 17:59:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v12 1/5] usb: gadget: gadgetfs: fix ep0 request lifetime
 on unbind
Message-ID: <20261225174914.EJzkgNpC-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261225-gadgetfs-ep0-v12-1-91590e57938d@gmail.com>
References: <20261225-gadgetfs-ep0-v12-1-91590e57938d@gmail.com>
TO: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
TO: Neill Kapron <nkapron@google.com>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
CC: Alan Stern <stern@rowland.harvard.edu>
CC: linux-usb@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com
CC: stable@vger.kernel.org
CC: Jing Lin <kayano050408@gmail.com>

Hi Jing,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 90d6263e867be7089b3d3323bef8d2accd327c77]

url:    https://github.com/intel-lab-lkp/linux/commits/Jing-Lin-via-B4-Relay/usb-gadget-gadgetfs-fix-ep0-request-lifetime-on-unbind/20261225-103536
base:   90d6263e867be7089b3d3323bef8d2accd327c77
patch link:    https://lore.kernel.org/r/20261225-gadgetfs-ep0-v12-1-91590e57938d%40gmail.com
patch subject: [PATCH v12 1/5] usb: gadget: gadgetfs: fix ep0 request lifetime on unbind
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: loongarch-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225174914.EJzkgNpC-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261225174914.EJzkgNpC-lkp@intel.com/

New smatch warnings:
drivers/usb/gadget/legacy/inode.c:1140 ep0_read() warn: mixing irqsave and irq
drivers/usb/gadget/legacy/inode.c:2092 dev_config() warn: mixing irqsave and irq

Old smatch warnings:
arch/loongarch/include/asm/atomic.h:51 arch_atomic_fetch_add_unless() warn: inconsistent indenting

vim +1140 drivers/usb/gadget/legacy/inode.c

f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1076  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1077  static ssize_t
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1078  ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1079  {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1080  	struct dev_data			*dev = fd->private_data;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1081  	unsigned long			flags;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1082  	ssize_t				retval;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1083  
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1084  	spin_lock_irqsave(&dev->lock, flags);
96b62a57193494 drivers/usb/gadget/legacy/inode.c Alan Stern      2015-03-04  1085  	if (dev->state <= STATE_DEV_OPENED) {
96b62a57193494 drivers/usb/gadget/legacy/inode.c Alan Stern      2015-03-04  1086  		retval = -EINVAL;
96b62a57193494 drivers/usb/gadget/legacy/inode.c Alan Stern      2015-03-04  1087  		goto done;
96b62a57193494 drivers/usb/gadget/legacy/inode.c Alan Stern      2015-03-04  1088  	}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1089  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1090  	/* report fd mode change before acting on it */
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1091  	if (dev->setup_abort) {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1092  		dev->setup_abort = 0;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1093  		retval = -EIDRM;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1094  		goto done;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1095  	}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1096  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1097  	/* control DATA stage */
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1098  	if (dev->state == STATE_DEV_SETUP) {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1099  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1100  		if (dev->setup_in) {		/* stall IN */
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1101  			VDEBUG(dev, "ep0in stall\n");
7489d149431817 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1102  			dev->state = STATE_DEV_CONNECTED;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1103  			halt_ep0(dev, &flags);
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1104  			retval = -EL2HLT;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1105  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1106  		} else if (len == 0) {		/* ack SET_CONFIGURATION etc */
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1107  			struct usb_ep		*ep = dev->gadget->ep0;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1108  			struct usb_request	*req = dev->req;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1109  
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1110  			/*
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1111  			 * Leave STATE_DEV_SETUP before queue_ep0_req() drops
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1112  			 * dev->lock so disconnect/unbind is not clobbered and
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1113  			 * a fast follow-up SETUP does not falsely abort.
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1114  			 */
7489d149431817 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1115  			dev->state = STATE_DEV_CONNECTED;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1116  			retval = setup_req(ep, req, 0);
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1117  			if (retval == 0)
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1118  				retval = queue_ep0_req(dev, &flags);
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1119  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1120  			/* assume that was SET_CONFIGURATION */
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1121  			if (retval == 0 && dev->state == STATE_DEV_CONNECTED &&
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1122  			    dev->current_config) {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1123  				unsigned power;
a4e3ef5597e26d drivers/usb/gadget/inode.c        David Brownell  2007-08-01  1124  
a4e3ef5597e26d drivers/usb/gadget/inode.c        David Brownell  2007-08-01  1125  				if (gadget_is_dualspeed(dev->gadget)
a4e3ef5597e26d drivers/usb/gadget/inode.c        David Brownell  2007-08-01  1126  						&& (dev->gadget->speed
a4e3ef5597e26d drivers/usb/gadget/inode.c        David Brownell  2007-08-01  1127  							== USB_SPEED_HIGH))
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1128  					power = dev->hs_config->bMaxPower;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1129  				else
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1130  					power = dev->config->bMaxPower;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1131  				usb_gadget_vbus_draw(dev->gadget, 2 * power);
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1132  			}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1133  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1134  		} else {			/* collect OUT data */
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1135  			if ((fd->f_flags & O_NONBLOCK) != 0
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1136  					&& !dev->setup_out_ready) {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1137  				retval = -EAGAIN;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1138  				goto done;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1139  			}
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25 @1140  			retval = wait_event_interruptible_lock_irq(dev->wait,
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1141  					dev->setup_out_ready != 0 ||
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1142  					dev->state != STATE_DEV_SETUP,
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1143  					dev->lock);
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1144  			if (retval)
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1145  				goto done;
5b89db02a5a7c8 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1146  
5b89db02a5a7c8 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1147  			if (dev->state != STATE_DEV_SETUP) {
5b89db02a5a7c8 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1148  				retval = -ECANCELED;
5b89db02a5a7c8 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1149  				goto done;
5b89db02a5a7c8 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1150  			}
5b89db02a5a7c8 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1151  			dev->state = STATE_DEV_CONNECTED;
5b89db02a5a7c8 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1152  
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1153  			if (dev->setup_out_error) {
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1154  				dev->setup_out_ready = 0;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1155  				dev->setup_out_error = 0;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1156  				retval = -EIO;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1157  			} else {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1158  				len = min (len, (size_t)dev->req->actual);
6e76c01e71551c drivers/usb/gadget/legacy/inode.c Alan Stern      2017-09-21  1159  				++dev->udc_usage;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1160  				spin_unlock_irqrestore(&dev->lock, flags);
997694defd085f drivers/usb/gadget/inode.c        Skip Hansen     2006-09-01  1161  				if (copy_to_user (buf, dev->req->buf, len))
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1162  					retval = -EFAULT;
85b4b3c8c189e0 drivers/usb/gadget/inode.c        Thomas Faber    2012-03-02  1163  				else
85b4b3c8c189e0 drivers/usb/gadget/inode.c        Thomas Faber    2012-03-02  1164  					retval = len;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1165  				spin_lock_irqsave(&dev->lock, flags);
6e76c01e71551c drivers/usb/gadget/legacy/inode.c Alan Stern      2017-09-21  1166  				--dev->udc_usage;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1167  				dev->setup_out_ready = 0;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1168  				/* NOTE userspace can't yet choose to stall */
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1169  			}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1170  		}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1171  		goto done;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1172  	}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1173  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1174  	/* else normal: return event data */
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1175  	if (len < sizeof dev->event [0]) {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1176  		retval = -EINVAL;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1177  		goto done;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1178  	}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1179  	len -= len % sizeof (struct usb_gadgetfs_event);
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1180  	dev->usermode_setup = 1;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1181  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1182  scan:
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1183  	/* return queued events right away */
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1184  	if (dev->ev_next != 0) {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1185  		unsigned		i, n;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1186  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1187  		n = len / sizeof (struct usb_gadgetfs_event);
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1188  		if (dev->ev_next < n)
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1189  			n = dev->ev_next;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1190  
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1191  		/* ep0 i/o has special semantics during STATE_DEV_SETUP */
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1192  		for (i = 0; i < n; i++) {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1193  			if (dev->event [i].type == GADGETFS_SETUP) {
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1194  				dev->state = STATE_DEV_SETUP;
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1195  				n = i + 1;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1196  				break;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1197  			}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1198  		}
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1199  		spin_unlock_irqrestore(&dev->lock, flags);
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1200  		len = n * sizeof (struct usb_gadgetfs_event);
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1201  		if (copy_to_user (buf, &dev->event, len))
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1202  			retval = -EFAULT;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1203  		else
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1204  			retval = len;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1205  		if (len > 0) {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1206  			/* NOTE this doesn't guard against broken drivers;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1207  			 * concurrent ep0 readers may lose events.
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1208  			 */
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1209  			spin_lock_irqsave(&dev->lock, flags);
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1210  			if (dev->ev_next > n) {
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1211  				memmove(&dev->event[0], &dev->event[n],
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1212  					sizeof (struct usb_gadgetfs_event)
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1213  						* (dev->ev_next - n));
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1214  			}
0864c7a9286b02 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1215  			dev->ev_next -= n;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1216  			spin_unlock_irqrestore(&dev->lock, flags);
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1217  		}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1218  		return retval;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1219  	}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1220  
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1221  	switch (dev->state) {
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1222  	default:
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1223  		DBG(dev, "fail %s, state %d\n", __func__, dev->state);
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1224  		retval = -ESRCH;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1225  		break;
7489d149431817 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1226  	case STATE_DEV_UNCONNECTED:
7489d149431817 drivers/usb/gadget/inode.c        David Brownell  2007-01-16  1227  	case STATE_DEV_CONNECTED:
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1228  		if (fd->f_flags & O_NONBLOCK) {
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1229  			retval = -EAGAIN;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1230  			break;
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1231  		}
441b62c1edb986 drivers/usb/gadget/inode.c        Harvey Harrison 2008-03-03  1232  		DBG (dev, "%s wait\n", __func__);
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1233  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1234  		/* wait for events */
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1235  		retval = wait_event_interruptible_lock_irq(dev->wait,
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1236  				dev->ev_next != 0 ||
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1237  				dev->state == STATE_DEV_UNBOUND,
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1238  				dev->lock);
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1239  		if (retval < 0)
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1240  			goto done;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1241  		goto scan;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1242  	}
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1243  
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1244  done:
f793b75af3bd8b drivers/usb/gadget/legacy/inode.c Jing Lin        2026-12-25  1245  	spin_unlock_irqrestore(&dev->lock, flags);
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1246  	return retval;
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1247  }
^1da177e4c3f41 drivers/usb/gadget/inode.c        Linus Torvalds  2005-04-16  1248  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
