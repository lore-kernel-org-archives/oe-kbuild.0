Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097412;
	b=YvlE84SMxlNmOvLxpzh75NBFyPxSO6Xrp2Rk731YkeWrw45/nCCJmvFG7FrHTgIfkY2j
	 wnjOFCfOfE+BWUj02v+9a5BaRMJwnJLDN9M9XnIYzzuzusSYVWxvfGhp/gP7n/P0HerWD
	 xPQiBjr25J7Fsdrpm6V7/BxEVuC7Lvt2McdeCQomMmR5FEAbGNUSR4oHNxrF9vg/c/xpx
	 gTYDjaZSWWLPipQU+/TPWNE8ZEQTfgvjpyRAIi2OG1J8EzbshJIay0ePmHtm7J5qOjz88
	 rkifZTObl377Rnk779cRMkFFARotcTM3Cb1zZ7GkqjWOxjUb2N7tRgnqBZttnoOUTQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097412;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lnNMFaVmagz81kYIMbKNBNeU/rSoXsX+mkPFPXrhMtg=;
	b=pks8lFy/ta0TTaBKCUAdnOU2nQ1acXMw/9Z+PDzymYIHokeXCqkaDBapyP6JW+1x7dQ8
	 OiPM26FWDFRHyASliuSgt4qgRcNUZOIcziSAJOyLOaxML51GXdRYCzdeAK3tSya/fqasZ
	 CEi68Q6iOP0Zzvvy0++hxwbftKOxgkagfqQE5u+cEJIDPeW+jeTQKKourC8NnCJbuJ9jP
	 ttN3Fq1ZgHnznGsnVDD1EC/7T9CySvW92K0Th87A94k7/+Ep7ZSidfZ3c0R4VvX5GUAAJ
	 /5JfZXPyfYORofMbEfFCjGAYusYKXblZRWNSybWuDQ10+i2AsG9cfqn9oQyz9PhfmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TumaLUY2;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5EB606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 03:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TumaLUY2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796097412; x=1827633412;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=lnNMFaVmagz81kYIMbKNBNeU/rSoXsX+mkPFPXrhMtg=;
  b=TumaLUY25WoNk6BlHmO+Dbn3zOKo/PyIsA8hSid1vR12l1qHSaLIy2RB
   yJWKiBYSqM1dHW4IDyeqR3zNrYrx1QBo+yMJ+tSwJ5U4G4hTvQhe1twZA
   pWqrZPoFSsP2yMTB7om9rRYTohtt5tCo+CC1/T27O9nRiDWNDDt9d7JS+
   ElOoQIEXYcWS778xwJqREqF5W8V6wY8u+MhgesTG2ASFjpQnYXqnASBS2
   kDfl0WgzuTF7UtZFexhcojo5Hvxc95h6cDQMeuOahrtuJLZjUkokK279b
   ub6r9q2wFMzMS0JlYNSi6IFifX/MlLe9yEXWeWYUkGP88OxnVrOtInlbZ
   g==;
X-CSE-ConnectionGUID: rdfhquhsR2OZELO9cFUFfA==
X-CSE-MsgGUID: IFPLkJMcRSyDI26+vYPttw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4861372"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4861372"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 19:56:51 -0800
X-CSE-ConnectionGUID: Un6vUOI5T0ujvvr9+PCM5g==
X-CSE-MsgGUID: W0bv/8msTTez4vQ7WZJkZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="14868236"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 30 Nov 2026 19:56:50 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYEz1-000000001Z8-2iWj;
	Tue, 01 Dec 2026 03:56:47 +0000
Date: Tue, 01 Dec 2026 04:55:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpu/drm/ttm/ttm_module.c:72:18: sparse: error:
 undefined identifier 'boot_cpu_data'
Message-ID: <20261201044616.Ykp7XM7A-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem:=
 drivers/gpu/drm/ttm/ttm_module.c:72:18: sparse: error: undefined identifie=
