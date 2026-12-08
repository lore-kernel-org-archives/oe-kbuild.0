Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741303;
	b=y0javsAv47orHNSa2mg/ncy26cHhdSFeDj2U/z8OSF8wJ77pmQdCqBo3D2e+tNspKSuz
	 ydSmVt6Qtk7tpduqouYHjUuEFjrt0nw5iiWC9EcGqADh7wHzrh4novqVnfXxUrqgDMt3j
	 /claQuRh4S9qC4uzgvLYcgNOJXcjPOjQEeNov7BmSbNBIL36nugHjmDUbUT+LimVQNp2A
	 7DTJ0PVH2eiwXfkwk1UDNw5QhMv5iOH7fXP2qopWCy6k7hJtzYCf5fqdEg/mWHwhN9nef
	 TAtNgPx/Lf241U+YDRNtMQ1XLdiIzJgunduy6cWj+Yd8WPtZJUSKEffjrSyIpYHw4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741303;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wgD/WebdwXmp78y1DZ0cdj4hEh0UVVyjWsv8oCFW+nc=;
	b=sga7uECKCE0QjWhfux7GwtvRIxqzmBqag4KZ/li+/0PdpVV1AbuOwneL8Uh39hEpTZUG
	 Se2kjPfQRRFH3bC3GjWrIONwftrpVRU5YrJFi+PdwxBSyBiBnqV+3XAZSrKdN1Ki4I227
	 lxOkiZe2uoJKvaMPQxv+mKQRMUxgXOackHV5hvPO+eAiA7OaPzjBRlciAFO0iyUs5yWZJ
	 mNM7Tja2DSh4ADJdjwywQx7lSLVqNokfcwrP8+cWYhbXE2U3l5uL+pFmpmT6GcnyKFnuf
	 BU3Ng5r/URmOTHE/hsJiPeHar+D9ECgxOkp8wyU0xmTc/RvnK3S0iNCNUOQDvD4Wn4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avuInDV2;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23F6606A32D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 14:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D23F6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avuInDV2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796741303; x=1828277303;
  h=date:from:to:cc:subject:message-id;
  bh=wgD/WebdwXmp78y1DZ0cdj4hEh0UVVyjWsv8oCFW+nc=;
  b=avuInDV2gMUDx7nBrPhggK95WCkeTul6Xa0uzogLZSQdeqd92tV0/GxK
   HYk2tJ3925Vb2R9FUpbf5KVLF1kQUtFEKLdtPLCJ2Swf/dPAaF+tk+wf8
   fEUIz8wOv5hwGl6ScmBUhDS+ny2K2pn3ILmHcw9kGnjthWDQ+3PjIXOUI
   ojBoYYUpkEe16wbpBdCeAZNijwpCAkT7pZSsckwKAz7gFlqPTd2B5WBu/
   O6FtyJTDu1Bnrm4kTFiBx9uMW8bSGho/0kGliiDe0OWzrhJmxCH2ux9xq
   gmJNME0BXV9bI5zpKAUa6jRe4XLB0AxcR5P4lIYZOLZRiXpvZ0t0Va/ix
   A==;
X-CSE-ConnectionGUID: Jg/tLXkaT4aiE0zA5+Qmsg==
X-CSE-MsgGUID: bFwyTotHQvuppzK9FVMmDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5624496"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5624496"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:48:23 -0800
X-CSE-ConnectionGUID: AatLRIjOSGekNQlSl1RqQw==
X-CSE-MsgGUID: jWF3BPj3RGSuH92WxIQDXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15038488"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 08 Dec 2026 06:48:21 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xawUM-00000000063-3sK0;
	Tue, 08 Dec 2026 14:48:18 +0000
Date: Tue, 08 Dec 2026 15:47:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android12-kiwi-5.10 344/344]
 net/bluetooth/smp.c:1634 smp_user_confirm_reply() warn: variable dereferenced
 before check 'conn' (see line 1632)
