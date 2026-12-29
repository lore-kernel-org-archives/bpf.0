Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528556;
	b=Zo2GgfETZXgPQnsdd5P5B11lAMPdZNsQfKfuDXTL+kHGCoS2Yk3N7GDG5wGbOBoKVXJU
	 OLwST6TEQThUvmw3tuQA3qY5ru9DMiTiXSSDidFvXhwtKvNkYzn5pivJiZCs8Tbl9s7T3
	 LBxtxdPSlU02N1vH5Uc5Wynl5JBZKANoojKvKfgCAikyNvbKSqY5n2Ux6DO5DUiMLPfyo
	 yIPYxFYawZZlaecS6Dy4YU6VHVkYH5IxB3MHjGdXjZF+gTVKwdBlKAYm0byvwv8VV8X1/
	 ylKVPfP1D36cnUAIBdj2oREb+WsqwT7JC9HDSR6Tb599GTAQJ8ikT/hOXNkHyTk1o7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528556;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=264TU9+ZqU8+voF5YlWEMe89grFyj9Rnow/33ex3B68=;
	b=4yOggrNS7wksZfHDEFGwNumYJULUj7iGqDsxeTBnNfBaMN05vp2W5VvZOLaAs3BDRMOc
	 Q1ef9VhzUGBKHXAL7DHZH/cVG9we8lfoH22mGMkae30/jqsaEDUdwWkAYOQlj5gZb3bBv
	 3sFLOZI40GUGYM/5cKrR0MGFiXjXzv0tRtFbXJl0rZfKwc8PJzE1WjyK3EmlGhp9xarpk
	 FCljYeN8kU97qlEPNYoTr0Dk4ziTMwCRhzg26cKj9/uOsjX/fAc3M3oqdNYxmqXLUM+7u
	 w/igu41n7k3KypzCKpfEVPew5vyVyWE5ou1Kef782t63WOmq+rwCtk9QUs15nF1lS4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pEummfLl;
	arc=none smtp.remote-ip=95.215.58.211
Received: from out-211.mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6145606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 07:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6145606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pEummfLl
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rL35xmaKw9TFSjFVxLbANDh5Eq4jv8vag+USQ3HKkvU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798528553; v=1; x=1799133353;
 b=pEummfLlLLbMtem0ohTRe7Uy8l+mSfzu8XLC3qHUuCxpmqF6KFCVpsM7CrJ1HgAnOiZG1X/c
 H5b1qfjnN1/a/7o1JxrQuxG5WEVNelBktDfneAUEzTvzikK4TNgL7uCYvVktBd+xxG1l+fET0uJ
 ZGgGplLBic+z5UDUO7XFTrD0=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7241f7463c6000ec;
	Tue, 29 Dec 2026 07:15:53 +0000
X-Mizu-Trace-ID: 7241f7463c6000ec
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
Subject: [PATCH bpf v2] bpf: Fix family mismatch between socket and address in bpf_bind()
Date: Tue, 29 Dec 2026 15:12:23 +0800
Message-ID: <20261229071224.326765-1-jiayuan.chen@linux.dev>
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
so the socket is added to the bhash2 bucket of ::. The connect() then
goes on to a v4-mapped address, sees inet_saddr set, skips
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

Also copy the address first, as bind() does. It can point to a map
value that is changed concurrently, so sa_family can change after the
check above. __inet6_bind() also reads sin6_addr more than once, and a
v4-mapped address that turns into :: in between leaves inet_saddr set
and sk_v6_rcv_saddr as ::, the same state as above.

Fixes: d74bad4e74ee ("bpf: Hooks for sys_connect")
Fixes: 28044fc1d495 ("net: Add a bhash2 table hashed by port and address")
Reported-by: Junzhe Yu <junzheyu1@gmail.com>
Closes: https://lore.kernel.org/all/20261227193857.311091553-1-junzheyu1@gmail.com/
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
Changes in v2:
- Copy the address before using it (Sashiko).
v1: https://lore.kernel.org/bpf/20261228084543.312148-1-jiayuan.chen@linux.dev/
---
 net/core/filter.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index a89c777a3da6..51e0af200b61 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -6266,6 +6266,7 @@ BPF_CALL_3(bpf_bind, struct bpf_sock_addr_kern *, ctx, struct sockaddr *, addr,
 	   int, addr_len)
 {
 #ifdef CONFIG_INET
+	struct sockaddr_storage sa;
 	struct sock *sk = ctx->sk;
 	u32 flags = BIND_FROM_BPF;
 	int err;
@@ -6273,6 +6274,11 @@ BPF_CALL_3(bpf_bind, struct bpf_sock_addr_kern *, ctx, struct sockaddr *, addr,
 	err = -EINVAL;
 	if (addr_len < offsetofend(struct sockaddr, sa_family))
 		return err;
+	addr_len = min_t(int, addr_len, sizeof(sa));
+	memcpy(&sa, addr, addr_len);
+	addr = (struct sockaddr *)&sa;
+	if (addr->sa_family != sk->sk_family)
+		return -EAFNOSUPPORT;
 	if (addr->sa_family == AF_INET) {
 		if (addr_len < sizeof(struct sockaddr_in))
 			return err;
-- 
2.43.0

