Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897611;
	b=t2CzRBIWt4sIwyUOln0pENx7v+m2+Jlf+RIJsO+XAFwxzS/T8YxjSzc6Fwg36OPe7KXv
	 T8Qt4Sj573hL+uSlEpqWVkJFmwTdq0mOdoJK3LTTrk6OVD3Ilxc4Jaj6fJlrIubBO/Zvh
	 UwHgGfLFhFgvWZqfNjbsv7tXXiTw7eP7f2NYVg8alO4/LRvEPar6LktPDxup1Rz9Sk0MZ
	 KKeawlhIoNB7IXtIaIZhXvUW3WEddFqa4C+c+CkruvidpCJxow9Ywn4pdcz9sshCHRJOc
	 0hhRi5qQiVWH9fhN+CGSqge0lfxiJINylxz7T/lVH2RaWqOw/HVgOk3xHhcM1qrGCiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897611;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xtIJe/ZmQU7M7V3Yff3MnSBjm35ccH3SF2/gxQ1C2G8=;
	b=2FdN+mtPq6/69OuYDTmNDP/wpPPYbZZUsb1mGpbQjTTx8AfdmVl6Wg8THJiyW2HwLrZP
	 2e+zenq5VCXCanvdbesSd+6Q2tMcyOubCXZ9paWH/GiPGJI0bOcch/HDe1mvUxq4a6Lib
	 mgVbwMjzFMTyQXDWAQWfnpTlNPG4FzaeTQY4v0jk+uTrJj6WjV9nuzUOyghAwfxo70wo9
	 1Uq7wArGqYiuw5HmmnicdjK4e+t6yfFvRQTtNlFyKJfXAewndlaNfNQD8o5K5frdZ+5l5
	 y7PkkSajmHhGWU5YLyau2ftdG1uyeloLIaOh1lLz7FdlOEmOTwehWTbpx4IgN1pKtbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AZ22anNS;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09167606A68E
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 10:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09167606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AZ22anNS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796897605; x=1828433605;
  h=date:from:to:cc:subject:message-id;
  bh=xtIJe/ZmQU7M7V3Yff3MnSBjm35ccH3SF2/gxQ1C2G8=;
  b=AZ22anNSM/sMVVgdULiEunjZnpjHQv7k1txiupdZXnpcml3Nj0P1g3j/
   LNSZx0XqgeDxe9kZIQFEmbQytQkXmrIwfsQJf520e1UbJMVyxLFa2Y56l
   k6GLdZQ4PhODdjb3hi7lXEUEsJKUT/snUX/a5ACNvnRee6XbB4R0qH3kE
   83hPa7bLM6+5l9xsbaOZdyf+GkD9zRNiTCWANADsFEyTrYjg7j+7dDFDu
   wpCr5Z+2Nmu4E7JuDEXYT1XuxsX7Ymya5RKV+LiVtcHgBBge3XplS1dkD
   AKADzHHtchCZf5VQyHzsDBLVXXPZw80V4obuPyPO93gP5DLHb9+fpH5TR
   Q==;
X-CSE-ConnectionGUID: QFQIWQHVTWOIZ1bcQLHRIg==
X-CSE-MsgGUID: QWY16AwOSTG0XbHMl9KzJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5739554"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5739554"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:13:25 -0800
X-CSE-ConnectionGUID: dzD1+IkaRpyBDXqFjgrkvw==
X-CSE-MsgGUID: UJgMT3LiSnmvjmy033DDyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15707176"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 10 Dec 2026 02:13:23 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbb9N-000000001Vf-1ZQ2;
	Thu, 10 Dec 2026 10:13:21 +0000
Date: Thu, 10 Dec 2026 11:13:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [asahilinux:bits/270-thunderbolt 17/18]
 drivers/thunderbolt/apple.c:811:27: error: call to undeclared function
 'typec_thunderbolt_switch_get_drvdata'; ISO C99 and later do not support
 implicit function declarations
Message-ID: <20261210111011.QQLYbAqi-lkp@intel.com>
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
TO: Sven Peter <sven@kernel.org>
CC: Janne Grunau <j@jannau.net>