Message-ID: <20261208154213.mgFgHCRa-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android12-kiwi-5.10
head:   7bff5f224ee5a390a614e2f75ad5e75d582a75ab
commit: e219c3110a160e5801ab1eb276cfed21d686017f [344/344] Bluetooth: SMP: Convert BT_ERR/BT_DBG to bt_dev_err/bt_dev_dbg
:::::: branch date: 16 hours ago
:::::: commit date: 2 years, 11 months ago
config: arm-randconfig-2200-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208154213.mgFgHCRa-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 7.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261208154213.mgFgHCRa-lkp@intel.com/

smatch warnings:
net/bluetooth/smp.c:1634 smp_user_confirm_reply() warn: variable dereferenced before check 'conn' (see line 1632)

vim +/conn +1634 net/bluetooth/smp.c

760b018b6cf08e Johan Hedberg          2014-06-06  1623  
2b64d153a0cc9d Brian Gix              2011-12-21  1624  int smp_user_confirm_reply(struct hci_conn *hcon, u16 mgmt_op, __le32 passkey)
2b64d153a0cc9d Brian Gix              2011-12-21  1625  {
b10e8017bd9d02 Johan Hedberg          2014-06-27  1626  	struct l2cap_conn *conn = hcon->l2cap_data;
5d88cc73dded31 Johan Hedberg          2014-08-08  1627  	struct l2cap_chan *chan;
2b64d153a0cc9d Brian Gix              2011-12-21  1628  	struct smp_chan *smp;
2b64d153a0cc9d Brian Gix              2011-12-21  1629  	u32 value;
fc75cc8684d21d Johan Hedberg          2014-09-05  1630  	int err;
2b64d153a0cc9d Brian Gix              2011-12-21  1631  
e219c3110a160e Luiz Augusto von Dentz 2021-03-15 @1632  	bt_dev_dbg(conn->hcon->hdev, "");
2b64d153a0cc9d Brian Gix              2011-12-21  1633  
fc75cc8684d21d Johan Hedberg          2014-09-05 @1634  	if (!conn)
2b64d153a0cc9d Brian Gix              2011-12-21  1635  		return -ENOTCONN;
2b64d153a0cc9d Brian Gix              2011-12-21  1636  
5d88cc73dded31 Johan Hedberg          2014-08-08  1637  	chan = conn->smp;
5d88cc73dded31 Johan Hedberg          2014-08-08  1638  	if (!chan)
5d88cc73dded31 Johan Hedberg          2014-08-08  1639  		return -ENOTCONN;
5d88cc73dded31 Johan Hedberg          2014-08-08  1640  
fc75cc8684d21d Johan Hedberg          2014-09-05  1641  	l2cap_chan_lock(chan);
fc75cc8684d21d Johan Hedberg          2014-09-05  1642  	if (!chan->data) {
fc75cc8684d21d Johan Hedberg          2014-09-05  1643  		err = -ENOTCONN;
fc75cc8684d21d Johan Hedberg          2014-09-05  1644  		goto unlock;
fc75cc8684d21d Johan Hedberg          2014-09-05  1645  	}
fc75cc8684d21d Johan Hedberg          2014-09-05  1646  
5d88cc73dded31 Johan Hedberg          2014-08-08  1647  	smp = chan->data;
2b64d153a0cc9d Brian Gix              2011-12-21  1648  
760b018b6cf08e Johan Hedberg          2014-06-06  1649  	if (test_bit(SMP_FLAG_SC, &smp->flags)) {
760b018b6cf08e Johan Hedberg          2014-06-06  1650  		err = sc_user_reply(smp, mgmt_op, passkey);
760b018b6cf08e Johan Hedberg          2014-06-06  1651  		goto unlock;
760b018b6cf08e Johan Hedberg          2014-06-06  1652  	}
760b018b6cf08e Johan Hedberg          2014-06-06  1653  
2b64d153a0cc9d Brian Gix              2011-12-21  1654  	switch (mgmt_op) {
2b64d153a0cc9d Brian Gix              2011-12-21  1655  	case MGMT_OP_USER_PASSKEY_REPLY:
2b64d153a0cc9d Brian Gix              2011-12-21  1656  		value = le32_to_cpu(passkey);
943a732ab6440f Johan Hedberg          2014-03-18  1657  		memset(smp->tk, 0, sizeof(smp->tk));
e219c3110a160e Luiz Augusto von Dentz 2021-03-15  1658  		bt_dev_dbg(conn->hcon->hdev, "PassKey: %d", value);
943a732ab6440f Johan Hedberg          2014-03-18  1659  		put_unaligned_le32(value, smp->tk);
19186c7b45c134 Gustavo A. R. Silva    2020-07-08  1660  		fallthrough;
2b64d153a0cc9d Brian Gix              2011-12-21  1661  	case MGMT_OP_USER_CONFIRM_REPLY:
4a74d65868f10d Johan Hedberg          2014-05-20  1662  		set_bit(SMP_FLAG_TK_VALID, &smp->flags);
2b64d153a0cc9d Brian Gix              2011-12-21  1663  		break;
2b64d153a0cc9d Brian Gix              2011-12-21  1664  	case MGMT_OP_USER_PASSKEY_NEG_REPLY:
2b64d153a0cc9d Brian Gix              2011-12-21  1665  	case MGMT_OP_USER_CONFIRM_NEG_REPLY:
84794e119a22f6 Johan Hedberg          2013-11-06  1666  		smp_failure(conn, SMP_PASSKEY_ENTRY_FAILED);
fc75cc8684d21d Johan Hedberg          2014-09-05  1667  		err = 0;
fc75cc8684d21d Johan Hedberg          2014-09-05  1668  		goto unlock;
2b64d153a0cc9d Brian Gix              2011-12-21  1669  	default:
84794e119a22f6 Johan Hedberg          2013-11-06  1670  		smp_failure(conn, SMP_PASSKEY_ENTRY_FAILED);
fc75cc8684d21d Johan Hedberg          2014-09-05  1671  		err = -EOPNOTSUPP;
fc75cc8684d21d Johan Hedberg          2014-09-05  1672  		goto unlock;
2b64d153a0cc9d Brian Gix              2011-12-21  1673  	}
2b64d153a0cc9d Brian Gix              2011-12-21  1674  
fc75cc8684d21d Johan Hedberg          2014-09-05  1675  	err = 0;
fc75cc8684d21d Johan Hedberg          2014-09-05  1676  
2b64d153a0cc9d Brian Gix              2011-12-21  1677  	/* If it is our turn to send Pairing Confirm, do so now */
1cc6114402f864 Johan Hedberg          2014-05-20  1678  	if (test_bit(SMP_FLAG_CFM_PENDING, &smp->flags)) {
1cc6114402f864 Johan Hedberg          2014-05-20  1679  		u8 rsp = smp_confirm(smp);
1cc6114402f864 Johan Hedberg          2014-05-20  1680  		if (rsp)
1cc6114402f864 Johan Hedberg          2014-05-20  1681  			smp_failure(conn, rsp);
1cc6114402f864 Johan Hedberg          2014-05-20  1682  	}
2b64d153a0cc9d Brian Gix              2011-12-21  1683  
fc75cc8684d21d Johan Hedberg          2014-09-05  1684  unlock:
fc75cc8684d21d Johan Hedberg          2014-09-05  1685  	l2cap_chan_unlock(chan);
fc75cc8684d21d Johan Hedberg          2014-09-05  1686  	return err;
2b64d153a0cc9d Brian Gix              2011-12-21  1687  }
2b64d153a0cc9d Brian Gix              2011-12-21  1688  

:::::: The code at line 1634 was first introduced by commit
:::::: fc75cc8684d21d3649b28c4c37d4ce3f000759e4 Bluetooth: Fix locking of the SMP context

:::::: TO: Johan Hedberg <johan.hedberg@intel.com>
:::::: CC: Marcel Holtmann <marcel@holtmann.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
