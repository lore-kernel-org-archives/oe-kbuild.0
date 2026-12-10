Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877981;
	b=BxRBQZ6ZQir6vDorXPv7G3uYo+yjeO7HmNxawGD/UlOjiKx6nqxPsY6dgqBen2FNEtIq
	 h5HGZjvjA7RsJ0QEuy4rtxMORUmsCpcHvvOT4HcZCzw5qAUw4qqyMtz7AwCZtyqlbUxNR
	 h1CHY8vpJzGtR7LiwAH7GyEjLWUSILq/lkPh1WUL8bNDJiXhqvMcjaypHnIqkKhaWrMRY
	 cN5Yflpl6y60PodWXaTXV8ULqxfDPG37neO07wBxLveo5ScwzNozjXOm9uprILc1R3iom
	 7CfZaVW5x9CIfJT2NoHpH8oGANpKkIhIpU7jfm0iebOqoU7Q/i/frGyQVP6EiQOkBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877981;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BmvrJTfgM1pt1O9hzoMkUV50H5lNtb0I0zM+YOJN9Ws=;
	b=hcUGQQd+z3sbqAN7FWZITnHZF01aMpXM/VsKsAGmY7bP6KmACZWpJQBkGN/DlmbScC7Y
	 q91GT34jyYEEErobDOyqTRFQiDXxX949h7Vh8Zkr3fDRpRA3qZIAacwpjitXrClRJoZR7
	 a+wgh25YBuDf1BAysbNbWgkieXUnkO0if8YpOZsgv3HeMSeDl7ez5MAhyiEHq6EsrpDN6
	 LFaBfRaTM+v0EaZTsjq/sVt+EXMW6pjSuIwsSt/Ycwb89/kju5jufOG6kQpgIpILrp2NM
	 pw4k6qv9qHd5acsW8iEliQ1s1FcnsVuV6XIlp7dTX/Q+ogAHHwND6L2D/m5HSb2dHVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eNeVxaJH;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D818606A681
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 04:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D818606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eNeVxaJH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796877980; x=1828413980;
  h=date:from:to:cc:subject:message-id;
  bh=BmvrJTfgM1pt1O9hzoMkUV50H5lNtb0I0zM+YOJN9Ws=;
  b=eNeVxaJH5olhum9JluGDyBgmpxDFkur7Mz07vHikxVC9MfyJjQDyLj/M
   JA5Zk/2irhbLiQ2X+YCa09Eqx6bd3ThNfphCgeOkf7+s/ZSGdU5zsQ6zJ
   VoQRgpqAlVMIJukqs1+kDVZh36429b6fSJayoyStXZ6ZuuZfPeS4aFHW5
   hDLa5QVVmdaKXW1NwS20AohwQ7CQrFn404RAoroJHmVRP4ZNdj1XGbmWQ
   wo2iUZAQKuIE5La9bre5gnor3iqS4DKLeT7gJj5i2+dvOMg6xBoVruOg7
   3lMeL0p7MndG8n6RQnXMB/PfS5hahI31LvGxg+5yz3rYXmzmFLPUflnly
   Q==;
X-CSE-ConnectionGUID: h3BG/0Z/RVaDqAg6j1cFvQ==
X-CSE-MsgGUID: O/dZgje2Q+ucR0GC0blThg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5767742"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5767742"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:46:20 -0800
X-CSE-ConnectionGUID: jZXUjVqAQZGsdoJhpiQ8mQ==
X-CSE-MsgGUID: t2tRKpqNQf6G6W8bQDz1VQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15438446"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 09 Dec 2026 20:46:18 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbW2q-000000001Rf-081A;
	Thu, 10 Dec 2026 04:46:16 +0000
Date: Thu, 10 Dec 2026 05:45:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [broonie-ci:i2c-agi 4/5]
 drivers/i2c/busses/i2c-dwc-adv.c:1299:13: error: incompatible pointer types
 passing 'char[34]' to parameter of type 'const struct device *'
