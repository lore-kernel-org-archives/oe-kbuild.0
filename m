Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546201;
	b=trZPm3n9S6gzL7JhwAUK4ANWO/frnbJD50k3Eof1vM1i3ukhCl/pKMClwzY8jJysn2Gp
	 OlnwfLXpStAcABJG7ch42vpkhQlqMqMMAJQu20piMmjUF3O7mrfYsyngboUmvm7xwxBg3
	 6Gh4T3pEKvPDbmx2SmcVkmAOtVhWGizFM+FTXYgbfsp2Ykiq2dydsUUY8ORth5gcUyVik
	 Qr68kW9SmRa0lUfdCyrk6ywI52Ns0+Yn5FCQalbTfB5aHA1wEimbEL9TkZN+u37S2V6Ps
	 pDdblEo/FEWCaGmPK9Ubg+WcEvuFTVQ2TAhj6a0jrbpMBjf/FzvSx8PQLv5vFbqhyAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546201;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SeeQwVC8Jrqy1DXFSiuCOm+5knX6ow3hCe79MH2NojU=;
	b=rjR1HXj5amF+DN5ubHAw/0pTygk5AZdqiFFz8QwdBye2INMV55aW4DIC1m75/BZruvhv
	 0o8Dc0gLOCJ/CdW9jILpDTqRVjjKKD/c05lwXNlZmHvmFwgQJrwt+m7BY7WofXI65A+4q
	 zpcR6lhnx7ZUdfk8HVIFOETTnjR2/0IyxJlVHmlZPf5YAq3Dcx5yPo+ChkhuPRkR/sSA8
	 v8+kZV34xaP9WJZkeA6Oe06Kqt7iEqDJqztDtUaGldyB2VZ8G0HwN/lUh0i6badDhV0+C
	 2A9d8k4trkOcdkC//NDVjw271yHxGgKD51PLavEkGDGC3G9GK9pETL6zMa2lUNfWCHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XFzd2IGV;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A559A606A335
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 12:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A559A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XFzd2IGV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798546201; x=1830082201;
  h=date:from:to:cc:subject:message-id;
  bh=SeeQwVC8Jrqy1DXFSiuCOm+5knX6ow3hCe79MH2NojU=;
  b=XFzd2IGVgwA/m4rAVYwsTzguERlwJxjGwuN5c3++py0Vk/4IWh1aGa8t
   Mcd96gxC1h+TLNhGVIjY/9NNHB1bXh2IkVv3Tmm8RWCKzJqEg1pQ6XlyY
   9Rr9R+40OxVBm+hNeAy/5U9paB1jv5JEIvYeA2NYjvllKKK7NkvR5qjsF
   zHYVC5a2evJ5FX8RxZH8xwKi9yRhV06pEZHz0Sn+vaOJupfHRPq0/osZn
   aTKGaK1fOlDTTYnsbPWZk6ltHfMnmkgw57hFudJ0DRjhxMzp/u4H+D9cD
   jvyOHb4BCxPubXDYxQ4wrvdW+7ltEzn58zaFZ7+RFcSV8H9/6BvvAJpHh
   w==;
X-CSE-ConnectionGUID: 9LfpW3a4RlKzyStcZ9cJrg==
X-CSE-MsgGUID: qOD3iQpYRymI/5co3gpQcg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7348401"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7348401"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:10:00 -0800
X-CSE-ConnectionGUID: irnEKNHCQNqKbuEbNnfCDA==
X-CSE-MsgGUID: WAq3syi5SXe2ajFRUomCHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20750671"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 29 Dec 2026 04:09:59 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiW1c-000000004CT-2E05;
	Tue, 29 Dec 2026 12:09:56 +0000
Date: Tue, 29 Dec 2026 13:09:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/net/wireless/intel/iwlwifi/pcie/rx.c:172:1-20:
 iwl_pcie_rxq_inc_wr_ptr() asserts &rxq->lock is held but lacks
 __must_hold(&rxq->lock) or __must_hold_shared(&rxq->lock)
Message-ID: <20261229130716.pzuD5ntI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Miri Korenblit <miriam.rachel.korenblit@intel.com>

Hi Miri,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: fb15d5e1141511f93fc730fd8c721c501c2b420c wifi: iwlwifi: Revert "wifi: iwlwifi: pcie: move generation specific files to a folder"
date:   3 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 3 months ago
config: x86_64-randconfig-2102-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229130716.pzuD5ntI-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fb15d5e11415 ("wifi: iwlwifi: Revert "wifi: iwlwifi: pcie: move generation specific files to a folder"")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229130716.pzuD5ntI-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/wireless/intel/iwlwifi/pcie/rx.c:172:1-20: iwl_pcie_rxq_inc_wr_ptr() asserts &rxq->lock is held but lacks __must_hold(&rxq->lock) or __must_hold_shared(&rxq->lock)
>> drivers/net/wireless/intel/iwlwifi/pcie/rx.c:621:1-20: iwl_pcie_rx_allocator_get() asserts &rxq->lock is held but lacks __must_hold(&rxq->lock) or __must_hold_shared(&rxq->lock)
>> drivers/net/wireless/intel/iwlwifi/pcie/rx.c:990:1-20: iwl_pcie_rx_init_rxb_lists() asserts &rxq->lock is held but lacks __must_hold(&rxq->lock) or __must_hold_shared(&rxq->lock); check prototype
>> drivers/net/wireless/intel/iwlwifi/pcie/rx.c:1726:1-20: iwl_pcie_int_cause_non_ict() asserts &IWL_TRANS_GET_PCIE_TRANS(trans)->irq_lock is held but lacks __must_hold(&IWL_TRANS_GET_PCIE_TRANS(trans)->irq_lock) or __must_hold_shared(&IWL_TRANS_GET_PCIE_TRANS(trans)->irq_lock)

