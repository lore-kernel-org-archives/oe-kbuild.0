Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246247;
	b=stEyO/1CGq7Y2ZDinvrLgXXZfwKooFToTHFwVUfSHyWEPMFFhM5aoVMarnikh6BEQU1e
	 Dyqj1aK9jZjz446pPbUSx1ZKeD2m9ZRgqnU/GaieJKVAtZ85tVCVJCYeONDM8HBUjXLQp
	 wGfku039bmA6hRIplXnj9d5szaCriffBdRzDIq55t9ShXW8kMzf+H8YFFi9NUmqCO36Li
	 vbJ3Fjkn0rju+d0QlgOjtsiNVy0OhN/YPm/7V4+1Eo+YmQfxP79MZUHgrqJ1BujhkbA9s
	 CmrW6CV4C35mmrnxfTTQLMhJD73wyuHFzcILUUqOGuzD7u9BmKFEi5wcB8B37Lv9B+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246247;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dh1pD7BmFc1qgzxwku4hI3jC1FqZ/qk1KEBfr6gx+ME=;
	b=XuwfpuUbdrJbomxWIMTGMQ2FAgT9hsNdqYejHdSibkKKw2e+KcP/oOlsa6GsFC0cqMAv
	 gMLIX3WTEgdJ82Fw7HSSd9tacsrTzMwp4uEryymHwQBEDqIpnHC62Edj6qakfvXaxqI+8
	 B++1bAMWHJC3Z3keeHCRZKjwkybldSwGlUpImqZFay6Ywk5tD7sgJtW1Hax4cQGBGXZFz
	 jVVQCfAdHJSsq3iSQcN5LDRlpxzJ0imT5t2KVL/woPJJyx7Qby0GGR9Os/kWJe5MIJ5Ef
	 OC2XpemEK87JvM7qFLmz6L+0wB6ZHy0AbYQrsDaVzdQdbtXlmn469K2du92EUcJ3+cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ksP58/fp";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA0F606A322
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 21:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA0F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ksP58/fp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796246247; x=1827782247;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=dh1pD7BmFc1qgzxwku4hI3jC1FqZ/qk1KEBfr6gx+ME=;
  b=ksP58/fpf485QlzUbD930IX+CVOI9XJytWaLlPtm0vFO55eU34WWhRkb
   EoQBiZ6fltD84Vv2nFegumG0ArYvzMtWg939N8Dq/N8RANaRa7oEyjP/w
   6B9edYAZH7U3Z1V5qjI10ilk9L0E0hLw1Z8+Sn8MhtXpN0Y6n7hoTFqtW
   yGVL0KoE7jnF4uqweJzMLUuud3d3Z305IK+XEcupmC8xrVUeTzeOpgVSv
   Rm1GOwp14XHEoR4TWVUmRBaULOSFVY8IUjeENk5Cror5nKZuvfoEnPzmS
   4/BsrxvD7zRETqIot995Jj93woa0sgiJrKyKNFPkPJgxoMsECoC6RnBiK
   g==;
X-CSE-ConnectionGUID: AntgW5E+SyOf58NiHZnaqQ==
X-CSE-MsgGUID: VC2kzjMcSx2DCMOoag6OIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5200489"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5200489"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:17:27 -0800
X-CSE-ConnectionGUID: Tt/l4im1Qt+moS59AL3qTg==
X-CSE-MsgGUID: U0NgbAPLQ1GhA+rmViL2Ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13445561"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 13:17:25 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYrhb-000000003D0-137x;
	Wed, 02 Dec 2026 21:17:23 +0000
Date: Wed, 02 Dec 2026 22:17:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/platform/x86/amd/hsmp/acpi.c:705:35: sparse:
 warning: Initializer entry defined twice
