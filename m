Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053877;
	b=1Vat4hcndHf8wAQLInsMFfb2gqmFlzsxIsRumS6CWZIBOpUb3CJdTJI/nxmrjCYYhq4y
	 7ucEYXIdDyF+m6Zs/y40GfsBIh3TBsIV+vaLTGwbgd3L+tU2BoAtUF3k68o4+IJSNLKdh
	 obVeKJ2M4zS/645DnO2RNxax2WoEB7BAJETdgILe5Z60SOAZUARNXOrQdc+35Cx+S/kTH
	 C97Ls8aT2McG13MaBdHqR0+FlcKO1EKcgCxvUddww1t/35lpRHuKmEkix5W9hdYLhmlkb
	 vEo84VoqCU67e17bXJyNst6SRiLxuJRnHAoh/pmRQr/KHeZRjs+f+aGmCVoSZsfbu7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053877;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Tj7agf6J43fA8okgydPNyau0EiD9T4MuU0f+NwmkoG0=;
	b=0Ifj3Gi+Z3lvv3x9f/PYpKGX1wjAin6w7yiMQo6Dv8EUHJNtzR2QZW2y4V3kBG2ekFJ2
	 4rPurVfGkUDx6vM6OSVb4mADXwvhs7G9rTrPifFW+XvIcOpVbOMogqt6un0U1I+zkokAk
	 x43fV3jTJLZ9SY04XAchIjqI+pa1ZUvb6ExoiNlLYQnq4D2le2+XXOJhPPi2tBkgU1Jaf
	 RfRQWjLClC3cdEw27MilwySqRdG1wLPzmBh9Psim9j7ZI53N86cylcLxqcoyCo3+5+c7t
	 V593KmWRMpYHB1HuZjmz0n78/5lazFxanhqVgTD3uDq7TxGuclmNFLxwVJjvWxcsWaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mjdZEpqB;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5338606A320
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 15:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5338606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mjdZEpqB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796053877; x=1827589877;
  h=date:from:to:cc:subject:message-id;
  bh=Tj7agf6J43fA8okgydPNyau0EiD9T4MuU0f+NwmkoG0=;
  b=mjdZEpqBU65RQwlu/RDWX9KxwH8amDthxAyCYdVDyub3jjfW0ZW3YKzl
   /Vo+kWoNJemCosvLz5ismT3Q4/0jnNqssHP7G7yKKSzlxlCAE0/UxVIeb
   FmQxQLixpvEMKuO2vx27R4cM/dFsC3e3aFb9kPGjlzWlm7VOaQ1IP7x+S
   GcMV5/nAdBs5dWRjk7cMl2c1QuOsAkr0MM9wL2TjsO8M2UNDLjXtBTDg/
   vq1USCw+LFIA+jo17aweo1fFdFT0WKJ5h1TMXVtf8lTYhiWxaFFal8r1p
   WyxLpvZITvznfqVAB3QSnck9j7SKKJ0Ppk8eRK5HBTHAkbsf3ZWAmVSFZ
   w==;
X-CSE-ConnectionGUID: yhmlmqIETl2MlDagTPhfEg==
X-CSE-MsgGUID: 3yQHv3lASma0sdcWk8jvGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4855686"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4855686"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 07:51:17 -0800
X-CSE-ConnectionGUID: PwhAoPEhSgOh/KrAzCMWhA==
X-CSE-MsgGUID: rbWNxNSpTI+7wY1/LymfPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13197478"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 30 Nov 2026 07:51:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY3eq-000000001Og-3y2v;
	Mon, 30 Nov 2026 15:51:12 +0000
Date: Mon, 30 Nov 2026 16:50:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [mkl-can-next:testing 1/10]
 drivers/net/can/usb/gs_usb.c:1584 gs_usb_probe() warn: passing zero to
 'PTR_ERR'
Message-ID: <20261130164854.GxDvgW5x-lkp@intel.com>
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
CC: linux-can@vger.kernel.org
TO: "Marc Kleine-Budde" <mkl@pengutronix.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git testing
head:   5725ebed55a274653e504746eb817c357cce8f75
commit: 1b0effd16b311489c2177d0b159de1f09a926419 [1/10] can: gs_usb: gs_usb_probe(): init netdev completely before register_candev()
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: csky-randconfig-2200-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130164854.GxDvgW5x-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261130164854.GxDvgW5x-lkp@intel.com/

smatch warnings:
drivers/net/can/usb/gs_usb.c:1584 gs_usb_probe() warn: passing zero to 'PTR_ERR'

vim +/PTR_ERR +1584 drivers/net/can/usb/gs_usb.c

