Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685422;
	b=SJkz/opt9gAXS70QJmvKKM48fJ+IVzJrZ8O2IbkAblIk0Gp1BOp9ZWY9g+iaKtOBojCJ
	 mxZaKGHkIoCQhQ/q/oNzihzxuQN5cXy4VJNfB9raLVY8VnOk+lc+QTQ8ZBkGlpoxtoLx7
	 nQH3nki3EZP7zSF0INE8AOpQg1sTraO1p3cxB7NwtQotA4Py1aWxusgKN5YpKbBZ8e56j
	 awjlcv+G1ujbdB2j1odBiKfrBn0flE133Gqnj8oeN7awpMTQ80FUEeZnJ8ttQ1KwSLb2o
	 KVKTGU9ECDvAkQbS6qG9MHLHgJvpqe7L/sYFwxYyl+bGf+as0CNYjdXDakU7mxwRAkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wk8sbHkWld35nW5Aok6208Z2wKDTw0n2zNfX5ndsaH4=;
	b=P9Aao7/zgmwU3kK2xU4KbeTkzFhETMHor+TA9Zo/M5EnAdvQKtp9cIkjvjEa1BpLMTNn
	 Xgz7b+gcAqjNW8ziyqMIwTe1Im6L18hvXilm03/tZ9MeWSs43ojRVoopzLlgp1WirHJx+
	 Y9GLZicmlCjfuBc22YBzkDMWaZIjA4GSsiM+YRIl3XIZAur5oyEAgB/m/rGQIkpvbKxMl
	 AFsztYGsQ02o/o6bVGy/Dks1f7BjlvDBd5FsroRPTgvVTjwe0hPSVrRoqfi/xaUcFaC/v
	 sYy9XtsqeKXU5q9+vysxcPQJIaKA3G07bZznOmGR8Tpi5rFG+QVWO2mPsK3s5TWuPpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G7kYYSn6;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA695606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 23:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA695606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G7kYYSn6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796685421; x=1828221421;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Wk8sbHkWld35nW5Aok6208Z2wKDTw0n2zNfX5ndsaH4=;
  b=G7kYYSn6sHMLdKzLEAfKr7T/BqM80xRa9Hnenb5ONvk9iZoWLPfhucmb
   cwmROQmQKyCJUHJ0zsOwxyqmztXVgLz+Z83NGogmZ0HoKSzQJGpLbpXu3
   h4fOgiNO7jTVXYIEQBCmiSHdSVdI+X+ANPM/cOzrIYwHK3+pkXvdUm7QQ
   A/hloymN4Bby0vNZnndilTkNRb1oHZTWw+4k9lpthPM+9KdCLn7WiM6WS
   3nxv+wBu7/YThV65ljx2JtSNGfD8lyZgErhKfO/pjOi08nrQclPWAvJwE
   6EDQ6vOroAzH6haOPCQGjnByC+wRl8RP6pxi/J6KBB64JWd+TszmOyuAx
   g==;
X-CSE-ConnectionGUID: iB4fXokhTOe/yPWyrOpXoQ==
X-CSE-MsgGUID: 1x0Mfc6USh+usdPoeMlgbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5525471"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5525471"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:17:00 -0800
X-CSE-ConnectionGUID: kTrC9eAjTRG4vR1E/b//pA==
X-CSE-MsgGUID: QOfoL35mQY2uvU/4dG0t9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14628511"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 07 Dec 2026 15:16:59 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xahx2-000000005fy-3oDt;
	Mon, 07 Dec 2026 23:16:56 +0000
Date: Tue, 08 Dec 2026 00:16:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [axboe:for-next 3981/3997]
 drivers/block/drbd/drbd_transport_tcp.c:1400 dtt_connect() error: we
 previously assumed 'dsocket' could be null (see line 1284)