Message-ID: <20261210053643.3PdddqzE-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/ci.git i2c-agi
head:   5e999178f7b09d07e75499bef82be65c7c4a74c9
commit: b600d117e9c288b5b0e4bac318179bcf7165d586 [4/5] i2c: dwc-adv: Allow clock rate to be specified in match data
:::::: branch date: 10 hours ago
:::::: commit date: 10 hours ago
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261210/20261210053643.3PdddqzE-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210053643.3PdddqzE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210053643.3PdddqzE-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/i2c/busses/i2c-dwc-adv.c:1299:4: warning: pointer/integer type mismatch in conditional expression ('u32' (aka 'unsigned int') and 'void *') [-Wconditional-type-mismatch]
    1299 |                         dev_warn("Failed to set clock to %ukHz: %d\n",
         |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1300 |                                  match_data->clk_khz, ret);
         |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:156:2: note: expanded from macro 'dev_warn'
     156 |         dev_printk_index_wrap(_dev_warn, KERN_WARNING, dev, dev_fmt(fmt), ##__VA_ARGS__)
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:109:3: note: expanded from macro 'dev_printk_index_wrap'
     109 |                 dev_printk_index_emit(level, fmt);                      \
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:105:2: note: expanded from macro 'dev_printk_index_emit'
     105 |         printk_index_subsys_emit("%s %s: ", level, fmt)
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/printk.h:478:2: note: expanded from macro 'printk_index_subsys_emit'
     478 |         __printk_index_emit(fmt, level, subsys_fmt_prefix)
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/printk.h:444:39: note: expanded from macro '__printk_index_emit'
     444 |                                 .fmt = __builtin_constant_p(_fmt) ? (_fmt) : NULL, \
         |                                                                   ^ ~~~~~~   ~~~~
>> drivers/i2c/busses/i2c-dwc-adv.c:1299:13: error: incompatible pointer types passing 'char[34]' to parameter of type 'const struct device *' [-Wincompatible-pointer-types]
    1299 |                         dev_warn("Failed to set clock to %ukHz: %d\n",
         |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:52:37: note: passing argument to parameter 'dev' here
      52 | void _dev_warn(const struct device *dev, const char *fmt, ...);
         |                                     ^
>> drivers/i2c/busses/i2c-dwc-adv.c:1300:6: error: incompatible integer to pointer conversion passing 'const u32' (aka 'const unsigned int') to parameter of type 'const char *' [-Wint-conversion]
    1300 |                                  match_data->clk_khz, ret);
         |                                  ^~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:156:62: note: expanded from macro 'dev_warn'
     156 |         dev_printk_index_wrap(_dev_warn, KERN_WARNING, dev, dev_fmt(fmt), ##__VA_ARGS__)
         |                                                                     ^~~
   include/linux/dev_printk.h:19:22: note: expanded from macro 'dev_fmt'
      19 | #define dev_fmt(fmt) fmt
         |                      ^~~
   include/linux/dev_printk.h:110:16: note: expanded from macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                              ^~~
   include/linux/dev_printk.h:52:54: note: passing argument to parameter 'fmt' here
      52 | void _dev_warn(const struct device *dev, const char *fmt, ...);
         |                                                      ^
   1 warning and 2 errors generated.


vim +1299 drivers/i2c/busses/i2c-dwc-adv.c

b4a7911deb0bb4 Aniket Limaye 2026-11-11  1242  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1243  static int dwc_adv_i2c_probe(struct platform_device *pdev)
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1244  {
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1245  	struct device *device = &pdev->dev;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1246  	const struct dwc_adv_i2c_match_data *match_data;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1247  	struct dwc_adv_i2c_dev *dev;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1248  	int irq, ret;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1249  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1250  	match_data = device_get_match_data(device);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1251  	if (!match_data)
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1252  		return -ENODEV;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1253  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1254  	dev = devm_kzalloc(device, sizeof(*dev), GFP_KERNEL);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1255  	if (!dev)
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1256  		return -ENOMEM;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1257  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1258  	dev->dev = device;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1259  	dev->tx_fifo_depth = match_data->tx_fifo_depth;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1260  	dev->rx_fifo_depth = match_data->rx_fifo_depth;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1261  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1262  	dev->base = devm_platform_ioremap_resource(pdev, 0);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1263  	if (IS_ERR(dev->base))
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1264  		return PTR_ERR(dev->base);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1265  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1266  	irq = platform_get_irq(pdev, 0);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1267  	if (irq < 0)
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1268  		return irq;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1269  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1270  	dev->rst = devm_reset_control_get_optional_exclusive_deasserted(device, NULL);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1271  	if (IS_ERR(dev->rst))
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1272  		return dev_err_probe(device, PTR_ERR(dev->rst), "failed to get reset\n");
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1273  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1274  	ret = dwc_adv_i2c_parse_fw(dev);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1275  	if (ret)
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1276  		return ret;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1277  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1278  	dwc_adv_i2c_configure_controller(dev);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1279  
b600d117e9c288 Mark Brown    2026-12-02  1280  	dev->pclk = devm_clk_get_optional_enabled(device, "pclk");
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1281  	if (IS_ERR(dev->pclk))
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1282  		return dev_err_probe(device, PTR_ERR(dev->pclk), "failed to get pclk\n");
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1283  
b600d117e9c288 Mark Brown    2026-12-02  1284  	dev->clk = devm_clk_get_optional_enabled(device, "ref");
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1285  	if (IS_ERR(dev->clk))
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1286  		return dev_err_probe(device, PTR_ERR(dev->clk), "failed to get ref clock\n");
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1287  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1288  	ret = dwc_adv_i2c_discover_regs(dev);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1289  	if (ret)
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1290  		return ret;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1291  
b600d117e9c288 Mark Brown    2026-12-02  1292  	/*
b600d117e9c288 Mark Brown    2026-12-02  1293  	 * If we have match data and a controllable clock assuem
b600d117e9c288 Mark Brown    2026-12-02  1294  	 * there's a reason for that and try to set the rate.
b600d117e9c288 Mark Brown    2026-12-02  1295  	 */
b600d117e9c288 Mark Brown    2026-12-02  1296  	if (dev->clk && match_data->clk_khz) {
b600d117e9c288 Mark Brown    2026-12-02  1297  		ret = clk_set_rate(dev->clk, match_data->clk_khz * 1000);
b600d117e9c288 Mark Brown    2026-12-02  1298  		if (ret != 0)
b600d117e9c288 Mark Brown    2026-12-02 @1299  			dev_warn("Failed to set clock to %ukHz: %d\n",
b600d117e9c288 Mark Brown    2026-12-02 @1300  				 match_data->clk_khz, ret);
b600d117e9c288 Mark Brown    2026-12-02  1301  	}
b600d117e9c288 Mark Brown    2026-12-02  1302  
b600d117e9c288 Mark Brown    2026-12-02  1303  	if (dev->clk)
b600d117e9c288 Mark Brown    2026-12-02  1304  		dev->clk_khz = clk_get_rate(dev->clk) / 1000;
b600d117e9c288 Mark Brown    2026-12-02  1305  	else
b600d117e9c288 Mark Brown    2026-12-02  1306  		dev->clk_khz = match_data->clk_khz;
b600d117e9c288 Mark Brown    2026-12-02  1307  	if (!dev->clk_khz)
b600d117e9c288 Mark Brown    2026-12-02  1308  		return dev_err_probe(device, -EINVAL, "unknown reference clock rate\n");
b600d117e9c288 Mark Brown    2026-12-02  1309  
b600d117e9c288 Mark Brown    2026-12-02  1310  	if (dev->timings.sda_hold_ns) {
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1311  		dev->sda_hold_time =
b600d117e9c288 Mark Brown    2026-12-02  1312  			DIV_S64_ROUND_CLOSEST((s64)dev->clk_khz *
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1313  					      dev->timings.sda_hold_ns, MICRO);
b600d117e9c288 Mark Brown    2026-12-02  1314  	}
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1315  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1316  	dwc_adv_i2c_set_timings(dev);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1317  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1318  	init_completion(&dev->cmd_complete);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1319  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1320  	platform_set_drvdata(pdev, dev);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1321  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1322  	dwc_adv_i2c_init(dev);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1323  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1324  	ret = devm_request_irq(device, irq, dwc_adv_i2c_isr, 0, dev_name(device), dev);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1325  	if (ret)
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1326  		return dev_err_probe(device, ret, "failed to request irq %d\n", irq);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1327  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1328  	ret = dwc_adv_i2c_init_recovery_info(dev);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1329  	if (ret)
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1330  		return dev_err_probe(device, ret, "failed to init bus recovery\n");
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1331  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1332  	i2c_set_adapdata(&dev->adap, dev);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1333  	dev->adap.owner = THIS_MODULE;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1334  	strscpy(dev->adap.name, "Synopsys Advanced I2C adapter",
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1335  		sizeof(dev->adap.name));
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1336  	dev->adap.algo = &dwc_adv_i2c_algo;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1337  	dev->adap.quirks = &dwc_adv_i2c_quirks;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1338  	dev->adap.dev.parent = device;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1339  	dev->adap.timeout = msecs_to_jiffies(DWC_ADV_I2C_XFER_TIMEOUT_MS);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1340  	dev->adap.retries = 3;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1341  	device_set_node(&dev->adap.dev, dev_fwnode(device));
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1342  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1343  	pm_runtime_set_autosuspend_delay(device, DWC_ADV_I2C_AUTOSUSPEND_DELAY_MS);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1344  	pm_runtime_use_autosuspend(device);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1345  	ret = pm_runtime_set_active(device);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1346  	if (ret)
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1347  		return dev_err_probe(device, ret, "failed to set runtime PM active\n");
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1348  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1349  	pm_runtime_enable(device);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1350  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1351  	ret = devm_add_action_or_reset(device, dwc_adv_i2c_pm_teardown, dev);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1352  	if (ret)
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1353  		return ret;
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1354  
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1355  	return devm_i2c_add_adapter(device, &dev->adap);
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1356  }
b4a7911deb0bb4 Aniket Limaye 2026-11-11  1357  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