r 'boot_cpu_data'"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Julian Braha <julianbraha@gmail.com>
CC: "Christian K=C3=B6nig" <christian.koenig@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: df75430515c33ece3de46562f917acd9792505ad drm: fix dead default for =
DRM_TTM_KUNIT_TEST
date:   8 months ago
:::::: branch date: 7 hours ago
:::::: commit date: 8 months ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/arch=
ive/20261201/20261201044616.Ykp7XM7A-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261201/20261201044616.Ykp7XM7A-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: df75430515c3 ("drm: fix dead default for DRM_TTM_KUNIT_TEST")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201044616.Ykp7XM7A-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/ttm/ttm_module.c:72:18: sparse: error: undefined identif=
ier 'boot_cpu_data'

vim +/boot_cpu_data +72 drivers/gpu/drm/ttm/ttm_module.c

5cf82904264190 Christian K=C3=B6nig  2020-11-17  41 =20
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  42  /**
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  43   * DOC: TTM
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  44   *
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  45   * TTM is a memory man=
ager for accelerator devices with dedicated memory.
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  46   *
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  47   * The basic idea is t=
hat resources are grouped together in buffer objects of
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  48   * certain size and TT=
M handles lifetime, movement and CPU mappings of those
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  49   * objects.
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  50   *
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  51   * TODO: Add more desi=
gn background and information here.
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  52   */
fcd0bbd619b349 Christian K=C3=B6nig  2021-09-07  53 =20
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  54  /**
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  55   * ttm_prot_from_cachi=
ng - Modify the page protection according to the
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  56   * ttm cacing mode
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  57   * @caching: The ttm c=
aching mode
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  58   * @tmp: The original =
page protection
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  59   *
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  60   * Return: The modifie=
d page protection
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  61   */
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  62  pgprot_t ttm_prot_from=
_caching(enum ttm_caching caching, pgprot_t tmp)
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  63  {
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  64  	/* Cached mappings ne=
ed no adjustment */
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  65  	if (caching =3D=3D tt=
m_cached)
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  66  		return tmp;
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  67 =20
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  68  #if defined(__i386__) =
|| defined(__x86_64__)
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  69  	if (caching =3D=3D tt=
m_write_combined)
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  70  		tmp =3D pgprot_write=
combine(tmp);
016017a195b86d Johannes Berg    2021-12-20  71  #ifndef CONFIG_UML
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02 @72  	else if (boot_cpu_dat=
a.x86 > 3)
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  73  		tmp =3D pgprot_nonca=
ched(tmp);
016017a195b86d Johannes Berg    2021-12-20  74  #endif /* CONFIG_UML */
016017a195b86d Johannes Berg    2021-12-20  75  #endif /* __i386__ || __x86=
_64__ */
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  76  #if defined(__ia64__) =
|| defined(__arm__) || defined(__aarch64__) || \
4f9ffd2c80a2fa Icenowy Zheng    2025-10-20  77  	defined(__powerpc__) || de=
fined(__mips__) || defined(__loongarch__) || \
4f9ffd2c80a2fa Icenowy Zheng    2025-10-20  78  	defined(__riscv)
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  79  	if (caching =3D=3D tt=
m_write_combined)
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  80  		tmp =3D pgprot_write=
combine(tmp);
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  81  	else
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  82  		tmp =3D pgprot_nonca=
ched(tmp);
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  83  #endif
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  84  #if defined(__sparc__)
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  85  	tmp =3D pgprot_noncac=
hed(tmp);
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  86  #endif
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  87  	return tmp;
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  88  }
3bf3710e3718a5 Thomas Hellstr=C3=B6m 2021-06-02  89 =20

:::::: The code at line 72 was first introduced by commit
:::::: 3bf3710e3718a5aebdf465343bc1125b6e8cca96 drm/ttm: Add a generic TTM =
memcpy move for page-based iomem

:::::: TO: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>
:::::: CC: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
