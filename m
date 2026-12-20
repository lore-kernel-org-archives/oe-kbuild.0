Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742557;
	b=DQ8ZIm9d/UMhXklAizH/v2UQsCNtp6x+IRcXFk65O8xTm57iBZ2c3hoYscZxQqaDV1gv
	 v6ialRB2p7tla1/+A2cEmtsq8+OmOLTVLACi+ujbR8LaiMXnt8spmmackdCKdQEitstpL
	 4CXUSOUWLq+c7rDKMiQGLIYZF5sFE0nKL2/A+HdlCs9Pa+uMDccjfLk+z+xhxKdKIkFZn
	 VdX49XGyCSgE3ZjhM1E+UbcLTx2ibNq6t0kq+x6fCLhSQC9C8IJM7boae8qUkYk8TrJls
	 e1wvfbtgIjF5NrDQ26lYpnIEYYvt+/brbuqYIERBRKJmUqpeAzeEMRp0SF7QowoCA/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742557;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=zdYCNHffCdaXkecVnlCjfhoiJyv0idFZNGTmSyEBGxQ=;
	b=lv7merCi+A2a69TSu519X7cAUpA4BBZjtlwWFzZ5rZpWjL+ivVwSUjpDdxmrsJsGgEyw
	 b1tQcJfIqgVhn+8Yu9woI+PeopIxhdMDqsJsZvwDHmMS810Cebl/WddRr1agQy7+3tR16
	 dSWGai1osvmZN/31vu3nx0KPRd9FTMGpH2gap0UlNdXqOHb2y/EcpYdCOUVewSUCGyFDt
	 LCyFGolZJNFYuqEn17qJAU52JkzaPpaM5pFWtBVbxvB8FzWZCttSLCAp3AtHGc3+F4q3U
	 cXqaauSvpjDQFYTGsXWI1hZVICHli9Cgv65OS21TdXpG8wz+NYgdJHAFIjtuYI0mtaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UvT31lLQ;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12914606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 04:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12914606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UvT31lLQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797742555; x=1829278555;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=zdYCNHffCdaXkecVnlCjfhoiJyv0idFZNGTmSyEBGxQ=;
  b=UvT31lLQdCVtNrHBUx4VJe+ixLZBOGwPi7khT3AfGd5vmzUdj6Pi0+CT
   ZFNAbRL7kZB1mipvklXYpdegoYto6o/N0mponyUgM4jDd64TGf8SFeWL0
   7cu2x9UNtZ2CipkaW0keSBYw6EDCluXcj2RABpO33Kpi2oFfCJbsaxX02
   /ZhK5FR03SZwxUOQq8iIk/2o74xyHrPTmcvoc5UIaI7xRNETMiRWjHOk8
   h7mgbByx6EXtdafjRFntNTL3/iZgETVvvyhGZeDjZVmT9veolMci07jsy
   wTTPVXZ9gnh3CvK2tIr3N2HPob8mIWaGpipxd0XfxlC4AgdPVOOX8n9K0
   g==;
X-CSE-ConnectionGUID: u1NpQTCBThyWuSVM31GnHQ==
X-CSE-MsgGUID: jJezVPjBT32ZY9rh9tKP1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6863986"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6863986"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 20:55:55 -0800
X-CSE-ConnectionGUID: X2QCLd2wSVyFWP61Go3itg==
X-CSE-MsgGUID: TUQGRd9bQgiC5XY4svsgkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18283457"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 19 Dec 2026 20:55:54 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf8xa-000000005DZ-45f0;
	Sun, 20 Dec 2026 04:55:50 +0000
Date: Sun, 20 Dec 2026 05:55:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v9 04/24] smb: client: let in-flight requests hold a
 TCP_Server_Info reference