Message-ID: <20261208000715.lktlAQLc-lkp@intel.com>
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
TO: "Christoph B=C3=B6hmwalder" <christoph.boehmwalder@linbit.com>
CC: Jens Axboe <axboe@kernel.dk>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git for=
-next
head:   ed3cc66a238644041ecf34699ea11ec9aa27a42b
commit: 0f9f9b83b2f99c9db645485f40ea0a56301a379a [3981/3997] drbd: remove B=
ROKEN for DRBD
:::::: branch date: 52 minutes ago
:::::: commit date: 6 hours ago
config: arc-randconfig-2200-20261207 (https://download.01.org/0day-ci/archi=
ve/20261208/20261208000715.lktlAQLc-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261208000715.lktlAQLc-lkp@intel.com/

smatch warnings:
drivers/block/drbd/drbd_transport_tcp.c:1400 dtt_connect() error: we previo=
usly assumed 'dsocket' could be null (see line 1284)
drivers/block/drbd/drbd_transport_tcp.c:1402 dtt_connect() error: we previo=
usly assumed 'csocket' could be null (see line 1284)

vim +/dsocket +1400 drivers/block/drbd/drbd_transport_tcp.c

bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1228 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1229  static int dtt_c=
onnect(struct drbd_transport *transport)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1230  {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1231  	struct drbd_tcp=
_transport *tcp_transport =3D
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1232  		container_of(t=
ransport, struct drbd_tcp_transport, transport);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1233  	struct dtt_path=
 *connect_to_path, *first_path =3D NULL;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1234  	struct socket *=
dsocket, *csocket;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1235  	struct drbd_net=
_conf *nc;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1236  	bool tls, dsock=
et_is_server =3D false, csocket_is_server =3D false;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1237  	char peername[6=
4];
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1238  	key_serial_t tl=
s_keyring, tls_privkey, tls_certificate;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1239  	int timeout, er=
r;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1240  	bool ok, nowait=
 =3D false;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1241  	struct tls_hand=
shake_wait csocket_tls_wait =3D { .status =3D 0 };
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1242  	struct tls_hand=
shake_wait dsocket_tls_wait =3D { .status =3D 0 };
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1243 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1244  	dsocket =3D NUL=
L;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1245  	csocket =3D NUL=
L;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1246 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1247  	connect_to_path=
 =3D dtt_next_path(NULL, transport);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1248  	if (!connect_to=
_path) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1249  		err =3D -EDEST=
ADDRREQ;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1250  		goto out;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1251  	}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1252 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1253  	do {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1254  		struct socket =
*s =3D NULL;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1255 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1256  		/* The peer ma=
y already use these as its data and control socket */
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1257  		if (!nowait &&=
 dtt_connect_pending(transport)) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1258  			nowait =3D tr=
ue;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1259  			goto retry;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1260  		}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1261  		nowait =3D fal=
se;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1262 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1263  		err =3D dtt_tr=
y_connect(connect_to_path, &s);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1264  		if (err < 0 &&=
 err !=3D -EAGAIN)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1265  			goto out_rele=
ase_sockets;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1266 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1267  		if (s) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1268  			bool use_for_=
data;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1269 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1270  			if (first_pat=
h) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1271  				if (first_pa=
th !=3D connect_to_path) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1272  					tr_info(tra=
nsport, "initial paths crossed A - fail over\n");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1273  					dtt_socket_=
free(&dsocket);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1274  					dtt_socket_=
free(&csocket);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1275  				}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1276 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1277  				kref_put(&fi=
rst_path->path.kref, drbd_destroy_path);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1278  				first_path =
=3D NULL;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1279  			}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1280 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1281  			kref_get(&con=
nect_to_path->path.kref);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1282  			first_path =
=3D connect_to_path;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1283 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07 @1284  			if (!dsocket =
&& !csocket) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1285  				use_for_data=
 =3D dtt_path_cmp_addr(first_path);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1286  			} else if (!d=
socket) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1287  				use_for_data=
 =3D true;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1288  			} else {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1289  				if (csocket)=
 {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1290  					tr_err(tran=
sport, "Logic error in conn_connect()\n");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1291  					goto out_ea=
gain;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1292  				}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1293  				use_for_data=
 =3D false;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1294  			}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1295 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1296  			if (!use_for_=
data)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1297  				clear_bit(RE=
SOLVE_CONFLICTS, &transport->flags);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1298 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1299  			err =3D dtt_s=
end_first_packet(tcp_transport,
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1300  						    s,
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1301  						    use_fo=
r_data ? P_INITIAL_DATA : P_INITIAL_META);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1302 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1303  			if (err < 0) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1304  				tr_warn(tran=
sport, "Error sending initial packet: %d\n", err);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1305  				dtt_socket_f=
ree(&s);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1306  			} else if (us=
e_for_data) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1307  				dsocket =3D =
s;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1308  				dsocket_is_s=
erver =3D false;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1309  				dtt_dbg_sock=
et(transport, s, "data socket, client");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1310  			} else {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1311  				csocket =3D =
s;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1312  				csocket_is_s=
erver =3D false;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1313  				dtt_dbg_sock=
et(transport, s, "control socket, client");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1314  			}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1315  		} else if (!fi=
rst_path) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1316  			connect_to_pa=
th =3D dtt_next_path(connect_to_path, transport);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1317 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1318  			/*
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1319  			 * The final =
path should not be removed while
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1320  			 * connecting=
, but handle the case for robustness.
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1321  			 */
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1322  			err =3D -EDES=
TADDRREQ;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1323  			if (!connect_=
to_path)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1324  				goto out_rel=
ease_sockets;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1325  		}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1326 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1327  		if (dtt_connec=
tion_established(transport, &dsocket, &csocket, &first_path))
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1328  			break;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1329 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1330  retry:
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1331  		s =3D NULL;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1332  		err =3D dtt_ac=
cept_connection(transport, &s, &connect_to_path, nowait);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1333  		if (s)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1334  			nowait =3D fa=
lse;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1335  		if (err < 0 &&=
 err !=3D -EAGAIN)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1336  			goto out_rele=
