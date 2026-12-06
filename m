Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556474;
	b=zA5GIBt/65FXW+SjYW6WMxnWODpoN2Gr5IyyBvWHiDaNqSmzJsnPpeSmyDwEPjCxrqGG
	 4lU9QcvfMrW3xRud9RV6DCVfUE7H3CQrhrq4fq6OHI+J5qyr6RSnOzCKDB9cPNZ7iZRuH
	 aBQAnRch5vAFGVGXJX68JvH0SWpjQNOi3m7ytu3w1aTWF86r73TqBHvfAD8XMfQFGxqSp
	 GwH8lMZMtcMchQG6dKkyaNFnRNDsPPBzeXYfgFbn1tWo0geSyF3zSsH/DzdfZsTLLh23B
	 A8BBPRkUWI6pEWIiPyKHnn1k4JgJNSd0d54OApOzs+MjNLLh8Teccbim7onj1pHBaZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556474;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8RCglSUH1P5683pnFQCPmQC+wdar/VGuCF5NYaLV31w=;
	b=wTrPfXMSjkeLBPmMenwkvLoxNSDZt5lLzBHjLaELWuBXBmhe6NxjpFIN0oO/pDhnVxBZ
	 p6f/VFLjap20kOcwYUcYO45t/heUz4RWOGm6y3ZLRM6iWS05c/rbR0IHLdOJNUnxmuJog
	 +d3iHxZueu3R2Zb6eQSUhPB8jd2zBc9g7PWmDSEETxhl7rnONq4s1I8JyJ83nENroLF2F
	 txlVXX0KHeAwU6y2VPADlIO/xeQ53phMsoE5PwKCu2QZ2bRnq5nOLC+TKT6XLYsPvoUJw
	 3SveGhXkzhhgMEyvLiD6NEmqEFJHdhprOZdTlahk8zucuVZlvzEaf6vSBRxkQhRdwkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oFtSNEwG;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABF1606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BABF1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oFtSNEwG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556473; x=1828092473;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=8RCglSUH1P5683pnFQCPmQC+wdar/VGuCF5NYaLV31w=;
  b=oFtSNEwGdZEbf819y6b9vnIM5ifDx8Tw0DcZL0vxfS35LoNkgj5ymqKu
   yIHQ8BdLLLaVXOU45dzbNzCWlepSJOjxrl5dlz52HVKA7czKfHGQFU+j5
   aePddeRBa7IxmUlsRCvwvPck/A54aqS0MG3vK/QETTndmH30I8eimMort
   JCFmN+bBKvfK+mTpM2cttjZfNhiU7mX8diuMvTDGrDChCK2MZ8r89wzVi
   lpofts1e/vQsyd+/a5Fgr8lVFRbJGulfB6oyT1FrSCOAXc6vVPwYIv5z6
   CnQ4WevtgVmRDy+crAWzy0jD8Hc/qYgy1KtEugp/wLklUaoaEglkur7BO
   A==;
X-CSE-ConnectionGUID: 6c43Zv40QKCxq/Ot5z9KJQ==
X-CSE-MsgGUID: qsZtKdoLQ1OcG/m8D0Askw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498622"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498622"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: Ry2JTlGbTEKydj/XGXvK0A==
X-CSE-MsgGUID: AW+y5VL0Tsi0yWkEcrWezQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14803979"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004sg-0VnE;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: ERROR: modpost: __ex_table+0x154c references non-executable
 section '.modinfo'
