Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447557;
	b=fQFY18kxsP76uIt9zSA7s3bMa8MsKC70gp/GX8007OfLYWY1jVfrxohDspHInOAMeFFu
	 zVndEBSBb3opk+ND6iMeEEjv5VF/8E2i58SjKHV1l30lcmxUOpV1f6ljahnhDCFhGpp6r
	 zn6nahiuvRiCg3j7xAM/7iI+1SBEeektvw+qG0Ta0Pfe9Xgw6JfpTiDHCZPaAcpwDr1Tw
	 iiKppsB11mhVK3YmvskAnN+ItWCZhZpv+psg7A2AmcDapeHl1H1pobL8L409LJymQOFoh
	 E9X69fMA646/oYm3NjSY5unrl1bVbddfSiD53sjx6cHhR8qzjKqYWiebOxducUV+v3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447557;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+iIWiq7scyHcu7tGQP2UUkln4QzJwTqbvAwqs4AUFGI=;
	b=eP3aH9009aKdJCB0UxhAd47fJiGBQBQxvYEcsuVPDGwvrEfm7i/hJ8bCSJIGA7NThwoj
	 8q+Tsp+cMuk39LEOZioUmBoYyoojKCoLG78mwv6JROPjwvhnE8Zr+VXY9K+Qptu3hpnYm
	 pdJRgw5Q6ub+H75H8Ip5x8yoAo3RKF8TWuzA4bDYVVqWYT1uni6IMmlyN/p3en4N2bHCR
	 dFds7Xd+YRAl4eVuMLLcV0MljqtR6yO9CizE14hMo6D9YnxjX24lFOvQOiQhlzL6Hs7Ni
	 /Tl9oQeicYoA+91H0o0+jqUwIN+kcZwY9dHtAr0Kl2LIGYT99Cy3ULcKZPPWy1LwRag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dNJtJWLt;
	arc=none smtp.remote-ip=95.215.58.75
Received: from out-75.mta1.migadu.com (out-75.mta1.migadu.com [95.215.58.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0DA606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 08:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dNJtJWLt
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+4D/n+/m0xyY+s+nwFMuoKtmDrqJZDGvvbtpCPzas7Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798447554; v=1; x=1799052354;
 b=dNJtJWLtRKZ4MSLLbwDSOgCCUOX1OB7QbKuZtm6mtLmqMhsbmvDuTW0ioYKWd4R+DrD4Da+9
 owo9Sgt4FkbPs9lPf6waxlwBr/c+sIzs/+QetaD7ha5/zqPGaLie88B8+ecXbVSHRo0qo+d9KfK
 lF5OffWr/0dfS+iX0+up8Mwk=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id af0c7844f01c2981;
	Mon, 28 Dec 2026 08:45:54 +0000
X-Mizu-Trace-ID: af0c7844f01c2981
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Junzhe Yu <junzheyu1@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Andrey Ignatov <rdna@fb.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH bpf] bpf: Fix family mismatch between socket and address in bpf_bind()
Date: Mon, 28 Dec 2026 16:45:42 +0800
Message-ID: <20261228084543.312148-1-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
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

bpf_bind() picks __inet_bind() or __inet6_bind() only by the family of
the address passed by the prog, and never checks it against the socket.
bind() from userspace can't do that, since it goes through the ops of
the socket.

An AF_INET socket with an AF_INET6 address crashes, since inet6_sk(sk)
is NULL and __inet6_bind() writes to np->saddr:

KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
RIP: 0010:__inet6_bind+0x9d8/0x1a50
Call Trace:
 <TASK>
 bpf_bind+0xc7/0x1b0
 bpf_prog_0740b31a883f364c+0x4e/0x59
 __cgroup_bpf_run_filter_sock_addr+0x423/0x950
 tcp_v4_pre_connect+0xd4/0x140
 __inet_stream_connect+0x2fd/0xf90
 inet_stream_connect+0x52/0xa0
 __sys_connect+0xfc/0x130
 __x64_sys_connect+0x6d/0xb0
 do_syscall_64+0x10b/0x5f0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

An AF_INET6 TCP socket with a non-wildcard AF_INET address and a
non-zero port is broken too. __inet_bind() leaves sk_v6_rcv_saddr as ::,
so the socket is added to the bhash2 bucket of ::. A connect() to a
v4-mapped address then sees inet_saddr set, skips
inet_bhash2_update_saddr() and only changes sk_v6_rcv_saddr.
__inet_put_port() later locks the wrong bhash2 bucket, the same kind of
mismatch as in commit 1ab3fb564f20 ("tcp: Don't clear saddr before
->put_port().").

Make bpf_bind() follow bind() and reject an address whose family does
not match the socket. A prog that wants an IPv4 source address on an
AF_INET6 socket has to pass a v4-mapped address, as userspace does.

This also rejects an AF_INET address on an AF_INET6 socket in the cases
that worked before, e.g. a connect4 prog running on an AF_INET6 UDP
socket, which happens when connect() is called with a sockaddr_in.
bind() rejects it too. The prog can check ctx->family and pass a
v4-mapped address.

Fixes: d74bad4e74ee ("bpf: Hooks for sys_connect")
Fixes: 28044fc1d495 ("net: Add a bhash2 table hashed by port and address")
Reported-by: Junzhe Yu <junzheyu1@gmail.com>
Closes: https://lore.kernel.org/all/20261227193857.311091553-1-junzheyu1@gmail.com/
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 net/core/filter.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index a89c777a3da6..5b2c5932be3b 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -6273,6 +6273,8 @@ BPF_CALL_3(bpf_bind, struct bpf_sock_addr_kern *, ctx, struct sockaddr *, addr,
 	err = -EINVAL;
 	if (addr_len < offsetofend(struct sockaddr, sa_family))
 		return err;
+	if (addr->sa_family != sk->sk_family)
+		return -EAFNOSUPPORT;
 	if (addr->sa_family == AF_INET) {
 		if (addr_len < sizeof(struct sockaddr_in))
 			return err;
-- 
2.43.0

