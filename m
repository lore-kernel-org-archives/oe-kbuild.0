Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935872;
	b=rjADlUL8i8aVV2Xu3oHxSuhxaKPzPpL0DBZ1syuESerqfRNx+EMOkqKAxTonihhUxK0C
	 JrNxJzqINRorK1abO8fJSpP0xnR/lOCIXNfHfQQuJYzsP7Ha412ZBcyenbuW/A6CIN9S3
	 0XtXiENyMsgIKeSEiFLkzxw5ohsun5zctZ2sD4c1FHnu8MI29ScoheuUnfxZwBRYYNeku
	 0Aj7U6EIFRkBs8fSoWPA3nG7atogdXdygvYSoyGp+DNkrEr3gKdejG/nqGuAp5qZBYpbq
	 a1C5Rs+qV51RLj2Qn8Z27kUKgvB2jQteOfnLYEHQIbG/FJXrQovBcOKakIOonu2s1ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935872;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+EelgmLg3RtSqv1Ho9v8ftOgL0jA0S5eGsOIOU2eJZ8=;
	b=XmDOXvk1jrNT4MQN8A1qfGzIupAij5/F/pYE8XxJ8Z0c8SQSkrUCE5zXCLf7xEH//0ps
	 y1BhfN0dHQiCeILfhlwCGf9FoldpKrK4pn0yrJmqcSsU1y6VEF8inV1JBKl8v/J64oLqN
	 opn//pfBky4CFy1BmkuSOP7p0JjbXEhGLG61aj4ca5PAYDVoppWK2mzIpVg9uB5F0RSLh
	 puyfGsAyOVBAy05bw/tzrJiQj+dHTwVkyUXNb/3UrRfgZwxYzltCyUe+CXTcZmLCSzF+t
	 FHrGfDh4eL6vc2c5yLlqZEQUOFDRTqgvgnfmMMM8TGINKhue9SZld/ELn4zUWpB57Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHKxDpZ2;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4FB606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 10:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHKxDpZ2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797935871; x=1829471871;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=+EelgmLg3RtSqv1Ho9v8ftOgL0jA0S5eGsOIOU2eJZ8=;
  b=lHKxDpZ2Ms7u2WUUwQqUhuZnL/gFRTuRRd3PyldVXa8GFfw/gU4HGykE
   zp0b5G/sYEXmEet/5vsQusru25+OoJV5LCZu2i/c3wQMwilN3NJ3uZISz
   cx+W/VEezOOZg8l+jiWg6Gmqcr0O5ewtEpAielMn5MKnyGXsQv8sYPfpR
   GfKTftHvapNLqqADXzMAZoMhjHbc00/lS1c5p4gVK6qfw6Vp3XuqPcvpx
   vaurBg1js/mkO6cZljRBvRoO9JBcrXvziVauKHvk3eXPvUUSPsI1PGlAN
   YGj+4lNTQSbHQeDxN4TKfP1CgpDuIepVKft2aTDSvlzlTMPPKYREOG1Ga
   Q==;
X-CSE-ConnectionGUID: 3BaaOIEuT6G8CY2Jodanfg==
X-CSE-MsgGUID: NhBhr1fvTjq+kF26kKTZAw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6901596"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6901596"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 02:37:51 -0800
X-CSE-ConnectionGUID: mY5052U7T/av6LIuHU3WBA==
X-CSE-MsgGUID: jjt6YnAIRVOdX4b2ufIkOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18788814"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 22 Dec 2026 02:37:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfxFb-000000000md-3Szz;
	Tue, 22 Dec 2026 10:37:47 +0000
Date: Tue, 22 Dec 2026 11:37:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [linux-next:master 21791/23625]
 drivers/pci/controller/pcie-mediatek-gen3.c:1209 mtk_pcie_setup() warn:
 assigning (-22) to unsigned variable 'pcie->max_link_speed'
Message-ID: <20261222113302.gRAUBTbp-lkp@intel.com>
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
TO: Yanghan Ye <yyh94306@gmail.com>
CC: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git=
 master
head:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
commit: 78b62050105a27f8a7cef9834334b6ba0f2d2f0e [21791/23625] PCI: mediate=
k-gen3: Fix inverted max-link-speed comparison
:::::: branch date: 18 hours ago
:::::: commit date: 5 days ago
config: um-randconfig-2200-20261222 (https://download.01.org/0day-ci/archiv=
e/20261222/20261222113302.gRAUBTbp-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261222113302.gRAUBTbp-lkp@intel.com/

smatch warnings:
drivers/pci/controller/pcie-mediatek-gen3.c:1209 mtk_pcie_setup() warn: ass=
igning (-22) to unsigned variable 'pcie->max_link_speed'

vim +1209 drivers/pci/controller/pcie-mediatek-gen3.c

ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1181 =20
d5a4835b5ed05b1 Fan Fei                    2021-12-22  1182  static int mtk=
_pcie_setup(struct mtk_gen3_pcie *pcie)
d3bf75b579b980b Jianjun Wang               2021-04-20  1183  {
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1184  	int err, max_=
speed;
d3bf75b579b980b Jianjun Wang               2021-04-20  1185 =20
d5a4835b5ed05b1 Fan Fei                    2021-12-22  1186  	err =3D mtk_p=
cie_parse_port(pcie);
d3bf75b579b980b Jianjun Wang               2021-04-20  1187  	if (err)
d3bf75b579b980b Jianjun Wang               2021-04-20  1188  		return err;
d3bf75b579b980b Jianjun Wang               2021-04-20  1189 =20
ee9eabbe3f0f0c7 Lorenzo Bianconi           2024-07-03  1190  	/*
ee9eabbe3f0f0c7 Lorenzo Bianconi           2024-07-03  1191  	 * Deassert t=
he line in order to avoid unbalance in deassert_count
ee9eabbe3f0f0c7 Lorenzo Bianconi           2024-07-03  1192  	 * counter si=
nce the bulk is shared.
ee9eabbe3f0f0c7 Lorenzo Bianconi           2024-07-03  1193  	 */
98e87cc501c1018 Charles Han                2025-03-05  1194  	reset_control=
_bulk_deassert(pcie->soc->phy_resets.num_resets,
98e87cc501c1018 Charles Han                2025-03-05  1195  				    pcie->=
phy_resets);
1d565935e3b9ccc AngeloGioacchino Del Regno 2022-04-04  1196 =20
d3bf75b579b980b Jianjun Wang               2021-04-20  1197  	/* Don't touc=
h the hardware registers before power up */
dc869a40d73ee6e Lorenzo Bianconi           2024-07-03  1198  	err =3D pcie-=
>soc->power_up(pcie);
d3bf75b579b980b Jianjun Wang               2021-04-20  1199  	if (err)
d3bf75b579b980b Jianjun Wang               2021-04-20  1200  		return err;
d3bf75b579b980b Jianjun Wang               2021-04-20  1201 =20
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1202  	err =3D of_pc=
i_get_max_link_speed(pcie->dev->of_node);
03f920936977b51 Hans Zhang                 2026-03-14  1203  	if (pcie_get_=
link_speed(err) !=3D PCI_SPEED_UNKNOWN) {
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1204  		/* Get the m=
aximum speed supported by the controller */
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1205  		max_speed =
=3D mtk_pcie_get_controller_max_link_speed(pcie);
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1206 =20
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1207  		/* Set max_l=
ink_speed only if the controller supports it */
78b62050105a27f Yanghan Ye                 2026-12-10  1208  		if (max_spee=
d >=3D 0 && err <=3D max_speed) {
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04 @1209  			pcie->max_l=
ink_speed =3D err;
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1210  			dev_info(pc=
ie->dev,
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1211  				 "maximum =
controller link speed Gen%d, overriding to Gen%u",
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1212  				 max_speed=
, pcie->max_link_speed);
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1213  		}
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1214  	}
ade7da14954a5d1 AngeloGioacchino Del Regno 2024-11-04  1215 =20
d3bf75b579b980b Jianjun Wang               2021-04-20  1216  	/* Try link u=
p */
d5a4835b5ed05b1 Fan Fei                    2021-12-22  1217  	err =3D mtk_p=
cie_startup_port(pcie);
d3bf75b579b980b Jianjun Wang               2021-04-20  1218  	if (err)
d3bf75b579b980b Jianjun Wang               2021-04-20  1219  		goto err_set=
up;
d3bf75b579b980b Jianjun Wang               2021-04-20  1220 =20
d3bf75b579b980b Jianjun Wang               2021-04-20  1221  	return 0;
d3bf75b579b980b Jianjun Wang               2021-04-20  1222 =20
d3bf75b579b980b Jianjun Wang               2021-04-20  1223  err_setup:
d5a4835b5ed05b1 Fan Fei                    2021-12-22  1224  	mtk_pcie_powe=
r_down(pcie);
d3bf75b579b980b Jianjun Wang               2021-04-20  1225 =20
d3bf75b579b980b Jianjun Wang               2021-04-20  1226  	return err;
d3bf75b579b980b Jianjun Wang               2021-04-20  1227  }
d3bf75b579b980b Jianjun Wang               2021-04-20  1228 =20

:::::: The code at line 1209 was first introduced by commit
:::::: ade7da14954a5d1003ceb316a230189c445ba357 PCI: mediatek-gen3: Add sup=
port for setting max-link-speed limit

:::::: TO: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.=
com>
:::::: CC: Krzysztof Wilczy=C5=84ski <kwilczynski@kernel.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
