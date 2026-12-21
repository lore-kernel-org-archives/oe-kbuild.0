Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865734;
	b=jF8rytmqzAfGMDU/vyUbxL+vlicZoY4zbfoiCLGDSlxmzXe3AF3zef6i15a3JbW3+vea
	 GvRY6xC38vBaUf6+QjvZaMgWe7z4GF3yaU8AHT2BG4LApZ2JqthoovjRkZh5ScJrYDPev
	 edrIj7g/SgL39QpS6sVG+OpVRb9G6t3bAx44I7jnnz/R2KuHJsxPKdiUdo3b3k0sl+n7m
	 HDYLVHFyTCAQR4rZ1uiFiI00UjDpgFJv0XDoJ8dOTuubMOnA/sHlxXRjqMteDqU8z6wri
	 5SD60mZeICdIKmhD3UcsSIpw4Tc6eefk7fAr+F8Hqv/CrXtSQWmWuB6mPT3J/168Xdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865734;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lyYTaHuul3RbA7oBuMzFvkCFB72/O3PlN7Mpkx1+E90=;
	b=oPCS6yQAnilr9J/8wZxBlow6S9dwYWBGqTWn9iWrGBPdG+u1xY5BxWCAug+uSujR+nE3
	 hmLO2kRnytSwdsD+ytVzL/vWFacq73Q8JgvuYJHDkGwkZEhDBZoShnl52DsQO8VfAmEsm
	 zFJtkJfcp4s9qExXpWclwrhdgST7mD6G72tEYTLeh9xDH1A8gdjLYgKMUkQlIILUjuuVY
	 /+UmhyLqGuofIJsZ8SI/sjnw5DfJbQQ+EDlUujcpGIm/pDTxvDBNV1TNHAQxgXWiwG0eb
	 6mdQv9Plqr1j3lsleDxm6yFbYpzecymfotx+E32BS0CpQff/kKknIXL56QlOsjbzdgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="I6gAzi/y";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD61606A335
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 15:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD61606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I6gAzi/y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797865733; x=1829401733;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=VVmSJRqqDVgKG5wnvHuvJIx3JsjySNgAPpFT1/09NcE=;
  b=I6gAzi/yxTIiE6URw0fb6GZeQE9i0QtgTutunrsGqgSD++H0hLggv1b4
   FU3fZUm5DqOZfZNIjtZloiPL4dbnARNx0qIU4pn1l1s7G9/3ciyNQ2My7
   LHKXZaHSuK8diqD6iB6eJW9cRZrDKSOv2CgvdetKdn88WbbbWaZ7Iz2HO
   XMuBQlKynfpl0syXxB7GWdBzUgRS/v+gJ/iMWruOPHIFlyNF9JPO7rEhm
   noF+1ZFzn1ic2ztsgvd1Qj9vBB4EQIR+3BGFXpxsESEIB3fx5ItiGfHzB
   mSW8vk9RD9Ng5yGQosGdIJ3SKWmKpDoDBYhmncfu/X4gKmkhUiN5i+i7Z
   w==;
X-CSE-ConnectionGUID: ZthQIHL7Q/K9zOr/9uMa7g==
X-CSE-MsgGUID: VcbEFSYLRLyom2p9rLmoaw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1712353"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="1712353"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 07:08:50 -0800
X-CSE-ConnectionGUID: bkkYLHQlSj2xiwM25QUkxg==
X-CSE-MsgGUID: T+hii7kmQ2idOk225hDX7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18672019"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 21 Dec 2026 07:08:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xff0J-000000000QP-0Sac;
	Mon, 21 Dec 2026 15:08:47 +0000
Date: Mon, 21 Dec 2026 16:07:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [geert-renesas-devel:renesas-dts-for-v7.6 34/35]
 Documentation/devicetree/bindings/soc/renesas/renesas.yaml:586:111: [warning]
 line too long (114 > 110 characters) (line-length)
