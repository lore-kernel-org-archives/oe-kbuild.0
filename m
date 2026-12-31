Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755986;
	b=IMsHL2yIAZIswsBhtJwuunXkTlRNsFJu+3fupoN65RleHNx2igSqYWmp25p8ftFeukA0
	 D4KSRf9MHc4tAl11DhGwEHRthn4fBmE1YR4yFtEApZo0j13KLJfiOBvoX7omiyzqDz67a
	 +qc92EmVAlNYKECVy7SOLiqHTcCCnsQiBqGTG7LCafql43i9/q1Lze446HJoP2qbpUbD9
	 mPCA1m5gRoygnG9WaR3zC5n4Gxoa982eG/zEVzlMt1Kb83MQFqeuKoq9nJPeNqxucDo5W
	 ldkA92uPrc7+bBPlpoUhhEWor/HusrSgjtC7JzkxV1iLs3EV2FTn/0b645upX5yv3dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6GPUy9dyyNraTXHVQJAwDxMtv6dcDWOOuXMIMiqVCIY=;
	b=LfhqswmtJLmNY/vxhi6YPIVGtDyUEdG01prADPp8WMh1l1ERQUNFfKmCTTdHjcwhnF9q
	 RErEykRRuAdHZJCB0cRBvlwccKzOyhdFuTJ2U4Kaih1RbhUVGZYoPruDQzlZTE1UiGxiA
	 QjTLcX3lVwz27XiKjaY0ipeg0L31pgu1kQKcAxpnt/aPw6SVuuOGd8Q+UV0QV7N3+jAMh
	 SGMqnriduFOOPydvuRx6uIPVY0arI8A7pc1UL4oOQVHjgmynFyZRxHO8ZT0mjJBJaFDI9
	 XDOHQHMdd5qS9BLGsXUr7uY6Ck/kZ7D1iX9bIADIdS0hNUAiT6zHRTvHSEOWrf2A0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Us//5L99";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE36606A683
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 22:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE36606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Us//5L99
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798755985; x=1830291985;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=6GPUy9dyyNraTXHVQJAwDxMtv6dcDWOOuXMIMiqVCIY=;
  b=Us//5L99/Gjd48IHirUJQa6Oxnlpe7JXOPKY/Oq/iUPlmOzahNpgMUp5
   1wFBSh7BYqxJ/VOoCj+fsjoxNnnJyA1s8BeFtg/ABFucrDPpdJL76S4xR
   yZRhIbt/S3HJrCZuH2wa5T7gHdpl4W5ab5umPgeWpwmjfX7u081MCvuw3
   D7o2epG9h7m1BwaFlUtexiY7EZv27cFXapunhl4WtAt2LKS9kp07LmacV
   K2i4pqLR5bDouxEGkI2ExwIII3VvSGhleLzv1dn+pyPxeH+BmlY5PhGv3
   2n12Dv60Tvfs/zidf3IQEYv49ZGYsNvgyrz0kfsLPPoz06TkFlAUXPfHU
   A==;
X-CSE-ConnectionGUID: qg0BViPmQL6V04Cnsnbihg==
X-CSE-MsgGUID: g3cGrbbQToKA5l2yOlVicw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7620935"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7620935"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 14:26:25 -0800
X-CSE-ConnectionGUID: HHgdIThxQA6P04JMOtczXw==
X-CSE-MsgGUID: DpChYr2kQ5mS+r5+0CImaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20828808"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 31 Dec 2026 14:26:24 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjObF-000000000df-1DdU;
	Thu, 31 Dec 2026 22:26:21 +0000
Date: Thu, 31 Dec 2026 23:26:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: 
 drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c:282:1-7: preceding
 lock on line 242
Message-ID: <20261231232010.v2I5FRzg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jai Luthra <jai.luthra@ideasonboard.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: aa125180c673881f88b528600b57865dc158b3a7 platform/raspberrypi: Dest=
age VCHIQ interface
date:   1 year, 2 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 1 year, 2 months ago
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/=
archive/20261231/20261231232010.v2I5FRzg-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb=
355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: aa125180c673 ("platform/raspberrypi: Destage VCHIQ interface")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231232010.v2I5FRzg-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c:282:1-7: preced=
ing lock on line 242

vim +282 drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c

