Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556603;
	b=hhCy4LMMItdBAyx/A9qxdZycR1lyvXjkEKnAT/tSyoKoONJQBfVLF+qC6VpDK3Pe02Vq
	 FLpQlCcanrCWWPM1+t/NBGLbq6V+9+GfjxWnEZ0qdgHZ3aeANV0Zh5Hmry9aMNhnip/MN
	 w8bCceQVRZ9Vx1VXSzoZNhVWNHuEDQpxXhYgsVbTwlbw/lwIm1lxpGmR1fcaKzqImDFAD
	 UlkRW9TKnMiguEj2NllmJC2eKFsLG/wasG1axrDvJv6ArWI5UyW/k0dUiP1HeJtftwNDY
	 m8OnVhubu9dSOrEBljjtiq9wk+FIuc1Lb/fgZKcQEyLp/YF9Y3UneVvuwptRfchDWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556603;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ec7IbAMF/YNAX1VySN2KOReeMMvAf5Vjh/SCvbP6meg=;
	b=Wdv9LlJKPi1IhAcDlorDM/Zdm2Nxf8tbpvgXrs3kiMS4qpNwGTJoaQDbbZRCzLz9Cxui
	 7uPGW/N7UBPMLdnCtcbp2rQU6k3oFjcISXXcYTqymmoR970H24MVuU8cxLj2hyrZGULh5
	 mLTuMoQ52yoDy53eksKKcmIKGdjGYYrSgc3B8BPacTPT2RAszCRJjmqQ5+e6QhsbePICb
	 Thm6U5udy1dVesULrek9exxYz+uFnHzxaCYtzNiH6xqott3DyXbk/ZV58uebrIA4oecvy
	 5v7Ia5cx3em4RFonVQLhUqRoPP9zcggOqoNbKjbTUDa/zJYrxGZr8iXEVI0io8cAUig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YAlGBL0s;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852B1606A337
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 852B1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YAlGBL0s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556603; x=1828092603;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=ec7IbAMF/YNAX1VySN2KOReeMMvAf5Vjh/SCvbP6meg=;
  b=YAlGBL0sZMmirIDC/tD/yPuPIjLD2Md8lD9K9oGlyo7ABT7ka0bB0i9j
   jeTACkKBE4UVqcDU55QujjkQP0ggATiJmupjFs7zssCNXPvj9GD2PFH8T
   /fan7Ul0RyCoaw3mhoBoxuEXixS/E8WtMw2Q89lIcoRsWb/lrv9r7oWpd
   3IFJu7ZgytvZUyoqrp7mdCv0JWvLSj6+4/8DDY9mRjQMRQEOULRTI7xc/
   awqaC2BPNq7Wzy6H9qse2tR1XMjkXYgV2OvNnti7xSbJCDja9lz2/GDzG
   mrybY7Z2SMFOUrr2C89sGbpvARB20uZ7vnO/uzkiPMa0hc307DrDl8nYt
   w==;
X-CSE-ConnectionGUID: Tu1SH/icQJKCj4MjNJ10pw==
X-CSE-MsgGUID: ctUwqZJ0SAmYZD273HlkoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455615"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455615"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: 8Q2CF6q7RnOblvJxvha6rQ==
X-CSE-MsgGUID: yX84e77+SySRK6vsgbtlhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693668"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARH-000000004zm-168y;
	Sun, 06 Dec 2026 11:29:55 +0000
Date: Sun, 06 Dec 2026 12:29:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [usb:usb-next 72/170]
 drivers/usb/phy/phy-generic.c:251:5-12: ERROR: PTR_ERR applied after
 initialization to constant on line 249