Message-ID: <20261221160337.75RpcTcc-lkp@intel.com>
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
:::::: Manual check reason: "dtcheck: binding changes may go via different =
trees"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-renesas-soc@vger.kernel.org
TO: Biju Das <biju.das.jz@bp.renesas.com>
CC: Geert Uytterhoeven <geert+renesas@glider.be>
CC: linux-doc@vger.kernel.org

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel=
.git renesas-dts-for-v7.6
head:   aaa42fd0ac57d49dc468bebc41b5db30fad3b20c
commit: 7f4266b70594042885eea94e5fad353bfbbaaa5d [34/35] dt-bindings: soc: =
renesas: Document RZ/T2N (R9A07G076) SoC
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: arc-allnoconfig (https://download.01.org/0day-ci/archive/20261221/2=
0261221160337.75RpcTcc-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261221/20261221160337.75RpcTcc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221160337.75RpcTcc-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/soc/renesas/renesas.yaml:586:111: [war=
ning] line too long (114 > 110 characters) (line-length)

vim +586 Documentation/devicetree/bindings/soc/renesas/renesas.yaml

12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05    8 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05    9  maintainers:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   10    - Geert Uytterhoeven <geert+rene=
sas@glider.be>
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   11 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   12  properties:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   13    $nodename:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   14      const: '/'
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   15    compatible:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   16      oneOf:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   17        - description: Emma Mobile E=
V2
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   18          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   19            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   20                - renesas,kzm9d # Ky=
oto Microcomputer Co. KZM-A9-Dual
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   21            - const: renesas,emev2
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   22 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   23        - description: RZ/A1H (R7S72=
100)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   24          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   25            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   26                - renesas,genmai # G=
enmai (RTK772100BC00000BR)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   27                - renesas,gr-peach #=
 GR-Peach (X28A-M01-E/F)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   28                - renesas,rskrza1 # =
RSKRZA1 (YR0K77210C000BE)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   29            - const: renesas,r7s72100
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   30 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   31        - description: RZ/A2 (R7S921=
0)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   32          items:
58097b0e05c0dc7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Chris Brandt            2019-01-23   33            - enum:
58097b0e05c0dc7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Chris Brandt            2019-01-23   34                - renesas,rza2mevb #=
 RZ/A2M Eval Board (RTK7921053S00000BE)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   35            - const: renesas,r7s9210
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   36 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   37        - description: SH-Mobile AG5=
 (R8A73A00/SH73A0)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   38          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   39            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   40                - renesas,kzm9g # Ky=
oto Microcomputer Co. KZM-A9-GT
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   41            - const: renesas,sh73a0
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   42 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   43        - description: R-Mobile APE6=
 (R8A73A40)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   44          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   45            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   46                - renesas,ape6evm
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   47            - const: renesas,r8a73a4
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   48 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   49        - description: R-Mobile A1 (=
R8A77400)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   50          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   51            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   52                - renesas,armadillo8=
00eva # Atmark Techno Armadillo-800 EVA
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   53            - const: renesas,r8a7740
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   54 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   55        - description: RZ/G1H (R8A77=
420)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   56          items:
844beed47182903 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2020-05-03   57            - enum:
844beed47182903 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2020-05-03   58                # iWave Systems RZ/G=
1H Qseven System On Module (iW-RainboW-G21M-Qseven)
844beed47182903 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2020-05-03   59                - iwave,g21m
0b5832238d369a7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2020-05-03   60            - const: renesas,r8a7742
0b5832238d369a7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2020-05-03   61 =20
0b5832238d369a7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2020-05-03   62        - items:
0b5832238d369a7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2020-05-03   63            - enum:
0b5832238d369a7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2020-05-03   64                # iWave Systems RZ/G=
1H Qseven Development Platform (iW-RainboW-G21D-Qseven)
0b5832238d369a7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2020-05-03   65                - iwave,g21d
0b5832238d369a7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2020-05-03   66            - const: iwave,g21m
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   67            - const: renesas,r8a7742
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   68 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   69        - description: RZ/G1M (R8A77=
430)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   70          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   71            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   72                # iWave Systems RZ/G=
1M Qseven Development Platform (iW-RainboW-G20D-Qseven)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   73                - iwave,g20d
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   74            - const: iwave,g20m
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   75            - const: renesas,r8a7743
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   76 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   77        - items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   78            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   79                # iWave Systems RZ/G=
1M Qseven System On Module (iW-RainboW-G20M-Qseven)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   80                - iwave,g20m
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   81                - renesas,sk-rzg1m #=
 SK-RZG1M (YR8A77430S000BE)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   82            - const: renesas,r8a7743
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   83 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   84        - description: RZ/G1N (R8A77=
440)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   85          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   86            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   87                # iWave Systems RZ/G=
1N Qseven Development Platform (iW-RainboW-G20D-Qseven)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   88                - iwave,g20d
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   89            - const: iwave,g20m
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   90            - const: renesas,r8a7744
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   91 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   92        - items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   93            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   94                # iWave Systems RZ/G=
1N Qseven System On Module (iW-RainboW-G20M-Qseven)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   95                - iwave,g20m
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   96            - const: renesas,r8a7744
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   97 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   98        - description: RZ/G1E (R8A77=
450)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05   99          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  100            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  101                - iwave,g22m # iWave=
 Systems RZ/G1E SODIMM System On Module (iW-RainboW-G22M-SM)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  102                - renesas,sk-rzg1e #=
 SK-RZG1E (YR8A77450S000BE)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  103            - const: renesas,r8a7745
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  104 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  105        - description: iWave Systems=
 RZ/G1E SODIMM SOM Development Platform (iW-RainboW-G22D)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  106          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  107            - const: iwave,g22d
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  108            - const: iwave,g22m
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  109            - const: renesas,r8a7745
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  110 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  111        - description: RZ/G1C (R8A77=
470)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  112          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  113            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  114                - iwave,g23s # iWave=
 Systems RZ/G1C Single Board Computer (iW-RainboW-G23S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  115            - const: renesas,r8a77470
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  116 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  117        - description: RZ/G2M (R8A77=
4A1)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  118          items:
70ac79f5d1ef95e Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-05-17  119            - enum:
70ac79f5d1ef95e Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-05-17  120                - hoperun,hihope-rzg=
2m # HopeRun HiHope RZ/G2M platform
8210a6c057703b1 Documentation/devicetree/bindings/arm/renesas.yaml         =
Adam Ford               2020-07-14  121                - beacon,beacon-rzg2=
m # Beacon EmbeddedWorks RZ/G2M Kit
70ac79f5d1ef95e Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-05-17  122            - const: renesas,r8a774a1
70ac79f5d1ef95e Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-05-17  123 =20
70ac79f5d1ef95e Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-05-17  124        - items:
70ac79f5d1ef95e Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-05-17  125            - enum:
70ac79f5d1ef95e Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-05-17  126                - hoperun,hihope-rzg=
2-ex # HopeRun expansion board for HiHope RZ/G2 platforms
70ac79f5d1ef95e Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-05-17  127            - const: hoperun,hihope-=
rzg2m
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  128            - const: renesas,r8a774a1
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  129 =20
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  130        - description: RZ/G2M v3.0 (=
R8A774A3)
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  131          items:
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  132            - enum:
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  133                - hoperun,hihope-rzg=
2m # HopeRun HiHope RZ/G2M platform
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  134            - const: renesas,r8a774a3
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  135 =20
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  136        - items:
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  137            - enum:
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  138                - hoperun,hihope-rzg=
2-ex # HopeRun expansion board for HiHope RZ/G2 platforms
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  139            - const: hoperun,hihope-=
rzg2m
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  140            - const: renesas,r8a774a3
9bd41653c14dd8f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Oliver Rhodes           2024-07-25  141 =20
28a5f64ad9c41bf Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-05  142        - description: RZ/G2N (R8A77=
4B1)
28a5f64ad9c41bf Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-05  143          items:
d30286ebbace486 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-17  144            - enum:
0d2a7e15d7912aa Documentation/devicetree/bindings/arm/renesas.yaml         =
Adam Ford               2020-12-13  145                - beacon,beacon-rzg2=
n # Beacon EmbeddedWorks RZ/G2N Kit
d30286ebbace486 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-17  146                - hoperun,hihope-rzg=
2n # HopeRun HiHope RZ/G2N platform
d30286ebbace486 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-17  147            - const: renesas,r8a774b1
d30286ebbace486 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-17  148 =20
d30286ebbace486 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-17  149        - items:
d30286ebbace486 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-17  150            - enum:
d30286ebbace486 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-17  151                - hoperun,hihope-rzg=
2-ex # HopeRun expansion board for HiHope RZ/G2 platforms
d30286ebbace486 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-17  152            - const: hoperun,hihope-=
rzg2n
28a5f64ad9c41bf Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-05  153            - const: renesas,r8a774b1
28a5f64ad9c41bf Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2019-09-05  154 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  155        - description: RZ/G2E (R8A77=
4C0)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  156          items:
1a69a73c9b006ae Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-01-16  157            - enum:
1a69a73c9b006ae Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-01-16  158                - si-linux,cat874 # =
Silicon Linux RZ/G2E 96board platform (CAT874)
1a69a73c9b006ae Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-01-16  159            - const: renesas,r8a774c0
1a69a73c9b006ae Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-01-16  160 =20
1a69a73c9b006ae Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-01-16  161        - items:
1a69a73c9b006ae Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-01-16  162            - enum:
1a69a73c9b006ae Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-01-16  163                - si-linux,cat875 # =
Silicon Linux sub board for CAT874 (CAT875)
1a69a73c9b006ae Documentation/devicetree/bindings/arm/renesas.yaml         =
Fabrizio Castro         2019-01-16  164            - const: si-linux,cat874
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  165            - const: renesas,r8a774c0
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  166 =20
1f52719bb71f6ea Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  167        - description: RZ/G2H (R8A77=
4E1)
1f52719bb71f6ea Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  168          items:
6dfb9f369c00fe9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  169            - enum:
0d2a7e15d7912aa Documentation/devicetree/bindings/arm/renesas.yaml         =
Adam Ford               2020-12-13  170                - beacon,beacon-rzg2=
h # Beacon EmbeddedWorks RZ/G2H Kit
6dfb9f369c00fe9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  171                - hoperun,hihope-rzg=
2h # HopeRun HiHope RZ/G2H platform
6dfb9f369c00fe9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  172            - const: renesas,r8a774e1
6dfb9f369c00fe9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  173 =20
6dfb9f369c00fe9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  174        - items:
6dfb9f369c00fe9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  175            - enum:
6dfb9f369c00fe9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  176                - hoperun,hihope-rzg=
2-ex # HopeRun expansion board for HiHope RZ/G2 platforms
6dfb9f369c00fe9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  177            - const: hoperun,hihope-=
rzg2h
1f52719bb71f6ea Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  178            - const: renesas,r8a774e1
1f52719bb71f6ea Documentation/devicetree/bindings/arm/renesas.yaml         =
Marian-Cristian Rotariu 2020-07-07  179 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  180        - description: R-Car M1A (R8=
A77781)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  181          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  182            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  183                - renesas,bockw
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  184            - const: renesas,r8a7778
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  185 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  186        - description: R-Car H1 (R8A=
77790)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  187          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  188            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  189                - renesas,marzen # M=
arzen (R0P7779A00010S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  190            - const: renesas,r8a7779
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  191 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  192        - description: R-Car H2 (R8A=
77900)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  193          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  194            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  195                - renesas,lager # La=
ger (RTP0RC7790SEB00010S)
c051dc5e3cea482 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2019-01-28  196                - renesas,stout # St=
out (ADAS Starterkit, Y-R-CAR-ADAS-SKH2-BOARD)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  197            - const: renesas,r8a7790
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  198 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  199        - description: R-Car M2-W (R=
8A77910)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  200          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  201            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  202                - renesas,henninger
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  203                - renesas,koelsch # =
Koelsch (RTP0RC7791SEB00010S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  204                - renesas,porter # P=
orter (M2-LCDP)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  205            - const: renesas,r8a7791
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  206 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  207        - description: R-Car V2H (R8=
A77920)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  208          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  209            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  210                - renesas,blanche # =
Blanche (RTP0RC7792SEB00010S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  211                - renesas,wheat # Wh=
eat (RTP0RC7792ASKB0000JE)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  212            - const: renesas,r8a7792
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  213 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  214        - description: R-Car M2-N (R=
8A77930)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  215          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  216            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  217                - renesas,gose # Gos=
e (RTP0RC7793SEB00010S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  218            - const: renesas,r8a7793
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  219 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  220        - description: R-Car E2 (R8A=
77940)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  221          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  222            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  223                - renesas,alt # Alt =
(RTP0RC7794SEB00010S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  224                - renesas,silk # SIL=
K (RTP0RC7794LCB00011S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  225            - const: renesas,r8a7794
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  226 =20
d35ad1030a6bce5 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Wolfram Sang            2023-03-07  227        # Note: R-Car H3 ES1.* (R8A7=
7950) is not supported upstream anymore!
d35ad1030a6bce5 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Wolfram Sang            2023-03-07  228 =20
d35ad1030a6bce5 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Wolfram Sang            2023-03-07  229        - description: R-Car H3 ES2.=
0 and later (R8A77951)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  230          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  231            - enum:
d35ad1030a6bce5 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Wolfram Sang            2023-03-07  232                - renesas,h3ulcb # H=
3ULCB (R-Car Starter Kit Premier, RTP0RC77951SKBX010SA00 (H3 ES2.0))
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  233                - renesas,salvator-x=
 # Salvator-X (RTP0RC7795SIPB0010S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  234                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version, RTP0RC7795SIPB0012S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  235            - const: renesas,r8a7795
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  236 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  237        - description: R-Car M3-W (R=
8A77960)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  238          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  239            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  240                - renesas,m3ulcb # M=
3ULCB (R-Car Starter Kit Pro, RTP0RC7796SKBX0010SA09 (M3 ES1.0))
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  241                - renesas,salvator-x=
 # Salvator-X (RTP0RC7796SIPB0011S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  242                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version, RTP0RC7796SIPB0012S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  243            - const: renesas,r8a7796
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  244 =20
193ffd3656602d8 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2019-10-23  245        - description: R-Car M3-W+ (=
R8A77961)
193ffd3656602d8 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2019-10-23  246          items:
fec526521be4283 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2019-10-23  247            - enum:
1e95b4f8faaa603 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yuya Hamamachi          2020-03-09  248                - renesas,m3ulcb # M=
3ULCB (R-Car Starter Kit Pro, RTP8J77961ASKB0SK0SA05A (M3 ES3.0))
fec526521be4283 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2019-10-23  249                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version, RTP0RC7796SIPB0012SA5A)
193ffd3656602d8 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2019-10-23  250            - const: renesas,r8a77961
193ffd3656602d8 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2019-10-23  251 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  252        - description: Kingfisher (S=
BEV-RCAR-KF-M03)
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  253          oneOf:
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  254            - items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  255                - const: shimafuji,k=
ingfisher
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  256                - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  257                    - renesas,h3ulcb
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  258                    - renesas,m3ulcb
24169f0a453754a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2019-10-16  259                    - renesas,m3nulcb
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  260                - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  261                    - renesas,r8a7795
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  262                    - renesas,r8a7796
5649789d9706e86 Documentation/devicetree/bindings/arm/renesas.yaml         =
Eugeniu Rosca           2020-10-30  263                    - renesas,r8a779=
61
24169f0a453754a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2019-10-16  264                    - renesas,r8a779=
65
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  265            - items:
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  266                - const: shimafuji,k=
ingfisher
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  267                - enum:
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  268                    - renesas,h3ulcb
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  269                    - renesas,m3ulcb
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  270                    - renesas,m3nulcb
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  271                - enum:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  272                    - renesas,r8a779=
m0
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  273                    - renesas,r8a779=
m1
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  274                    - renesas,r8a779=
m2
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  275                    - renesas,r8a779=
m3
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  276                    - renesas,r8a779=
m4
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  277                    - renesas,r8a779=
m5
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  278                    - renesas,r8a779=
m8
f5f6306965aaa9a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2022-07-20  279                    - renesas,r8a779=
mb
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  280                - enum:
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  281                    - renesas,r8a7795
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  282                    - renesas,r8a779=
61
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  283                    - renesas,r8a779=
65
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  284 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  285        - description: R-Car M3-N (R=
8A77965)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  286          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  287            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  288                - renesas,m3nulcb # =
M3NULCB (R-Car Starter Kit Pro, RTP0RC77965SKBX010SA00 (M3-N ES1.1))
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  289                - renesas,salvator-x=
 # Salvator-X (RTP0RC7796SIPB0011S (M3-N))
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  290                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version, RTP0RC77965SIPB012S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  291            - const: renesas,r8a77965
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  292 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  293        - description: R-Car V3M (R8=
A77970)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  294          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  295            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  296                - renesas,eagle # Ea=
gle (RTP0RC77970SEB0010S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  297                - renesas,v3msk # V3=
MSK (Y-ASK-RCAR-V3M-WS10)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  298            - const: renesas,r8a77970
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  299 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  300        - description: R-Car V3H (R8=
A77980)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  301          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  302            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  303                - renesas,condor # C=
ondor (RTP0RC77980SEB0010SS/RTP0RC77980SEB0010SA01)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  304                - renesas,v3hsk # V3=
HSK (Y-ASK-RCAR-V3H-WS10)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  305            - const: renesas,r8a77980
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  306 =20
fddccbcb4de7ae7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Kuninori Morimoto       2022-08-29  307        - description: R-Car V3H2 (R=
8A77980A)
fddccbcb4de7ae7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Kuninori Morimoto       2022-08-29  308          items:
fddccbcb4de7ae7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Kuninori Morimoto       2022-08-29  309            - enum:
fddccbcb4de7ae7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Kuninori Morimoto       2022-08-29  310                - renesas,condor-i #=
 Condor-I (RTP0RC77980SEBS012SA01)
fddccbcb4de7ae7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Kuninori Morimoto       2022-08-29  311            - const: renesas,r8a7798=
0a
fddccbcb4de7ae7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Kuninori Morimoto       2022-08-29  312            - const: renesas,r8a77980
fddccbcb4de7ae7 Documentation/devicetree/bindings/arm/renesas.yaml         =
Kuninori Morimoto       2022-08-29  313 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  314        - description: R-Car E3 (R8A=
77990)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  315          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  316            - enum:
c083e9daf4a6f5b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Wolfram Sang            2023-10-04  317                - renesas,ebisu # Eb=
isu (RTP0RC77990SEB0010S), Ebisu-4D (RTP0RC77990SEB0020S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  318            - const: renesas,r8a77990
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  319 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  320        - description: R-Car D3 (R8A=
77995)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  321          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  322            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  323                - renesas,draak # Dr=
aak (RTP0RC77995SEB0010S)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  324            - const: renesas,r8a77995
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  325 =20
3cc006b395e267b Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-07  326        - description: R-Car V3U (R8=
A779A0)
3cc006b395e267b Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-07  327          items:
b08892556b3f19d Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-10  328            - enum:
b08892556b3f19d Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-10  329                - renesas,falcon-cpu=
 # Falcon CPU board (RTP0RC779A0CPB0010S)
b08892556b3f19d Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-10  330            - const: renesas,r8a779a0
b08892556b3f19d Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-10  331 =20
b08892556b3f19d Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-10  332        - items:
b08892556b3f19d Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-10  333            - enum:
b08892556b3f19d Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-10  334                - renesas,falcon-bre=
akout # Falcon BreakOut board (RTP0RC779A0BOB0010S)
b08892556b3f19d Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-10  335            - const: renesas,falcon-=
cpu
3cc006b395e267b Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-07  336            - const: renesas,r8a779a0
3cc006b395e267b Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2020-09-07  337 =20
663eede58f83783 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-11-16  338        - description: R-Car S4-8 (R=
8A779F0)
663eede58f83783 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-11-16  339          items:
d01986bec3887a3 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-12-01  340            - enum:
d01986bec3887a3 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-12-01  341                - renesas,spider-cpu=
 # Spider CPU board (RTP8A779F0ASKB0SC2S)
d01986bec3887a3 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-12-01  342            - const: renesas,r8a779f0
d01986bec3887a3 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-12-01  343 =20
d01986bec3887a3 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-12-01  344        - items:
d01986bec3887a3 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-12-01  345            - enum:
d01986bec3887a3 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-12-01  346                - renesas,spider-bre=
akout # Spider BreakOut board (RTP8A779F0ASKB0SB0S)
d01986bec3887a3 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-12-01  347            - const: renesas,spider-=
cpu
663eede58f83783 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-11-16  348            - const: renesas,r8a779f0
663eede58f83783 Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2021-11-16  349 =20
c0a2c7619666ae8 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2023-10-03  350        - description: R-Car S4-8 (R=
8A779F4)
c0a2c7619666ae8 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2023-10-03  351          items:
c0a2c7619666ae8 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2023-10-03  352            - enum:
c0a2c7619666ae8 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2023-10-03  353                - renesas,s4sk # R-C=
ar S4 Starter Kit board (Y-ASK-RCAR-S4-1000BASE-T#WS12)
c0a2c7619666ae8 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2023-10-03  354            - const: renesas,r8a779f4
c0a2c7619666ae8 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2023-10-03  355            - const: renesas,r8a779f0
c0a2c7619666ae8 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2023-10-03  356 =20
6cd3233242eebfd Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2022-04-20  357        - description: R-Car V4H (R8=
A779G0)
6cd3233242eebfd Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2022-04-20  358          items:
6cd3233242eebfd Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2022-04-20  359            - enum:
6cd3233242eebfd Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2022-04-20  360                - renesas,white-hawk=
-cpu # White Hawk CPU board (RTP8A779G0ASKB0FC0SA000)
6cd3233242eebfd Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2022-04-20  361            - const: renesas,r8a779g0
6cd3233242eebfd Documentation/devicetree/bindings/arm/renesas.yaml         =
Yoshihiro Shimoda       2022-04-20  362 =20
f71429df70fb0ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  363        - items:
f71429df70fb0ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  364            - enum:
f71429df70fb0ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  365                - renesas,white-hawk=
-breakout # White Hawk BreakOut board (RTP8A779G0ASKB0SB0SA000)
f71429df70fb0ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  366            - const: renesas,white-h=
awk-cpu
f71429df70fb0ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  367            - const: renesas,r8a779g0
f71429df70fb0ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  368 =20
5c3e55ad76cf5ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  369        - description: R-Car V4H (R8=
A779G[23])
c18327b36e9c1ef Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-01-25  370          items:
c18327b36e9c1ef Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-01-25  371            - enum:
5c3e55ad76cf5ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  372                - renesas,white-hawk=
-single # White Hawk Single board (RTP8A779G[23]ASKB0F10SA001)
5c3e55ad76cf5ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  373            - enum:
5c3e55ad76cf5ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  374                - renesas,r8a779g2 #=
 ES2.x
5c3e55ad76cf5ed Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-12-02  375                - renesas,r8a779g3 #=
 ES3.x
c18327b36e9c1ef Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-01-25  376            - const: renesas,r8a779g0
c18327b36e9c1ef Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-01-25  377 =20
9e3b7138c3745a9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2025-04-20  378        - description: R-Car V4H (R8=
A779G3)
9e3b7138c3745a9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2025-04-20  379          items:
9e3b7138c3745a9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2025-04-20  380            - enum:
9e3b7138c3745a9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2025-04-20  381                - retronix,sparrow-h=
awk # Sparrow Hawk board
9e3b7138c3745a9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2025-04-20  382            - const: renesas,r8a779g=
3 # ES3.x
9e3b7138c3745a9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2025-04-20  383            - const: renesas,r8a779g0
9e3b7138c3745a9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2025-04-20  384 =20
49558e814fefdf3 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-01-25  385        - description: R-Car V4M (R8=
A779H0)
49558e814fefdf3 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-01-25  386          items:
49558e814fefdf3 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-01-25  387            - enum:
49558e814fefdf3 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-01-25  388                - renesas,gray-hawk-=
single # Gray Hawk Single board (RTP8A779H0ASKB0F10S)
49558e814fefdf3 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-01-25  389            - const: renesas,r8a779h0
49558e814fefdf3 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2024-01-25  390 =20
f2ce1fd2d991c53 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2025-06-26  391        - description: R-Car V4M-7 (=
R8A779H2)
f2ce1fd2d991c53 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2025-06-26  392          items:
f2ce1fd2d991c53 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2025-06-26  393            - enum:
f2ce1fd2d991c53 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2025-06-26  394                - renesas,gray-hawk-=
single # Gray Hawk Single board (RTP8A779H2ASKB0F10SA001)
f2ce1fd2d991c53 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2025-06-26  395            - const: renesas,r8a779h=
2 # ES2.x
f2ce1fd2d991c53 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2025-06-26  396            - const: renesas,r8a779h0
f2ce1fd2d991c53 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2025-06-26  397 =20
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  398        - description: R-Car H3e (R8=
A779M0)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  399          items:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  400            - enum:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  401                - renesas,h3ulcb    =
  # H3ULCB (R-Car Starter Kit Premier)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  402                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  403            - const: renesas,r8a779m0
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  404            - const: renesas,r8a7795
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  405 =20
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  406        - description: R-Car H3e-2G =
(R8A779M1)
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  407          items:
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  408            - enum:
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  409                - renesas,h3ulcb    =
  # H3ULCB (R-Car Starter Kit Premier)
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  410                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version)
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  411            - const: renesas,r8a779m1
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  412            - const: renesas,r8a7795
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  413 =20
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  414        - description: R-Car M3e (R8=
A779M2)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  415          items:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  416            - enum:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  417                - renesas,m3ulcb    =
  # M3ULCB (R-Car Starter Kit Pro)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  418                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  419            - const: renesas,r8a779m2
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  420            - const: renesas,r8a77961
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  421 =20
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  422        - description: R-Car M3e-2G =
(R8A779M3)
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  423          items:
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  424            - enum:
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  425                - renesas,m3ulcb    =
  # M3ULCB (R-Car Starter Kit Pro)
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  426                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version)
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  427            - const: renesas,r8a779m3
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  428            - const: renesas,r8a77961
3e82868e8523d54 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-07-19  429 =20
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  430        - description: R-Car M3Ne (R=
8A779M4)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  431          items:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  432            - enum:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  433                - renesas,m3nulcb   =
  # M3NULCB (R-Car Starter Kit Pro)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  434                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  435            - const: renesas,r8a779m4
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  436            - const: renesas,r8a77965
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  437 =20
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  438        - description: R-Car M3Ne-2G=
 (R8A779M5)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  439          items:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  440            - enum:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  441                - renesas,m3nulcb   =
  # M3NULCB (R-Car Starter Kit Pro)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  442                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  443            - const: renesas,r8a779m5
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  444            - const: renesas,r8a77965
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  445 =20
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  446        - description: R-Car E3e (R8=
A779M6)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  447          items:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  448            - enum:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  449                - renesas,ebisu     =
  # Ebisu
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  450            - const: renesas,r8a779m6
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  451            - const: renesas,r8a77990
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  452 =20
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  453        - description: R-Car D3e (R8=
A779M7)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  454          items:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  455            - enum:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  456                - renesas,draak     =
  # Draak
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  457            - const: renesas,r8a779m7
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  458            - const: renesas,r8a77995
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  459 =20
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  460        - description: R-Car H3Ne (R=
8A779M8)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  461          items:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  462            - enum:
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  463                - renesas,h3ulcb    =
  # H3ULCB (R-Car Starter Kit Premier)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  464                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version)
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  465            - const: renesas,r8a779m8
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  466            - const: renesas,r8a7795
e43eada9ac08941 Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2021-08-12  467 =20
f5f6306965aaa9a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2022-07-20  468        - description: R-Car H3Ne-1.=
7G (R8A779MB)
f5f6306965aaa9a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2022-07-20  469          items:
f5f6306965aaa9a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2022-07-20  470            - enum:
f5f6306965aaa9a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2022-07-20  471                - renesas,h3ulcb    =
  # H3ULCB (R-Car Starter Kit Premier)
f5f6306965aaa9a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2022-07-20  472                - renesas,salvator-x=
s # Salvator-XS (Salvator-X 2nd version)
f5f6306965aaa9a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2022-07-20  473            - const: renesas,r8a779mb
f5f6306965aaa9a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2022-07-20  474            - const: renesas,r8a7795
f5f6306965aaa9a Documentation/devicetree/bindings/arm/renesas.yaml         =
Geert Uytterhoeven      2022-07-20  475 =20
2cba284c0c8d115 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2026-05-04  476        - description: R-Car M3Le (R=
8A779MD)
2cba284c0c8d115 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2026-05-04  477          items:
2cba284c0c8d115 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2026-05-04  478            - const: renesas,geist  =
  # M3Le Geist (RTP8A779MDASKB0F10S)
2cba284c0c8d115 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2026-05-04  479            - const: renesas,r8a779md
2cba284c0c8d115 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2026-05-04  480            - const: renesas,r8a77965
2cba284c0c8d115 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Marek Vasut             2026-05-04  481 =20
1ed2786e9ef8f16 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2025-09-10  482        - description: R-Car X5H (R8=
A78000)
1ed2786e9ef8f16 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2025-09-10  483          items:
1ed2786e9ef8f16 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2025-09-10  484            - enum:
1ed2786e9ef8f16 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2025-09-10  485                - renesas,ironhide  =
  # Ironhide (RTP8A78000ASKB0F10S)
1ed2786e9ef8f16 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2025-09-10  486            - const: renesas,r8a78000
1ed2786e9ef8f16 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Kuninori Morimoto       2025-09-10  487 =20
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  488        - description: RZ/N1D (R9A06=
G032)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  489          items:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  490            - enum:
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  491                - renesas,rzn1d400-d=
b # RZN1D-DB (RZ/N1D Demo Board for the RZ/N1D 400 pins package)
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  492            - const: renesas,r9a06g0=
32
12749350567c819 Documentation/devicetree/bindings/arm/renesas.yaml         =
Rob Herring             2018-12-05  493 =20
da2102abcec034c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Cl=C3=A9ment L=C3=A9ger           2023-02-09  494        - description: RZ/=
N1{D,S} EB
da2102abcec034c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Cl=C3=A9ment L=C3=A9ger           2023-02-09  495          items:
da2102abcec034c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Cl=C3=A9ment L=C3=A9ger           2023-02-09  496            - enum:
da2102abcec034c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Cl=C3=A9ment L=C3=A9ger           2023-02-09  497                - renesas,=
rzn1d400-eb # RZN1D-EB (Expansion Board when using a RZN1D-DB)
da2102abcec034c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Cl=C3=A9ment L=C3=A9ger           2023-02-09  498            - const: renes=
as,rzn1d400-db
da2102abcec034c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Cl=C3=A9ment L=C3=A9ger           2023-02-09  499            - const: renes=
as,r9a06g032
da2102abcec034c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Cl=C3=A9ment L=C3=A9ger           2023-02-09  500 =20
7dd1d57c052e88f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2022-09-20  501        - description: RZ/Five and R=
Z/G2UL (R9A07G043)
305b80780879117 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  502          items:
05d39fc06cee5b1 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2022-04-02  503            - enum:
05d39fc06cee5b1 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2022-04-02  504                - renesas,smarc-evk =
# SMARC EVK
305b80780879117 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  505            - enum:
7dd1d57c052e88f Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2022-09-20  506                - renesas,r9a07g043f=
01 # RZ/Five
305b80780879117 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  507                - renesas,r9a07g043u=
11 # RZ/G2UL Type-1
305b80780879117 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  508                - renesas,r9a07g043u=
12 # RZ/G2UL Type-2
305b80780879117 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  509            - const: renesas,r9a07g0=
43
305b80780879117 Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  510 =20
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  511        - description: SolidRun RZ/G=
2UL based boards
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  512          items:
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  513            - enum:
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  514                - solidrun,rzg2ul-hu=
mmingboard-ripple # SolidRun RZ/G2UL HummingBoard Ripple
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  515            - const: solidrun,rzg2ul=
-sr-som
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  516            - const: renesas,r9a07g0=
43u12 # RZ/G2UL Type-2
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  517            - const: renesas,r9a07g0=
43
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  518 =20
2cd22416745fe1f Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  519        - description: RZ/G2{L,LC} (=
R9A07G044)
2cd22416745fe1f Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  520          items:
4affc072e4fef6d Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  521            - enum:
4affc072e4fef6d Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  522                - renesas,smarc-evk =
# SMARC EVK
2cd22416745fe1f Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  523            - enum:
2cd22416745fe1f Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  524                - renesas,r9a07g044c=
1 # Single Cortex-A55 RZ/G2LC
2cd22416745fe1f Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  525                - renesas,r9a07g044c=
2 # Dual Cortex-A55 RZ/G2LC
2cd22416745fe1f Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  526                - renesas,r9a07g044l=
1 # Single Cortex-A55 RZ/G2L
2cd22416745fe1f Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  527                - renesas,r9a07g044l=
2 # Dual Cortex-A55 RZ/G2L
2cd22416745fe1f Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  528            - const: renesas,r9a07g0=
44
2cd22416745fe1f Documentation/devicetree/bindings/arm/renesas.yaml         =
Lad Prabhakar           2021-06-09  529 =20
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  530        - description: SolidRun RZ/G=
2L based boards
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  531          items:
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  532            - enum:
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  533                - solidrun,rzg2l-hum=
mingboard-iiot   # SolidRun RZ/G2L HummingBoard IIoT
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  534                - solidrun,rzg2l-hum=
mingboard-pro    # SolidRun RZ/G2L HummingBoard Pro
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  535                - solidrun,rzg2l-hum=
mingboard-ripple # SolidRun RZ/G2L HummingBoard Ripple
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  536            - const: solidrun,rzg2l-=
sr-som
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  537            - const: renesas,r9a07g0=
44l2 # Dual Cortex-A55 RZ/G2L
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  538            - const: renesas,r9a07g0=
44
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  539 =20
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  540        - description: SolidRun RZ/G=
2LC based boards
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  541          items:
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  542            - enum:
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  543                - solidrun,rzg2lc-hu=
mmingboard-iiot   # SolidRun RZ/G2LC HummingBoard IIoT
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  544                - solidrun,rzg2lc-hu=
mmingboard-ripple # SolidRun RZ/G2LC HummingBoard Ripple
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  545            - const: solidrun,rzg2lc=
-sr-som
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  546            - const: renesas,r9a07g0=
44c2 # Dual Cortex-A55 RZ/G2LC
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  547            - const: renesas,r9a07g0=
44
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  548 =20
00e3cb0d638ce70 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Julien Massot           2025-01-31  549        - items:
00e3cb0d638ce70 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Julien Massot           2025-01-31  550            - enum:
00e3cb0d638ce70 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Julien Massot           2025-01-31  551                # MYIR Remi Pi SBC (=
MYB-YG2LX-REMI)
00e3cb0d638ce70 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Julien Massot           2025-01-31  552                - myir,remi-pi
00e3cb0d638ce70 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Julien Massot           2025-01-31  553            - const: renesas,r9a07g0=
44l2
00e3cb0d638ce70 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Julien Massot           2025-01-31  554            - const: renesas,r9a07g0=
44
00e3cb0d638ce70 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Julien Massot           2025-01-31  555 =20
509e1a8675fcab9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2021-12-21  556        - description: RZ/V2L (R9A07=
G054)
509e1a8675fcab9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2021-12-21  557          items:
509e1a8675fcab9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2021-12-21  558            - enum:
509e1a8675fcab9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2021-12-21  559                - renesas,smarc-evk =
# SMARC EVK
509e1a8675fcab9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2021-12-21  560            - enum:
509e1a8675fcab9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2021-12-21  561                - renesas,r9a07g054l=
1 # Single Cortex-A55 RZ/V2L
509e1a8675fcab9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2021-12-21  562                - renesas,r9a07g054l=
2 # Dual Cortex-A55 RZ/V2L
509e1a8675fcab9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2021-12-21  563            - const: renesas,r9a07g0=
54
509e1a8675fcab9 Documentation/devicetree/bindings/arm/renesas.yaml         =
Biju Das                2021-12-21  564 =20
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  565        - description: SolidRun RZ/V=
2L based boards
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  566          items:
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  567            - enum:
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  568                - solidrun,rzv2l-hum=
mingboard-iiot   # SolidRun RZ/V2L HummingBoard IIoT
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  569                - solidrun,rzv2l-hum=
mingboard-pro    # SolidRun RZ/V2L HummingBoard Pro
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  570                - solidrun,rzv2l-hum=
mingboard-ripple # SolidRun RZ/V2L HummingBoard Ripple
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  571            - const: solidrun,rzv2l-=
sr-som
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  572            - const: renesas,r9a07g0=
54l2 # Dual Cortex-A55 RZ/V2L
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  573            - const: renesas,r9a07g0=
54
3ebfb6a4ceeb41b Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Josua Mayer             2026-09-28  574 =20
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  575        - description: RZ/T2N (R9A07=
G076)
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  576          items:
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  577            - enum:
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  578                - renesas,rzt2n-evk =
# RZ/T2N Evaluation Board (RTK9RZT2N1C00010BJ)
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  579            - enum:
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  580                - renesas,r9a07g076m=
30 # RZ/T2N with Single Cortex-A55 + Classical CAN
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  581                - renesas,r9a07g076m=
35 # RZ/T2N with Single Cortex-A55 + Classical CAN + Security
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  582                - renesas,r9a07g076m=
37 # RZ/T2N with Single Cortex-A55 + EtherCAT + CAN-FD + Security
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  583                - renesas,r9a07g076m=
43 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  584                - renesas,r9a07g076m=
45 # RZ/T2N with Dual Cortex-A55 + Classical CAN + Security
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  585                - renesas,r9a07g076m=
47 # RZ/T2N with Dual Cortex-A55 + EtherCAT + CAN-FD + Security
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07 @586                - renesas,r9a07g076m=
48 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD + Sec=
urity
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  587            - const: renesas,r9a07g0=
76
7f4266b70594042 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-12-07  588 =20
9c57c4a9a45c04c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-12  589        - description: RZ/G3S (R9A08=
G045)
9c57c4a9a45c04c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-12  590          items:
9c57c4a9a45c04c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-12  591            - enum:
9c57c4a9a45c04c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-12  592                - renesas,r9a08g045s=
33 # PCIe support
9c57c4a9a45c04c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-12  593            - const: renesas,r9a08g0=
45
9c57c4a9a45c04c Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-12  594 =20
1c3be6ca7229372 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  595        - description: RZ/G3S SMARC =
Module (SoM)
1c3be6ca7229372 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  596          items:
1c3be6ca7229372 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  597            - const: renesas,rzg3s-s=
marcm # RZ/G3S SMARC Module (SoM)
1c3be6ca7229372 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  598            - const: renesas,r9a08g0=
45s33 # PCIe support
1c3be6ca7229372 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  599            - const: renesas,r9a08g0=
45
1c3be6ca7229372 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  600 =20
6042f5365bee167 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  601        - description: RZ SMARC Carr=
ier-II Evaluation Kit
6042f5365bee167 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  602          items:
6042f5365bee167 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  603            - const: renesas,smarc2-=
evk # RZ SMARC Carrier-II EVK
6042f5365bee167 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  604            - const: renesas,rzg3s-s=
marcm # RZ/G3S SMARC SoM
6042f5365bee167 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  605            - const: renesas,r9a08g0=
45s33 # PCIe support
6042f5365bee167 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  606            - const: renesas,r9a08g0=
45
6042f5365bee167 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Claudiu Beznea          2023-09-29  607 =20
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  608        - description: RZ/G3L (R9A08=
G046)
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  609          items:
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  610            - enum:
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  611                - renesas,smarc2-evk=
 # RZ SMARC Carrier-II EVK
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  612            - enum:
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  613                - renesas,rzg3l-smar=
cm # RZ/G3L SMARC Module (SoM)
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  614            - enum:
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  615                - renesas,r9a08g046l=
26 # Dual Cortex-A55 + Cortex-M33 + GE3D/VCP (14mm LFBGA)
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  616                - renesas,r9a08g046l=
28 # Dual Cortex-A55 + Cortex-M33 + GE3D/VCP (17mm LFBGA)
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  617                - renesas,r9a08g046l=
46 # Quad Cortex-A55 + Cortex-M33 + GE3D/VCP (14mm LFBGA)
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  618                - renesas,r9a08g046l=
48 # Quad Cortex-A55 + Cortex-M33 + GE3D/VCP (17mm LFBGA)
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  619            - const: renesas,r9a08g0=
46
56c828dff9ff5e7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2026-02-03  620 =20
ce3e7d48ada5c74 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-08  621        - description: RZ/V2M (R9A09=
G011)
ce3e7d48ada5c74 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-08  622          items:
ce3e7d48ada5c74 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-08  623            - enum:
ce3e7d48ada5c74 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-08  624                - renesas,rzv2mevk2 =
  # RZ/V2M Eval Board v2.0
ce3e7d48ada5c74 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-08  625            - const: renesas,r9a09g0=
11
ce3e7d48ada5c74 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-08  626 =20
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  627        - description: RZ/G3E (R9A09=
G047)
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  628          items:
2bf1a3ca1df7ed9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  629            - enum:
2bf1a3ca1df7ed9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  630                - renesas,smarc2-evk=
 # RZ SMARC Carrier-II EVK
2bf1a3ca1df7ed9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  631            - enum:
2bf1a3ca1df7ed9 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  632                - renesas,rzg3e-smar=
cm # RZ/G3E SMARC Module (SoM)
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  633            - enum:
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  634                - renesas,r9a09g047e=
27 # Dual Cortex-A55 + Cortex-M33 (15mm BGA)
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  635                - renesas,r9a09g047e=
28 # Dual Cortex-A55 + Cortex-M33 (21mm BGA)
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  636                - renesas,r9a09g047e=
37 # Dual Cortex-A55 + Cortex-M33 + Ethos-U55 (15mm BGA)
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  637                - renesas,r9a09g047e=
38 # Dual Cortex-A55 + Cortex-M33 + Ethos-U55 (21mm BGA)
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  638                - renesas,r9a09g047e=
47 # Quad Cortex-A55 + Cortex-M33 (15mm BGA)
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  639                - renesas,r9a09g047e=
48 # Quad Cortex-A55 + Cortex-M33 (21mm BGA)
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  640                - renesas,r9a09g047e=
57 # Quad Cortex-A55 + Cortex-M33 + Ethos-U55 (15mm BGA)
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  641                - renesas,r9a09g047e=
58 # Quad Cortex-A55 + Cortex-M33 + Ethos-U55 (21mm BGA)
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  642            - const: renesas,r9a09g0=
47
ceaa1428e197d9d Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Biju Das                2024-12-03  643 =20
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  644        - description: RZ/V2N (R9A09=
G056)
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  645          items:
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  646            - enum:
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  647                - renesas,rzv2n-evk =
# RZ/V2N EVK (RTK0EF0186C03000BJ)
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  648            - enum:
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  649                - renesas,r9a09g056n=
41 # RZ/V2N
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  650                - renesas,r9a09g056n=
42 # RZ/V2N with Mali-G31 support
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  651                - renesas,r9a09g056n=
43 # RZ/V2N with Mali-C55 support
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  652                - renesas,r9a09g056n=
44 # RZ/V2N with Mali-G31 + Mali-C55 support
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  653                - renesas,r9a09g056n=
45 # RZ/V2N with cryptographic extension support
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  654                - renesas,r9a09g056n=
46 # RZ/V2N with Mali-G31 + cryptographic extension support
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  655                - renesas,r9a09g056n=
47 # RZ/V2N with Mali-C55 + cryptographic extension support
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  656                - renesas,r9a09g056n=
48 # RZ/V2N with Mali-G31 + Mali-C55 + cryptographic extension support
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  657            - const: renesas,r9a09g0=
56
abc43c0f3c3eaa7 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2025-04-07  658 =20
66010ba94c9b9c2 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-27  659        - description: RZ/V2H(P) (R9=
A09G057)
66010ba94c9b9c2 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-27  660          items:
15bba65c1927ec8 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-08-28  661            - enum:
ac02e070627af24 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2025-05-14  662                - renesas,rzv2h-evk =
# RZ/V2H EVK (RTK0EF0168C06001BJ)
66010ba94c9b9c2 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-27  663            - enum:
66010ba94c9b9c2 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-27  664                - renesas,r9a09g057h=
41 # RZ/V2H
66010ba94c9b9c2 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-27  665                - renesas,r9a09g057h=
42 # RZ/V2H with Mali-G31 support
66010ba94c9b9c2 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-27  666                - renesas,r9a09g057h=
44 # RZ/V2HP with Mali-G31 + Mali-C55 support
7ceb5503dcab512 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Nobuhiro Iwamatsu       2025-01-16  667                - renesas,r9a09g057h=
45 # RZ/V2H with cryptographic extension support
7ceb5503dcab512 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Nobuhiro Iwamatsu       2025-01-16  668                - renesas,r9a09g057h=
46 # RZ/V2H with Mali-G31 + cryptographic extension support
7ceb5503dcab512 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Nobuhiro Iwamatsu       2025-01-16  669                - renesas,r9a09g057h=
48 # RZ/V2HP with Mali-G31 + Mali-C55 + cryptographic extension support
66010ba94c9b9c2 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-27  670            - const: renesas,r9a09g0=
57
66010ba94c9b9c2 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Lad Prabhakar           2024-02-27  671 =20
9c719238f32e283 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Nobuhiro Iwamatsu       2025-01-16  672        - description: Yuridenki-Sho=
kai RZ/V2H Kakip
9c719238f32e283 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Nobuhiro Iwamatsu       2025-01-16  673          items:
9c719238f32e283 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Nobuhiro Iwamatsu       2025-01-16  674            - const: yuridenki,kakip
9c719238f32e283 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Nobuhiro Iwamatsu       2025-01-16  675            - const: renesas,r9a09g0=
57h48
9c719238f32e283 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Nobuhiro Iwamatsu       2025-01-16  676            - const: renesas,r9a09g0=
57
9c719238f32e283 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Nobuhiro Iwamatsu       2025-01-16  677 =20
6147c5f08170848 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Thierry Bultel          2025-04-03  678        - description: RZ/T2H (R9A09=
G077)
6147c5f08170848 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Thierry Bultel          2025-04-03  679          items:
6147c5f08170848 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Thierry Bultel          2025-04-03  680            - enum:
37c78e3a456fc75 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Geert Uytterhoeven      2025-06-12  681                - renesas,rzt2h-evk =
# RZ/T2H Evaluation Board (RTK9RZT2H0S00000BJ)
6147c5f08170848 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Thierry Bultel          2025-04-03  682            - enum:
6147c5f08170848 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Thierry Bultel          2025-04-03  683                - renesas,r9a09g077m=
04 # RZ/T2H with Single Cortex-A55 + Dual Cortex-R52 - no security
6147c5f08170848 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Thierry Bultel          2025-04-03  684                - renesas,r9a09g077m=
24 # RZ/T2H with Dual Cortex-A55 + Dual Cortex-R52 - no security
6147c5f08170848 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Thierry Bultel          2025-04-03  685                - renesas,r9a09g077m=
44 # RZ/T2H with Quad Cortex-A55 + Dual Cortex-R52 - no security
6147c5f08170848 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Thierry Bultel          2025-04-03  686            - const: renesas,r9a09g0=
77
6147c5f08170848 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Thierry Bultel          2025-04-03  687 =20
b59b3f68822eb52 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Paul Barker             2025-06-09  688        - description: RZ/N2H (R9A09=
G087)
b59b3f68822eb52 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Paul Barker             2025-06-09  689          items:
b59b3f68822eb52 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Paul Barker             2025-06-09  690            - enum:
b59b3f68822eb52 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Paul Barker             2025-06-09  691                - renesas,rzn2h-evk =
# RZ/N2H Evaluation Board (RTK9RZN2H0S00000BJ)
b59b3f68822eb52 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Paul Barker             2025-06-09  692            - enum:
b59b3f68822eb52 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Paul Barker             2025-06-09  693                - renesas,r9a09g087m=
04 # RZ/N2H with Single Cortex-A55 + Dual Cortex-R52 - no security
b59b3f68822eb52 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Paul Barker             2025-06-09  694                - renesas,r9a09g087m=
24 # RZ/N2H with Dual Cortex-A55 + Dual Cortex-R52 - no security
b59b3f68822eb52 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Paul Barker             2025-06-09  695                - renesas,r9a09g087m=
44 # RZ/N2H with Quad Cortex-A55 + Dual Cortex-R52 - no security
b59b3f68822eb52 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Paul Barker             2025-06-09  696            - const: renesas,r9a09g0=
87
b59b3f68822eb52 Documentation/devicetree/bindings/soc/renesas/renesas.yaml =
Paul Barker             2025-06-09  697 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