f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  203 =20
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  204  static int vchiq_ioc_dequeue_message(s=
truct vchiq_instance *instance,
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  205  				     struct vchiq_dequeue_message =
*args)
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  206  {
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  207  	struct user_service *user_service;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  208  	struct vchiq_service *service;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  209  	struct vchiq_header *header;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  210  	int ret;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  211 =20
42a2f6664e18874 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Umang Jain       2024-04-12  212  	DEBUG_INITIALISE(instance->state->loc=
al);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  213  	DEBUG_TRACE(DEQUEUE_MESSAGE_LINE);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  214  	service =3D find_service_for_instance=
(instance, args->handle);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  215  	if (!service)
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  216  		return -EINVAL;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  217 =20
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  218  	user_service =3D (struct user_service=
 *)service->base.userdata;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  219  	if (user_service->is_vchi =3D=3D 0) {
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  220  		ret =3D -EINVAL;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  221  		goto out;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  222  	}
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  223 =20
12cc5f92c159e9d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Umang Jain       2024-04-12  224  	spin_lock(&service->state->msg_queue_=
spinlock);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  225  	if (user_service->msg_remove =3D=3D u=
ser_service->msg_insert) {
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  226  		if (!args->blocking) {
12cc5f92c159e9d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Umang Jain       2024-04-12  227  			spin_unlock(&service->state->msg_qu=
eue_spinlock);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  228  			DEBUG_TRACE(DEQUEUE_MESSAGE_LINE);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  229  			ret =3D -EWOULDBLOCK;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  230  			goto out;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  231  		}
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  232  		user_service->dequeue_pending =3D 1;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  233  		ret =3D 0;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  234  		do {
12cc5f92c159e9d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Umang Jain       2024-04-12  235  			spin_unlock(&service->state->msg_qu=
eue_spinlock);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  236  			DEBUG_TRACE(DEQUEUE_MESSAGE_LINE);
8757f705d936ad9 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Gaston Gonzalez  2021-09-12  237  			if (wait_for_completion_interruptib=
le(&user_service->insert_event)) {
55e23aa95b10731 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Umang Jain       2023-12-05  238  				dev_dbg(service->state->dev, "arm:=
 DEQUEUE_MESSAGE interrupted\n");
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  239  				ret =3D -EINTR;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  240  				break;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  241  			}
12cc5f92c159e9d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Umang Jain       2024-04-12 @242  			spin_lock(&service->state->msg_queu=
e_spinlock);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  243  		} while (user_service->msg_remove =
=3D=3D user_service->msg_insert);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  244 =20
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  245  		if (ret)
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  246  			goto out;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  247  	}
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  248 =20
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  249  	if (WARN_ON_ONCE((int)(user_service->=
msg_insert -
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  250  			 user_service->msg_remove) < 0)) {
12cc5f92c159e9d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Umang Jain       2024-04-12  251  		spin_unlock(&service->state->msg_que=
ue_spinlock);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  252  		ret =3D -EINVAL;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  253  		goto out;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  254  	}
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  255 =20
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  256  	header =3D user_service->msg_queue[us=
er_service->msg_remove &
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  257  		(MSG_QUEUE_SIZE - 1)];
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  258  	user_service->msg_remove++;
12cc5f92c159e9d drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Umang Jain       2024-04-12  259  	spin_unlock(&service->state->msg_queu=
e_spinlock);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  260 =20
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  261  	complete(&user_service->remove_event);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  262  	if (!header) {
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  263  		ret =3D -ENOTCONN;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  264  	} else if (header->size <=3D args->bu=
fsize) {
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  265  		/* Copy to user space if msgbuf is n=
ot NULL */
8757f705d936ad9 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Gaston Gonzalez  2021-09-12  266  		if (!args->buf || (copy_to_user(args=
->buf, header->data, header->size) =3D=3D 0)) {
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  267  			ret =3D header->size;
14780bb174266e1 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Adrien Thierry   2022-05-18  268  			vchiq_release_message(instance, ser=
vice->handle, header);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  269  		} else {
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  270  			ret =3D -EFAULT;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  271  		}
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  272  	} else {
e70f17ed997cb7e drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Umang Jain       2023-12-05  273  		dev_err(service->state->dev,
96622d58f50b8f3 drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Thomas Wei=C3=9Fschuh 2025-03-11  274  			"arm: header %p: bufsize %x < =
size %x\n",
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  275  			header, args->bufsize, header->size=
);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  276  		WARN(1, "invalid size\n");
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  277  		ret =3D -EMSGSIZE;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  278  	}
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  279  	DEBUG_TRACE(DEQUEUE_MESSAGE_LINE);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  280  out:
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  281  	vchiq_service_put(service);
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21 @282  	return ret;
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  283  }
f05916281fd75db drivers/staging/vc04_services/interface/vchiq_arm/vchiq_dev=
.c Ojaswin Mujoo    2021-07-21  284 =20

:::::: The code at line 282 was first introduced by commit
:::::: f05916281fd75db2fe32294e26c04d666c762370 staging: vchiq: Move vchiq =
char driver to its own file

:::::: TO: Ojaswin Mujoo <ojaswin98@gmail.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