Message-ID: <20261220054944.dT0evB8w-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <4e7be9751045aaee23a21accb580ac37cd5ae812.1797453367.git.metze@samba.org>
References: <4e7be9751045aaee23a21accb580ac37cd5ae812.1797453367.git.metze@samba.org>
TO: Stefan Metzmacher <metze@samba.org>
TO: linux-cifs@vger.kernel.org
TO: samba-technical@lists.samba.org
CC: metze@samba.org
CC: stable@vger.kernel.org
CC: Eduard Zateev <hackerowskiy@gmail.com>
CC: Paulo Alcantara <pc@manguebit.org>
CC: Namjae Jeon <linkinjeon@kernel.org>
CC: Ronnie Sahlberg <ronniesahlberg@gmail.com>
CC: Shyam Prasad N <sprasad@microsoft.com>
CC: Tom Talpey <tom@talpey.com>
CC: Bharath SM <bharathsm@microsoft.com>
CC: linux-kernel@vger.kernel.org

Hi Stefan,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 0d62f9f0148dc449ca1ef41cfd48d47f7329f6c8]

url:    https://github.com/intel-lab-lkp/linux/commits/Stefan-Metzmacher/smb-client-don-t-add-a-decrypted-mid-back-to-an-exiting-server/20261216-213932
base:   0d62f9f0148dc449ca1ef41cfd48d47f7329f6c8
patch link:    https://lore.kernel.org/r/4e7be9751045aaee23a21accb580ac37cd5ae812.1797453367.git.metze%40samba.org
patch subject: [PATCH v9 04/24] smb: client: let in-flight requests hold a TCP_Server_Info reference
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: i386-randconfig-2200-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220054944.dT0evB8w-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261220054944.dT0evB8w-lkp@intel.com/

smatch warnings:
fs/smb/client/transport.c:1199 __compound_send_recv() error: we previously assumed 'resp_iov' could be null (see line 1175)

vim +/resp_iov +1199 fs/smb/client/transport.c