tree:   https://github.com/AsahiLinux/linux bits/270-thunderbolt
head:   ca075c627e0fa830154fa90215f561cb783a165d
commit: d02d44ad183351c9c8fea9f10e98bfa870b48787 [17/18] thunderbolt: Add Apple Silicon support
:::::: branch date: 3 days ago
:::::: commit date: 7 weeks ago
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261210/20261210111011.QQLYbAqi-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210111011.QQLYbAqi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210111011.QQLYbAqi-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/thunderbolt/apple.c:809:22: warning: declaration of 'struct typec_thunderbolt_switch_data' will not be visible outside of this function [-Wvisibility]
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
>> drivers/thunderbolt/apple.c:811:27: error: call to undeclared function 'typec_thunderbolt_switch_get_drvdata'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     811 |         struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
         |                                  ^
   drivers/thunderbolt/apple.c:811:27: note: did you mean 'typec_switch_get_drvdata'?
   include/linux/usb/typec_mux.h:41:7: note: 'typec_switch_get_drvdata' declared here
      41 | void *typec_switch_get_drvdata(struct typec_switch_dev *sw);
         |       ^
>> drivers/thunderbolt/apple.c:811:20: error: incompatible integer to pointer conversion initializing 'struct apple_cio *' with an expression of type 'int' [-Wint-conversion]
     811 |         struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
         |                           ^      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/thunderbolt/apple.c:815:50: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     815 |         dev_dbg(acio->dev, "set cable state: %d\n", data->state);
         |                                                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:817:14: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     817 |         switch (data->state) {
         |                 ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
>> drivers/thunderbolt/apple.c:818:7: error: use of undeclared identifier 'TYPEC_THUNDERBOLT_SWITCH_OFF'
     818 |         case TYPEC_THUNDERBOLT_SWITCH_OFF:
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/thunderbolt/apple.c:821:7: error: use of undeclared identifier 'TYPEC_THUNDERBOLT_SWITCH_TBT'
     821 |         case TYPEC_THUNDERBOLT_SWITCH_TBT:
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/thunderbolt/apple.c:824:11: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     824 |                 if (data->tbt.cable_mode & TBT_CABLE_ACTIVE_PASSIVE) {
         |                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:826:14: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     826 |                         if (!(data->tbt.cable_mode & TBT_CABLE_LINK_TRAINING))
         |                               ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:830:23: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                 ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:830:23: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                 ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:830:23: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                 ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:832:27: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     832 |                 if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
         |                                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:832:27: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     832 |                 if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
         |                                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:832:27: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     832 |                 if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
         |                                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:834:11: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     834 |                 if (data->orientation == TYPEC_ORIENTATION_REVERSE)
         |                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:838:8: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     838 |                         data->tbt.cable_mode, data->tbt.device_mode,
         |                         ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:838:30: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     838 |                         data->tbt.cable_mode, data->tbt.device_mode,
         |                                               ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:839:8: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     839 |                         data->tbt.enter_vdo, data->orientation,
         |                         ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:839:29: error: incomplete definition of type 'const struct typec_thunderbolt_switch_data'
     839 |                         data->tbt.enter_vdo, data->orientation,
         |                                              ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   fatal error: too many errors emitted, stopping now [-ferror-limit=]
   1 warning and 20 errors generated.


vim +/typec_thunderbolt_switch_get_drvdata +811 drivers/thunderbolt/apple.c

d02d44ad183351 Sven Peter 2026-08-30  795  
d02d44ad183351 Sven Peter 2026-08-30  796  /**
d02d44ad183351 Sven Peter 2026-08-30  797   * apple_cio_tbt_switch_set - Handle a USB4/Thunderbolt cable transition
d02d44ad183351 Sven Peter 2026-08-30  798   * @sw: USB4/Thunderbolt switch
d02d44ad183351 Sven Peter 2026-08-30  799   * @data: New cable state and negotiated cable details
d02d44ad183351 Sven Peter 2026-08-30  800   *
d02d44ad183351 Sven Peter 2026-08-30  801   * Translate the cable details into the Apple host-router representation and
d02d44ad183351 Sven Peter 2026-08-30  802   * synchronously power ACIO up or down. The Type-C PD driver must configure
d02d44ad183351 Sven Peter 2026-08-30  803   * the PHY before an active transition and must request the inactive state
d02d44ad183351 Sven Peter 2026-08-30  804   * before shutting the PHY down.
d02d44ad183351 Sven Peter 2026-08-30  805   *
d02d44ad183351 Sven Peter 2026-08-30  806   * Return: 0 on success or a negative error code on failure.
d02d44ad183351 Sven Peter 2026-08-30  807   */
d02d44ad183351 Sven Peter 2026-08-30  808  static int apple_cio_tbt_switch_set(struct typec_thunderbolt_switch_dev *sw,
d02d44ad183351 Sven Peter 2026-08-30  809  				    const struct typec_thunderbolt_switch_data *data)
d02d44ad183351 Sven Peter 2026-08-30  810  {
d02d44ad183351 Sven Peter 2026-08-30 @811  	struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
d02d44ad183351 Sven Peter 2026-08-30  812  
d02d44ad183351 Sven Peter 2026-08-30  813  	guard(mutex)(&acio->lock);
d02d44ad183351 Sven Peter 2026-08-30  814  
d02d44ad183351 Sven Peter 2026-08-30 @815  	dev_dbg(acio->dev, "set cable state: %d\n", data->state);
d02d44ad183351 Sven Peter 2026-08-30  816  
d02d44ad183351 Sven Peter 2026-08-30  817  	switch (data->state) {
d02d44ad183351 Sven Peter 2026-08-30 @818  	case TYPEC_THUNDERBOLT_SWITCH_OFF:
d02d44ad183351 Sven Peter 2026-08-30  819  		acio->target_cable_info = 0;
d02d44ad183351 Sven Peter 2026-08-30  820  		break;
d02d44ad183351 Sven Peter 2026-08-30 @821  	case TYPEC_THUNDERBOLT_SWITCH_TBT:
d02d44ad183351 Sven Peter 2026-08-30  822  		acio->target_cable_info = TB_VSE_CAP_APPLE_CABLE_INFO_PRESENT;
d02d44ad183351 Sven Peter 2026-08-30  823  		acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_TBT2_3;
d02d44ad183351 Sven Peter 2026-08-30  824  		if (data->tbt.cable_mode & TBT_CABLE_ACTIVE_PASSIVE) {
d02d44ad183351 Sven Peter 2026-08-30  825  			acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ACTIVE_CABLE;
d02d44ad183351 Sven Peter 2026-08-30  826  			if (!(data->tbt.cable_mode & TBT_CABLE_LINK_TRAINING))
d02d44ad183351 Sven Peter 2026-08-30  827  				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_BIDIR_LSRX;
d02d44ad183351 Sven Peter 2026-08-30  828  		}
d02d44ad183351 Sven Peter 2026-08-30  829  		/* bit 16 of the Device Discover Mode VDO is 1 for a legacy TBT2 adapter */
d02d44ad183351 Sven Peter 2026-08-30  830  		if (TBT_ADAPTER(data->tbt.device_mode))
d02d44ad183351 Sven Peter 2026-08-30  831  			acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_LEGACY_ADAPTER;
d02d44ad183351 Sven Peter 2026-08-30  832  		if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
d02d44ad183351 Sven Peter 2026-08-30  833  			acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_20_GBPS;
d02d44ad183351 Sven Peter 2026-08-30  834  		if (data->orientation == TYPEC_ORIENTATION_REVERSE)
d02d44ad183351 Sven Peter 2026-08-30  835  			acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ORIENTATION_REVERSE;
d02d44ad183351 Sven Peter 2026-08-30  836  		dev_dbg(acio->dev,
d02d44ad183351 Sven Peter 2026-08-30  837  			"TBT cable: cable_mode 0x%x, device_mode 0x%x, enter_vdo 0x%x, orientation %d -> cable info 0x%x\n",
d02d44ad183351 Sven Peter 2026-08-30  838  			data->tbt.cable_mode, data->tbt.device_mode,
d02d44ad183351 Sven Peter 2026-08-30  839  			data->tbt.enter_vdo, data->orientation,
d02d44ad183351 Sven Peter 2026-08-30  840  			acio->target_cable_info);
d02d44ad183351 Sven Peter 2026-08-30  841  		break;
d02d44ad183351 Sven Peter 2026-08-30  842  	case TYPEC_THUNDERBOLT_SWITCH_USB4:
d02d44ad183351 Sven Peter 2026-08-30  843  		acio->target_cable_info = TB_VSE_CAP_APPLE_CABLE_INFO_PRESENT;
d02d44ad183351 Sven Peter 2026-08-30  844  		if (FIELD_GET(EUDO_CABLE_TYPE_MASK, data->usb4.eudo) != EUDO_CABLE_TYPE_PASSIVE)
d02d44ad183351 Sven Peter 2026-08-30  845  			acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ACTIVE_CABLE;
d02d44ad183351 Sven Peter 2026-08-30  846  		if (FIELD_GET(EUDO_CABLE_SPEED_MASK, data->usb4.eudo) == EUDO_CABLE_SPEED_USB4_GEN3)
d02d44ad183351 Sven Peter 2026-08-30  847  			acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_20_GBPS;
d02d44ad183351 Sven Peter 2026-08-30  848  		if (data->orientation == TYPEC_ORIENTATION_REVERSE)
d02d44ad183351 Sven Peter 2026-08-30  849  			acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ORIENTATION_REVERSE;
d02d44ad183351 Sven Peter 2026-08-30  850  		dev_dbg(acio->dev, "USB4 cable: eudo 0x%x, orientation %d -> cable info 0x%x\n",
d02d44ad183351 Sven Peter 2026-08-30  851  			data->usb4.eudo, data->orientation, acio->target_cable_info);
d02d44ad183351 Sven Peter 2026-08-30  852  		break;
d02d44ad183351 Sven Peter 2026-08-30  853  	}
d02d44ad183351 Sven Peter 2026-08-30  854  
d02d44ad183351 Sven Peter 2026-08-30  855  	if (acio->target_cable_info == acio->current_cable_info)
d02d44ad183351 Sven Peter 2026-08-30  856  		return 0;
d02d44ad183351 Sven Peter 2026-08-30  857  
d02d44ad183351 Sven Peter 2026-08-30  858  	/*
d02d44ad183351 Sven Peter 2026-08-30  859  	 * Transitions between different cables without a shutdown inbetween are invalid and can
d02d44ad183351 Sven Peter 2026-08-30  860  	 * only happen when there's a bug inside the Type-C PD driver. If we tried such a
d02d44ad183351 Sven Peter 2026-08-30  861  	 * transition, ACIO would crash and then trigger some watchdog that would reset the entire
d02d44ad183351 Sven Peter 2026-08-30  862  	 * SoC a few seconds later. Shutting down instead only makes the connected device not work
d02d44ad183351 Sven Peter 2026-08-30  863  	 * but we should be able to recover once the next cable is plugged in.
d02d44ad183351 Sven Peter 2026-08-30  864  	 */
d02d44ad183351 Sven Peter 2026-08-30  865  	if (acio->current_cable_info && acio->target_cable_info) {
d02d44ad183351 Sven Peter 2026-08-30  866  		dev_err(acio->dev,
d02d44ad183351 Sven Peter 2026-08-30  867  			"Invalid cable transition from 0x%x to 0x%x, shutting down instead\n",
d02d44ad183351 Sven Peter 2026-08-30  868  			acio->current_cable_info, acio->target_cable_info);
d02d44ad183351 Sven Peter 2026-08-30  869  		acio->target_cable_info = 0;
d02d44ad183351 Sven Peter 2026-08-30  870  	}
d02d44ad183351 Sven Peter 2026-08-30  871  
d02d44ad183351 Sven Peter 2026-08-30  872  	/*
d02d44ad183351 Sven Peter 2026-08-30  873  	 * Bring up or power down the ACIO complex
d02d44ad183351 Sven Peter 2026-08-30  874  	 * current_cable_info will be updated in the start/stop functions
d02d44ad183351 Sven Peter 2026-08-30  875  	 */
d02d44ad183351 Sven Peter 2026-08-30  876  	if (acio->target_cable_info)
d02d44ad183351 Sven Peter 2026-08-30  877  		return apple_cio_start(acio);
d02d44ad183351 Sven Peter 2026-08-30  878  
d02d44ad183351 Sven Peter 2026-08-30  879  	apple_cio_stop(acio);
d02d44ad183351 Sven Peter 2026-08-30  880  	return 0;
d02d44ad183351 Sven Peter 2026-08-30  881  }
d02d44ad183351 Sven Peter 2026-08-30  882  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
