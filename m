Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=T1eFVNOjHUDi+sGby9b/4WoX/Lby0DIbn3v9LsyZ8zt8jLXYSZnKpc6HM09fqn6AAVhB
	 U4yKF8HJxM9CakhjkQ+b4ycdG1xjLVeTkteNyHxsqJpfjGr0wu2VRIbNSGfuE+C6kwYsQ
	 MWXat6rN5LBXc48lEX/6cmzDPxlyAChslSA5pwUn+E7U9TWt1CHK4L7Fv4ZMVOgc+uq9L
	 lEH4WXc8P3jQD+ObOrNibfgSIE72cOcpyY1bMYF+UukqbfSC7K2sGMoqNVRpC3mMoSPFi
	 inkBpXOYsNWYK0JBrwqR3MmhCvvWa8FP4xPuTUQvANgEcmNvZOMOg5nlxtbqd2i4pAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XudwRCj3CJZHh1ChZCmofyQjz8gns6NTw/Z9NYaQNqw=;
	b=MFp0Anr77j5+MThBgT6quhRHb2gsPpz/zGg5eerHBvumn8iPkBjnN2dOSsZJfoJ97dDU
	 MEkCykeOEZXq3k8agzhTsE21tDLr5iCF5PbFyG8nXEawq28ihcmQGUedB8PqGBdzMkhrH
	 HQUI4mL/Mhfka21FyrwfoJ1JQ846M2QaFptqn1PFge0OrhFlhpuWCh+HG9N7B1ZVU0sZC
	 4QlF9U5AYC4DWNZA0jolxcuFeNBxkonoTjp/I4fg9oIAZwQwhmMw48UXUCvhvlOdm4+HQ
	 qmqKa84qWl7z+M2mPxP111v/Hni6H0eCWXDjy2X9WK4XPL8eH+vIrk2C/xA5sW+FwfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="JJ1O2++/";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168BB606A33B
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168BB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JJ1O2++/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556538; x=1828092538;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=XudwRCj3CJZHh1ChZCmofyQjz8gns6NTw/Z9NYaQNqw=;
  b=JJ1O2++/x/EI3S8YWfO2Q0naL1kXew/lwCEkIpazZ6Sb1SlCvAlmkPTF
   lH7rpjtx/ThVEP34YZpBTp/KipI3oZ4/RbY9DQ13+sv3KYP/pGp9bCwiq
   x2nJV2Q/fTsQPPIQJ86nWDvvBCFW4dWLBgpBFH0q/GgHelyTgxpa7qQvS
   JlIYX5nzzKadZjPDpNiFsE+rkLHngcYfTUDF+MabjGO0cAK/8sRD1GN40
   nhfLAX4+1ek2sRwDMxDNsfO8+c6llFvczhZIe6k7Bm3foPLfnWKtv1FOX
   5E/Y9MrvWhWanpCPrs82JbtGi2KBYZ9GX0Oi872RRVK0jDhttOkMGJZ4j
   A==;
X-CSE-ConnectionGUID: 8iCpXvOrSVGoccjkM/CI3Q==
X-CSE-MsgGUID: zWOpJQHUQlWNuZnkEAJcvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393291"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393291"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: sKJ7s+VRT96kzDOhp9v5zA==
X-CSE-MsgGUID: Zer92BU9TGygqRmqmip8oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930790"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vT-0MAO;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android17-6.18-p3s 53/53]
 drivers/media/i2c/imx214.c:1109 imx214_ctrls_init() error: we previously
 assumed 'imx214->link_freq' could be null (see line 1017)
