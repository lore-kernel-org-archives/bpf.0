Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726001;
	b=haDiC9lL0mxRRoFEWM/1HdNoHWcPirN+KrVdWxmCFYQ1irpFbEpNjOrz3kZcDDnidz46
	 8nKtDzZ7CHe8OM7pKpZ3urk3MQwi3kFh8TTJOpACrNQK7fKp2dOlqTgjwQeARx1FX/e5F
	 h1VK3g1b/LIpYCJhYXuYZkM0VvQMvLNDU3Jz57sa9Ck0NUt+2VAXSpePMryqLUsR6odgu
	 ynDIMwK/oQZokCx06tmWfvgb3OAWDYsYXnJwbAOu8UCvVviwbSuYT16WsWlnqFGYK3B0q
	 k58TbpyHxYPfsLqX6KLkB2yaa5COQ3zL/eS5YSOC9TkagN/Beh8nfjTi+AHWrRl78Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726001;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:CMS-TYPE:X-CPGSPASS:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=rV2gbajgk4dnLwAeeKF1YBpKKhkrHo183cxH//Ntq5w=;
	b=CiR69CPQBEqXnZIj9D1EeaDz5l9MKpjOdncDFa+RFlsGcXOCCauUGLGBlImbh0WYGvlX
	 +Yqoj8hZ5btRKOcd2tc4HMcO4e4ySV7krEEjgFsq6UxPTGhn7LXL8aT3Isrd/DT0ay/hG
	 iV+M2BtWo2wp/S+0bA8H6xkFy6xrzdgJdk11zRMDH0y8SW/epzUMQFvB5PUlvgeSqDOZG
	 P7+Uy5od2utWQh/CZE2y35DlO1nKuARxW9ZFKJx8BxxxGXEnWj9eLmVQsj9bMBeahOYCz
	 dxMMN4YFRsqlQVyH7f3trxsBZQJQ9ZspXNian6P3vYBRTyUsB6Tmp6vI9J0BItzGGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=DJkFoWem;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AC2606A33A
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 10:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AC2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=DJkFoWem
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261208103312epoutp023cb108d82197278fbd289aaf97d40672~vQMVl_XsK0372303723epoutp02B
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 10:33:12 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261208103312epoutp023cb108d82197278fbd289aaf97d40672~vQMVl_XsK0372303723epoutp02B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796725992;
	bh=rV2gbajgk4dnLwAeeKF1YBpKKhkrHo183cxH//Ntq5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DJkFoWemGgkwstSGGrJYE4VJl4GxsoujxoRYK9FyJDbD5ZZ1rRYLVlqOhEj/d8Hn+
	 71tjK5MDX2S5dpJHtLWsK5GuboXKmyNTNDNQW9La8/8B2oHH9/8odtPySFbN0gpTgs
	 D9RQDACIYjmvf7WzgFk5uVF0cP5XkPlJiQdA2fEc=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261208103312epcas5p4cff164cfae70173c67c0a74fad566129~vQMU_oCVj2452624526epcas5p4e;
	Tue,  8 Dec 2026 10:33:12 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.93]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jkFfv3sp9z6B9m7; Tue,  8 Dec
	2026 10:33:11 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261208103310epcas5p2b75eef0d5f9a482517fcdf7ae4c686fa~vQMTxeVzb1910719107epcas5p2E;
	Tue,  8 Dec 2026 10:33:10 +0000 (GMT)
Received: from ws2030076956.sa.corp.samsungelectronics.net (unknown
	[107.99.235.31]) by epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261208103307epsmtip192bb6e728da31def5c5c7542853cffee~vQMQLmC713054330543epsmtip13;
	Tue,  8 Dec 2026 10:33:06 +0000 (GMT)
From: Irlanki Sandeep <irlanki.s@samsung.com>
To: kuniyu@google.com
Cc: alexei.starovoitov@gmail.com, ameryhung@gmail.com, andrii@kernel.org,
	ast@kernel.org, bpf@vger.kernel.org, corbet@lwn.net, cpgs@samsung.com,
	daeil2.hwang@samsung.com, daniel@iogearbox.net, davem@davemloft.net,
	edumazet@google.com, g.pokhra@samsung.com, irlanki.s@samsung.com,
	kuba@kernel.org, linux-kernel@vger.kernel.org, lorenzo@google.com,
	madhan.raj@samsung.com, maze@google.com, motomuman@google.com,
	ncardwell@google.com, netdev@vger.kernel.org, pabeni@redhat.com,
	r.kumawat@samsung.com, raj.kumars@samsung.com, ramyashree.s@samsung.com,
	sharmasagarika@google.com, sporeba@google.com, srihari.k@samsung.com,
	ts413.lee@samsung.com
Subject: [PATCH bpf-next v11 0/2] bpf: tcp: add ecn_init callback to
 bpf_tcp_ops
Date: Tue,  8 Dec 2026 16:03:54 +0530
Message-Id: <20261208103356.495507-1-irlanki.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127132411.2523201-1-irlanki.s@samsung.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261208103310epcas5p2b75eef0d5f9a482517fcdf7ae4c686fa
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-065,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261208103310epcas5p2b75eef0d5f9a482517fcdf7ae4c686fa
References: <20261127132411.2523201-1-irlanki.s@samsung.com>
	<CGME20261208103310epcas5p2b75eef0d5f9a482517fcdf7ae4c686fa@epcas5p2.samsung.com>