ase_sockets;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1337 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1338  		if (s) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1339  			int fp =3D dt=
t_receive_first_packet(tcp_transport, s);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1340 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1341  			dtt_dbg_socke=
t(transport, s, fp =3D=3D P_INITIAL_DATA ? "data socket, server" :
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1342  				       fp =
=3D=3D P_INITIAL_META ? "control socket, server" :
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1343  				       "acce=
pted socket without initial packet");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1344 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1345  			if (first_pat=
h) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1346  				if (first_pa=
th !=3D connect_to_path) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1347  					tr_info(tra=
nsport, "initial paths crossed P - fail over\n");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1348  					dtt_socket_=
free(&dsocket);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1349  					dtt_socket_=
free(&csocket);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1350  				}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1351 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1352  				kref_put(&fi=
rst_path->path.kref, drbd_destroy_path);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1353  				first_path =
=3D NULL;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1354  			}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1355 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1356  			kref_get(&con=
nect_to_path->path.kref);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1357  			first_path =
=3D connect_to_path;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1358 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1359  			dtt_socket_ok=
_or_free(transport, &dsocket, "drop data socket");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1360  			dtt_socket_ok=
_or_free(transport, &csocket, "drop control socket");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1361  			switch (fp) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1362  			case P_INITIA=
L_DATA:
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1363  				if (dsocket)=
 {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1364  					tr_warn(tra=
nsport, "initial packet S crossed\n");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1365  					dtt_socket_=
free(&dsocket);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1366  					dsocket =3D =
s;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1367  					dsocket_is_=
server =3D true;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1368  					goto random=
ize;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1369  				}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1370  				dsocket =3D =
s;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1371  				dsocket_is_s=
erver =3D true;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1372  				break;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1373  			case P_INITIA=
L_META:
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1374  				set_bit(RESO=
LVE_CONFLICTS, &transport->flags);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1375  				if (csocket)=
 {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1376  					tr_warn(tra=
nsport, "initial packet M crossed\n");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1377  					dtt_socket_=
free(&csocket);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1378  					csocket =3D =
s;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1379  					csocket_is_=
server =3D true;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1380  					goto random=
ize;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1381  				}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1382  				csocket =3D =
s;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1383  				csocket_is_s=
erver =3D true;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1384  				break;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1385  			default:
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1386  				tr_warn(tran=
sport, "Error receiving initial packet: %d\n", fp);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1387  				dtt_socket_f=
ree(&s);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1388  randomize:
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1389  				if (get_rand=
om_u32_below(2))
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1390  					goto retry;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1391  			}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1392  		}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1393 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1394  		if (drbd_shoul=
d_abort_listening(transport))
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1395  			goto out_eaga=
in;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1396 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1397  		ok =3D dtt_con=
nection_established(transport, &dsocket, &csocket, &first_path);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1398  	} while (!ok);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1399 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07 @1400  	dtt_dbg_socket(=
transport, dsocket, dsocket_is_server ? "use data socket, server" :
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1401  		       "use da=
ta socket, client");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07 @1402  	dtt_dbg_socket(=
transport, csocket, csocket_is_server ? "use control socket, server" :
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1403  		       "use co=
ntrol socket, client");
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1404 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1405  	rcu_read_lock();
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1406  	nc =3D rcu_dere=
ference(transport->net_conf);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1407  	timeout =3D nc-=
>timeout * HZ / 10;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1408  	tls =3D nc->tls;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1409  	memcpy(peername=
, nc->name, 64);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1410  	tls_keyring =3D =
nc->tls_keyring;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1411  	tls_privkey =3D =
nc->tls_privkey;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1412  	tls_certificate=
 =3D nc->tls_certificate;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1413  	rcu_read_unlock=
();
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1414 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1415  	write_lock_bh(&=
csocket->sk->sk_callback_lock);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1416  	clear_bit(DTT_D=
ATA_READY_ARMED, &tcp_transport->flags);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1417  	tcp_transport->=
original_control_sk_data_ready =3D csocket->sk->sk_data_ready;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1418  	csocket->sk->sk=
_user_data =3D transport;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1419  	csocket->sk->sk=
_data_ready =3D dtt_control_data_ready;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1420  	write_unlock_bh=
(&csocket->sk->sk_callback_lock);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1421 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1422  	if (tls) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1423  		/* dtt_net_con=
f_change() refuses tls without TLS support. */
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1424  		if (!IS_ENABLE=
D(CONFIG_BLK_DEV_DRBD_TCP_TLS)) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1425  			err =3D -EOPN=
OTSUPP;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1426  			goto out_rele=
ase_sockets;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1427  		}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1428 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1429  		csocket_tls_wa=
it.done =3D COMPLETION_INITIALIZER_ONSTACK(csocket_tls_wait.done);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1430  		dsocket_tls_wa=
it.done =3D COMPLETION_INITIALIZER_ONSTACK(dsocket_tls_wait.done);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1431 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1432  		err =3D tls_in=
it_hello(
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1433  			csocket, peer=
name, tls_keyring, tls_privkey, tls_certificate,
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1434  			csocket_is_se=
rver ? tls_server_hello_x509 : tls_client_hello_x509,
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1435  			&csocket_tls_=
wait);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1436  		if (err < 0) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1437  			tr_warn(trans=
port, "Error from control socket tls handshake: %d\n", err);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1438  			err =3D dtt_s=
ocket_err_to_eagain(err);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1439  			goto out_rele=
ase_sockets;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1440  		}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1441 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1442  		err =3D tls_in=
it_hello(
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1443  			dsocket, peer=
name, tls_keyring, tls_privkey, tls_certificate,
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1444  			dsocket_is_se=
rver ? tls_server_hello_x509 : tls_client_hello_x509,
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1445  			&dsocket_tls_=
wait);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1446  		if (err < 0) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1447  			tr_warn(trans=
port, "Error from data socket tls handshake: %d\n", err);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1448  			err =3D dtt_s=
ocket_err_to_eagain(err);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1449  			goto out_rele=
ase_sockets;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1450  		}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1451 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1452  		err =3D tls_wa=
it_hello(&csocket_tls_wait, &dsocket_tls_wait, timeout);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1453  		if (err < 0) {
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1454  			tr_warn(trans=
port, "Error from tls handshake: %d\n", err);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1455  			err =3D dtt_s=
ocket_err_to_eagain(err);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1456  			goto out_rele=
ase_sockets;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1457  		}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1458 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1459  		INIT_WORK(&tcp=
_transport->control_data_ready_work, dtt_control_data_ready_work);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1460  	}
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1461 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1462  	TR_ASSERT(trans=
port, first_path =3D=3D connect_to_path);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1463  	set_bit(TR_ESTA=
BLISHED, &connect_to_path->path.flags);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1464  	drbd_path_event=
(transport, &connect_to_path->path);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1465 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1466  	dsocket->sk->sk=
_reuse =3D SK_CAN_REUSE; /* SO_REUSEADDR */
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1467  	csocket->sk->sk=
_reuse =3D SK_CAN_REUSE; /* SO_REUSEADDR */
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1468 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1469  	/* We are a blo=
ck device, we are in the write-out path,
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1470  	 * we may need =
memory to facilitate memory reclaim
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1471  	 */
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1472  	dsocket->sk->sk=
_allocation =3D GFP_ATOMIC;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1473  	csocket->sk->sk=
_allocation =3D GFP_ATOMIC;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1474 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1475  	dsocket->sk->sk=
_use_task_frag =3D false;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1476  	csocket->sk->sk=
_use_task_frag =3D false;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1477 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1478  	sk_set_memalloc=
(dsocket->sk);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1479  	sk_set_memalloc=
(csocket->sk);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1480 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1481  	dsocket->sk->sk=
_priority =3D TC_PRIO_INTERACTIVE_BULK;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1482  	csocket->sk->sk=
_priority =3D TC_PRIO_INTERACTIVE;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1483 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1484  	/* NOT YET ...
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1485  	 * sock.socket-=
>sk->sk_sndtimeo =3D transport->net_conf->timeout*HZ/10;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1486  	 * sock.socket-=
>sk->sk_rcvtimeo =3D MAX_SCHEDULE_TIMEOUT;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1487  	 * first set it=
 to the P_CONNECTION_FEATURES timeout,
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1488  	 * which we set=
 to 4x the configured ping_timeout. */
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1489 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1490  	/* we don't wan=
t delays.
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1491  	 * we use tcp_s=
ock_set_cork where appropriate, though */
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1492  	tcp_sock_set_no=
delay(dsocket->sk);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1493  	tcp_sock_set_no=
delay(csocket->sk);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1494 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1495  	tcp_transport->=
stream[DATA_STREAM] =3D dsocket;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1496  	tcp_transport->=
stream[CONTROL_STREAM] =3D csocket;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1497 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1498  	dsocket->sk->sk=
_sndtimeo =3D timeout;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1499  	csocket->sk->sk=
_sndtimeo =3D timeout;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1500 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1501  	sock_set_keepal=
ive(dsocket->sk);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1502 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1503  	if (drbd_keepid=
le)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1504  		tcp_sock_set_k=
eepidle(dsocket->sk, drbd_keepidle);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1505  	if (drbd_keepcn=
t)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1506  		tcp_sock_set_k=
eepcnt(dsocket->sk, drbd_keepcnt);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1507  	if (drbd_keepin=
tvl)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1508  		tcp_sock_set_k=
eepintvl(dsocket->sk, drbd_keepintvl);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1509 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1510  	write_lock_bh(&=
csocket->sk->sk_callback_lock);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1511  	tcp_transport->=
original_control_sk_state_change =3D csocket->sk->sk_state_change;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1512  	csocket->sk->sk=
_state_change =3D dtt_control_state_change;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1513  	set_bit(DTT_DAT=
A_READY_ARMED, &tcp_transport->flags);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1514  	write_unlock_bh=
(&csocket->sk->sk_callback_lock);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1515 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1516  	err =3D 0;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1517  	goto out;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1518 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1519  out_eagain:
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1520  	err =3D -EAGAIN;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1521 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1522  out_release_sock=
ets:
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1523  	dtt_socket_free=
(&dsocket);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1524  	dtt_socket_free=
(&csocket);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1525 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1526  out:
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1527  	if (first_path)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1528  		kref_put(&firs=
t_path->path.kref, drbd_destroy_path);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1529  	if (connect_to_=
path)
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1530  		kref_put(&conn=
ect_to_path->path.kref, drbd_destroy_path);
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1531 =20
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1532  	return err;
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1533  }
bac1fe2627f9ec Christoph B=C3=B6hmwalder 2026-12-07  1534 =20

:::::: The code at line 1400 was first introduced by commit
:::::: bac1fe2627f9ecd33556ff0622594029361fe7f6 drbd: add TCP transport imp=
lementation

:::::: TO: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
:::::: CC: Jens Axboe <axboe@kernel.dk>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
