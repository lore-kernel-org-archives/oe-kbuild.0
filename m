Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743217;
	b=ReqkOkaTDmZdHDj/Z5CtiXXz4v1Ecpl2g2/9LpSZdS8bs8VTR+6HAue075DEVu6wx2zv
	 xo7JIVMi8BHlMNRPLxU6jNCiHvHcCbrO46Na8C4AiLitlZvdhKMtM5fL1vwoCFLY8CpMG
	 kMuATdnsd8fZi8VHIfmCzwHcx9s1VFgu+tfm6rfoRFlr8FfW5QfEHtm/2wvAmWI1TFqYf
	 0RctG+9rjjw0CI7tgvn/W72kr7Bfuhj9qNNIrdfc5QZF0Q0FQlylaL13FhjH9r4+3p5Uu
	 RtMJk4AGpLUKuAbvgMHlEr3b8CppgrLPn3uW+TqsatL6npAQrCFPHhC7RlhMoAEYCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743217;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qReNBV5KtdTYxVx8MhnFDqX3mrrzeyALCyQzmt5YRGk=;
	b=GAWvOo3hAL3t60CQiDNgFSeO3FHwDwVl4VyGJmsnFiaisZoI69U8xMaZCFMg50ZcB2GP
	 q0MJpdCu5Q57Sbp2/W0tFoE5BlDmiGyz6i2azUhHmxWJZZ48AH6048ewY6eBeng41ybhS
	 zIO3w6AeaBYI9ord5JZusi/TutaTq5M6Z6M0hraQiOdcydz+VePeauP+InFyNHoJGhC5+
	 rRC/dv9Oo2FaPGacGfo/YDsK8IPaV3gdy7Z0HWh/KN1UevYSg1gQ2D9PGt7+nfFKxW8MH
	 yGLeJdyXyev/NVDAwr3VZnQ6A0f7v55HGuhuEsVK8Efd5gv+x1f2omIk7sVVAaAJ6kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mbd6EZGU;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED93606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 05:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mbd6EZGU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797743217; x=1829279217;
  h=date:from:to:cc:subject:message-id;
  bh=qReNBV5KtdTYxVx8MhnFDqX3mrrzeyALCyQzmt5YRGk=;
  b=Mbd6EZGU435NzTD/tOybj3jxZFhX8SZUItWp5/vRCrM3cqRpFUGNH4lQ
   awwXFiMtyVWjGeeg8ngxc3Qjkz2cD2JFa/K+8OrhPOKoPdpSILm8loqOU
   yxv+KBX8inkRf983aJjYCoAXbHuufe1xujYjdvOL7VeqylQaO5muyTsHa
   pY3IAZjBRtiW+n1KpM/m456v70e15fkxPPkVD2BfTrjWOB5/rLeELkoOO
   dhgk0Uop2k7pm1Qr3JeyAreMOxQNP+TtihefV7YT4q3U/nwPrPz+pefRo
   w159Ud0Z7qwWu6zyRTV6AU8Rkm28qjqC2yXq3ecQjcCoxFLA2t/kMCt68
   Q==;
X-CSE-ConnectionGUID: kFhHqWcQTGm8bI+oFmiA5g==
X-CSE-MsgGUID: NzrGCes6Re2MWxKBZ5zLIw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6719475"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6719475"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 21:06:56 -0800
X-CSE-ConnectionGUID: imoT0QC+R42VSIrIm6mO2Q==
X-CSE-MsgGUID: JqfngjPxSACJwkGM9YnWbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18588607"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 19 Dec 2026 21:06:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf98G-000000005Dt-051r;
	Sun, 20 Dec 2026 05:06:52 +0000
Date: Sun, 20 Dec 2026 06:06:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: 
 drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c:4698
 mlx5_devlink_eswitch_inline_mode_set() warn: inconsistent returns
 '&esw->mode_lock'.
Message-ID: <20261220060447.XQeBJ2b1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Cosmin Ratiu <cratiu@nvidia.com>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Jianbo Liu <jianbol@nvidia.com>
CC: Tariq Toukan <tariqt@nvidia.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   1e61db4fe7c354e8414e0ea90424301678ab0d41
commit: 5eaf9931c8af41b1f0de6dc0589efa698784157c net/mlx5e: Fix E-Switch races in uplink unbind
date:   6 weeks ago
:::::: branch date: 3 hours ago
:::::: commit date: 6 weeks ago
config: powerpc64-randconfig-2200-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220060447.XQeBJ2b1-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5eaf9931c8af ("net/mlx5e: Fix E-Switch races in uplink unbind")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261220060447.XQeBJ2b1-lkp@intel.com/

smatch warnings:
drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c:4698 mlx5_devlink_eswitch_inline_mode_set() warn: inconsistent returns '&esw->mode_lock'.

vim +4698 drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c