vim +172 drivers/net/wireless/intel/iwlwifi/pcie/rx.c

9805c4460ae37aa drivers/net/wireless/iwlwifi/pcie/rx.c           Emmanuel Grumbach 2012-11-14  163  
990aa6d7b28d26b drivers/net/wireless/iwlwifi/pcie/rx.c           Emmanuel Grumbach 2012-11-14  164  /*
990aa6d7b28d26b drivers/net/wireless/iwlwifi/pcie/rx.c           Emmanuel Grumbach 2012-11-14  165   * iwl_pcie_rxq_inc_wr_ptr - Update the write pointer for the RX queue
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  166   */
7848505416be4e9 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Sara Sharon       2015-12-14  167  static void iwl_pcie_rxq_inc_wr_ptr(struct iwl_trans *trans,
7848505416be4e9 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Sara Sharon       2015-12-14  168  				    struct iwl_rxq *rxq)
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  169  {
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  170  	u32 reg;
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  171  
5d63f926d119ff2 drivers/net/wireless/iwlwifi/pcie/rx.c           Johannes Berg     2014-02-27 @172  	lockdep_assert_held(&rxq->lock);
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  173  
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  174  	/*
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  175  	 * explicitly wake up the NIC if:
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  176  	 * 1. shadow registers aren't enabled
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  177  	 * 2. there is a chance that the NIC is asleep
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  178  	 */
264e744fec0171f drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Johannes Berg     2025-05-08  179  	if (!trans->mac_cfg->base->shadow_reg_enable &&
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  180  	    test_bit(STATUS_TPOWER_PMI, &trans->status)) {
1042db2af183b96 drivers/net/wireless/iwlwifi/iwl-trans-pcie-rx.c Emmanuel Grumbach 2012-01-03  181  		reg = iwl_read32(trans, CSR_UCODE_DRV_GP1);
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  182  
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  183  		if (reg & CSR_UCODE_DRV_GP1_BIT_MAC_SLEEP) {
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  184  			IWL_DEBUG_INFO(trans, "Rx queue requesting wakeup, GP1 = 0x%x\n",
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  185  				       reg);
1042db2af183b96 drivers/net/wireless/iwlwifi/iwl-trans-pcie-rx.c Emmanuel Grumbach 2012-01-03  186  			iwl_set_bit(trans, CSR_GP_CNTRL,
6dece0e99faa2ae drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Luca Coelho       2019-10-10  187  				    CSR_GP_CNTRL_REG_FLAG_MAC_ACCESS_REQ);
5d63f926d119ff2 drivers/net/wireless/iwlwifi/pcie/rx.c           Johannes Berg     2014-02-27  188  			rxq->need_update = true;
5d63f926d119ff2 drivers/net/wireless/iwlwifi/pcie/rx.c           Johannes Berg     2014-02-27  189  			return;
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  190  		}
ab697a9f1e73ba8 drivers/net/wireless/iwlwifi/iwl-trans-rx-pcie.c Emmanuel Grumbach 2011-07-11  191  	}
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  192  
5045388ceec1997 drivers/net/wireless/iwlwifi/pcie/rx.c           Eliad Peller      2014-02-05  193  	rxq->write_actual = round_down(rxq->write, 8);
c96a36491003d7a drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Johannes Berg     2025-05-08  194  	if (!trans->mac_cfg->mq_rx_supported)
fba58d376910638 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Matti Gottlieb    2022-02-04  195  		iwl_write32(trans, FH_RSCSR_CHNL0_WPTR, rxq->write_actual);
c96a36491003d7a drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Johannes Berg     2025-05-08  196  	else if (trans->mac_cfg->device_family >= IWL_DEVICE_FAMILY_BZ)
fba58d376910638 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Matti Gottlieb    2022-02-04  197  		iwl_write32(trans, HBUS_TARG_WRPTR, rxq->write_actual |
fba58d376910638 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Matti Gottlieb    2022-02-04  198  			    HBUS_TARG_WRPTR_RX_Q(rxq->id));
fba58d376910638 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Matti Gottlieb    2022-02-04  199  	else
1554ed20882798b drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Sara Sharon       2016-04-17  200  		iwl_write32(trans, RFH_Q_FRBDCB_WIDX_TRG(rxq->id),
96a6497bc3ed1c1 drivers/net/wireless/intel/iwlwifi/pcie/rx.c     Sara Sharon       2015-12-23  201  			    rxq->write_actual);
5d63f926d119ff2 drivers/net/wireless/iwlwifi/pcie/rx.c           Johannes Berg     2014-02-27  202  }
5d63f926d119ff2 drivers/net/wireless/iwlwifi/pcie/rx.c           Johannes Berg     2014-02-27  203  

:::::: The code at line 172 was first introduced by commit
:::::: 5d63f926d119ff2394514ade4d489566a575f897 iwlwifi: pcie: clarify RX queue need_update handling and locking

:::::: TO: Johannes Berg <johannes.berg@intel.com>
:::::: CC: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