5f68ea4aa98bcdd fs/cifs/transport.c       Aurelien Aptel     2020-04-22   941  
47aa74fed6b381e fs/smb/client/transport.c Stefan Metzmacher  2026-12-16   942  static int
47aa74fed6b381e fs/smb/client/transport.c Stefan Metzmacher  2026-12-16   943  __compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
352d96f3acc6e02 fs/cifs/transport.c       Aurelien Aptel     2020-05-31   944  		     struct TCP_Server_Info *server,
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01   945  		     const int flags, const int num_rqst, struct smb_rqst *rqst,
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01   946  		     int *resp_buf_type, struct kvec *resp_iov)
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02   947  {
480b1cb9dad894f fs/cifs/transport.c       Ronnie Sahlberg    2019-03-08   948  	int i, j, optype, rc = 0;
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16   949  	int num_processed = 0;
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05   950  	struct mid_q_entry *mid[MAX_COMPOUND];
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22   951  	bool cancelled_mid[MAX_COMPOUND] = {false};
34f4deb7c56c6fd fs/cifs/transport.c       Pavel Shilovsky    2019-01-16   952  	struct cifs_credits credits[MAX_COMPOUND] = {
34f4deb7c56c6fd fs/cifs/transport.c       Pavel Shilovsky    2019-01-16   953  		{ .value = 0, .instance = 0 }
34f4deb7c56c6fd fs/cifs/transport.c       Pavel Shilovsky    2019-01-16   954  	};
34f4deb7c56c6fd fs/cifs/transport.c       Pavel Shilovsky    2019-01-16   955  	unsigned int instance;
738f9de5cdb9175 fs/cifs/transport.c       Pavel Shilovsky    2016-11-23   956  	char *buf;
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02   957  
a891f0f895f4a76 fs/cifs/transport.c       Pavel Shilovsky    2012-05-23   958  	optype = flags & CIFS_OP_MASK;
133672efbc1085f fs/cifs/transport.c       Steve French       2007-11-13   959  
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01   960  	for (i = 0; i < num_rqst; i++)
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01   961  		resp_buf_type[i] = CIFS_NO_BUFFER;  /* no response buf yet */
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02   962  
352d96f3acc6e02 fs/cifs/transport.c       Aurelien Aptel     2020-05-31   963  	if (!ses || !ses->server || !server) {
f96637be081141d fs/cifs/transport.c       Joe Perches        2013-05-04   964  		cifs_dbg(VFS, "Null session\n");
f80ac7eda1cf520 fs/smb/client/transport.c David Howells      2025-10-24   965  		return smb_EIO(smb_eio_trace_null_pointers);
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02   966  	}
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02   967  
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27   968  	spin_lock(&server->srv_lock);
080dc5e5656c1cc fs/cifs/transport.c       Shyam Prasad N     2021-07-19   969  	if (server->tcpStatus == CifsExiting) {
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27   970  		spin_unlock(&server->srv_lock);
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02   971  		return -ENOENT;
080dc5e5656c1cc fs/cifs/transport.c       Shyam Prasad N     2021-07-19   972  	}
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27   973  	spin_unlock(&server->srv_lock);
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02   974  
7091bcaba9f34c8 fs/cifs/transport.c       Pavel Shilovsky    2019-01-30   975  	/*
257b78099be0157 fs/cifs/transport.c       Ronnie Sahlberg    2019-03-11   976  	 * Wait for all the requests to become available.
7091bcaba9f34c8 fs/cifs/transport.c       Pavel Shilovsky    2019-01-30   977  	 * This approach still leaves the possibility to be stuck waiting for
7091bcaba9f34c8 fs/cifs/transport.c       Pavel Shilovsky    2019-01-30   978  	 * credits if the server doesn't grant credits to the outstanding
257b78099be0157 fs/cifs/transport.c       Ronnie Sahlberg    2019-03-11   979  	 * requests and if the client is completely idle, not generating any
257b78099be0157 fs/cifs/transport.c       Ronnie Sahlberg    2019-03-11   980  	 * other requests.
257b78099be0157 fs/cifs/transport.c       Ronnie Sahlberg    2019-03-11   981  	 * This can be handled by the eventual session reconnect.
792af7b05b8a78d fs/cifs/transport.c       Pavel Shilovsky    2012-03-23   982  	 */
3190b59a050ecdb fs/cifs/transport.c       Aurelien Aptel     2019-06-24   983  	rc = wait_for_compound_request(server, num_rqst, flags,
257b78099be0157 fs/cifs/transport.c       Ronnie Sahlberg    2019-03-11   984  				       &instance);
257b78099be0157 fs/cifs/transport.c       Ronnie Sahlberg    2019-03-11   985  	if (rc)
257b78099be0157 fs/cifs/transport.c       Ronnie Sahlberg    2019-03-11   986  		return rc;
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15   987  
257b78099be0157 fs/cifs/transport.c       Ronnie Sahlberg    2019-03-11   988  	for (i = 0; i < num_rqst; i++) {
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15   989  		credits[i].value = 1;
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15   990  		credits[i].instance = instance;
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22   991  	}
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02   992  
792af7b05b8a78d fs/cifs/transport.c       Pavel Shilovsky    2012-03-23   993  	/*
792af7b05b8a78d fs/cifs/transport.c       Pavel Shilovsky    2012-03-23   994  	 * Make sure that we sign in the same order that we send on this socket
792af7b05b8a78d fs/cifs/transport.c       Pavel Shilovsky    2012-03-23   995  	 * and avoid races inside tcp sendmsg code that could cause corruption
792af7b05b8a78d fs/cifs/transport.c       Pavel Shilovsky    2012-03-23   996  	 * of smb data.
792af7b05b8a78d fs/cifs/transport.c       Pavel Shilovsky    2012-03-23   997  	 */
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02   998  
cc391b694ff085f fs/cifs/transport.c       Vincent Whitchurch 2022-06-01   999  	cifs_server_lock(server);
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02  1000  
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15  1001  	/*
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15  1002  	 * All the parts of the compound chain belong obtained credits from the
257b78099be0157 fs/cifs/transport.c       Ronnie Sahlberg    2019-03-11  1003  	 * same session. We can not use credits obtained from the previous
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15  1004  	 * session to send this request. Check if there were reconnects after
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15  1005  	 * we obtained credits and return -EAGAIN in such cases to let callers
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15  1006  	 * handle it.
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15  1007  	 */
3190b59a050ecdb fs/cifs/transport.c       Aurelien Aptel     2019-06-24  1008  	if (instance != server->reconnect_instance) {
cc391b694ff085f fs/cifs/transport.c       Vincent Whitchurch 2022-06-01  1009  		cifs_server_unlock(server);
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15  1010  		for (j = 0; j < num_rqst; j++)
3190b59a050ecdb fs/cifs/transport.c       Aurelien Aptel     2019-06-24  1011  			add_credits(server, &credits[j], optype);
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15  1012  		return -EAGAIN;
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15  1013  	}
97ea499883cc056 fs/cifs/transport.c       Pavel Shilovsky    2019-01-15  1014  
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1015  	for (i = 0; i < num_rqst; i++) {
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1016  		mid[i] = server->ops->setup_request(ses, server, &rqst[i]);
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1017  		if (IS_ERR(mid[i])) {
3190b59a050ecdb fs/cifs/transport.c       Aurelien Aptel     2019-06-24  1018  			revert_current_mid(server, i);
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1019  			for (j = 0; j < i; j++)
87fba18abbb8433 fs/smb/client/transport.c David Howells      2025-10-03  1020  				delete_mid(server, mid[j]);
cc391b694ff085f fs/cifs/transport.c       Vincent Whitchurch 2022-06-01  1021  			cifs_server_unlock(server);
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22  1022  
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02  1023  			/* Update # of requests on wire to server */
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22  1024  			for (j = 0; j < num_rqst; j++)
3190b59a050ecdb fs/cifs/transport.c       Aurelien Aptel     2019-06-24  1025  				add_credits(server, &credits[j], optype);
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1026  			return PTR_ERR(mid[i]);
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1027  		}
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1028  
28405cb5b2fde27 fs/smb/client/transport.c David Howells      2025-08-05  1029  		mid[i]->sr_flags = flags;
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1030  		mid[i]->mid_state = MID_REQUEST_SUBMITTED;
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1031  		mid[i]->optype = optype;
4e34feb5e96328d fs/cifs/transport.c       Ronnie Sahlberg    2018-08-30  1032  		/*
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1033  		 * Invoke callback for every part of the compound chain
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1034  		 * to calculate credits properly. Wake up this thread only when
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1035  		 * the last element is received.
4e34feb5e96328d fs/cifs/transport.c       Ronnie Sahlberg    2018-08-30  1036  		 */
4e34feb5e96328d fs/cifs/transport.c       Ronnie Sahlberg    2018-08-30  1037  		if (i < num_rqst - 1)
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1038  			mid[i]->callback = cifs_compound_callback;
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1039  		else
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1040  			mid[i]->callback = cifs_compound_last_callback;
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02  1041  	}
3190b59a050ecdb fs/cifs/transport.c       Aurelien Aptel     2019-06-24  1042  	rc = smb_send_rqst(server, num_rqst, rqst, flags);
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1043  
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1044  	for (i = 0; i < num_rqst; i++)
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1045  		cifs_save_when_sent(mid[i]);
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02  1046  
c781af7e0c1fed9 fs/cifs/transport.c       Pavel Shilovsky    2019-03-04  1047  	if (rc < 0) {
3190b59a050ecdb fs/cifs/transport.c       Aurelien Aptel     2019-06-24  1048  		revert_current_mid(server, num_rqst);
3190b59a050ecdb fs/cifs/transport.c       Aurelien Aptel     2019-06-24  1049  		server->sequence_number -= 2;
8f6f8a48399f82f fs/smb/client/transport.c Adarsh Das         2026-09-19  1050  		for (i = 0; i < num_rqst; i++) {
8f6f8a48399f82f fs/smb/client/transport.c Adarsh Das         2026-09-19  1051  			delete_mid(server, mid[i]);
8f6f8a48399f82f fs/smb/client/transport.c Adarsh Das         2026-09-19  1052  			cancelled_mid[i] = true;
8f6f8a48399f82f fs/smb/client/transport.c Adarsh Das         2026-09-19  1053  		}
80f49404968d680 fs/smb/client/transport.c Enzo Matsumiya     2026-10-08  1054  		cond_sock_shutdown(server);
c781af7e0c1fed9 fs/cifs/transport.c       Pavel Shilovsky    2019-03-04  1055  	}
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1056  
cc391b694ff085f fs/cifs/transport.c       Vincent Whitchurch 2022-06-01  1057  	cifs_server_unlock(server);
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02  1058  
d69cb728e70c402 fs/cifs/transport.c       Ronnie Sahlberg    2019-05-01  1059  	/*
d69cb728e70c402 fs/cifs/transport.c       Ronnie Sahlberg    2019-05-01  1060  	 * If sending failed for some reason or it is an oplock break that we
d69cb728e70c402 fs/cifs/transport.c       Ronnie Sahlberg    2019-05-01  1061  	 * will not receive a response to - return credits back
d69cb728e70c402 fs/cifs/transport.c       Ronnie Sahlberg    2019-05-01  1062  	 */
d69cb728e70c402 fs/cifs/transport.c       Ronnie Sahlberg    2019-05-01  1063  	if (rc < 0 || (flags & CIFS_NO_SRV_RSP)) {
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1064  		for (i = 0; i < num_rqst; i++)
3190b59a050ecdb fs/cifs/transport.c       Aurelien Aptel     2019-06-24  1065  			add_credits(server, &credits[i], optype);
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02  1066  		goto out;
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1067  	}
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1068  
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1069  	/*
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1070  	 * At this point the request is passed to the network stack - we assume
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1071  	 * that any credits taken from the server structure on the client have
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1072  	 * been spent and we can't return them back. Once we receive responses
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1073  	 * we will collect credits granted by the server in the mid callbacks
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1074  	 * and add those credits to the server structure.
ee258d79159afed fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1075  	 */
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02  1076  
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1077  	/*
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1078  	 * Compounding is never used during session establish.
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1079  	 */
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27  1080  	spin_lock(&ses->ses_lock);
dd3cd8709ed5f4a fs/cifs/transport.c       Shyam Prasad N     2022-04-07  1081  	if ((ses->ses_status == SES_NEW) || (optype & CIFS_NEG_OP) || (optype & CIFS_SESS_OP)) {
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27  1082  		spin_unlock(&ses->ses_lock);
080dc5e5656c1cc fs/cifs/transport.c       Shyam Prasad N     2021-07-19  1083  
62432a3f514509b fs/smb/client/transport.c David Howells      2025-08-06  1084  		if (WARN_ON_ONCE(num_rqst != 1 || !resp_iov))
62432a3f514509b fs/smb/client/transport.c David Howells      2025-08-06  1085  			return -EINVAL;
62432a3f514509b fs/smb/client/transport.c David Howells      2025-08-06  1086  
cc391b694ff085f fs/cifs/transport.c       Vincent Whitchurch 2022-06-01  1087  		cifs_server_lock(server);
f486ef8e2003f6c fs/cifs/transport.c       Shyam Prasad N     2021-07-19  1088  		smb311_update_preauth_hash(ses, server, rqst[0].rq_iov, rqst[0].rq_nvec);
cc391b694ff085f fs/cifs/transport.c       Vincent Whitchurch 2022-06-01  1089  		cifs_server_unlock(server);
080dc5e5656c1cc fs/cifs/transport.c       Shyam Prasad N     2021-07-19  1090  
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27  1091  		spin_lock(&ses->ses_lock);
05946d4b7a7349a fs/cifs/transport.c       Vincent Whitchurch 2021-03-10  1092  	}
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27  1093  	spin_unlock(&ses->ses_lock);
8bd68c6e47abff3 fs/cifs/transport.c       Aurelien Aptel     2018-02-16  1094  
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1095  	for (i = 0; i < num_rqst; i++) {
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1096  		rc = wait_for_response(server, mid[i]);
8a26f0f781f56d3 fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1097  		if (rc != 0)
8a26f0f781f56d3 fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1098  			break;
8a26f0f781f56d3 fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1099  	}
1be912dde772b77 fs/cifs/transport.c       Jeff Layton        2011-01-28  1100  	if (rc != 0) {
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1101  		/*
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1102  		 * A completed CREATE earlier in the compound chain may have
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1103  		 * opened a remote handle even though a later wait was
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1104  		 * interrupted. Mark it cancelled so __release_mid() invokes
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1105  		 * the existing unmatched-open cleanup.
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1106  		 */
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1107  		cifs_mark_compound_mids_cancelled(mid, i);
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1108  
8a26f0f781f56d3 fs/cifs/transport.c       Pavel Shilovsky    2019-01-03  1109  		for (; i < num_rqst; i++) {
e3d100eae44b42f fs/cifs/transport.c       Paulo Alcantara    2021-03-08  1110  			cifs_server_dbg(FYI, "Cancelling wait for mid %llu cmd: %d\n",
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1111  				 mid[i]->mid, le16_to_cpu(mid[i]->command));
28405cb5b2fde27 fs/smb/client/transport.c David Howells      2025-08-05  1112  			send_cancel(ses, server, &rqst[i], mid[i], xid);
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1113  			spin_lock(&mid[i]->mid_lock);
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1114  			mid[i]->wait_cancelled = true;
222373f8448d5c6 fs/smb/client/transport.c Stefan Metzmacher  2026-12-16  1115  			/*
222373f8448d5c6 fs/smb/client/transport.c Stefan Metzmacher  2026-12-16  1116  			 * Only if the callback didn't run yet: whoever runs
222373f8448d5c6 fs/smb/client/transport.c Stefan Metzmacher  2026-12-16  1117  			 * it, the demultiplex thread, the reconnect, the exit
222373f8448d5c6 fs/smb/client/transport.c Stefan Metzmacher  2026-12-16  1118  			 * or the decrypt offload, clears ->callback under
222373f8448d5c6 fs/smb/client/transport.c Stefan Metzmacher  2026-12-16  1119  			 * mid_lock first, while only the callback itself
222373f8448d5c6 fs/smb/client/transport.c Stefan Metzmacher  2026-12-16  1120  			 * moves the state to MID_RESPONSE_READY.
222373f8448d5c6 fs/smb/client/transport.c Stefan Metzmacher  2026-12-16  1121  			 */
222373f8448d5c6 fs/smb/client/transport.c Stefan Metzmacher  2026-12-16  1122  			if (mid[i]->callback) {
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1123  				mid[i]->callback = cifs_cancelled_callback;
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22  1124  				cancelled_mid[i] = true;
34f4deb7c56c6fd fs/cifs/transport.c       Pavel Shilovsky    2019-01-16  1125  				credits[i].value = 0;
1be912dde772b77 fs/cifs/transport.c       Jeff Layton        2011-01-28  1126  			}
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1127  			spin_unlock(&mid[i]->mid_lock);
1be912dde772b77 fs/cifs/transport.c       Jeff Layton        2011-01-28  1128  		}
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1129  	}
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1130  
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1131  	for (i = 0; i < num_rqst; i++) {
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1132  		if (rc < 0)
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1133  			goto out;
7ee1af765dfa314 fs/cifs/transport.c       Jeremy Allison     2006-08-02  1134  
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1135  		rc = cifs_sync_mid_result(mid[i], server);
053d50344568e5a fs/cifs/transport.c       Jeff Layton        2011-01-11  1136  		if (rc != 0) {
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1137  			/*
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1138  			 * A previous CREATE may have completed before this
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1139  			 * response failed. Mark it cancelled so its remote
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1140  			 * handle is closed when the mid is released.
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1141  			 */
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1142  			cifs_mark_compound_mids_cancelled(mid, i);
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1143  			/* Keep their response buffers for cancelled-mid cleanup. */
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1144  			num_processed = 0;
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22  1145  			/* mark this mid as cancelled to not free it below */
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22  1146  			cancelled_mid[i] = true;
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22  1147  			goto out;
d6e04ae64c6b06e fs/cifs/transport.c       Steve French       2005-06-13  1148  		}
d6e04ae64c6b06e fs/cifs/transport.c       Steve French       2005-06-13  1149  
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1150  		if (!mid[i]->resp_buf ||
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1151  		    mid[i]->mid_state != MID_RESPONSE_READY) {
f80ac7eda1cf520 fs/smb/client/transport.c David Howells      2025-10-24  1152  			rc = smb_EIO1(smb_eio_trace_rx_mid_unready, mid[i]->mid_state);
f96637be081141d fs/cifs/transport.c       Joe Perches        2013-05-04  1153  			cifs_dbg(FYI, "Bad MID state?\n");
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1154  			cifs_mark_compound_mids_cancelled(mid, i);
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1155  			num_processed = 0;
2b2bdfba7a3679f fs/cifs/transport.c       Steve French       2008-12-11  1156  			goto out;
2b2bdfba7a3679f fs/cifs/transport.c       Steve French       2008-12-11  1157  		}
2b2bdfba7a3679f fs/cifs/transport.c       Steve French       2008-12-11  1158  
62432a3f514509b fs/smb/client/transport.c David Howells      2025-08-06  1159  		rc = server->ops->check_receive(mid[i], server,
62432a3f514509b fs/smb/client/transport.c David Howells      2025-08-06  1160  						flags & CIFS_LOG_ERROR);
2a5bd7a2bbb7874 fs/smb/client/transport.c Suyuan Wang        2026-11-16  1161  		if (mid[i]->mid_state != MID_RESPONSE_READY) {
2a5bd7a2bbb7874 fs/smb/client/transport.c Suyuan Wang        2026-11-16  1162  			cifs_mark_compound_mids_cancelled(mid, i);
2a5bd7a2bbb7874 fs/smb/client/transport.c Suyuan Wang        2026-11-16  1163  			num_processed = 0;
2a5bd7a2bbb7874 fs/smb/client/transport.c Suyuan Wang        2026-11-16  1164  			goto out;
2a5bd7a2bbb7874 fs/smb/client/transport.c Suyuan Wang        2026-11-16  1165  		}
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1166  		num_processed = i + 1;
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1167  	}
62432a3f514509b fs/smb/client/transport.c David Howells      2025-08-06  1168  
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1169  out:
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1170  	/*
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1171  	 * Delay moving response buffers out of their mids until response
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1172  	 * synchronization completes. This lets cancelled-mid cleanup inspect
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1173  	 * an earlier CREATE response if a later MID fails.
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1174  	 */
62432a3f514509b fs/smb/client/transport.c David Howells      2025-08-06 @1175  	if (resp_iov) {
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1176  		for (i = 0; i < num_processed; i++) {
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1177  			buf = (char *)mid[i]->resp_buf;
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1178  			resp_iov[i].iov_base = buf;
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1179  			resp_iov[i].iov_len = mid[i]->resp_buf_size;
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1180  
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1181  			if (mid[i]->large_buf)
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1182  				resp_buf_type[i] = CIFS_LARGE_BUFFER;
ec637e3ffb6b978 fs/cifs/transport.c       Steve French       2005-12-12  1183  			else
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1184  				resp_buf_type[i] = CIFS_SMALL_BUFFER;
a891f0f895f4a76 fs/cifs/transport.c       Pavel Shilovsky    2012-05-23  1185  
70f08f914a37a08 fs/cifs/transport.c       Enzo Matsumiya     2022-08-05  1186  			/* mark it so buf will not be freed by delete_mid */
392e1c5dc9cc93a fs/cifs/transport.c       Ronnie Sahlberg    2019-05-06  1187  			if ((flags & CIFS_NO_RSP_BUF) == 0)
83bfbd0bb9025f9 fs/smb/client/transport.c David Howells      2025-09-05  1188  				mid[i]->resp_buf = NULL;
62432a3f514509b fs/smb/client/transport.c David Howells      2025-08-06  1189  		}
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1190  	}
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1191  
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1192  	/*
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1193  	 * Compounding is never used during session establish.
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1194  	 */
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1195  	if (num_processed == num_rqst) {
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27  1196  		spin_lock(&ses->ses_lock);
dd3cd8709ed5f4a fs/cifs/transport.c       Shyam Prasad N     2022-04-07  1197  		if ((ses->ses_status == SES_NEW) || (optype & CIFS_NEG_OP) || (optype & CIFS_SESS_OP)) {
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1198  			struct kvec iov = {
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10 @1199  				.iov_base = resp_iov[0].iov_base,
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1200  				.iov_len = resp_iov[0].iov_len
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1201  			};
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27  1202  			spin_unlock(&ses->ses_lock);
cc391b694ff085f fs/cifs/transport.c       Vincent Whitchurch 2022-06-01  1203  			cifs_server_lock(server);
f486ef8e2003f6c fs/cifs/transport.c       Shyam Prasad N     2021-07-19  1204  			smb311_update_preauth_hash(ses, server, &iov, 1);
cc391b694ff085f fs/cifs/transport.c       Vincent Whitchurch 2022-06-01  1205  			cifs_server_unlock(server);
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27  1206  			spin_lock(&ses->ses_lock);
e0bba0b8548179b fs/cifs/transport.c       Ronnie Sahlberg    2018-08-01  1207  		}
d7d7a66aacd6fd8 fs/cifs/transport.c       Shyam Prasad N     2022-07-27  1208  		spin_unlock(&ses->ses_lock);
6c5c547f037bc18 fs/smb/client/transport.c Zihan Xi           2026-09-16  1209  	}
cb5c2e63948451d fs/cifs/transport.c       Ronnie Sahlberg    2018-10-10  1210  
4e34feb5e96328d fs/cifs/transport.c       Ronnie Sahlberg    2018-08-30  1211  	/*
4e34feb5e96328d fs/cifs/transport.c       Ronnie Sahlberg    2018-08-30  1212  	 * This will dequeue all mids. After this it is important that the
bdcffe4be7cb90c fs/smb/client/transport.c Xiaxi Shen         2024-08-07  1213  	 * demultiplex_thread will not process any of these mids any further.
4e34feb5e96328d fs/cifs/transport.c       Ronnie Sahlberg    2018-08-30  1214  	 * This is prevented above by using a noop callback that will not
4e34feb5e96328d fs/cifs/transport.c       Ronnie Sahlberg    2018-08-30  1215  	 * wake this thread except for the very last PDU.
4e34feb5e96328d fs/cifs/transport.c       Ronnie Sahlberg    2018-08-30  1216  	 */
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22  1217  	for (i = 0; i < num_rqst; i++) {
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22  1218  		if (!cancelled_mid[i])
87fba18abbb8433 fs/smb/client/transport.c David Howells      2025-10-03  1219  			delete_mid(server, mid[i]);
8544f4aa9dd19a0 fs/cifs/transport.c       Pavel Shilovsky    2018-12-22  1220  	}
^1da177e4c3f415 fs/cifs/transport.c       Linus Torvalds     2005-04-16  1221  
d6e04ae64c6b06e fs/cifs/transport.c       Steve French       2005-06-13  1222  	return rc;
d6e04ae64c6b06e fs/cifs/transport.c       Steve French       2005-06-13  1223  }
^1da177e4c3f415 fs/cifs/transport.c       Linus Torvalds     2005-04-16  1224  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