Message-ID: <20261206061638.J67xJBOC-lkp@intel.com>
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
TO: Yang Siyuan <hsyysy@163.com>
CC: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-=
next
head:   d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
commit: dfece7fda33d51a2e272cdf306bf560cb3dad43a [72/170] usb: phy: generic=
: request the vbus supply only when it is described
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: openrisc-randconfig-r2100-20261205 (https://download.01.org/0day-ci=
/archive/20261206/20261206061638.J67xJBOC-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 13.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261206061638.J67xJBOC-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/usb/phy/phy-generic.c:251:5-12: ERROR: PTR_ERR applied after ini=
tialization to constant on line 249

vim +251 drivers/usb/phy/phy-generic.c

f6d92a05c86754 drivers/usb/otg/nop-usb-xceiv.c Ajay Kumar Gupta          20=
09-02-06  195 =20
b267ddf6a5abec drivers/usb/phy/phy-generic.c   Linus Walleij             20=
19-12-31  196  int usb_phy_gen_create_phy(struct device *dev, struct usb_ph=
y_generic *nop)
f6d92a05c86754 drivers/usb/otg/nop-usb-xceiv.c Ajay Kumar Gupta          20=
09-02-06  197  {
af9f51c5512f9d drivers/usb/phy/phy-generic.c   Felipe Balbi              20=
13-10-24  198  	enum usb_phy_type type =3D USB_PHY_TYPE_USB2;
e9f2cefb0cdc2a drivers/usb/phy/phy-generic.c   Robert Jarzmik            20=
14-12-06  199  	int err =3D 0;
af9f51c5512f9d drivers/usb/phy/phy-generic.c   Felipe Balbi              20=
13-10-24  200  	u32 clk_rate =3D 0;
af9f51c5512f9d drivers/usb/phy/phy-generic.c   Felipe Balbi              20=
13-10-24  201 =20
1360eb44d2af7b drivers/usb/phy/phy-generic.c   Geert Uytterhoeven        20=
26-01-21  202  	device_property_read_u32(dev, "clock-frequency", &clk_rate);
88167fc0b22aac drivers/usb/phy/phy-generic.c   Uwe Kleine-K=C3=B6nig       =
   2015-07-06  203  	nop->gpiod_reset =3D devm_gpiod_get_optional(dev, "res=
et",
88167fc0b22aac drivers/usb/phy/phy-generic.c   Uwe Kleine-K=C3=B6nig       =
   2015-07-06  204  						   GPIOD_ASIS);
9eb0797722895f drivers/usb/phy/phy-generic.c   Robert Jarzmik            20=
15-01-30  205  	err =3D PTR_ERR_OR_ZERO(nop->gpiod_reset);
7acc9973e3c42d drivers/usb/phy/phy-generic.c   Robert Jarzmik            20=
14-12-06  206  	if (!err) {
da89dba1a0c69e drivers/usb/phy/phy-generic.c   Paul Zimmerman            20=
15-01-15  207  		nop->gpiod_vbus =3D devm_gpiod_get_optional(dev,
88167fc0b22aac drivers/usb/phy/phy-generic.c   Uwe Kleine-K=C3=B6nig       =
   2015-07-06  208  						 "vbus-detect",
88167fc0b22aac drivers/usb/phy/phy-generic.c   Uwe Kleine-K=C3=B6nig       =
   2015-07-06  209  						 GPIOD_ASIS);
9eb0797722895f drivers/usb/phy/phy-generic.c   Robert Jarzmik            20=
15-01-30  210  		err =3D PTR_ERR_OR_ZERO(nop->gpiod_vbus);
7acc9973e3c42d drivers/usb/phy/phy-generic.c   Robert Jarzmik            20=
14-12-06  211  	}
e9f2cefb0cdc2a drivers/usb/phy/phy-generic.c   Robert Jarzmik            20=
14-12-06  212 =20
e0b27d38ffb755 drivers/usb/phy/phy-generic.c   Yang Yingliang            20=
22-09-22  213  	if (err)
e0b27d38ffb755 drivers/usb/phy/phy-generic.c   Yang Yingliang            20=
22-09-22  214  		return dev_err_probe(dev, err,
e0b27d38ffb755 drivers/usb/phy/phy-generic.c   Yang Yingliang            20=
22-09-22  215  				     "Error requesting RESET or VBUS GPIO\n");
9eb0797722895f drivers/usb/phy/phy-generic.c   Robert Jarzmik            20=
15-01-30  216  	if (nop->gpiod_reset)
9eb0797722895f drivers/usb/phy/phy-generic.c   Robert Jarzmik            20=
15-01-30  217  		gpiod_direction_output(nop->gpiod_reset, 1);
af9f51c5512f9d drivers/usb/phy/phy-generic.c   Felipe Balbi              20=
13-10-24  218 =20
4dd10fbbeb9c33 drivers/usb/phy/phy-generic.c   Kees Cook                 20=
26-10-28  219  	nop->phy.otg =3D devm_kzalloc_obj(dev, *nop->phy.otg);
e4d7dc6674efd7 drivers/usb/otg/nop-usb-xceiv.c Roger Quadros             20=
13-03-12  220  	if (!nop->phy.otg)
41adf109334650 drivers/usb/otg/nop-usb-xceiv.c Heikki Krogerus           20=
12-02-13  221  		return -ENOMEM;
41adf109334650 drivers/usb/otg/nop-usb-xceiv.c Heikki Krogerus           20=
12-02-13  222 =20
300034f97b0476 drivers/usb/phy/phy-generic.c   Geert Uytterhoeven        20=
26-01-21  223  	nop->clk =3D devm_clk_get_optional(dev, "main_clk");
c9d032cbcac4ee drivers/usb/phy/phy-generic.c   Geert Uytterhoeven        20=
26-01-21  224  	if (IS_ERR(nop->clk))
c9d032cbcac4ee drivers/usb/phy/phy-generic.c   Geert Uytterhoeven        20=
26-01-21  225  		return dev_err_probe(dev, PTR_ERR(nop->clk),
c9d032cbcac4ee drivers/usb/phy/phy-generic.c   Geert Uytterhoeven        20=
26-01-21  226  				     "Can't get phy clock\n");
2319fb88e16e56 drivers/usb/otg/nop-usb-xceiv.c Roger Quadros             20=
13-03-12  227 =20
300034f97b0476 drivers/usb/phy/phy-generic.c   Geert Uytterhoeven        20=
26-01-21  228  	if (clk_rate) {
0eba387973f521 drivers/usb/otg/nop-usb-xceiv.c Roger Quadros             20=
13-03-12  229  		err =3D clk_set_rate(nop->clk, clk_rate);
c9d032cbcac4ee drivers/usb/phy/phy-generic.c   Geert Uytterhoeven        20=
26-01-21  230  		if (err)
c9d032cbcac4ee drivers/usb/phy/phy-generic.c   Geert Uytterhoeven        20=
26-01-21  231  			return dev_err_probe(dev, err,
c9d032cbcac4ee drivers/usb/phy/phy-generic.c   Geert Uytterhoeven        20=
26-01-21  232  					     "Error setting clock rate\n");
2319fb88e16e56 drivers/usb/otg/nop-usb-xceiv.c Roger Quadros             20=
13-03-12  233  	}
2319fb88e16e56 drivers/usb/otg/nop-usb-xceiv.c Roger Quadros             20=
13-03-12  234 =20
32c6fefb291bf8 drivers/usb/phy/phy-generic.c   Sascha Hauer              20=
22-10-12  235  	nop->vcc =3D devm_regulator_get_optional(dev, "vcc");
32c6fefb291bf8 drivers/usb/phy/phy-generic.c   Sascha Hauer              20=
22-10-12  236  	if (IS_ERR(nop->vcc) && PTR_ERR(nop->vcc) !=3D -ENODEV)
32c6fefb291bf8 drivers/usb/phy/phy-generic.c   Sascha Hauer              20=
22-10-12  237  		return dev_err_probe(dev, PTR_ERR(nop->vcc),
32c6fefb291bf8 drivers/usb/phy/phy-generic.c   Sascha Hauer              20=
22-10-12  238  				     "could not get vcc regulator\n");
58f735fe4778d3 drivers/usb/otg/nop-usb-xceiv.c Roger Quadros             20=
13-03-12  239 =20
dfece7fda33d51 drivers/usb/phy/phy-generic.c   Yang Siyuan               20=
26-10-26  240  	/*
dfece7fda33d51 drivers/usb/phy/phy-generic.c   Yang Siyuan               20=
26-10-26  241  	 * vbus is an optional supply that only exists when the fir=
mware
dfece7fda33d51 drivers/usb/phy/phy-generic.c   Yang Siyuan               20=
26-10-26  242  	 * describes it. The legacy usb_phy_generic devices registe=
red by USB
dfece7fda33d51 drivers/usb/phy/phy-generic.c   Yang Siyuan               20=
26-10-26  243  	 * glue drivers have no firmware node, and requesting an ex=
clusive
dfece7fda33d51 drivers/usb/phy/phy-generic.c   Yang Siyuan               20=
26-10-26  244  	 * dummy supply only makes the regulator core warn.
dfece7fda33d51 drivers/usb/phy/phy-generic.c   Yang Siyuan               20=
26-10-26  245  	 */
dfece7fda33d51 drivers/usb/phy/phy-generic.c   Yang Siyuan               20=
26-10-26  246  	if (device_property_present(dev, "vbus-supply"))
03e607cbb29313 drivers/usb/phy/phy-generic.c   Sean Anderson             20=
22-04-25  247  		nop->vbus_draw =3D devm_regulator_get_exclusive(dev, "vbus=
");
dfece7fda33d51 drivers/usb/phy/phy-generic.c   Yang Siyuan               20=
26-10-26  248  	else
dfece7fda33d51 drivers/usb/phy/phy-generic.c   Yang Siyuan               20=
26-10-26 @249  		nop->vbus_draw =3D NULL;
dfece7fda33d51 drivers/usb/phy/phy-generic.c   Yang Siyuan               20=
26-10-26  250 =20
03e607cbb29313 drivers/usb/phy/phy-generic.c   Sean Anderson             20=
22-04-25 @251  	if (PTR_ERR(nop->vbus_draw) =3D=3D -ENODEV)
03e607cbb29313 drivers/usb/phy/phy-generic.c   Sean Anderson             20=
22-04-25  252  		nop->vbus_draw =3D NULL;
03e607cbb29313 drivers/usb/phy/phy-generic.c   Sean Anderson             20=
22-04-25  253  	if (IS_ERR(nop->vbus_draw))
03e607cbb29313 drivers/usb/phy/phy-generic.c   Sean Anderson             20=
22-04-25  254  		return dev_err_probe(dev, PTR_ERR(nop->vbus_draw),
03e607cbb29313 drivers/usb/phy/phy-generic.c   Sean Anderson             20=
22-04-25  255  				     "could not get vbus regulator\n");
03e607cbb29313 drivers/usb/phy/phy-generic.c   Sean Anderson             20=
22-04-25  256 =20
53b6fc28ea8e98 drivers/usb/phy/phy-generic.c   Sebastian Andrzej Siewior 20=
13-07-30  257  	nop->dev		=3D dev;
41adf109334650 drivers/usb/otg/nop-usb-xceiv.c Heikki Krogerus           20=
12-02-13  258  	nop->phy.dev		=3D nop->dev;
41adf109334650 drivers/usb/otg/nop-usb-xceiv.c Heikki Krogerus           20=
12-02-13  259  	nop->phy.label		=3D "nop-xceiv";
41adf109334650 drivers/usb/otg/nop-usb-xceiv.c Heikki Krogerus           20=
12-02-13  260  	nop->phy.set_suspend	=3D nop_set_suspend;
90f4232f31f087 drivers/usb/otg/nop-usb-xceiv.c Roger Quadros             20=
13-03-12  261  	nop->phy.type		=3D type;
41adf109334650 drivers/usb/otg/nop-usb-xceiv.c Heikki Krogerus           20=
12-02-13  262 =20
e47d92545c2972 drivers/usb/phy/phy-generic.c   Antoine Tenart            20=
14-10-30  263  	nop->phy.otg->state		=3D OTG_STATE_UNDEFINED;
19c1eac2685b62 drivers/usb/phy/phy-generic.c   Antoine Tenart            20=
14-10-30  264  	nop->phy.otg->usb_phy		=3D &nop->phy;
41adf109334650 drivers/usb/otg/nop-usb-xceiv.c Heikki Krogerus           20=
12-02-13  265  	nop->phy.otg->set_host		=3D nop_set_host;
41adf109334650 drivers/usb/otg/nop-usb-xceiv.c Heikki Krogerus           20=
12-02-13  266  	nop->phy.otg->set_peripheral	=3D nop_set_peripheral;
562898808cb17f drivers/usb/phy/phy-generic.c   Sean Anderson             20=
24-01-23  267  	nop->phy.otg->set_vbus          =3D nop_set_vbus;
41adf109334650 drivers/usb/otg/nop-usb-xceiv.c Heikki Krogerus           20=
12-02-13  268 =20
53b6fc28ea8e98 drivers/usb/phy/phy-generic.c   Sebastian Andrzej Siewior 20=
13-07-30  269  	return 0;
53b6fc28ea8e98 drivers/usb/phy/phy-generic.c   Sebastian Andrzej Siewior 20=
13-07-30  270  }
53b6fc28ea8e98 drivers/usb/phy/phy-generic.c   Sebastian Andrzej Siewior 20=
13-07-30  271  EXPORT_SYMBOL_GPL(usb_phy_gen_create_phy);
53b6fc28ea8e98 drivers/usb/phy/phy-generic.c   Sebastian Andrzej Siewior 20=
13-07-30  272 =20

:::::: The code at line 251 was first introduced by commit
:::::: 03e607cbb2931374db1825f371e9c7f28526d3f4 usb: phy: generic: Get the =
vbus supply

:::::: TO: Sean Anderson <sean.anderson@seco.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
