Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934633;
	b=q9+O6VtRTmC+M3hUcskjZ4JaYJ2fwXLWRdwYhFOf/szM4EXAoyOknVZiNlJpm+0WbRwp
	 ETT+bwnexKs52vWrsilnx5ThXp9hU9O9w5JV7HT9z7+4lRvZ8BN/xnposEZPi//YVu5l0
	 ULiGsWSz9mtYwhVskPVHN3b2Fhg616d/5luywg9u/0uVQJAqt3w5DHzOcaf9HIIaK353K
	 qpq+zwzAjNKU5vSEyyq7M/V5lctW3CUoryQwLpiHyba1B3L6vsqHuK6EzgD8xvXjLE7wH
	 0bjA4peeW2CPanv3cR8XdyPF5NLZBqmjUOfL1W86m/Av1fWvr9JS2QGFK4QDjhaN9WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ekvChlwJfvnrj8N5lBi9KfTtPsuP7P1LY/uCVnT2G04=;
	b=waljSK60kW8qAm/Peubjr8O18R9zuoEwGytefu+aSYF4XB1WgLO5gR6tYc0GJcNVRSTS
	 hXlEkMJ0IeEUfuZb2xt7OSnH0/9wqGtFl3b8pqhJeeiExUI0o3Yyprrx2a49BviqwXfxL
	 rIreXrt2gcIEMQEXCdUphwccnPQH7slcp0zTE9rIniYGLDzTgcMKBUZxMDc/qSMoqx0tU
	 jY68ZrwIkJzYAg3WxJzTobVWG9izED0UxxeZTr8uJZx3WTg7d0N9uY50wR7k0IPPkUsC8
	 a///RGK3Duq2LJCXZpyplK3DUtSmZUnsvDif3M5QIldTww3qsgyTCylpNJaIx2O2+4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RXQRGaN3;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A536C606A329
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A536C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RXQRGaN3
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so161763a12.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934631; x=1797539431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekvChlwJfvnrj8N5lBi9KfTtPsuP7P1LY/uCVnT2G04=;
        b=RXQRGaN3UyhW3n1dIcuLQyE2ViIWxLeJ24u84uZvi/wtr5Zo+MV/ttRPqanxmCccrY
         l171aEdtVJ9FH+E/uZD6KYDbeNE1DUQxtrNFbCo2BPYAp1Cj9Fb4CS0LGyYXd/rM6Czg
         8GAey+XH6oVziOojdXpuYuoe26tYnZ7G1cdX1etDlQGCxohBBTlyB7byjdwg2s0CIcfo
         twVLERDKGt7n/QNBf0ycAuKZBWe+wc8DiG43O1wP1vHoZD1n4k+MERpc4n81cRI1IkXI
         LXdiVxB51h+ZPqajp5xlGtrcCZt1I+NdECIA2mZqSigoZqTLQg4IBmgRRgl246eW2Sfn
         bzKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934631; x=1797539431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekvChlwJfvnrj8N5lBi9KfTtPsuP7P1LY/uCVnT2G04=;
        b=KY2xVgSxyglhKaJTe76wzVm0UgLnn4rlYEPYGr1z84HvjRxBX8ConlPEaJ88IjP39j
         o7VU3x02BuAUEQHIszMJ1iqG7ZVNVeVUi2wTVjyyv9JJkIprBwQU8vjoZCRaFxMesN1W
         4zYUe56HGn7JMrLm77logMbSrBbKF3Qwl8Tz6I1NEcZ/lzsbk7R/Ui4A9p8eMPN0VToN
         GaoK8UK3b5ZI01QmxcmkhU4KvyhBrLc3l+v17/5FrzPED+VnXkJo9Trrn6oxHrThmjX5
         OxVrFfqbYNjC2ebbpnWXcClhXxGXbLd/Y2N5P7Oh69fKAlSgYviMe0tG+JKIgBemDdLX
         uKDQ==