d08e973a77d128 Maximilian Schneider 2013-12-24  1505  
05ca5270005c18 Maximilian Schneider 2016-06-10  1506  static int gs_usb_probe(struct usb_interface *intf,
05ca5270005c18 Maximilian Schneider 2016-06-10  1507  			const struct usb_device_id *id)
d08e973a77d128 Maximilian Schneider 2013-12-24  1508  {
5374d083117caf Marc Kleine-Budde    2021-11-07  1509  	struct usb_device *udev = interface_to_usbdev(intf);
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1510  	struct usb_endpoint_descriptor *ep_in, *ep_out;
c359931d254517 Peter Fink           2021-12-07  1511  	struct gs_host_frame *hf;
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1512  	struct gs_usb *parent;
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1513  	struct gs_host_config hconf = {
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1514  		.byte_order = cpu_to_le32(0x0000beef),
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1515  	};
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1516  	struct gs_device_config dconf;
d08e973a77d128 Maximilian Schneider 2013-12-24  1517  	unsigned int icount, i;
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1518  	int rc;
d08e973a77d128 Maximilian Schneider 2013-12-24  1519  
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1520  	rc = usb_find_common_endpoints(intf->cur_altsetting,
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1521  				       &ep_in, &ep_out, NULL, NULL);
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1522  	if (rc) {
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1523  		dev_err(&intf->dev, "Required endpoints not found\n");
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1524  		return rc;
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1525  	}
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1526  
d08e973a77d128 Maximilian Schneider 2013-12-24  1527  	/* send host config */
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1528  	rc = usb_control_msg_send(udev, 0,
d08e973a77d128 Maximilian Schneider 2013-12-24  1529  				  GS_USB_BREQ_HOST_FORMAT,
d08e973a77d128 Maximilian Schneider 2013-12-24  1530  				  USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
c1ee72690cdd59 Marc Kleine-Budde    2020-11-19  1531  				  1, intf->cur_altsetting->desc.bInterfaceNumber,
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1532  				  &hconf, sizeof(hconf), 1000,
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1533  				  GFP_KERNEL);
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1534  	if (rc) {
d0cd2aa83fbc56 Marc Kleine-Budde    2020-11-19  1535  		dev_err(&intf->dev, "Couldn't send data format (err=%d)\n", rc);
d08e973a77d128 Maximilian Schneider 2013-12-24  1536  		return rc;
d08e973a77d128 Maximilian Schneider 2013-12-24  1537  	}
d08e973a77d128 Maximilian Schneider 2013-12-24  1538  
d08e973a77d128 Maximilian Schneider 2013-12-24  1539  	/* read device config */
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1540  	rc = usb_control_msg_recv(udev, 0,
d08e973a77d128 Maximilian Schneider 2013-12-24  1541  				  GS_USB_BREQ_DEVICE_CONFIG,
d08e973a77d128 Maximilian Schneider 2013-12-24  1542  				  USB_DIR_IN | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
c1ee72690cdd59 Marc Kleine-Budde    2020-11-19  1543  				  1, intf->cur_altsetting->desc.bInterfaceNumber,
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1544  				  &dconf, sizeof(dconf), 1000,
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1545  				  GFP_KERNEL);
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1546  	if (rc) {
d08e973a77d128 Maximilian Schneider 2013-12-24  1547  		dev_err(&intf->dev, "Couldn't get device config: (err=%d)\n",
d08e973a77d128 Maximilian Schneider 2013-12-24  1548  			rc);
d08e973a77d128 Maximilian Schneider 2013-12-24  1549  		return rc;
d08e973a77d128 Maximilian Schneider 2013-12-24  1550  	}
d08e973a77d128 Maximilian Schneider 2013-12-24  1551  
3814ed27548a1e Marc Kleine-Budde    2022-09-18  1552  	icount = dconf.icount + 1;
108194666a3f59 Marc Kleine-Budde    2021-09-09  1553  	dev_info(&intf->dev, "Configuring for %u interfaces\n", icount);
d08e973a77d128 Maximilian Schneider 2013-12-24  1554  
2a27f6a8fb5722 Celeste Liu          2025-09-30  1555  	if (icount > type_max(parent->channel_cnt)) {
d08e973a77d128 Maximilian Schneider 2013-12-24  1556  		dev_err(&intf->dev,
3392698d3c1db2 Fanbo He             2026-07-02  1557  			"Driver cannot handle more than %u CAN interfaces\n",
2a27f6a8fb5722 Celeste Liu          2025-09-30  1558  			type_max(parent->channel_cnt));
d08e973a77d128 Maximilian Schneider 2013-12-24  1559  		return -EINVAL;
d08e973a77d128 Maximilian Schneider 2013-12-24  1560  	}
d08e973a77d128 Maximilian Schneider 2013-12-24  1561  
323bbfcf1ef883 Linus Torvalds       2026-02-21  1562  	parent = kzalloc_flex(*parent, canch, icount);
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1563  	if (!parent)
37920a74abd6fd Colin Ian King       2015-03-16  1564  		return -ENOMEM;
c919a3069c775c Ethan Zonca          2017-02-24  1565  
2a27f6a8fb5722 Celeste Liu          2025-09-30  1566  	parent->channel_cnt = icount;
2a27f6a8fb5722 Celeste Liu          2025-09-30  1567  
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1568  	init_usb_anchor(&parent->rx_submitted);
d08e973a77d128 Maximilian Schneider 2013-12-24  1569  
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1570  	usb_set_intfdata(intf, parent);
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1571  	parent->udev = udev;
d08e973a77d128 Maximilian Schneider 2013-12-24  1572  
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1573  	/* store the detected endpoints */
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1574  	parent->pipe_in = usb_rcvbulkpipe(parent->udev, ep_in->bEndpointAddress);
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1575  	parent->pipe_out = usb_sndbulkpipe(parent->udev, ep_out->bEndpointAddress);
889b2ae9139a87 Alexander Kozhinov   2024-10-18  1576  
d08e973a77d128 Maximilian Schneider 2013-12-24  1577  	for (i = 0; i < icount; i++) {
45dfa45f52e66f John Whittington     2022-08-22  1578  		unsigned int hf_size_rx = 0;
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1579  		struct gs_can *dev;
45dfa45f52e66f John Whittington     2022-08-22  1580  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1581  		dev = gs_make_candev(i, intf, &dconf);
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1582  		if (IS_ERR_OR_NULL(dev)) {
e9a2d81b176109 Maximilain Schneider 2016-02-23  1583  			/* save error code to return later */
1b0effd16b3114 Marc Kleine-Budde    2026-10-06 @1584  			rc = PTR_ERR(dev);
e9a2d81b176109 Maximilain Schneider 2016-02-23  1585  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1586  			goto out_gs_destroy_candev;
d08e973a77d128 Maximilian Schneider 2013-12-24  1587  		}
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1588  		parent->canch[i] = dev;
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1589  		parent->canch[i]->parent = parent;
26949ac935e37a Peter Fink           2021-12-07  1590  
45dfa45f52e66f John Whittington     2022-08-22  1591  		/* set RX packet size based on FD and if hardware
45dfa45f52e66f John Whittington     2022-08-22  1592  		 * timestamps are supported.
45dfa45f52e66f John Whittington     2022-08-22  1593  		 */
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1594  		if (parent->canch[i]->can.ctrlmode_supported & CAN_CTRLMODE_FD) {
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1595  			if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
45dfa45f52e66f John Whittington     2022-08-22  1596  				hf_size_rx = struct_size(hf, canfd_ts, 1);
45dfa45f52e66f John Whittington     2022-08-22  1597  			else
45dfa45f52e66f John Whittington     2022-08-22  1598  				hf_size_rx = struct_size(hf, canfd, 1);
45dfa45f52e66f John Whittington     2022-08-22  1599  		} else {
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1600  			if (parent->canch[i]->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
45dfa45f52e66f John Whittington     2022-08-22  1601  				hf_size_rx = struct_size(hf, classic_can_ts, 1);
45dfa45f52e66f John Whittington     2022-08-22  1602  			else
45dfa45f52e66f John Whittington     2022-08-22  1603  				hf_size_rx = struct_size(hf, classic_can, 1);
45dfa45f52e66f John Whittington     2022-08-22  1604  		}
b6980ad3a90c73 Marc Kleine-Budde    2023-07-06  1605  		parent->hf_size_rx = max(parent->hf_size_rx, hf_size_rx);
d08e973a77d128 Maximilian Schneider 2013-12-24  1606  	}
d08e973a77d128 Maximilian Schneider 2013-12-24  1607  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1608  	for (i = 0; i < icount; i++) {
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1609  		struct gs_can *dev = parent->canch[i];
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1610  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1611  		rc = register_candev(dev->netdev);
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1612  		if (rc) {
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1613  			const unsigned int cur = i;
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1614  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1615  			dev_err(&intf->dev,
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1616  				"Couldn't register candev for channel %u (%pe)\n",
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1617  				i, ERR_PTR(rc));
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1618  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1619  			for (i = 0; i < cur; i++)
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1620  				unregister_candev(parent->canch[i]->netdev);
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1621  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1622  			goto out_gs_destroy_candev;
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1623  		}
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1624  	}
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1625  
d08e973a77d128 Maximilian Schneider 2013-12-24  1626  	return 0;
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1627  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1628  out_gs_destroy_candev:
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1629  	for (i = 0; i < parent->channel_cnt; i++) {
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1630  		if (!parent->canch[i])
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1631  			continue;
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1632  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1633  		gs_destroy_candev(parent->canch[i]);
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1634  	}
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1635  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1636  	kfree(parent);
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1637  
1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1638  	return rc;
d08e973a77d128 Maximilian Schneider 2013-12-24  1639  }
d08e973a77d128 Maximilian Schneider 2013-12-24  1640  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
