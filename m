Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797737034;
	b=C6Lln9pzgI54NziUSQ7iB5k9Dy4OqnJl5TEnTgwQJ7YvYGf0LGfZF16k01/MiMOhq3tK
	 thRmgMTOQkWrsuZnGZC11jCpgoA4VS0sN8WPNAYGEje9/s2E8kUQ2BnKIl1A1N39ccTRk
	 2iYH0DsKSf11BXG6BF+W+A/znuoOqKV/u5D2qV7NYRDW6YPoc+XitJa5RPLJyozOgVTCq
	 Xi/kUXO1t8adFmslALpZxHil10uWW2IsD6j3F26v+2Vw9370JgLgSxhGtyTYfUk0rpvWo
	 4iRN4eNBs1fMzhTHWrUFaRhwrPQDeRnCKvem2wRe8YCUNHifuHc3IllhgfqDjiq6LgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737034;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oKBH92JNht3bnqzfF5oXeiDc+nprzygbNT5Zzi0ezWI=;
	b=k11pQxxBXt45mvH5j6fJ5inP8AaOHQW8a4+SEGn3lf3iXj/e+yXxg8L7TtgzSS6NG5pR
	 Nj2nKldZ6AAEi2+20spzY6cAoPZ8B1kyb6UiGNgaXfXWLTenTb8DJWzmrVQN9q091OuZA
	 xcCGBf4WRsSj7vy9/XhklC+ZLDQetITt9CQLSRqEd+D0F7+olz8Jr9MJg5XQ6/LZgWcCf
	 m39BY0xQqIRq2FVcI9Bj+VVKVbIeuFm8dRVQ/ayyuBmDZWaq5yZCSWFlV4st5AHU10jk4
	 4twIzp0hfuzynMZWlTxwQKckvbuhor71ccYpKtonoIP+vmUtrGBaqrV6y6YY3qpdMpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z5ga31wx;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB86606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 03:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z5ga31wx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797737033; x=1829273033;
  h=date:from:to:cc:subject:message-id;
  bh=oKBH92JNht3bnqzfF5oXeiDc+nprzygbNT5Zzi0ezWI=;
  b=Z5ga31wxZJsmVY1CzI7/EoIZFiqA7yOwlvPNsAOTZhR0ag9KRgCXk3qJ
   lEQj++GiS3bNG1hEatVv42aywV1n4TvvlM+GShaOl3+O+v5v7o9zFYPzt
   xU5RRjrnqVDV1VIbMRcdBonXhyKUEkAzhG9uUszIiWnlI+ldbps88T5Jf
   SYgxwKTDsoFT6n+koJPA8r0RJGknW80CpnN+ia15jsN/Jrq2hk2wspn97
   /1CNbankHdb8BSQIwG9RQlCqMx8Oxvrj4Xqf80veoxdiL2F21bYc6AJm4
   S0XU633SxVVVJA1W4I+DUt+rgppesYsy2da3JfrPxaIf9KdxnI0NtNA+u
   w==;
X-CSE-ConnectionGUID: wKU4VuehRkSy7mPRodJXbA==
X-CSE-MsgGUID: 0oLFZlZuSAe0V5GxQ+7rIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6987678"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6987678"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 19:23:52 -0800
X-CSE-ConnectionGUID: 0RpkIP5ORiafS3HqmDU/xA==
X-CSE-MsgGUID: KzhpkflMTJ2JpZ+hYo5ltw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18293881"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 19 Dec 2026 19:23:51 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf7WX-000000005Bt-13o0;
	Sun, 20 Dec 2026 03:23:49 +0000
Date: Sun, 20 Dec 2026 04:23:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: drivers/net/ethernet/mellanox/mlx5/core/eswitch.c:2159
 mlx5_esw_spfs_init() warn: missing error code 'err'
