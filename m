Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335769;
	b=jRx30x5YzDdoHiZE/oElvgdmEM2KGg/D/TqiUzQfHI37flZg6GkMO4vzHYlT0r9/t/81
	 UiPe351w3g5nAP6J+9Mm2MSCUcFlUnCtXlZvrMFV8+ss+gHgzq7oP4/mKmIKvKaKxbupk
	 NPakrO0cx7U2F0N4owbQyjKxAuY4q1JI2HORL5rCYUx3V/2F+1NbhWmUlDPOhDc7dHyvg
	 OkMJwQNBsjuAY4dJ4IXGpv3oxRCLHkuPQrUeGhnku2UlVwoh46Wys/u22Xmq9BhCwrNG5
	 Ad2ayxvRrQH4UFv/B+NNhcJz1NoM06jKMe2wM8qBKDBiP04PIP4jN2J2E7oJk0fsz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ACd+7XzNzJfg6zzY5iHgzKuxbBqHp4s/rFeU6ALR6yU=;
	b=v7tSFngQ58xyQwm+EGuro6w8NCC/ZdDVB0cnQs5jVQVbUPbK4CKn5up0JTfTxGXLiOjB
	 5eNjX6Q9frO3HCZnQtQ9VbzGh+22id/4MQG1d/RNKR112AGz0pnS+hZ+u3S7m2nkNpVzO
	 Go86RXnv+MEWKoC62KfwJP3e1qLkzN80wwPNq8O55wYc9G9kBE+SG+bvEI1Cne0OImRRz
	 zOBL3MOsF1KTNQXhxQ9hLpY7kSilDiKobOgzPkhfkCpMjCgbvFxUvhSR2eK6XMlb9RtbL
	 1Xe1xioCQta76N8PYCpawjwVDvCnlOh5FUTDXa6W1fUqyCyrEkxPopr1KUSE2c2seNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YitFCvWL;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9362A606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 22:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9362A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YitFCvWL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796335769; x=1827871769;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=ACd+7XzNzJfg6zzY5iHgzKuxbBqHp4s/rFeU6ALR6yU=;
  b=YitFCvWLwYnUJTqyFHQskvluTXeWrMBtW8PFjhsWXNR53R6McvnrURvT
   +LIlAJ0bBl06nVjJkj0hpI5zbiR8zY/bRDj2jyzhmtiGRf0tjTEKJmUBh
   OcjvQXNZqX6U42MukHgKb1DMjR4uAwE874xZVKJtvbP+Stoz7D96ldwMv
   b2p+5hnl1UGs/80/UZYZwSnlV/7EbPcdRYHKu1ttpt/q9HrxMsccautWW
   PlvvR+GP5KodYRQF5tcvxm2Ss19EtXatCWiNWh9j39mVLh82BSeGaap2G
   RT8K6QjRplB0FLXnyDfkA5hR1ySfcioviun/mYjhbo7kLNvxDWAe4qs1C
   w==;
X-CSE-ConnectionGUID: Fs5F2e2NRh2/oSYr0ltvbg==
X-CSE-MsgGUID: CfNbbgWuR1GvrS226/0UsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5212974"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5212974"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:09:27 -0800
X-CSE-ConnectionGUID: St+55FBlTSmgtboR1g8KsA==
X-CSE-MsgGUID: /bbcOZcYQEau29+sgVo0oA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14491911"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 14:09:26 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZEzT-000000003yo-2izM;
	Thu, 03 Dec 2026 22:09:23 +0000
Date: Thu, 03 Dec 2026 23:08:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 7400/15362]
 drivers/hid/hid-logitech-headset.c:139:17: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203230801.GuFm2lDG-lkp@intel.com>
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

::::::=20
:::::: Manual check reason: "sparse: Initializer entry defined twice"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "M=C3=A9ven Car" <meven29@gmail.com>
CC: Jiri Kosina <jikos@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git=
 master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: eaefbfc33fc582a8a2daf4106b8305496831e5f8 [7400/15362] HID: logitech=
-headset: add a battery driver for the PRO X 2
:::::: branch date: 3 hours ago
:::::: commit date: 2 weeks ago
config: parisc-randconfig-r2301-20261203 (https://download.01.org/0day-ci/a=
rchive/20261203/20261203230801.GuFm2lDG-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203230801.GuFm2lDG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203230801.GuFm2lDG-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hid/hid-logitech-headset.c:139:17: sparse: sparse: Initializer e=
ntry defined twice
   drivers/hid/hid-logitech-headset.c:139:17: sparse:   also defined here

vim +139 drivers/hid/hid-logitech-headset.c

eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  133 =20
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  134  static int logi_headset_ask(=
struct logi_headset *headset)
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  135  {
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  136  	u8 *frame;
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  137  	int ret;
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  138 =20
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16 @139  	frame =3D kzalloc(LOGI_HEAD=
SET_FRAME_SIZE, GFP_KERNEL);
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  140  	if (!frame)
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  141  		return -ENOMEM;
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  142 =20
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  143  	memcpy(frame, logi_headset_=
battery_request,
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  144  	       sizeof(logi_headset_=
battery_request));
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  145 =20
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  146  	/* Same fallback as hidraw,=
 for a device without an interrupt out endpoint. */
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  147  	ret =3D hid_hw_output_repor=
t(headset->hdev, frame, LOGI_HEADSET_FRAME_SIZE);
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  148  	if (ret =3D=3D -ENOSYS)
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  149  		ret =3D hid_hw_raw_request=
(headset->hdev, frame[0], frame,
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  150  					 LOGI_HEADSET_FRAME_SIZ=
E,
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  151  					 HID_OUTPUT_REPORT, HID=
_REQ_SET_REPORT);
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  152  	kfree(frame);
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  153 =20
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  154  	return ret;
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  155  }
eaefbfc33fc582 M=C3=A9ven Car 2026-10-16  156 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