Message-ID: <20261204112723.sMpEVoeF-lkp@intel.com>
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
:::::: Manual check reason: "riscv arch toolchain issue"
::::::=20

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "Thomas Wei=C3=9Fschuh (Schneider Electric)" <thomas.weissschuh@linutro=
nix.de>
CC: Thomas Gleixner <tglx@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: faef65e45a2a03f1fa32bc4e55c11d79f6aaae6f hrtimer: Remove inclusion =
of hrtimer_bases.h remove from hrtimer.h
date:   5 months ago
:::::: branch date: 17 hours ago
:::::: commit date: 5 months ago
config: riscv-randconfig-2004-20261203 (https://download.01.org/0day-ci/arc=
hive/20261204/20261204112723.sMpEVoeF-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933=
e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261204/20261204112723.sMpEVoeF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: faef65e45a2a ("hrtimer: Remove inclusion of hrtimer_bases.h remove=
 from hrtimer.h")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204112723.sMpEVoeF-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: rzn1_adc2_channel=
s+0x208 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rzn1_adc2_channel=
s+0x260 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rzn1_adc2_channel=
s+0x2b8 (section: .data) -> of_fixed_factor_clk_driver_init (section: .init=
.text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_dma_buffer_de=
ad_blocks_lock+0x1c (section: .data) -> plldig_clk_driver_init (section: .i=
nit.text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_dma_buffer_cl=
eanup_work+0x1c (section: .data) -> plldig_clk_driver_init (section: .init.=
text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_dmaengine_buf=
fer_attrs+0x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_dev_attr_leng=
th_align_bytes+0x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_dev_attr_leng=
th_align_bytes+0x14 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ad7150_driver+0x1=
8 (section: .data) -> hi655x_clk_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ad7150_driver+0x6=
8 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: admfm2000_driver+=
0x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: admfm2000_driver+=
0x14 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi160_attrs+0x0 =
(section: .data) -> clk_mt6765_img_drv_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi160_attrs+0x4 =
(section: .data) -> clk_mt6765_img_drv_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi160_attrs+0x8 =
(section: .data) -> clk_mt6765_img_drv_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bm1390_driver+0x3=
0 (section: .data) -> gx_clkctl_kaanapali_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: bm1390_driver+0x6=
8 (section: .data) -> gx_clkctl_kaanapali_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_name+0x1=
4 (section: .data) -> gcc_qcm2290_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_max_ener=
gy_range_uj+0x14 (section: .data) -> gcc_qcm2290_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: apple_spmi_nvmem_=
driver+0x0 (section: .data) -> gcc_sm8150_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: apple_spmi_nvmem_=
driver+0x18 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lan9662_otp_drive=
r+0x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nintendo_otp_driv=
er+0x14 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mux_gpio_driver+0=
x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mux_mmio_driver+0=
x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mux_mmio_driver+0=
x14 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_pcm_devices+0=
x0 (section: .data) -> dw_edma_pcie_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_pcm_devices+0=
x4 (section: .data) -> dw_edma_pcie_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: register_mutex+0x=
38 (section: .data) -> dw_edma_pcie_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_echo_monitor_=
mixer+0x24 (section: .data) -> vp_vdpa_driver_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ymfpci_driver+0x0=
 (section: .data) -> mp5416_regulator_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: adau1977_dai+0x0 =
(section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adau1977_dai+0x34=
 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adau1977_dai+0x40=
 (section: .data) -> .Lpcrel_hi6 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs35l33_dai+0x70 =
(section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs35l41_irq._rs+0=
x1c (section: .data) -> ulite_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs35l41_irq._rs.4=
9+0x1c (section: .data) -> ulite_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs35l41_irq._rs.5=
3+0x1c (section: .data) -> ulite_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs35l41_irq._rs.5=
7+0x1c (section: .data) -> ulite_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs35l41_irq._rs.6=
1+0x1c (section: .data) -> ulite_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs35l41_irq._rs.6=
5+0x1c (section: .data) -> ulite_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs42l56_i2c_drive=
r+0x18 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs42l56_i2c_drive=
r+0x30 (section: .data) -> random_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs42l56_i2c_drive=
r+0x68 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_attr_beep+0x1=
8 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cs42l56_dai+0x0 (=
section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: da732x_i2c_driver=
+0x4 (section: .data) -> tpm_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rk3036_codec_plat=
form_driver+0x14 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rk3036_codec_plat=
form_driver+0x2c (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt5514_i2c_driver=
+0x18 (section: .data) -> cpu_register_vulnerabilities (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt5514_i2c_driver=
+0x30 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt5514_i2c_driver=
+0x68 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt711_sdca_sdw_dr=
iver+0x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt711_sdca_sdw_dr=
iver+0x4 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt711_sdca_sdw_dr=
iver+0xc (section: .data) -> parse_dt_topology (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt711_sdca_sdw_dr=
iver+0x10 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt711_sdca_sdw_dr=
iver+0x14 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt711_sdca_interr=
upt_callback._rs+0x1c (section: .data) -> parse_dt_topology (section: .init=
.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt712_sdca_dmic_d=
ai+0x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt712_sdca_dmic_d=
ai+0x34 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt712_sdca_dmic_d=
ai+0x40 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aic3x_i2c_driver+=
0x4 (section: .data) -> cs42l43_i2c_driver_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aif_text+0x0 (sec=
tion: .data) -> ntxec_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: aif_text+0x4 (sec=
tion: .data) -> ntxec_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: sidetone_text+0x4=
 (section: .data) -> ntxec_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: sidetone_text+0x8=
 (section: .data) -> ntxec_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: mchp_i2s_mcc_driv=
er+0x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mchp_spdiftx_ctrl=
s+0x24 (section: .data) -> .L0  (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: mchp_spdiftx_ctrl=
s+0x50 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mchp_spdiftx_ctrl=
s+0x80 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mchp_spdiftx_ctrl=
s+0x84 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: imx_es8328_driver=
+0x14 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: imx_es8328_driver=
+0x2c (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: headset_jack_pins=
+0x8 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: headset_jack_pins=
+0x1c (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: headset_jack_gpio=
s+0x8 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_dai_pcm_drive=
r+0x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_dai_pcm_drive=
r+0x34 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_dai_pcm_drive=
r+0x40 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: mtk_dai_pcm_drive=
r+0x70 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: samsung_i2s_drive=
r+0x0 (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: cv1800b_dac_dai+0=
x0 (section: .data) -> phy_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cv1800b_dac_dai+0=
x34 (section: .data) -> phy_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: cv1800b_dac_dai+0=
x70 (section: .data) -> phy_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sun50i_dmic_drive=
r+0x0 (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: 0x1518 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1518 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x151c (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x151c references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1524 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1524 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1528 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1528 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1530 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1530 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1534 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1534 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1548 (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1548 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x154c (section: =
__ex_table) -> __UNIQUE_ID_modinfo_340 (section: .modinfo)
>> ERROR: modpost: __ex_table+0x154c references non-executable section '.mo=
dinfo'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1554 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1554 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1558 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1558 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1560 (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1560 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x156c (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x156c references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1570 (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1570 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1578 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1578 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x157c (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x157c references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1584 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1584 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1588 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1588 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1594 (section: =
__ex_table) -> .L.str (section: .rodata.str1.1)
ERROR: modpost: __ex_table+0x1594 references non-executable section '.rodat=
a.str1.1'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1638 (section: =
__ex_table) -> exynos_pcie_phy_probe._entry.13 (section: .data.rel.ro)
ERROR: modpost: __ex_table+0x1638 references non-executable section '.data.=
rel.ro'
WARNING: modpost: vmlinux: section mismatch in reference: 0x163c (section: =
__ex_table) -> .L0  (section: .debug_loclists)
ERROR: modpost: __ex_table+0x163c references non-executable section '.debug=
_loclists'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1644 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1644 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1648 (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1648 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1650 (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1650 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1654 (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1654 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x165c (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x165c references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1660 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1660 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1668 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1668 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x166c (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x166c references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1674 (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1674 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1678 (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1678 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1680 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1680 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1684 (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1684 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16bc (section: =
__ex_table) -> .L.str.5 (section: .rodata.str1.1)
ERROR: modpost: __ex_table+0x16bc references non-executable section '.rodat=
a.str1.1'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16c8 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x16c8 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16cc (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x16cc references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16d4 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x16d4 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16d8 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x16d8 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16e0 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x16e0 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16e4 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x16e4 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16ec (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x16ec references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16f0 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x16f0 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16f8 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x16f8 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x16fc (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x16fc references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1704 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1704 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1708 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1708 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1710 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1710 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1714 (section: =
__ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1714 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x171c (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x171c references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1720 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1720 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1728 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1728 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x172c (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x172c references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1734 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1734 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1738 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1738 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x17a0 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x17a0 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x17a4 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x17a4 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x17ac (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x17ac references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x17b0 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x17b0 references non-executable section '.debug=
_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x17b8 (section: =
__ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x17b8 references non-executable section '.debug=
_str'

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