Message-ID: <20261220042205.P47AbBPi-lkp@intel.com>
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
TO: Moshe Shemesh <moshe@nvidia.com>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Tariq Toukan <tariqt@nvidia.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   1e61db4fe7c354e8414e0ea90424301678ab0d41
commit: ed9671b8bd4f084b9b2798d3892c3c83f3c1010c net/mlx5: Add satellite PF vport support
date:   7 months ago
:::::: branch date: 83 minutes ago
:::::: commit date: 7 months ago
config: powerpc64-randconfig-2200-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220042205.P47AbBPi-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ed9671b8bd4f ("net/mlx5: Add satellite PF vport support")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261220042205.P47AbBPi-lkp@intel.com/

smatch warnings:
drivers/net/ethernet/mellanox/mlx5/core/eswitch.c:2159 mlx5_esw_spfs_init() warn: missing error code 'err'

vim +/err +2159 drivers/net/ethernet/mellanox/mlx5/core/eswitch.c

ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2137  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2138  static int mlx5_esw_spfs_init(struct mlx5_eswitch *esw)
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2139  {
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2140  	struct mlx5_esw_functions *esw_funcs = &esw->esw_funcs;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2141  	struct mlx5_core_dev *dev = esw->dev;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2142  	int num_entries;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2143  	const u8 *entry;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2144  	const u32 *out;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2145  	int err = 0;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2146  	int pf_type;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2147  	u16 vhca_id;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2148  	int i;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2149  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2150  	if (!MLX5_CAP_GEN(dev, query_host_net_function_v1))
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2151  		return 0;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2152  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2153  	out = mlx5_esw_query_functions(dev);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2154  	if (IS_ERR(out))
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2155  		return PTR_ERR(out);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2156  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2157  	num_entries = MLX5_GET(query_esw_functions_out, out, net_function_num);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2158  	if (!num_entries)
ed9671b8bd4f08 Moshe Shemesh 2026-05-21 @2159  		goto out_free;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2160  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2161  	esw_funcs->spfs = kcalloc(num_entries, sizeof(*esw_funcs->spfs),
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2162  				  GFP_KERNEL);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2163  	if (!esw_funcs->spfs) {
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2164  		err = -ENOMEM;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2165  		goto out_free;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2166  	}
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2167  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2168  	entry = MLX5_ADDR_OF(query_esw_functions_out, out, net_function_params);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2169  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2170  	for (i = 0; i < num_entries; i++) {
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2171  		u16 vport_num;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2172  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2173  		pf_type = MLX5_GET(network_function_params, entry, pci_pf_type);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2174  		if (pf_type != MLX5_PCI_PF_TYPE_SATELLITE_PF) {
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2175  			entry += MLX5_UN_SZ_BYTES(net_function_params);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2176  			continue;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2177  		}
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2178  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2179  		if (!MLX5_GET(network_function_params, entry,
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2180  			      esw_vport_manual)) {
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2181  			esw_warn(dev, "Satellite PF without esw_vport_manual is not supported\n");
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2182  			entry += MLX5_UN_SZ_BYTES(net_function_params);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2183  			continue;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2184  		}
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2185  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2186  		vhca_id = MLX5_GET(network_function_params, entry, vhca_id);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2187  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2188  		err = mlx5_esw_create_esw_vport(dev, vhca_id, &vport_num);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2189  		if (err) {
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2190  			esw_warn(dev, "Failed to create satellite PF vport for vhca_id 0x%x, err %d\n",
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2191  				 vhca_id, err);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2192  			goto spfs_cleanup;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2193  		}
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2194  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2195  		esw_funcs->spfs[esw_funcs->num_spfs].vport_num = vport_num;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2196  		esw_funcs->spfs[esw_funcs->num_spfs].vhca_id = vhca_id;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2197  		esw_funcs->num_spfs++;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2198  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2199  		entry += MLX5_UN_SZ_BYTES(net_function_params);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2200  	}
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2201  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2202  	if (!esw_funcs->num_spfs) {
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2203  		kfree(esw_funcs->spfs);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2204  		esw_funcs->spfs = NULL;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2205  	}
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2206  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2207  	kvfree(out);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2208  	return 0;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2209  
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2210  spfs_cleanup:
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2211  	mlx5_esw_spfs_cleanup(esw);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2212  out_free:
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2213  	kvfree(out);
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2214  	return err;
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2215  }
ed9671b8bd4f08 Moshe Shemesh 2026-05-21  2216  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