Message-ID: <20261205051118.lgEJefsP-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android17-6.18-p3s
head:   aba8e8350b8c86e5c055ccaf7822aa262797a94b
commit: db967cc41fecd3d115a987934dc00de208f7959f [53/53] media: i2c: imx214=
: Move imx214_pll_update to imx214_ctrls_init
:::::: branch date: 2 days ago
:::::: commit date: 1 year, 3 months ago
config: x86_64-randconfig-2200-20261203 (https://download.01.org/0day-ci/ar=
chive/20261205/20261205051118.lgEJefsP-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: db967cc41fec ("media: i2c: imx214: Move imx214_pll_update to imx21=
4_ctrls_init")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261205051118.lgEJefsP-lkp@intel.com/

smatch warnings:
drivers/media/i2c/imx214.c:1109 imx214_ctrls_init() error: we previously as=
sumed 'imx214->link_freq' could be null (see line 1017)

vim +1109 drivers/media/i2c/imx214.c

db967cc41fecd3 Andr=C3=A9 Apitzsch 2025-06-30   986 =20
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06   987  static int imx214_ctrl=
s_init(struct imx214 *imx214)
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06   988  {
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06   989  	static const struct v=
4l2_area unit_size =3D {
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06   990  		.width =3D 1120,
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06   991  		.height =3D 1120,
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06   992  	};
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20   993  	const struct imx214_m=
ode *mode =3D &imx214_modes[0];
2ae9f9780d8097 Andr=C3=A9 Apitzsch 2023-12-06   994  	struct v4l2_fwnode_de=
vice_properties props;
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06   995  	struct v4l2_ctrl_hand=
ler *ctrl_hdlr;
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20   996  	int exposure_max, exp=
osure_def;
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20   997  	int hblank;
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20   998  	int i, ret;
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06   999 =20
2ae9f9780d8097 Andr=C3=A9 Apitzsch 2023-12-06  1000  	ret =3D v4l2_fwnode_d=
evice_parse(imx214->dev, &props);
2ae9f9780d8097 Andr=C3=A9 Apitzsch 2023-12-06  1001  	if (ret < 0)
2ae9f9780d8097 Andr=C3=A9 Apitzsch 2023-12-06  1002  		return ret;
2ae9f9780d8097 Andr=C3=A9 Apitzsch 2023-12-06  1003 =20
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1004  	ctrl_hdlr =3D &imx214=
->ctrls;
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1005  	ret =3D v4l2_ctrl_han=
dler_init(&imx214->ctrls, 13);
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1006  	if (ret)
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1007  		return ret;
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1008 =20
b9b359662952ff Andr=C3=A9 Apitzsch 2025-05-24  1009  	imx214->pixel_rate =
=3D
b9b359662952ff Andr=C3=A9 Apitzsch 2025-05-24  1010  		v4l2_ctrl_new_std(ct=
rl_hdlr, NULL, V4L2_CID_PIXEL_RATE, 1,
b9b359662952ff Andr=C3=A9 Apitzsch 2025-05-24  1011  				  INT_MAX, 1, 1);
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1012 =20
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1013  	imx214->link_freq =3D =
v4l2_ctrl_new_int_menu(ctrl_hdlr, NULL,
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1014  						   V4L2_CID_LINK=
_FREQ,
b9b359662952ff Andr=C3=A9 Apitzsch 2025-05-24  1015  						   imx214->bus_c=
fg.nr_of_link_frequencies - 1,
b9b359662952ff Andr=C3=A9 Apitzsch 2025-05-24  1016  						   0, imx214->bu=
s_cfg.link_frequencies);
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06 @1017  	if (imx214->link_freq)
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1018  		imx214->link_freq->f=
lags |=3D V4L2_CTRL_FLAG_READ_ONLY;
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1019 =20
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1020  	/*
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1021  	 * WARNING!
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1022  	 * Values obtained re=
verse engineering blobs and/or devices.
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1023  	 * Ranges and functio=
nality might be wrong.
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1024  	 *
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1025  	 * Sony, please relea=
se some register set documentation for the
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1026  	 * device.
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1027  	 *
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1028  	 * Yours sincerely, R=
icardo.
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1029  	 */
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1030 =20
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1031  	/* Initial vblank/hbl=
ank/exposure parameters based on current mode */
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1032  	imx214->vblank =3D v4=
l2_ctrl_new_std(ctrl_hdlr, &imx214_ctrl_ops,
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1033  					   V4L2_CID_VBLAN=
K, IMX214_VBLANK_MIN,
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1034  					   IMX214_VTS_MAX=
 - mode->height, 2,
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1035  					   mode->vts_def =
- mode->height);
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1036 =20
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1037  	hblank =3D IMX214_PPL=
_DEFAULT - mode->width;
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1038  	imx214->hblank =3D v4=
l2_ctrl_new_std(ctrl_hdlr, &imx214_ctrl_ops,
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1039  					   V4L2_CID_HBLAN=
K, hblank, hblank,
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1040  					   1, hblank);
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1041  	if (imx214->hblank)
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1042  		imx214->hblank->flag=
s |=3D V4L2_CTRL_FLAG_READ_ONLY;
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1043 =20
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1044  	exposure_max =3D mode=
->vts_def - IMX214_EXPOSURE_OFFSET;
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1045  	exposure_def =3D min(=
exposure_max, IMX214_EXPOSURE_DEFAULT);
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1046  	imx214->exposure =3D =
v4l2_ctrl_new_std(ctrl_hdlr, &imx214_ctrl_ops,
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1047  					     V4L2_CID_EXP=
OSURE,
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1048  					     IMX214_EXPOS=
URE_MIN,
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1049  					     exposure_max,
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1050  					     IMX214_EXPOS=
URE_STEP,
0b57fcf81d32b8 Andr=C3=A9 Apitzsch 2024-12-20  1051  					     exposure_def=
);
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1052 =20
dafbd1e960446e Andr=C3=A9 Apitzsch 2024-12-20  1053  	v4l2_ctrl_new_std(ctr=
l_hdlr, &imx214_ctrl_ops, V4L2_CID_ANALOGUE_GAIN,
dafbd1e960446e Andr=C3=A9 Apitzsch 2024-12-20  1054  			  IMX214_ANA_GAIN_M=
IN, IMX214_ANA_GAIN_MAX,
dafbd1e960446e Andr=C3=A9 Apitzsch 2024-12-20  1055  			  IMX214_ANA_GAIN_S=
TEP, IMX214_ANA_GAIN_DEFAULT);
dafbd1e960446e Andr=C3=A9 Apitzsch 2024-12-20  1056 =20
dafbd1e960446e Andr=C3=A9 Apitzsch 2024-12-20  1057  	v4l2_ctrl_new_std(ctr=
l_hdlr, &imx214_ctrl_ops, V4L2_CID_DIGITAL_GAIN,
dafbd1e960446e Andr=C3=A9 Apitzsch 2024-12-20  1058  			  IMX214_DGTL_GAIN_=
MIN, IMX214_DGTL_GAIN_MAX,
dafbd1e960446e Andr=C3=A9 Apitzsch 2024-12-20  1059  			  IMX214_DGTL_GAIN_=
STEP, IMX214_DGTL_GAIN_DEFAULT);
dafbd1e960446e Andr=C3=A9 Apitzsch 2024-12-20  1060 =20
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1061  	imx214->hflip =3D v4l=
2_ctrl_new_std(ctrl_hdlr, &imx214_ctrl_ops,
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1062  					  V4L2_CID_HFLIP,=
 0, 1, 1, 0);
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1063  	if (imx214->hflip)
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1064  		imx214->hflip->flags=
 |=3D V4L2_CTRL_FLAG_MODIFY_LAYOUT;
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1065 =20
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1066  	imx214->vflip =3D v4l=
2_ctrl_new_std(ctrl_hdlr, &imx214_ctrl_ops,
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1067  					  V4L2_CID_VFLIP,=
 0, 1, 1, 0);
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1068  	if (imx214->vflip)
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1069  		imx214->vflip->flags=
 |=3D V4L2_CTRL_FLAG_MODIFY_LAYOUT;
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1070 =20
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1071  	v4l2_ctrl_cluster(2, =
&imx214->hflip);
5f8d5fe0bd9471 Andr=C3=A9 Apitzsch 2024-12-20  1072 =20
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1073  	v4l2_ctrl_new_std_men=
u_items(ctrl_hdlr, &imx214_ctrl_ops,
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1074  				     V4L2_CID_TEST=
_PATTERN,
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1075  				     ARRAY_SIZE(im=
x214_test_pattern_menu) - 1,
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1076  				     0, 0, imx214_=
test_pattern_menu);
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1077  	for (i =3D 0; i < 4; =
i++) {
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1078  		/*
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1079  		 * The assumption is=
 that
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1080  		 * V4L2_CID_TEST_PAT=
TERN_GREENR =3D=3D V4L2_CID_TEST_PATTERN_RED + 1
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1081  		 * V4L2_CID_TEST_PAT=
TERN_BLUE   =3D=3D V4L2_CID_TEST_PATTERN_RED + 2
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1082  		 * V4L2_CID_TEST_PAT=
TERN_GREENB =3D=3D V4L2_CID_TEST_PATTERN_RED + 3
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1083  		 */
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1084  		v4l2_ctrl_new_std(ct=
rl_hdlr, &imx214_ctrl_ops,
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1085  				  V4L2_CID_TEST_PA=
TTERN_RED + i,
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1086  				  IMX214_TESTP_COL=
OUR_MIN,
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1087  				  IMX214_TESTP_COL=
OUR_MAX,
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1088  				  IMX214_TESTP_COL=
OUR_STEP,
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1089  				  IMX214_TESTP_COL=
OUR_MAX);
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1090  		/* The "Solid color"=
 pattern is white by default */
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1091  	}
aac37a3a763d1f Andr=C3=A9 Apitzsch 2024-12-20  1092 =20
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1093  	imx214->unit_size =3D =
v4l2_ctrl_new_std_compound(ctrl_hdlr,
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1094  				NULL,
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1095  				V4L2_CID_UNIT_CELL=
_SIZE,
a5bd42aafb0684 Hans Verkuil   2025-02-03  1096  				v4l2_ctrl_ptr_create((v=
oid *)&unit_size),
a5bd42aafb0684 Hans Verkuil   2025-02-03  1097  				v4l2_ctrl_ptr_create(NU=
LL),
a5bd42aafb0684 Hans Verkuil   2025-02-03  1098  				v4l2_ctrl_ptr_create(NU=
LL));
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1099 =20
2ae9f9780d8097 Andr=C3=A9 Apitzsch 2023-12-06  1100  	v4l2_ctrl_new_fwnode_=
properties(ctrl_hdlr, &imx214_ctrl_ops, &props);
2ae9f9780d8097 Andr=C3=A9 Apitzsch 2023-12-06  1101 =20
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1102  	ret =3D ctrl_hdlr->er=
ror;
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1103  	if (ret) {
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1104  		v4l2_ctrl_handler_fr=
ee(ctrl_hdlr);
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1105  		dev_err(imx214->dev,=
 "failed to add controls: %d\n", ret);
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1106  		return ret;
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1107  	}
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1108 =20
db967cc41fecd3 Andr=C3=A9 Apitzsch 2025-06-30 @1109  	ret =3D imx214_pll_up=
date(imx214);
db967cc41fecd3 Andr=C3=A9 Apitzsch 2025-06-30  1110  	if (ret < 0) {
db967cc41fecd3 Andr=C3=A9 Apitzsch 2025-06-30  1111  		v4l2_ctrl_handler_fr=
ee(ctrl_hdlr);
db967cc41fecd3 Andr=C3=A9 Apitzsch 2025-06-30  1112  		dev_err(imx214->dev,=
 "failed to update PLL\n");
db967cc41fecd3 Andr=C3=A9 Apitzsch 2025-06-30  1113  		return ret;
db967cc41fecd3 Andr=C3=A9 Apitzsch 2025-06-30  1114  	}
db967cc41fecd3 Andr=C3=A9 Apitzsch 2025-06-30  1115 =20
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1116  	imx214->sd.ctrl_handl=
er =3D ctrl_hdlr;
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1117 =20
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1118  	return 0;
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1119  };
4f302d004bd0fc Andr=C3=A9 Apitzsch 2023-12-06  1120 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
