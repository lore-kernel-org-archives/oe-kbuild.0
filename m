Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779960;
	b=wmFwUW6p5ZU59oMtXiDijClG0FjiVwsVu4GaQ0SCh0LI7alFibiLI8yF9/nburWJEYY7
	 KlHf34tZtYGhTmeNnj3l7GZRFoil0fRzFkJksJ4dkvdAJ4lJ1RA68KZucD++GaDA2HyLt
	 CkXJiu5VqBjzFVYlONMe1zpOkcblDENtgPfetYcozp3QYqB4s6ilmSCUdtLcQfw9QKLIR
	 idyoxB9azOOhWGVIfTGwAXt1qRO8ArJFHcxMUCopgqvs8i4Q/87qFMTGBAwmSGdrUbwZP
	 0HTUxyW2K7Y/FBjl7ZMZ/mTefAwfNrCOdecWj8GSiz8XusEZZKE81YLGoQFURC/lrlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779960;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=q2q1XRQsoUfkftxexIMHAVh7AiQspFjinRvLRPGecvA=;
	b=JkC1ikbjzqPTkAdMS40yvd4jcTZz7QfCnjrhkWipHa0AyPFw8gisxQrsqQKXcVEDRT5M
	 d0L47OLs40OmEv+rIcWnX7/OWN7ymolAGKxqdqSKl4aQHoAsumxAwn8rAA0v2ptP249el
	 DMUxf+E4LbZiHNgzoQRj0zWbljP/uKPYKVFsSzyenI+YCZmMs0DtFqTzb0EHbwEMfASEW
	 VOO9sQ2bmvBtNW6Uy0QKMOPJwQyCwcEJqduk7zz6ukjt6fSCj+xmqtEylbKaxW1vFKF1N
	 wdwXQdWxmQmI1IOw7L/uWe8iIikqv9lCJ5wxGaWizPJDgDWVLhs2q30OaEK+yjZ+MZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=giS9EUnQ;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45EF606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 15:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=giS9EUnQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797779960; x=1829315960;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=tyMVTjO8ddlux18VFH1t62lpRUjYQdNnQqzNI0RmoVU=;
  b=giS9EUnQrBKTo6wSz7msjCKlDp1pbeqU7YfTo0GiOOs92iBY0/5cSoAB
   OasTzkO/FYUr4/ZAWKig8CQyD65tWeYGwHSg4wbK1Z5uWskaxGTUe/wSq
   MdVf/AlbLLephJBGVvuvnLiisnDBXzKazyeNtfQxV8G32B1R7J3Jle9hh
   hHOot6SNmeg1RafHIeQBjxDcL3OlNKXbyDP4BIV9MdeQI1QvAPHBi4uX4
   QuVoLRcvcTZPJ/hmj783aa6+KYumLoF6h4kjcgCHLlqAkE+0oGRgHGNMf
   MTXMhZhqZyKUIqVY64OUSSjKlrjz2DozrY41J0khqhe0uClrhCx4wRXHM
   A==;
X-CSE-ConnectionGUID: ZNq43YdUSQSaMAVUxmNerg==
X-CSE-MsgGUID: TcB1ECfARwaRc8yfHctHrA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="1637813"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="1637813"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 07:19:17 -0800
X-CSE-ConnectionGUID: DBG9DsmuRAKATNCwwWFLCg==
X-CSE-MsgGUID: OC+dppwgQnq3nLTQG5VAzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18687775"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 20 Dec 2026 07:19:16 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfIgr-0000000007d-1PYP;
	Sun, 20 Dec 2026 15:19:13 +0000
Date: Sun, 20 Dec 2026 16:19:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [rdma:wip/leon-for-next 29/41]
 drivers/infiniband/core/cm.c:2255 cm_req_handler() warn: missing unwind goto?
