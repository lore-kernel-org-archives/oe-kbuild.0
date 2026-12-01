Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102339;
	b=TDuzgwPTlaw9wMaIZNWcSmQVN1jprB9pyudjvBVaemY/gUWZV+HJ97zM8+zhi0u0cFfY
	 /0NzBTGBzZDEqoIYQj+novMhoJNhpV/45YeoeJokZy1ri0F26mpn8A+pR+e7kM0TLxy9s
	 zQRxpiieqQwEDmy/VRQBf6U6F10dQoHj5c3/y1JhW8uykK65rCZuGoaC0Z5AiTcMB/E4P
	 Jq2cCQ1Iik243qaH6+9apsW/tSLsbg8SNeFM2WJLu2UtI0yi7UZj5RuF1NLJ5jF3h7ulY
	 fwrA7xjveKjXy2P3zZsYgjTlqM9z9Oi9XfBjZ0OWdw25s4sgVQSVIwcoMheHTpcR6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=lp6S7YdWJ7XWVOjAtatNtjLJkwoAIkOeZSrDC2l4hiY=;
	b=BBcD/VSyMlt6Ci3PgydnAUK6iXvl5kh1/nfXuLcnFTSeuDpsxE9Hrpd0HMoqksLfnXxj
	 zwSP+jw4/qXz1b/JohRef3DRgIMiYt0eGHggdwA/OtYvWBNaCxkbY1k40jmeHQotDQ25w
	 AQxtRGm78oYznbrdxa68DoThoGYC5vCr0l+fdYVpFi2wnojIpZGiKjMpaPhQf/1CHeENl
	 jnAif0MwgdTDSCXWElxiSG8HjTN5z745iPEr4cE3ykZUD3zf6AWtucHuXedNsiuM+2iOS
	 nFLfyFx5O5gLT0XgUjW+YXVfg3jg65enWQ8o7yc5eLAdyMgTamTPjohgMozOQhvtLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmJi7Biw;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E51606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 05:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmJi7Biw
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so9592441f8f.1
        for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 21:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102338; x=1796707138; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lp6S7YdWJ7XWVOjAtatNtjLJkwoAIkOeZSrDC2l4hiY=;
        b=zmJi7Biw2CwEEE02uDY0342m9meCpcyCd+wEBKfda4b3iP6uR1y6cVJC4kvK0nI4yx
         R9iX2mnEtUpJmezcKvt2p/uKuCumGOVDCR9KI/a7S7ahqywqxkoF7ukTq3Maa+J8CMEv
         Md91lToUCDh7N+e+k0cuk8fEmhNea8CQUqh8Umr5aIHgUiOZ4yh3UEmBDgiQhvAdxFkf
         Az2oAqjG6aqoKd0awNvBFEsJwa4z90mh0T0cI3AjFHhk3uSwREDS7RMR2SIHucjqnIJr
         phN3+9nh9eniHsL2ouSwGF9ITYaCRmUT5EJqxgcFdfHHs+eOt3NlXCJZi8fcXgGSMsZc
         dcPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102338; x=1796707138;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lp6S7YdWJ7XWVOjAtatNtjLJkwoAIkOeZSrDC2l4hiY=;
        b=jx7U42B9D0HgwkvcVI+86jJz/8a9fnFYnuOTiH1Yil/qH3/4rZb0YzeuuWYKvyOdOz
         qoUybyzQcZwc7faPPod+IMt3ZbLFuSkwjvy7JUI2hOSXYB3h3WuCagQIrkxdcStXGCVp
         OG7yVYmS8rdNJemmPeHrQciYIy/xOKpINqRfOVQeTdxozJfrOLrmPgUPKzUgOdQ/bBS4
         Lj9y2M6ryUV8FyEJZCVnI5VdKt+b2AhbGzQ3eMkhugrdRrhM7kcxOEGrHZ34qKTpja9B
         +rR2SaZ39gxu8Uw3lTvhykpnxz4m18nmCx361Go2LM5UYSwOZe40lCkP0W+Nwpv19wIL
         1B1A==
X-Gm-Message-State: APuU4Z/Uzo219P0lfmQtpteO9yJJXCb5oxkQpcGHhuyTBSYZ4sl+AW6Q
	6B60aRwLpdSGft10VaC9bRM9cE4k4CthdPIgmNn7WKT3P0W9Jz2r0qyv9AxgzXtQyRlEQA==
X-Gm-Gg: AZFdTZexy+sW54hWdv/pRP/0YgWWHsPfO/g3oRECaIMS/WTOKYTSe6Mvt52g9PRhlvD
	jL09OVU+0TZw39+KJfCxyoEBFiCoyk7whbdrxmGQ1/bbsHRtHjOp2LBL6Qvcvkhrt6UjRMig9KE
	+rhVFZeyfLabxld8qh+QDqiFbTCGuBSDYKcZCObuD5R43qTtRYByGU7z7kSfBNuRctwVHQFewta
	L6cmEr7icCdJKIZGAc5W/33XI8On2WeBzCGgr5GDlqYGIWNRC65MArQ2ZFBFN7K234y0fq13IUh
	/CXq0h+GR8pMcAcOSvEwOCawC0WdXOKJ1KF9o3uZjIBrb3agbhJwBCJtvCH6CRh596/+c6VUKox
	qUI4EncpVSQexRQFOC4NolUgpSCAA5fyNZqU8BAHByjrIgtE1Kwhx22Fdgq4ENsarDjLgg63T1r
	oL22/ACc+236x+SGLIHHfTLPPK8xny778tAYEjSmP0B3E5NprbwJcCpq47U2zik6pVbjdFaPd1Z
	QGqDmkQYp3hv2Y+KSEEGjk2cXo0C7m9vjsOHKxp/QPicTuySo5ER0GJv5OG6qn7aPXaL4thuIJt
	GM3daD/eeDI+cfCyqpCvgIU5CpL9XRnLq8u4IGMvAc72No+cDE7Fd5PBYdRJxedC/tNv/if//AC
	N8rNy3yStzg002U9nAOEgypFgmrigv5M5FzgDyRsrwXUIWiAswNFTJLmr4hjillGzMQ==
X-Received: by 2002:a05:6000:4b15:b0:4bc:ae6f:3b64 with SMTP id ffacd0b85a97d-4bcae6f3c91mr27947677f8f.13.1796102337319;
        Mon, 30 Nov 2026 21:18:57 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm70507276f8f.58.2026.11.30.21.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:18:56 -0800 (PST)
Date: Tue, 1 Dec 2026 08:18:53 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Marc Kleine-Budde <mkl@pengutronix.de>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev, linux-can@vger.kernel.org
Subject: [mkl-can-next:testing 1/10] drivers/net/can/usb/gs_usb.c:1584
 gs_usb_probe() warn: passing zero to 'PTR_ERR'
Message-ID: <20261130164854.GxDvgW5x-lkp@intel.com>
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
Message-ID: <20261201051853.ws0L0FNKaeJA-gUJM8E3A8_bKMtSmGLMQb9W4RT4cfo@z>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git testing
head:   5725ebed55a274653e504746eb817c357cce8f75
commit: 1b0effd16b311489c2177d0b159de1f09a926419 [1/10] can: gs_usb: gs_usb_probe(): init netdev completely before register_candev()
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

This should just be IS_ERR().  gs_make_candev() can't return NULL.
https://staticthinking.wordpress.com/2022/08/01/mixing-error-pointers-and-null/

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

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

