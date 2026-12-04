Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345436;
	b=BUy8+Ew9mos/UsPm1UOL95WvQisN0kDeDm21j/RWFWIo4oNtT3Bcr2NWJvKVWAgtJFPA
	 ngrPvPBrsZqH8+oVuPwBzSxSM+9MOsS7QXU+MbparXiPWCnUcHKw9Jgx3yJ4aSrY596ua
	 UWJCqfnqovJ+xPiPxAEILYmMQfSf+3K36t80AbVdDUwhhJcA1MNXt3SPMNv4S3uNmR0po
	 FmPeGxVZcbo4Rp+VhePrp1K992ZdqZ8g5b2FSWH3YEw64JwLVLpz7DT4lIb9cFCtyNmGk
	 GrCtzaHt9wPNGSBw2W4+aBP5jzmEiNCxhbaNz5KdTQ3AhzxdIa4R5NmgWRuwwnv3gFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345436;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C6pIVyJq75MkBNlHZPmJ7zYEDJxOgdDzagKLMw9QOLM=;
	b=mgxPmrQIY2YFKsyPfSfBCd/cQHZP1BrRxBdbdrlgfWiDLTeAt7MaeiRDWLE427E+7i6v
	 jNukptpy2ROpXFntZsaai0ChSHWcA+S03krKo/bNL1OvTJoVPn3hT/zbWJ/vUHyuSCNfF
	 FAR0sPgnrjllae8k5pAtgl7KeLVUOK5QkgYX2jlKiwCi1YihcXGgfpaeDZS6/81aT+yyE
	 pK8ZiAeu9HrHUGtRbf1hTVA5hb2simV/O73m9i7o4x+bWeXXMLFCMhMVhf9tVe+UuiPos
	 u2wBMVii42g36qxYgB0eXGOKm8j59d7Wss7jK8nr8YKrGyKw8j+62sDbN/Q2sWtsP0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z5SZUu2x;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B319606A32D
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 00:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B319606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z5SZUu2x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796345436; x=1827881436;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=C6pIVyJq75MkBNlHZPmJ7zYEDJxOgdDzagKLMw9QOLM=;
  b=Z5SZUu2x+pxgDPrJhwx/bCxoTfKTpk38prwwKUAWFeEagwlRWldOy5/6
   dSbtbKovPH8eBW0LXj2BD6+Zf2C+mbuzlRalXUys/88Kyay31LH1jnuZY
   /nfnUo/zKwYmHj2u6WX0DcpunM3YR/v0n131ulI8zgZxmn9XprFD2Yvuk
   RUhcHwMMVsPt3bgkMz/sVXQ+fNqFiJ6EsznYrCEjPN8j9108be5bdIdZ8
   zqeTIFPfVc1q5zFIOQXQFZQ5RPeOZlkdDHBcWUszPrYFTeJaJH0URtbO0
   zl3uGbU5GMaLrD4gEo+qEqJvni7XXzDofEcZ1fkVbHDv/a4koUMXW6oZ2
   g==;
X-CSE-ConnectionGUID: iosGiPy3RTemVf6JBHKleQ==
X-CSE-MsgGUID: x51A1HiERHiQmT1q4U4lFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5318268"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5318268"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 16:50:35 -0800
X-CSE-ConnectionGUID: s4nzXbxIQAOoG3LfL3wwNA==
X-CSE-MsgGUID: NahYH4ybTqy3Q/6wNxpGSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13734353"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 03 Dec 2026 16:50:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHVQ-0000000046A-1eNq;
	Fri, 04 Dec 2026 00:50:32 +0000
Date: Fri, 04 Dec 2026 01:49:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/media/platform/renesas/rcar-isp/core-io.c:712:10:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261204013925.ooON1YzE-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: "Niklas S=C3=B6derlund" <niklas.soderlund+renesas@ragnatech.se>
CC: Sakari Ailus <sakari.ailus@linux.intel.com>
CC: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 2151350f60d14f3e734e879cf126af32a5c48d86 media: rcar-isp: Add suppo=
rt for ISPCORE
date:   4 months ago
:::::: branch date: 8 hours ago
:::::: commit date: 4 months ago
config: powerpc64-randconfig-r2303-20261203 (https://download.01.org/0day-c=
i/archive/20261204/20261204013925.ooON1YzE-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261204/20261204013925.ooON1YzE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204013925.ooON1YzE-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/platform/renesas/rcar-isp/core-io.c:712:10: sparse: sparse=
: Initializer entry defined twice
   drivers/media/platform/renesas/rcar-isp/core-io.c:711:10: sparse:   also=
 defined here

vim +712 drivers/media/platform/renesas/rcar-isp/core-io.c

2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  701 =20
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  702  static const struct =
v4l2_pix_format_mplane risp_io_capture_default_format =3D {
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  703  	.width =3D 1920,
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  704  	.height =3D 1080,
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  705  	.pixelformat =3D V4=
L2_PIX_FMT_XBGR32,
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  706  	.field =3D V4L2_FIE=
LD_NONE,
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  707  	.colorspace =3D V4L=
2_COLORSPACE_SRGB,
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  708  	.ycbcr_enc =3D V4L2=
_YCBCR_ENC_601,
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  709  	.quantization =3D V=
4L2_QUANTIZATION_FULL_RANGE,
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  710  	.xfer_func =3D V4L2=
_XFER_FUNC_SRGB,
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  711  	.num_planes =3D 1,
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30 @712  	.plane_fmt =3D {
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  713  		[0] =3D {
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  714  			.bytesperline =3D =
ALIGN(1920 * 4, 256),
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  715  			.sizeimage =3D AL=
IGN(1920 * 4, 256) * 1080,
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  716  		},
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  717  	},
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  718  };
2151350f60d14f3 Niklas S=C3=B6derlund 2026-07-30  719 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