47dd7e609f6957 Parav Pandit        2021-03-19  4642  
db7ff19e7b119a Eli Britstein       2018-08-15  4643  int mlx5_devlink_eswitch_inline_mode_set(struct devlink *devlink, u8 mode,
db7ff19e7b119a Eli Britstein       2018-08-15  4644  					 struct netlink_ext_ack *extack)
bffaa916588ebb Roi Dayan           2016-11-22  4645  {
bffaa916588ebb Roi Dayan           2016-11-22  4646  	struct mlx5_core_dev *dev = devlink_priv(devlink);
bd93975353d534 Parav Pandit        2020-06-19  4647  	struct mlx5_eswitch *esw;
bffaa916588ebb Roi Dayan           2016-11-22  4648  	u8 mlx5_mode;
47dd7e609f6957 Parav Pandit        2021-03-19  4649  	int err;
bffaa916588ebb Roi Dayan           2016-11-22  4650  
bd93975353d534 Parav Pandit        2020-06-19  4651  	esw = mlx5_devlink_eswitch_get(devlink);
bd93975353d534 Parav Pandit        2020-06-19  4652  	if (IS_ERR(esw))
bd93975353d534 Parav Pandit        2020-06-19  4653  		return PTR_ERR(esw);
bffaa916588ebb Roi Dayan           2016-11-22  4654  
5eaf9931c8af41 Cosmin Ratiu        2026-11-05  4655  	mlx5_esw_lock_wait(esw);
ae24432cbc2b2d Parav Pandit        2019-12-14  4656  
c415f704c8276b Or Gerlitz          2017-03-30  4657  	switch (MLX5_CAP_ETH(dev, wqe_inline_mode)) {
c415f704c8276b Or Gerlitz          2017-03-30  4658  	case MLX5_CAP_INLINE_MODE_NOT_REQUIRED:
bcd68c04c76924 Jiapeng Chong       2021-07-22  4659  		if (mode == DEVLINK_ESWITCH_INLINE_MODE_NONE) {
bcd68c04c76924 Jiapeng Chong       2021-07-22  4660  			err = 0;
8e0aa4bc959c98 Parav Pandit        2019-12-18  4661  			goto out;
bcd68c04c76924 Jiapeng Chong       2021-07-22  4662  		}
bcd68c04c76924 Jiapeng Chong       2021-07-22  4663  
c8b838d108bca0 Gustavo A. R. Silva 2020-07-27  4664  		fallthrough;
c415f704c8276b Or Gerlitz          2017-03-30  4665  	case MLX5_CAP_INLINE_MODE_L2:
8c98ee77d911bd Eli Britstein       2018-08-05  4666  		NL_SET_ERR_MSG_MOD(extack, "Inline mode can't be set");
8e0aa4bc959c98 Parav Pandit        2019-12-18  4667  		err = -EOPNOTSUPP;
8e0aa4bc959c98 Parav Pandit        2019-12-18  4668  		goto out;
c415f704c8276b Or Gerlitz          2017-03-30  4669  	case MLX5_CAP_INLINE_MODE_VPORT_CONTEXT:
c415f704c8276b Or Gerlitz          2017-03-30  4670  		break;
c415f704c8276b Or Gerlitz          2017-03-30  4671  	}
bffaa916588ebb Roi Dayan           2016-11-22  4672  
525e84bea52be1 Vlad Buslov         2018-11-18  4673  	if (atomic64_read(&esw->offloads.num_flows) > 0) {
8c98ee77d911bd Eli Britstein       2018-08-05  4674  		NL_SET_ERR_MSG_MOD(extack,
8c98ee77d911bd Eli Britstein       2018-08-05  4675  				   "Can't set inline mode when flows are configured");
8e0aa4bc959c98 Parav Pandit        2019-12-18  4676  		err = -EOPNOTSUPP;
8e0aa4bc959c98 Parav Pandit        2019-12-18  4677  		goto out;
375f51e2b5b7b9 Roi Dayan           2017-03-21  4678  	}
375f51e2b5b7b9 Roi Dayan           2017-03-21  4679  
bffaa916588ebb Roi Dayan           2016-11-22  4680  	err = esw_inline_mode_from_devlink(mode, &mlx5_mode);
bffaa916588ebb Roi Dayan           2016-11-22  4681  	if (err)
bffaa916588ebb Roi Dayan           2016-11-22  4682  		goto out;
bffaa916588ebb Roi Dayan           2016-11-22  4683  
baac8351f74c54 Jianbo Liu          2023-10-11  4684  	esw->eswitch_operation_in_progress = true;
baac8351f74c54 Jianbo Liu          2023-10-11  4685  	up_write(&esw->mode_lock);
bffaa916588ebb Roi Dayan           2016-11-22  4686  
baac8351f74c54 Jianbo Liu          2023-10-11  4687  	err = mlx5_esw_vports_inline_set(esw, mlx5_mode, extack);
baac8351f74c54 Jianbo Liu          2023-10-11  4688  	if (!err)
bffaa916588ebb Roi Dayan           2016-11-22  4689  		esw->offloads.inline_mode = mlx5_mode;
baac8351f74c54 Jianbo Liu          2023-10-11  4690  
baac8351f74c54 Jianbo Liu          2023-10-11  4691  	down_write(&esw->mode_lock);
baac8351f74c54 Jianbo Liu          2023-10-11  4692  	esw->eswitch_operation_in_progress = false;
5eaf9931c8af41 Cosmin Ratiu        2026-11-05  4693  	mlx5_esw_unlock(esw);
bffaa916588ebb Roi Dayan           2016-11-22  4694  	return 0;
bffaa916588ebb Roi Dayan           2016-11-22  4695  
bffaa916588ebb Roi Dayan           2016-11-22  4696  out:
367dfa1212050b Moshe Shemesh       2022-07-11  4697  	up_write(&esw->mode_lock);
bffaa916588ebb Roi Dayan           2016-11-22 @4698  	return err;
bffaa916588ebb Roi Dayan           2016-11-22  4699  }
bffaa916588ebb Roi Dayan           2016-11-22  4700  

:::::: The code at line 4698 was first introduced by commit
:::::: bffaa916588ebb065cfa0287195d9ad35612eecf net/mlx5: E-Switch, Add control for inline mode

:::::: TO: Roi Dayan <roid@mellanox.com>
:::::: CC: David S. Miller <davem@davemloft.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