Message-ID: <20261220161553.SycKo0gc-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: Doug Ledford <dledford@redhat.com>
CC: Jason Gunthorpe <jgg+lists@ziepe.ca>
CC: linux-rdma@vger.kernel.org
TO: Stefan Metzmacher <metze@samba.org>
CC: Leon Romanovsky <leon@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git wip/l=
eon-for-next
head:   b5b2dd5ed644b759f39155c67d381f7eec57535b
commit: 6cf3e797b4e69bbf924707763a51a0bb79d393e4 [29/41] RDMA/cm: Report a =
DREQ that can't be sent as IB_CM_DREQ_ERROR
:::::: branch date: 65 minutes ago
:::::: commit date: 5 hours ago
config: s390-randconfig-2200-20261220 (https://download.01.org/0day-ci/arch=
ive/20261220/20261220161553.SycKo0gc-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261220161553.SycKo0gc-lkp@intel.com/

New smatch warnings:
drivers/infiniband/core/cm.c:2255 cm_req_handler() warn: missing unwind got=
o?

Old smatch warnings:
drivers/infiniband/core/cm.c:4682 cm_remove_one() warn: mixing irqsave and =
irq

vim +2255 drivers/infiniband/core/cm.c

3971c9f6dbf26f Sean Hefty                  2007-12-10  2178 =20
a977049dacdef6 Hal Rosenstock              2005-07-27  2179  static int cm_=
req_handler(struct cm_work *work)
a977049dacdef6 Hal Rosenstock              2005-07-27  2180  {
a977049dacdef6 Hal Rosenstock              2005-07-27  2181  	struct cm_id_=
private *cm_id_priv, *listen_cm_id_priv;
a977049dacdef6 Hal Rosenstock              2005-07-27  2182  	struct cm_req=
_msg *req_msg;
d8966fcd4c2570 Dasaratharaman Chandramouli 2017-04-29  2183  	const struct =
ib_global_route *grh;
a8872d53e9b7fc Parav Pandit                2018-06-19  2184  	const struct =
ib_gid_attr *gid_attr;
a977049dacdef6 Hal Rosenstock              2005-07-27  2185  	int ret;
a977049dacdef6 Hal Rosenstock              2005-07-27  2186 =20
a977049dacdef6 Hal Rosenstock              2005-07-27  2187  	req_msg =3D (=
struct cm_req_msg *)work->mad_recv_wc->recv_buf.mad;
a977049dacdef6 Hal Rosenstock              2005-07-27  2188 =20
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2189  	cm_id_priv =
=3D
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2190  		cm_alloc_id_=
priv(work->port->cm_dev->ib_device, NULL, NULL);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2191  	if (IS_ERR(cm=
_id_priv))
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2192  		return PTR_E=
RR(cm_id_priv);
a977049dacdef6 Hal Rosenstock              2005-07-27  2193 =20
91b60a7128d962 Jason Gunthorpe             2020-01-16  2194  	cm_id_priv->i=
d.remote_id =3D
91b60a7128d962 Jason Gunthorpe             2020-01-16  2195  		cpu_to_be32(=
IBA_GET(CM_REQ_LOCAL_COMM_ID, req_msg));
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2196  	cm_id_priv->i=
d.service_id =3D
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2197  		cpu_to_be64(=
IBA_GET(CM_REQ_SERVICE_ID, req_msg));
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2198  	cm_id_priv->t=
id =3D req_msg->hdr.tid;
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2199  	cm_id_priv->t=
imeout_ms =3D cm_convert_to_ms(
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2200  		IBA_GET(CM_R=
EQ_LOCAL_CM_RESPONSE_TIMEOUT, req_msg));
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2201  	cm_id_priv->m=
ax_cm_retries =3D IBA_GET(CM_REQ_MAX_CM_RETRIES, req_msg);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2202  	cm_id_priv->r=
emote_qpn =3D
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2203  		cpu_to_be32(=
IBA_GET(CM_REQ_LOCAL_QPN, req_msg));
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2204  	cm_id_priv->i=
nitiator_depth =3D
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2205  		IBA_GET(CM_R=
EQ_RESPONDER_RESOURCES, req_msg);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2206  	cm_id_priv->r=
esponder_resources =3D
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2207  		IBA_GET(CM_R=
EQ_INITIATOR_DEPTH, req_msg);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2208  	cm_id_priv->p=
ath_mtu =3D IBA_GET(CM_REQ_PATH_PACKET_PAYLOAD_MTU, req_msg);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2209  	cm_id_priv->p=
key =3D cpu_to_be16(IBA_GET(CM_REQ_PARTITION_KEY, req_msg));
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2210  	cm_id_priv->s=
q_psn =3D cpu_to_be32(IBA_GET(CM_REQ_STARTING_PSN, req_msg));
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2211  	cm_id_priv->r=
etry_count =3D IBA_GET(CM_REQ_RETRY_COUNT, req_msg);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2212  	cm_id_priv->r=
nr_retry_count =3D IBA_GET(CM_REQ_RNR_RETRY_COUNT, req_msg);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2213  	cm_id_priv->q=
p_type =3D cm_req_get_qp_type(req_msg);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2214 =20
0c4386ec77cfcd Parav Pandit                2017-11-14  2215  	ret =3D cm_in=
it_av_for_response(work->port, work->mad_recv_wc->wc,
ca222c6b2c48e1 Sean Hefty                  2006-06-17  2216  				      work=
->mad_recv_wc->recv_buf.grh,
a977049dacdef6 Hal Rosenstock              2005-07-27  2217  				      &cm_=
id_priv->av);
0c4386ec77cfcd Parav Pandit                2017-11-14  2218  	if (ret)
0c4386ec77cfcd Parav Pandit                2017-11-14  2219  		goto destroy;
a977049dacdef6 Hal Rosenstock              2005-07-27  2220  	cm_id_priv->t=
imewait_info =3D cm_create_timewait_info(cm_id_priv->
a977049dacdef6 Hal Rosenstock              2005-07-27  2221  							    id.=
local_id);
a977049dacdef6 Hal Rosenstock              2005-07-27  2222  	if (IS_ERR(cm=
_id_priv->timewait_info)) {
a977049dacdef6 Hal Rosenstock              2005-07-27  2223  		ret =3D PTR_=
ERR(cm_id_priv->timewait_info);
340b940ea0ed12 Leon Romanovsky             2020-12-04  2224  		cm_id_priv->=
timewait_info =3D NULL;
76842405fca5f8 Sean Hefty                  2006-08-28  2225  		goto destroy;
a977049dacdef6 Hal Rosenstock              2005-07-27  2226  	}
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2227  	cm_id_priv->t=
imewait_info->work.remote_id =3D cm_id_priv->id.remote_id;
91b60a7128d962 Jason Gunthorpe             2020-01-16  2228  	cm_id_priv->t=
imewait_info->remote_ca_guid =3D
91b60a7128d962 Jason Gunthorpe             2020-01-16  2229  		cpu_to_be64(=
IBA_GET(CM_REQ_LOCAL_CA_GUID, req_msg));
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2230  	cm_id_priv->t=
imewait_info->remote_qpn =3D cm_id_priv->remote_qpn;
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2231 =20
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2232  	/*
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2233  	 * Note that =
the ID pointer is not in the xarray at this point,
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2234  	 * so this se=
t is only visible to the local thread.
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2235  	 */
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2236  	cm_id_priv->i=
d.state =3D IB_CM_REQ_RCVD;
a977049dacdef6 Hal Rosenstock              2005-07-27  2237 =20
a977049dacdef6 Hal Rosenstock              2005-07-27  2238  	listen_cm_id_=
priv =3D cm_match_req(work, cm_id_priv);
a977049dacdef6 Hal Rosenstock              2005-07-27  2239  	if (!listen_c=
m_id_priv) {
75874b3d50717e Chuck Lever                 2020-08-17  2240  		trace_icm_no=
_listener_err(&cm_id_priv->id);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2241  		cm_id_priv->=
id.state =3D IB_CM_IDLE;
a977049dacdef6 Hal Rosenstock              2005-07-27  2242  		ret =3D -EIN=
VAL;
bede86a39d9dc3 Jason Gunthorpe             2020-03-10  2243  		goto destroy;
a977049dacdef6 Hal Rosenstock              2005-07-27  2244  	}
a977049dacdef6 Hal Rosenstock              2005-07-27  2245 =20
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2246  	/*
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2247  	 * Only this =
cm_id can send a REP, see cm_alloc_local_work(), it's
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2248  	 * not visibl=
e to others before cm_finalize_id().
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2249  	 */
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2250  	cm_id_priv->l=
ocal_work =3D cm_alloc_local_work();
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2251  	if (!cm_id_pr=
iv->local_work) {
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2252  		/* -ENOMEM d=
rops the REQ without a REJ, the peer retries it */
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2253  		cm_deref_id(=
listen_cm_id_priv);
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2254  		cm_destroy_i=
d(&cm_id_priv->id, -ENOMEM);
6cf3e797b4e69b Stefan Metzmacher           2026-12-16 @2255  		return -ENOM=
EM;
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2256  	}
6cf3e797b4e69b Stefan Metzmacher           2026-12-16  2257 =20
9fdca4da4d8c83 Dasaratharaman Chandramouli 2017-04-27  2258  	memset(&work-=
>path[0], 0, sizeof(work->path[0]));
5a3dc32372439e Parav Pandit                2017-10-19  2259  	if (cm_req_ha=
s_alt_path(req_msg))
9fdca4da4d8c83 Dasaratharaman Chandramouli 2017-04-27  2260  		memset(&work=
->path[1], 0, sizeof(work->path[1]));
d8966fcd4c2570 Dasaratharaman Chandramouli 2017-04-29  2261  	grh =3D rdma_=
ah_read_grh(&cm_id_priv->av.ah_attr);
a8872d53e9b7fc Parav Pandit                2018-06-19  2262  	gid_attr =3D =
grh->sgid_attr;
16c72e402867e9 Parav Pandit                2017-11-14  2263 =20
65d4801ae44e84 H=C3=A5kon Bugge                 2021-04-06  2264  	if (cm_i=
d_priv->av.ah_attr.type =3D=3D RDMA_AH_ATTR_TYPE_ROCE) {
dfa834e1d97e24 Dasaratharaman Chandramouli 2017-04-27  2265  		work->path[0=
].rec_type =3D
a8872d53e9b7fc Parav Pandit                2018-06-19  2266  			sa_conv_gid=
_to_pathrec_type(gid_attr->gid_type);
dfa834e1d97e24 Dasaratharaman Chandramouli 2017-04-27  2267  	} else {
65d4801ae44e84 H=C3=A5kon Bugge                 2021-04-06  2268  		cm_proc=
ess_routed_req(req_msg, work->mad_recv_wc->wc);
4ca662a30a3c9c Jason Gunthorpe             2020-01-16  2269  		cm_path_set_=
rec_type(
4ca662a30a3c9c Jason Gunthorpe             2020-01-16  2270  			work->port-=
>cm_dev->ib_device, work->port->port_num,
6b3c0e6e6d5abf Dasaratharaman Chandramouli 2017-06-08  2271  			&work->path=
[0],
4ca662a30a3c9c Jason Gunthorpe             2020-01-16  2272  			IBA_GET_MEM=
_PTR(CM_REQ_PRIMARY_LOCAL_PORT_GID,
4ca662a30a3c9c Jason Gunthorpe             2020-01-16  2273  					req_msg));
200298326b276d Matan Barak                 2015-12-23  2274  	}
6b3c0e6e6d5abf Dasaratharaman Chandramouli 2017-06-08  2275  	if (cm_req_ha=
s_alt_path(req_msg))
9fdca4da4d8c83 Dasaratharaman Chandramouli 2017-04-27  2276  		work->path[1=
].rec_type =3D work->path[0].rec_type;
9fdca4da4d8c83 Dasaratharaman Chandramouli 2017-04-27  2277  	cm_format_pat=
hs_from_req(req_msg, &work->path[0],
b7d95040c13f61 Mark Zhang                  2022-09-08  2278  				 &work->pa=
th[1], work->mad_recv_wc->wc);
9fdca4da4d8c83 Dasaratharaman Chandramouli 2017-04-27  2279  	if (cm_id_pri=
v->av.ah_attr.type =3D=3D RDMA_AH_ATTR_TYPE_ROCE)
9fdca4da4d8c83 Dasaratharaman Chandramouli 2017-04-27  2280  		sa_path_set_=
dmac(&work->path[0],
9fdca4da4d8c83 Dasaratharaman Chandramouli 2017-04-27  2281  				 cm_id_pri=
v->av.ah_attr.roce.dmac);
9fdca4da4d8c83 Dasaratharaman Chandramouli 2017-04-27  2282  	work->path[0]=
.hop_limit =3D grh->hop_limit;
76039ac9095f5e Mark Zhang                  2021-06-02  2283 =20
9b2207bc5cdb95 Jason Gunthorpe             2026-06-02  2284  	/*
9b2207bc5cdb95 Jason Gunthorpe             2026-06-02  2285  	 * cm_init_av=
_by_path() will internally pair with the above
9b2207bc5cdb95 Jason Gunthorpe             2026-06-02  2286  	 * cm_init_av=
_for_response() if it succeeds.
9b2207bc5cdb95 Jason Gunthorpe             2026-06-02  2287  	 */
3595c398f6dbab Mark Zhang                  2021-06-02  2288  	ret =3D cm_in=
it_av_by_path(&work->path[0], gid_attr, &cm_id_priv->av);
76842405fca5f8 Sean Hefty                  2006-08-28  2289  	if (ret) {
16c72e402867e9 Parav Pandit                2017-11-14  2290  		int err;
16c72e402867e9 Parav Pandit                2017-11-14  2291 =20
1dfce294577120 Parav Pandit                2018-06-05  2292  		err =3D rdma=
_query_gid(work->port->cm_dev->ib_device,
cb57bb849effca Matan Barak                 2015-12-23  2293  				     work-=
>port->port_num, 0,
1dfce294577120 Parav Pandit                2018-06-05  2294  				     &work=
->path[0].sgid);
16c72e402867e9 Parav Pandit                2017-11-14  2295  		if (err)
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2296  			ib_send_cm_=
rej(&cm_id_priv->id, IB_CM_REJ_INVALID_GID,
16c72e402867e9 Parav Pandit                2017-11-14  2297  				       NUL=
L, 0, NULL, 0);
16c72e402867e9 Parav Pandit                2017-11-14  2298  		else
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2299  			ib_send_cm_=
rej(&cm_id_priv->id, IB_CM_REJ_INVALID_GID,
16c72e402867e9 Parav Pandit                2017-11-14  2300  				       &wo=
rk->path[0].sgid,
16c72e402867e9 Parav Pandit                2017-11-14  2301  				       siz=
eof(work->path[0].sgid),
76842405fca5f8 Sean Hefty                  2006-08-28  2302  				       NUL=
L, 0);
76842405fca5f8 Sean Hefty                  2006-08-28  2303  		goto rejecte=
d;
76842405fca5f8 Sean Hefty                  2006-08-28  2304  	}
eb8336dbe373ed Mark Zhang                  2022-09-08  2305  	if (cm_id_pri=
v->av.ah_attr.type =3D=3D RDMA_AH_ATTR_TYPE_IB)
eb8336dbe373ed Mark Zhang                  2022-09-08  2306  		cm_id_priv->=
av.dlid_datapath =3D
eb8336dbe373ed Mark Zhang                  2022-09-08  2307  			IBA_GET(CM_=
REQ_PRIMARY_LOCAL_PORT_LID, req_msg);
eb8336dbe373ed Mark Zhang                  2022-09-08  2308 =20
6b3c0e6e6d5abf Dasaratharaman Chandramouli 2017-06-08  2309  	if (cm_req_ha=
s_alt_path(req_msg)) {
398391071f2576 Parav Pandit                2018-06-19  2310  		ret =3D cm_i=
nit_av_by_path(&work->path[1], NULL,
3595c398f6dbab Mark Zhang                  2021-06-02  2311  					 &cm_id_p=
riv->alt_av);
76842405fca5f8 Sean Hefty                  2006-08-28  2312  		if (ret) {
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2313  			ib_send_cm_=
rej(&cm_id_priv->id,
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2314  				       IB_=
CM_REJ_INVALID_ALT_GID,
76842405fca5f8 Sean Hefty                  2006-08-28  2315  				       &wo=
rk->path[0].sgid,
16c72e402867e9 Parav Pandit                2017-11-14  2316  				       siz=
eof(work->path[0].sgid), NULL, 0);
76842405fca5f8 Sean Hefty                  2006-08-28  2317  			goto reject=
ed;
76842405fca5f8 Sean Hefty                  2006-08-28  2318  		}
a977049dacdef6 Hal Rosenstock              2005-07-27  2319  	}
a977049dacdef6 Hal Rosenstock              2005-07-27  2320 =20
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2321  	cm_id_priv->i=
d.cm_handler =3D listen_cm_id_priv->id.cm_handler;
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2322  	cm_id_priv->i=
d.context =3D listen_cm_id_priv->id.context;
a977049dacdef6 Hal Rosenstock              2005-07-27  2323  	cm_format_req=
_event(work, cm_id_priv, &listen_cm_id_priv->id);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2324 =20
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2325  	/* Now MAD ha=
ndlers can see the new ID */
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2326  	spin_lock_irq=
(&cm_id_priv->lock);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2327  	cm_finalize_i=
d(cm_id_priv);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2328 =20
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2329  	/* Refcount b=
elongs to the event, pairs with cm_process_work() */
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2330  	refcount_inc(=
&cm_id_priv->refcount);
e83f195aa45c1f Jason Gunthorpe             2020-05-06  2331  	cm_queue_work=
_unlock(cm_id_priv, work);
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2332  	/*
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2333  	 * Since this=
 ID was just created and was not made visible to other MAD
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2334  	 * handlers u=
ntil the cm_finalize_id() above we know that the
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2335  	 * cm_process=
_work() will deliver the event and the listen_cm_id
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2336  	 * embedded i=
n the event can be derefed here.
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2337  	 */
a977049dacdef6 Hal Rosenstock              2005-07-27  2338  	cm_deref_id(l=
isten_cm_id_priv);
a977049dacdef6 Hal Rosenstock              2005-07-27  2339  	return 0;
a977049dacdef6 Hal Rosenstock              2005-07-27  2340 =20
76842405fca5f8 Sean Hefty                  2006-08-28  2341  rejected:
a977049dacdef6 Hal Rosenstock              2005-07-27  2342  	cm_deref_id(l=
isten_cm_id_priv);
76842405fca5f8 Sean Hefty                  2006-08-28  2343  destroy:
c206f8bad15d30 Jason Gunthorpe             2020-03-10  2344  	ib_destroy_cm=
_id(&cm_id_priv->id);
a977049dacdef6 Hal Rosenstock              2005-07-27  2345  	return ret;
a977049dacdef6 Hal Rosenstock              2005-07-27  2346  }
a977049dacdef6 Hal Rosenstock              2005-07-27  2347 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
