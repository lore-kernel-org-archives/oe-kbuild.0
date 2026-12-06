Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556600;
	b=thazNa/7iykGSSZsJRoIsyJR4rpVHZ1JDWgsDnbq4GRkOkXigtjUi4lYpNNCvZBb2nyz
	 mhpcBw9wpK7XlKM/xNmfrVbR2GDCqyJclvJ/wOaPiDXIbYSXvNK4j71nocBN8Eespt2sl
	 A7Ubk+so/izvwCoKu0AyXKBNXTnJTlLOMvTxFOxXSl83KRt0ZPmfUkFV2HP+fYkgElgaA
	 BvgL1HfskWQ4+EgRSowglFyoj1wjGN4PewxVS93pS3eSsliZEsrqESme2Qf/0q26BXQw7
	 I0z60x1Kcdyb6E8dtUWJhN/2uWddGaQgxXV5UgBifzipBMO0AMeEIcLamivTC51WtUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PWp/q+eEBwsec8op43Vy9HOZYMZK9yNL4pSlGqypDp4=;
	b=mvPzRQdEyhKkDP4eeaj8QeiyIrgCtcMQzZnTHMrLv0GMV9P0mLocKUuwOUaCeDdx23gb
	 LHQh9Bbl/LAe5npm0dve0J4XDn+9YqTmuMcCvrPg46GIylai4aXjZI/xJ71hQ+NXiF85r
	 GhNgviu+JnGJhczxjqCYdCTlxnFmB9j2QV+cbrbgXkh5eW7cgZDoAYJOYH7q0R0xDA8/q
	 7oXNkCnz6m8XX8arLO+M4NmUsRXPAaFIrgjIen0/9UNy8wfY5Q33NwYzCMRQ8B5HTFFnr
	 2aODR8ipC+x3sdmjd+XO5+3MK1/4luiSSpZUXvOtn974idc/jIaImTkZROUeZUKiqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DhMUPITy;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6908606A335
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6908606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DhMUPITy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556600; x=1828092600;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=PWp/q+eEBwsec8op43Vy9HOZYMZK9yNL4pSlGqypDp4=;
  b=DhMUPITy3n7cpfGrfK3h91J2wtuTHyWxVdBkIehq80B6sElcmQrIg7FS
   p0mvNpfzWDEmquLtA9o09XTMPcXWwt6Wzs7CyUr4HqoLvO/b3KnSUjcMG
   gO/R4iTgia3dAqy6PUgmNM3yEvIzR/vVFyGUsH7ZedGy/KmfxuGbaWIOq
   otzoGwXGVLuOw85Kb+FHuqHlocENDspH6FPenLNPfW46+1Xoa1C/248xc
   V7ZZ7JDAR/3GMDL4UBGZk8ocWFN9fGnzahRDSBh2o515nSXscdHcFZC6C
   85AL/9BK1BsRov8Bj/81RwkwBccy28tMWBAC+v2Hz1VaI86fzB1vKicYG
   g==;
X-CSE-ConnectionGUID: LeZR6kcFSciuzH67iw2dDw==
X-CSE-MsgGUID: tAPUrcRpR0i8xvJ5IuNIKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393363"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393363"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:59 -0800
X-CSE-ConnectionGUID: Th58JquxTwWPWToLfpaLQw==
X-CSE-MsgGUID: giPdm0BnS9eRY+NGtiGt6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14266614"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARH-000000004zj-0syN;
	Sun, 06 Dec 2026 11:29:55 +0000
Date: Sun, 06 Dec 2026 12:29:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [usb:usb-next 160/170]
 drivers/usb/typec/tcpm/tcpci_maxim_core.c:546:7-32: WARNING: Threaded IRQ
 with no primary handler requested without IRQF_ONESHOT (unless it is nested
 IRQ)