Hi,

This series adds an 'ecn_init' callback to struct bpf_tcp_ops. A
cgroup-attached BPF program can use it to choose the ECN mode (off,
RFC3168, or AccECN) for each connection during the handshake. The
net.ipv4.tcp_ecn sysctl stays the default: the program sees it through
bpf_get_retval(), and out-of-range return values fall back to it.

v10 -> v11:
 - Correct the syncookie description in the commit message: the
   request_sock is allocated, but without a listener (BPF CI).
 - Add a comment at the tcp_ecn_create_request() call site explaining
   why syncookies skip the BPF program (BPF CI).

v9 -> v10:
 - Split the selftests into a separate patch (2/2).
 - Skip the ecn_init BPF call in tcp_ecn_create_request() for SYNs that
   neither request AccECN nor carry ECE+CWR (Kuniyuki Iwashima).
 - Sort variable declarations in reverse xmas tree order inside
   tcp_ecn_send_syn() and tcp_ecn_create_request() (Kuniyuki Iwashima).

v8 -> v9:
 - Fix multi-line comment style in
   selftests/bpf/prog_tests/bpf_tcp_ops_ecn.c (sashiko).
 - Add copyright headers to both new selftest files.
 - Update the bpf_get_retval() comment in net/ipv4/bpf_tcp_ops.c to
   include ecn_init in the list of bpf_get_retval() users (BPF CI).

v7 -> v8:
 - Respin on top of bpf-next and convert from the legacy sock_ops
   kfuncs to a bpf_tcp_ops struct_ops callback 'ecn_init' (Alexei
   Starovoitov).
 - Drop tp->ecn_mode, TCP_ECN_MODE_UNSPEC, tcp_ecn_mode_eff() and the
   kfuncs; the prog is queried on demand during the handshake like
   timeout_init()/rwnd_init(), which also enables per-peer decisions
   on the passive side (Alexei Starovoitov).
 - Clarify the per-application motivation (AccECN for latency-sensitive
   apps vs bulk traffic on the same route) in the commit log (Alexei
   Starovoitov).
 - Drop the AccECN option kfunc to focus on ECN mode negotiation;
   to be discussed separately.
 - Replace the sockops selftest with a bpf_tcp_ops_ecn struct_ops
   selftest covering IPv4 and IPv6.

v6 -> v7:
 - Document BPF_SOCK_OPS_TCP_LISTEN_CB timing window in kernel-doc
   for both kfuncs: connections arriving before the callback runs
   will use the sysctl value rather than per-socket overrides.
 - Add fallback behavior note to commit message.
 - Remove Suggested-by tag per maintainer guidance.

v5 -> v6:
 - Reject non-TCP sockets in both kfuncs with sk_is_tcp(). The TX
   timestamping sockops callbacks run with is_fullsock set for UDP
   sockets too, so tcp_sk() on them was an out-of-bounds write (sashiko).
 - Fix selftest and comments: accepted children are cloned from the
   listener and inherit ecn_mode/ecn_option (sashiko).
 - Use standard multi-line comment style in the BPF selftests (sashiko).
 - Document per-socket kfunc override precedence for tcp_ecn and
   tcp_ecn_option in ip-sysctl.rst.
 - Reword subject: the TCP_ECN/TCP_ECN_OPTION optnames no longer exist.

v4 -> v5:
 - Replaced setsockopt implementation with BPF kfuncs.
 - Placed ecn_mode/ecn_option in the cold section of tcp_sock to avoid
   polluting hot cachelines (suggested by Eric Dumazet).
 - Updated Documentation/networking/net_cachelines/tcp_sock.rst.
 - Removed userspace UAPI and documentation for the sockopt.
 - Added new selftest for the kfunc implementation.

v3 -> v4:
 - Define TCP_ECN and TCP_ECN_OPTION in bpf_tracing_net.h to fix
   BPF selftest compilation failure in progs/setget_sockopt.c (bpf-ci).

v2 -> v3:
 - Use READ_ONCE() when reading ecn_mode and ecn_option in
   tcp_ecn_mode_eff() and tcp_accecn_option_eff() to prevent compiler
   double-fetches (sashiko-bot).
 - Move cookie_ecn_ok() to include/net/tcp_ecn.h and update syncookies.

v1 -> v2:
 - Remove unused variable 'net' in tcp_ecn_create_request() reported
   by kernel test robot.

Irlanki Sandeep (2):
  bpf: tcp: add ecn_init callback to bpf_tcp_ops for per-connection ECN
  selftests/bpf: add selftests for bpf_tcp_ops ecn_init

 Documentation/networking/ip-sysctl.rst        |   8 +
 include/net/tcp.h                             |   6 +
 include/net/tcp_ecn.h                         |  16 +-
 net/ipv4/bpf_tcp_ops.c                        |  21 +-
 net/ipv4/tcp_input.c                          |  16 +-
 .../bpf/prog_tests/bpf_tcp_ops_ecn.c          | 224 ++++++++++++++++++
 .../selftests/bpf/progs/bpf_tcp_ops_ecn.c     |  57 +++++
 7 files changed, 338 insertions(+), 10 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_ecn.c
 create mode 100644 tools/testing/selftests/bpf/progs/bpf_tcp_ops_ecn.c

-- 
2.34.1