Message-ID: <20261202221036.bGTV45s4-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/p=
latform/x86/amd/hsmp/acpi.c:705:35: sparse: warning: Initializer entry defi=
ned twice"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Muralidhara M K <muralidhara.mk@amd.com>
CC: "Ilpo J=C3=A4rvinen" <ilpo.jarvinen@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   0df89587a56e0f0392a9d5380334fb87ec4f2690
commit: 9b2895edb2b3ec1fb8a5adadb5305f6459151d38 platform/x86/amd/hsmp: ACP=
I HSMP refcounted sockets and coordinated release
date:   4 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 4 months ago
config: i386-randconfig-r2307-20261202 (https://download.01.org/0day-ci/arc=
hive/20261202/20261202221036.bGTV45s4-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261202/20261202221036.bGTV45s4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 9b2895edb2b3 ("platform/x86/amd/hsmp: ACPI HSMP refcounted sockets=
 and coordinated release")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202221036.bGTV45s4-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/platform/x86/amd/hsmp/acpi.c:705:35: sparse: warning: Initialize=
r entry defined twice
   drivers/platform/x86/amd/hsmp/acpi.c:705:35: sparse:   also defined here

vim +705 drivers/platform/x86/amd/hsmp/acpi.c

9b2895edb2b3ec Muralidhara M K 2026-07-23  680 =20
7d3135d16356f1 Suma Hegde      2024-10-21  681  static int hsmp_acpi_probe(=
struct platform_device *pdev)
7d3135d16356f1 Suma Hegde      2024-10-21  682  {
7d3135d16356f1 Suma Hegde      2024-10-21  683  	int ret;
7d3135d16356f1 Suma Hegde      2024-10-21  684 =20
1349dd7dc21c63 Suma Hegde      2024-10-21  685  	hsmp_pdev =3D get_hsmp_pde=
v();
1349dd7dc21c63 Suma Hegde      2024-10-21  686  	if (!hsmp_pdev)
1349dd7dc21c63 Suma Hegde      2024-10-21  687  		return -ENOMEM;
1349dd7dc21c63 Suma Hegde      2024-10-21  688 =20
9c40a57258f6cb Muralidhara M K 2026-07-23  689  	/*
9b2895edb2b3ec Muralidhara M K 2026-07-23  690  	 * Multiple ACPI socket de=
vices probe in parallel, but the one-time
9b2895edb2b3ec Muralidhara M K 2026-07-23  691  	 * socket-array allocation=
 and /dev/hsmp registration below must run
9b2895edb2b3ec Muralidhara M K 2026-07-23  692  	 * exactly once. Hold the =
socket rwsem for write across the whole
9b2895edb2b3ec Muralidhara M K 2026-07-23  693  	 * bring-up so it cannot r=
ace a concurrent probe or remove, and so the
9b2895edb2b3ec Muralidhara M K 2026-07-23  694  	 * probe-failure teardown =
drains the data plane.
9c40a57258f6cb Muralidhara M K 2026-07-23  695  	 */
9c40a57258f6cb Muralidhara M K 2026-07-23  696  	guard(rwsem_write)(&hsmp_s=
ock_rwsem);
9c40a57258f6cb Muralidhara M K 2026-07-23  697 =20
9b2895edb2b3ec Muralidhara M K 2026-07-23  698  	if (!hsmp_pdev->sock) {
0bd0f9833196d7 Suma Hegde      2025-09-16  699  		hsmp_pdev->num_sockets =
=3D topology_max_packages();
0bd0f9833196d7 Suma Hegde      2025-09-16  700  		if (!hsmp_pdev->num_socke=
ts) {
0bd0f9833196d7 Suma Hegde      2025-09-16  701  			dev_err(&pdev->dev, "No =
CPU sockets detected\n");
7d3135d16356f1 Suma Hegde      2024-10-21  702  			return -ENODEV;
bde430fb669d03 Suma Hegde      2025-07-09  703  		}
7d3135d16356f1 Suma Hegde      2024-10-21  704 =20
9b2895edb2b3ec Muralidhara M K 2026-07-23 @705  		hsmp_pdev->sock =3D kcall=
oc(hsmp_pdev->num_sockets,
1349dd7dc21c63 Suma Hegde      2024-10-21  706  					  sizeof(*hsmp_pdev->s=
ock),
7d3135d16356f1 Suma Hegde      2024-10-21  707  					  GFP_KERNEL);
1349dd7dc21c63 Suma Hegde      2024-10-21  708  		if (!hsmp_pdev->sock)
7d3135d16356f1 Suma Hegde      2024-10-21  709  			return -ENOMEM;
8da4fedd5d1147 Muralidhara M K 2026-07-23  710 =20
8da4fedd5d1147 Muralidhara M K 2026-07-23  711  		hsmp_init_metric_read_loc=
ks(hsmp_pdev);
9b2895edb2b3ec Muralidhara M K 2026-07-23  712  		kref_init(&hsmp_acpi_sock=
_kref);
9b2895edb2b3ec Muralidhara M K 2026-07-23  713  	} else {
9b2895edb2b3ec Muralidhara M K 2026-07-23  714  		kref_get(&hsmp_acpi_sock_=
kref);
7d3135d16356f1 Suma Hegde      2024-10-21  715  	}
7d3135d16356f1 Suma Hegde      2024-10-21  716 =20
9b2895edb2b3ec Muralidhara M K 2026-07-23  717  	/*
9b2895edb2b3ec Muralidhara M K 2026-07-23  718  	 * This socket now holds a=
 reference (kref_init on the first socket,
9b2895edb2b3ec Muralidhara M K 2026-07-23  719  	 * kref_get afterwards). E=
very failure path below drops it via
9b2895edb2b3ec Muralidhara M K 2026-07-23  720  	 * hsmp_acpi_probe_failure=
_cleanup(), and a successful probe hands it to
9b2895edb2b3ec Muralidhara M K 2026-07-23  721  	 * hsmp_acpi_remove().
9b2895edb2b3ec Muralidhara M K 2026-07-23  722  	 */
7d3135d16356f1 Suma Hegde      2024-10-21  723  	ret =3D init_acpi(&pdev->d=
ev);
7d3135d16356f1 Suma Hegde      2024-10-21  724  	if (ret) {
7d3135d16356f1 Suma Hegde      2024-10-21  725  		dev_err(&pdev->dev, "Fail=
ed to initialize HSMP interface.\n");
9b2895edb2b3ec Muralidhara M K 2026-07-23  726  		hsmp_acpi_probe_failure_c=
leanup(&pdev->dev);
7d3135d16356f1 Suma Hegde      2024-10-21  727  		return ret;
7d3135d16356f1 Suma Hegde      2024-10-21  728  	}
7d3135d16356f1 Suma Hegde      2024-10-21  729 =20
9b2895edb2b3ec Muralidhara M K 2026-07-23  730  	if (IS_ERR_OR_NULL(hsmp_pd=
ev->mdev.this_device)) {
9b2895edb2b3ec Muralidhara M K 2026-07-23  731  		/*
9b2895edb2b3ec Muralidhara M K 2026-07-23  732  		 * Register /dev/hsmp unp=
arented. It is a singleton shared by all
9b2895edb2b3ec Muralidhara M K 2026-07-23  733  		 * ACPI sockets and outli=
ves all but the last of them, so
9b2895edb2b3ec Muralidhara M K 2026-07-23  734  		 * parenting it to this s=
ocket's device would leave a dangling
9b2895edb2b3ec Muralidhara M K 2026-07-23  735  		 * parent once that socke=
t is unbound.
9b2895edb2b3ec Muralidhara M K 2026-07-23  736  		 */
9b2895edb2b3ec Muralidhara M K 2026-07-23  737  		ret =3D hsmp_misc_registe=
r(NULL);
bde430fb669d03 Suma Hegde      2025-07-09  738  		if (ret) {
bde430fb669d03 Suma Hegde      2025-07-09  739  			dev_err(&pdev->dev, "Fai=
led to register misc device\n");
9b2895edb2b3ec Muralidhara M K 2026-07-23  740  			hsmp_acpi_probe_failure_=
cleanup(&pdev->dev);
7d3135d16356f1 Suma Hegde      2024-10-21  741  			return ret;
bde430fb669d03 Suma Hegde      2025-07-09  742  		}
9b2895edb2b3ec Muralidhara M K 2026-07-23  743  		dev_dbg(&pdev->dev, "AMD =
HSMP ACPI misc device registered\n");
7d3135d16356f1 Suma Hegde      2024-10-21  744  	}
7d3135d16356f1 Suma Hegde      2024-10-21  745 =20
7d3135d16356f1 Suma Hegde      2024-10-21  746  	return 0;
7d3135d16356f1 Suma Hegde      2024-10-21  747  }
7d3135d16356f1 Suma Hegde      2024-10-21  748 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