X-Forwarded-Encrypted: i=1; AL+hErEDCC4BeXkNFQT05s6/KokwMxXj5ULA2nzo7BDSvqcu9oVLsuk43ZqqBr9Y7qjBg+aEJPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uERA9eWkgJQpD3FV5KIWaFZ6lszhuhFxB/eQ7bNaA7mP7S+vDTA
	fzbSx9JU2bRrUtex5AXfwuVqJJgfM8yqeWGj2nbDyONty0kO+F347kd2NvQwIZ/46LA=
X-Gm-Gg: AZFdTZfNLcPlV2onIgHc4ME3bHkqSf0NIRunupAygiDS4Nk+jvGIeRsA33wxUgyNWTu
	gO7RJeiXFkEjL/vsUIMpCImLYTFw6d/5uHN77GfKhEuw8Lao0N/giKN2i2voXIM6pTLaYWSal/l
	+J+Hkn6T+ZTh8uGS4nVh6rZLDgNvQlV01Ks+c7vgk1Jbtp/Vk8qZUaBfFJ61LLzWark5RtW9g5o
	v+1MFV323N/MqeI8SZiWlTumBan4wzXFkq7S2OWZdqwIvo/qO41GnLFAhOPIhFI9K7tPYih04Fw
	0apMqSQxhRSBnT9w3SV3WRtw9firFQrEn0T+SbXF4hPTRzWftgo8h4Wu1Fnp9dGW3uOOzSG5qIj
	qcFZQISPq9sojxcY/ixwwkW5NKNCHwAEGAdkisP/wBBoCORqcNW4U7ZBZA6Vj9bdE4Ydvs4TuEY
	nHr7La6QLzvRBzfiK3R2LaJmjD+E0QIh/b0Z8NUMESpfpS6YClpd+Q+Mkal0iveXsZ5IyJQooH/
	8rVWdQYUSIfKKD84qzw21B6v8jEy+RiwF3YYHD3+mxHdqw6dWkre2kR5EFxs+00SOQVJeomtG1v
	xUHKOEjIwLMf3tNeeQ7rHZPhuaTBwN0g1GGnvXLkhK4OV+U=
X-Received: by 2002:a05:6402:4283:b0:6bc:a904:b39f with SMTP id 4fb4d7f45d1cf-6c1659dbf94mr404159a12.0.1796934630989;
        Thu, 10 Dec 2026 12:30:30 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:29 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Keogh <dkeogh@amazon.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Alasdair McWilliam <alasdair@mcwilliam.dev>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Breno Leitao <leitao@debian.org>,
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"Remy D. Farley" <one-d-wide@protonmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Roulin <aroulin@nvidia.com>,
	Anil Kaushik <anilkaushikwireless@gmail.com>,
	Demos Ra <demosthenes.ra@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Joe Damato <joe@dama.to>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Louis Scalbert <louis.scalbert@6wind.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Song Liu <song@kernel.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Wang Zhan <wang.zhan@smartx.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zhou Qiuyue <n0ps1edzz@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jeff Layton <jlayton@kernel.org>,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next v4 02/13] net: reserve extra TX headroom for local egress
Date: Thu, 10 Dec 2026 20:30:05 +0000
Message-ID: <09fe7ed045866211a272bc3cd028e5b77ece90ed.1796916434.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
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

From: David Keogh <dkeogh@amazon.com>

Use netdev_get_alloc_headroom() and netdev_get_alloc_headroom_hlen()
instead of LL_RESERVED_SPACE() and LL_RESERVED_SPACE_EX() where the
stack allocates packets on behalf of a local sender and sizes them for
the output device:

 - __ip_append_data() and __ip6_append_data(), covering UDP, ICMP,
   ping and raw sockets without IP_HDRINCL;
 - raw_send_hdrinc() and rawv6_send_hdrinc();
 - the three AF_PACKET transmit paths;
 - AF_XDP copy mode, which open-codes its own calculation from
   needed_headroom and now uses netdev_get_alloc_needed_headroom().