Message-ID: <20261206092006.31tst6KB-lkp@intel.com>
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
CC: linux-usb@vger.kernel.org
TO: "Andr=C3=A9 Draszik" <andre.draszik@linaro.org>
CC: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-=
next
head:   d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
commit: 11c44d577f0e037e353ed868f2c744d6b4ad4c5b [160/170] usb: typec: tcpm=
/tcpci_maxim: fix invalid wait context
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: openrisc-randconfig-r2100-20261205 (https://download.01.org/0day-ci=
/archive/20261206/20261206092006.31tst6KB-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 13.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261206092006.31tst6KB-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/usb/typec/tcpm/tcpci_maxim_core.c:546:7-32: WARNING: Threaded IR=
Q with no primary handler requested without IRQF_ONESHOT (unless it is nest=
ed IRQ)

vim +546 drivers/usb/typec/tcpm/tcpci_maxim_core.c

e50f0887804e605 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  493 =20
c852ec1c0192ff0 drivers/usb/typec/tcpm/tcpci_maxim.c      Uwe Kleine-K=C3=
=B6nig       2022-11-18  494  static int max_tcpci_probe(struct i2c_client =
*client)
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  495  {
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  496  	int ret;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  497  	struct max_tcpci_chip *chip;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  498  	u8 power_status;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  499 =20
4dd10fbbeb9c337 drivers/usb/typec/tcpm/tcpci_maxim_core.c Kees Cook        =
      2026-10-28  500  	chip =3D devm_kzalloc_obj(&client->dev, *chip);
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  501  	if (!chip)
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  502  		return -ENOMEM;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  503 =20
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  504  	chip->client =3D client;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  505  	chip->data.regmap =3D devm_regmap_init_i2c(client, =
&max_tcpci_regmap_config);
6ba97b42a5f2e04 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  506  	if (IS_ERR(chip->data.regmap))
6ba97b42a5f2e04 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  507  		return dev_err_probe(&client->dev, PTR_ERR(ch=
ip->data.regmap),
6ba97b42a5f2e04 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  508  				     "Regmap init failed\n");
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  509 =20
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  510  	chip->dev =3D &client->dev;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  511  	i2c_set_clientdata(client, chip);
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  512 =20
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  513  	ret =3D max_tcpci_read8(chip, TCPC_POWER_STATUS, &p=
ower_status);
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  514  	if (ret < 0)
6ba97b42a5f2e04 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  515  		return dev_err_probe(&client->dev, ret,
6ba97b42a5f2e04 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  516  				     "Failed to read TCPC_POWER_STATUS\n");
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  517 =20
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  518  	/* Chip level tcpci callbacks */
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  519  	chip->data.set_vbus =3D max_tcpci_set_vbus;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  520  	chip->data.start_drp_toggling =3D max_tcpci_start_t=
oggling;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  521  	chip->data.TX_BUF_BYTE_x_hidden =3D true;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  522  	chip->data.init =3D tcpci_init;
2fc58b36e919902 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-28  523  	chip->data.frs_sourcing_vbus =3D max_tcpci_frs_sour=
cing_vbus;
cccaee0e0aadb36 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-28  524  	chip->data.auto_discharge_disconnect =3D true;
0fbb7d06d3783ad drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-12-01  525  	chip->data.vbus_vsafe0v =3D true;
2a16e18c3400f7a drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2021-02-01  526  	chip->data.set_partner_usb_comm_capable =3D max_tcp=
ci_set_partner_usb_comm_capable;
02b332a06397ef2 drivers/usb/typec/tcpm/tcpci_maxim_core.c Badhri Jagan Srid=
haran 2023-01-14  527  	chip->data.check_contaminant =3D max_tcpci_check_co=
ntaminant;
59cd27a0cab1ced drivers/usb/typec/tcpm/tcpci_maxim_core.c RD Babiera       =
      2024-01-08  528  	chip->data.cable_comm_capable =3D true;
030509ac473da43 drivers/usb/typec/tcpm/tcpci_maxim_core.c RD Babiera       =
      2024-01-08  529  	chip->data.attempt_vconn_swap_discovery =3D max_tcp=
ci_attempt_vconn_swap_discovery;
9d44cf247e7d8bc drivers/usb/typec/tcpm/tcpci_maxim_core.c Amit Sunil Dhamne=
      2026-10-04  530  	chip->data.get_current_limit =3D max_tcpci_get_curr=
ent_limit;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  531 =20
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  532  	max_tcpci_init_regs(chip);
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  533  	chip->tcpci =3D tcpci_register_port(chip->dev, &chi=
p->data);
6ba97b42a5f2e04 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  534  	if (IS_ERR(chip->tcpci))
6ba97b42a5f2e04 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  535  		return dev_err_probe(&client->dev, PTR_ERR(ch=
ip->tcpci),
6ba97b42a5f2e04 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  536  				     "TCPCI port registration failed\n");
6ba97b42a5f2e04 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  537 =20
e50f0887804e605 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  538          ret =3D devm_add_action_or_reset(&clien=
t->dev,
e50f0887804e605 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  539  				       max_tcpci_unregister_tcpci_port,
e50f0887804e605 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  540  				       chip->tcpci);
e50f0887804e605 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  541          if (ret)
e50f0887804e605 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  542                  return ret;
e50f0887804e605 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  543 =20
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  544  	chip->port =3D tcpci_get_tcpm_port(chip->tcpci);
e50f0887804e605 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2024-07-10  545 =20
11c44d577f0e037 drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2026-11-30 @546  	ret =3D devm_request_threaded_irq(&client->dev=
, client->irq, NULL, max_tcpci_irq,
31611223fb34a3e drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2025-07-07  547  					(IRQF_TRIGGER_LOW | IRQF_ONESHOT), dev_nam=
e(chip->dev),
31611223fb34a3e drivers/usb/typec/tcpm/tcpci_maxim_core.c Andr=C3=A9 Draszi=
k          2025-07-07  548  					chip);
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  549  	if (ret < 0)
814b6ba12b8f8f8 drivers/usb/typec/tcpm/tcpci_maxim_core.c Pan Chuang       =
      2026-07-31  550  		return ret;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  551 =20
9fc5986fbcd7e1e drivers/usb/typec/tcpm/tcpci_maxim_core.c Krzysztof Kozlows=
ki    2025-04-06  552  	ret =3D devm_device_init_wakeup(chip->dev);
9fc5986fbcd7e1e drivers/usb/typec/tcpm/tcpci_maxim_core.c Krzysztof Kozlows=
ki    2025-04-06  553  	if (ret)
9fc5986fbcd7e1e drivers/usb/typec/tcpm/tcpci_maxim_core.c Krzysztof Kozlows=
ki    2025-04-06  554  		return dev_err_probe(chip->dev, ret, "Failed to in=
it wakeup\n");
9fc5986fbcd7e1e drivers/usb/typec/tcpm/tcpci_maxim_core.c Krzysztof Kozlows=
ki    2025-04-06  555 =20
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  556  	return 0;
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  557  }
6f413b559f86a28 drivers/usb/typec/tcpm/tcpci_maxim.c      Badhri Jagan Srid=
haran 2020-10-07  558 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