These are the main paths where a packet's headroom is decided by the
device's advertised requirement and nothing else. Adding the extra
reservation here means such packets reach the TC egress hook with room
for additional headers already in place.

AF_XDP and AF_PACKET with PACKET_QDISC_BYPASS skip TC egress, so they
do not use the headroom of tcx programs. They reserve it anyway, so that
the reservation depends only on the device. needed_headroom does the
same, for example when a bridge sets the largest value of its ports on
every port. This wastes up to 512 bytes per packet on these paths.

Paths that check an existing packet against LL_RESERVED_SPACE() and
expand it on demand, such as ip_finish_output2() and the tunnel
transmit functions, are deliberately left alone. Using the larger value
there would force a reallocation of every packet that lacks the full
extra reservation, including TCP segments that already have enough
room for the headers an egress program actually pushes.

ip_do_fragment() and ip6_fragment() are also left alone. They use the
same value to check the headroom of existing fragments and to size new
ones. A larger value would send more packets to the slow path, which
copies them. A local sender's fragments normally come from
__ip_append_data() or __ip6_append_data().

Signed-off-by: David Keogh <dkeogh@amazon.com>
Co-developed-by: Tianyi Gao <tianyi@cloudflare.com>
Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- Explain why AF_XDP and AF_PACKET with PACKET_QDISC_BYPASS still
  reserve the extra headroom.

v3:
- Document which packets get tx_extra_headroom (Sashiko).

v2:
- Follow the renames in patch 1 (Willem).
---
 Documentation/networking/netdevices.rst | 4 ++++
 net/ipv4/ip_output.c                    | 2 +-
 net/ipv4/raw.c                          | 2 +-
 net/ipv6/ip6_output.c                   | 2 +-
 net/ipv6/raw.c                          | 2 +-
 net/packet/af_packet.c                  | 7 ++++---
 net/xdp/xsk.c                           | 6 ++++--
 7 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
index f593b242da9c..d728d26076c6 100644
--- a/Documentation/networking/netdevices.rst
+++ b/Documentation/networking/netdevices.rst
@@ -454,6 +454,10 @@ devices do not inherit it. It is not part of ``LL_RESERVED_SPACE()``, so a
 packet that reaches the device with less headroom, such as a forwarded
 packet, is not reallocated because of it.
 
+Packets built by ``__ip_append_data()`` or ``__ip6_append_data()``, raw
+packets with ``IP_HDRINCL``, AF_PACKET and AF_XDP copy-mode packets reserve
+``tx_extra_headroom``.
+
 NETDEV_INTERNAL symbol namespace
 ================================
 
diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index 5d6f5f5fc0ed..dedea01c6adc 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -988,7 +988,7 @@ static int __ip_append_data(struct sock *sk,
 	mtu = cork->gso_size ? IP_MAX_MTU : cork->fragsize;
 	paged = !!cork->gso_size;
 
-	hh_len = LL_RESERVED_SPACE(rt->dst.dev);
+	hh_len = netdev_get_alloc_headroom(rt->dst.dev);
 
 	fragheaderlen = sizeof(struct iphdr) + (opt ? opt->optlen : 0);
 	maxfraglen = ((mtu - fragheaderlen) & ~7) + fragheaderlen;
diff --git a/net/ipv4/raw.c b/net/ipv4/raw.c
index f33a9dfc5309..85e2178f36d6 100644
--- a/net/ipv4/raw.c
+++ b/net/ipv4/raw.c
@@ -356,7 +356,7 @@ static int raw_send_hdrinc(struct sock *sk, struct flowi4 *fl4,
 	if (flags&MSG_PROBE)
 		goto out;
 
-	hlen = LL_RESERVED_SPACE(rt->dst.dev);
+	hlen = netdev_get_alloc_headroom(rt->dst.dev);
 	tlen = rt->dst.dev->needed_tailroom;
 	skb = sock_alloc_send_skb(sk,
 				  length + hlen + tlen + 15,
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 7c21fe21e63f..f78e3ac6c730 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1493,7 +1493,7 @@ static int __ip6_append_data(struct sock *sk,
 	mtu = cork->gso_size ? IP6_MAX_MTU : cork->fragsize;
 	orig_mtu = mtu;
 
-	hh_len = LL_RESERVED_SPACE(rt->dst.dev);
+	hh_len = netdev_get_alloc_headroom(rt->dst.dev);
 
 	fragheaderlen = sizeof(struct ipv6hdr) + rt->rt6i_nfheader_len +
 			(opt ? opt->opt_nflen : 0);
diff --git a/net/ipv6/raw.c b/net/ipv6/raw.c
index 00d832c7cdae..00cf7475462e 100644
--- a/net/ipv6/raw.c
+++ b/net/ipv6/raw.c
@@ -602,7 +602,7 @@ static int rawv6_send_hdrinc(struct sock *sk, struct msghdr *msg, int length,
 	struct sk_buff *skb;
 	int err;
 	struct rt6_info *rt = dst_rt6_info(*dstp);
-	int hlen = LL_RESERVED_SPACE(rt->dst.dev);
+	int hlen = netdev_get_alloc_headroom(rt->dst.dev);
 	int tlen = rt->dst.dev->needed_tailroom;
 
 	if (length > rt->dst.dev->mtu) {
diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 037b4e55ca3d..30e07ce73cba 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2052,7 +2052,8 @@ static int packet_sendmsg_spkt(struct socket *sock, struct msghdr *msg,
 		goto out_unlock;
 
 	if (!skb) {
-		size_t reserved = LL_RESERVED_SPACE_EX(dev, hard_header_len);
+		size_t reserved =
+			netdev_get_alloc_headroom_hlen(dev, hard_header_len);
 		int tlen = dev->needed_tailroom;
 		unsigned int hhlen = dev->header_ops ? hard_header_len : 0;
 
@@ -2880,7 +2881,7 @@ static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
 			goto tpacket_error;
 
 		status = TP_STATUS_SEND_REQUEST;
-		hlen = LL_RESERVED_SPACE_EX(dev, hard_header_len);
+		hlen = netdev_get_alloc_headroom_hlen(dev, hard_header_len);
 		tlen = dev->needed_tailroom;
 		if (vnet_hdr_sz) {
 			data += vnet_hdr_sz;
@@ -3107,7 +3108,7 @@ static int packet_snd(struct socket *sock, struct msghdr *msg, size_t len)
 		goto out_unlock;
 
 	err = -ENOBUFS;
-	hlen = LL_RESERVED_SPACE_EX(dev, hard_header_len);
+	hlen = netdev_get_alloc_headroom_hlen(dev, hard_header_len);
 	tlen = dev->needed_tailroom;
 	linear = __virtio16_to_cpu(vio_le(), vnet_hdr.hdr_len);
 	linear = max(linear, min_t(int, len, hard_header_len));
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 48a835e53518..c01cc1ab89a7 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -1033,7 +1033,8 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 	buffer = xsk_buff_raw_get_data(pool, addr);
 
 	if (!skb) {
-		hr = max(NET_SKB_PAD, L1_CACHE_ALIGN(xs->dev->needed_headroom));
+		hr = netdev_get_alloc_needed_headroom(xs->dev);
+		hr = max(NET_SKB_PAD, L1_CACHE_ALIGN(hr));
 
 		skb = sock_alloc_send_skb(&xs->sk, hr, 1, &err);
 		if (unlikely(!skb))
@@ -1116,7 +1117,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 		len = desc->len;
 
 		if (!skb) {
-			hr = max(NET_SKB_PAD, L1_CACHE_ALIGN(dev->needed_headroom));
+			hr = netdev_get_alloc_needed_headroom(dev);
+			hr = max(NET_SKB_PAD, L1_CACHE_ALIGN(hr));
 			tr = dev->needed_tailroom;
 			skb = sock_alloc_send_skb(&xs->sk, hr + len + tr, 1, &err);
 			if (unlikely(!skb))
-- 
2.56.0

