Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934638;
	b=1qeyy6um92DZJTmEzuFsuQTJhjCJ7yoyA0lxewtK5E5LYR9V/7XwfKVUV0iB2L2W7yVx
	 e9mXAYw3KVBokWEFUkjwnlhXXp7hkPQ6/+NQfwpbG7hwZ2U6lASaZdyOYYRUVd2yUwLZE
	 PL7YDBmrNGCs/O8ZpSJQaNk3WVpRlq/7F+Bq8fZw4eftjSSmwAKzZilPLg7PYU8hBQ81M
	 p90BYRDhco333JAoIGFA9vHVwOkb//lrvq2icWNcNQk1EmzgbdHj+PEU+u8QVJoRAjy1L
	 UZPJuckGJrXwgK9h7D1V5ow04Eor24p3gr+KDrs+go8+vi2WWhJzFjBKqaw9+NaTWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sqXoUoZlA16VLWsB/3Cj6YWIvGFMXra+CeLqkS2LRAQ=;
	b=BqL23ptB0/QdjYr+AFFBERU04m1eojJBrLbij4kA4PURiylE+I1iYorBtrHYqdz3XB8W
	 1MFXfKq2DodC8oGrCnngtL/bGbOko8sdVC6XRoAYhWPDrccisHMjaqWd8paSBQXCSglYd
	 WswbTDyCo8ONj1/I0k4otc5o3uOkgmd83bU1oOScTrN5G0C85AS4XgWq/YLZ59nAZjp0N
	 nipJMVSQjSDkk+SvcBiU/M8mOFh5GWMWPfNn4AdZumXuFztLsn/NXIO0HQSLF7irpW7bi
	 pZUu2YYdAqUwvpdzz3i2hKpRxrV9rmedbXFlYM87oQK+ffmrnM1Re4g+unTAqqBQu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=MkdWgH4H;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E087D606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E087D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=MkdWgH4H
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so123423a12.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934635; x=1797539435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqXoUoZlA16VLWsB/3Cj6YWIvGFMXra+CeLqkS2LRAQ=;
        b=MkdWgH4HS0Q8Pv2Ebx8yEO9FKUsf2BnuBq90ClGDwEDo8H9wn/UDDjvIIFd3FblhWy
         TsgvyQEpHnKSVWzHBFaXfkYhh+Z0dCEEmJMLhG+IrvJ5UrnYugMVSCvgCzzyD7Mt4BHL
         wCtFnnNU3nvise0qh8ivhucL+iVDRehOGpHx3a6wzqrBce22CQqhny7JbgldQzBTiiUv
         9jfZCC8XTR6G697f3ZFExE1ern5byTCA6oXl+wTHZZhQFUtPJE+oR9w3az43frPuNUQY
         KfiZm1rrJ340YCpOGn4LjxNcNNp4mKJDX+PjKlO/Wg1OKegVnN9pkGw87VvO1UYXxe1A
         HYDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934635; x=1797539435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sqXoUoZlA16VLWsB/3Cj6YWIvGFMXra+CeLqkS2LRAQ=;
        b=X/wberW4GrX6lIf5h2aPkI+jJDDbIjHiQYloZlBc1bK0iAdHcKd6PmeIRkSo6j/N3A
         YXP14FawVzVl4rrZQHTxwc4tVUbgmsbn/41GwAELM5HhJwQCUW2Ux1Ki0ysWcbKBb1ZS
         ff//wPBl/cGcybAMEyIA1eBBRb5MKuE7WKLC5sWkuRkAjYBXdRY/uvnDRxQ8KHYzRTmN
         IqYmEtnoOrsOxmWwLT2feok0egF+1BH4vfulVRJv5gHxdHiVZCOlhf9i+/IjLPzdHdhN
         2G+U7XnsZA3mwTUUJUzGLFsYPFB3K9kIQqTqwtNF4cq+M5actar0ZUNUoMIzafyVDPgW
         txyg==
X-Forwarded-Encrypted: i=1; AL+hErHntciUAfH9ccs1y83e500Vei2K4InKrhIf3i84EKK2QEnxi9RAwT4W/Lq5YTy03JPe8WA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/s1BISJLzY4WllgS0UdjxcE5fh+rPv6RexhHCNyIVrmrKsKaC
	N9JTHgNTinIoS+vCrNA87ay4rLi1rtbdIV8BIYBzPkE+k56u1GAi2p5Yb5jklnhBFX0=
X-Gm-Gg: AZFdTZcHHx5sU2M1icuJkkd0LMhPsi4OhjCgPFADGJfs7vAkJEkFHwE0Wtt0myzByIE
	kK4bJ4C/2Eb+qqkoCUMHOry47c4RYEJEpD7FGFrBr8Au5CjG6X52wPcE3GJPunOxjXrmK83ebWD
	tVmJdbxBwhGxkLdaNRV6H9k1WpPAY8vYcZEmdCEffYURUQg8LJtnTk7P7OmYxd7Z87SEvWv99Xj
	Kch2fugW0yZWPfSWtujcT7M8Ree6rCXjz/RQ+1OuHQcmjBRYSDSvRdDsbgdFcIMvAk38c7/dz+k
	gLkCaA4wSnmqV8jgyqCoUPIM4jlYTffPMKJUC544pcLZbWKR2SOoXJhPg7rwfXbVdG2Cf3YegSz
	B/yRniSBMfDnCFFZo5SvzWRER5Nqy0PtIBOxmOS9IsB1qxgqfM1YyAhnPQuu8+JpNpYnbk6JIGg
	tRCs5PgVYoBl2ZCK8romAsQliE54b/1nd4lTSvIRWn0puaQMFSkOSJyxyWZcaPfJnnrNlPg9L17
	qhsDA4rFpSvlwVERTrmlX6Nh5BpVGqE/mMaE6JAFJY5W7SYPi2113plbs19wevKqbj+O78QkOsX
	YggqeU0os01SJCLlj4acsT/3QhFjuiShqJ6v1Gwd3OQEsR4h
X-Received: by 2002:a05:6402:42c4:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6c16de19360mr294552a12.43.1796934635316;
        Thu, 10 Dec 2026 12:30:35 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:33 -0800 (PST)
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
Subject: [PATCH net-next v4 03/13] net: set xdp_headroom of the peer on XDP attach
Date: Thu, 10 Dec 2026 20:30:06 +0000
Message-ID: <5479a891cd715c147233b9013d84ddadf06f4fc5.1796916434.git.tianyi@cloudflare.com>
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

XDP needs XDP_PACKET_HEADROOM (256 bytes), but locally generated packets
only get needed_headroom. XDP on the peer of a veth or netkit device
then copies every packet. Generic XDP copies it in
netif_skb_check_for_xdp(), and native XDP on veth in
veth_convert_skb_to_xdp_buff().

XDP_PACKET_HEADROOM alone already brings packets close to a kmalloc
size limit. On arm64, an IPv4 UDP packet with 1414 bytes of payload or
more already moves from kmalloc-2048 to kmalloc-4096. Adding all of
XDP_PACKET_HEADROOM on top of a needed_headroom of 64 moves this limit
down to 1350 bytes. So the XDP part gets its own field, and only the
part that needed_headroom does not cover is reserved, at most 512 bytes
together with tx_extra_headroom. Raising needed_headroom instead can
regress other paths.

Jesper Dangaard Brouer suggested 192 bytes of headroom for generic XDP
and veth [1]. With 192 bytes, every IPv4 UDP payload up to 1472 bytes
stays in kmalloc-2048. That is a separate change, so this patch keeps
XDP_PACKET_HEADROOM.

Add xdp_headroom to struct net_device, next to tx_extra_headroom and in
the same units. Set it to XDP_PACKET_HEADROOM while the peer has an XDP
program, also on bond ports through netif_xdp_propagate().
dev_xdp_uninstall() does not reset it, as the peer device is soon
unregistered together with it. netdev_get_tx_extra_headroom() now
returns tx_extra_headroom plus the XDP part.

needed_headroom can change after the XDP program is attached, when a
bridge or openvswitch calls netdev_set_rx_headroom() on the peer.
openvswitch does it under ovs_mutex, without RTNL. There are three ways
to follow such a change:

- Recalculate the XDP part in netdev_set_rx_headroom(). This races with
  XDP attach and detach, and can leave the XDP part at 0 while XDP is
  attached.
- Compute it only on XDP attach and detach. This misses later changes.
- Compute it at each allocation. This patch does that, because it
  needs no update.

This removes the copy for generic XDP, unless the skb is cloned or
nonlinear. Native XDP on veth still copies, because a locally generated
packet has a kmalloc head, not a page fragment. There the XDP part only
makes the head larger, and skb_pp_cow_data() frees this head right
after the copy. The XDP part is set in native mode too, so that a
follow-up veth patch can remove the copy for XDP_PASS and XDP_DROP
without a change in the core. Slawomir Stepien and Maciej
Fijalkowski's generic skb XDP handling for veth RFC [2] would also
remove this copy.

[1] https://lore.kernel.org/all/afe441ca-d616-4132-ae68-95d3ae5e111f@kernel.org/
[2] https://lore.kernel.org/all/20261110101941.1059662-1-sst@poczta.fm/

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- Keep the XDP part in its own field and compute it at each allocation,
  instead of recalculating tx_extra_headroom (Willem).

v3:
- Mention in the commit message and the documentation that native XDP
  on veth still copies locally generated packets (Sashiko).

v2:
- New patch, replaces IFLA_TX_EXTRA_HEADROOM for XDP on the peer
  (Stephen).
---
 .../networking/net_cachelines/net_device.rst  |  1 +
 Documentation/networking/netdevices.rst       | 11 +++++++++++
 include/linux/netdevice.h                     | 10 +++++++++-
 net/core/dev.c                                | 19 +++++++++++++++++++
 4 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/Documentation/networking/net_cachelines/net_device.rst b/Documentation/networking/net_cachelines/net_device.rst
index 1a56a79ebda8..32045ab8b7a5 100644
--- a/Documentation/networking/net_cachelines/net_device.rst
+++ b/Documentation/networking/net_cachelines/net_device.rst
@@ -36,6 +36,7 @@ unsigned_short                      hard_header_len             read_mostly
 unsigned_int                        mtu                         read_mostly                             ip_finish_output2
 unsigned_short                      needed_headroom             read_mostly                             LL_RESERVED_SPACE/ip_finish_output2
 unsigned_char                       tx_extra_headroom           read_mostly                             netdev_get_alloc_headroom/__ip_append_data
+unsigned_char                       xdp_headroom                read_mostly                             netdev_get_alloc_headroom/__ip_append_data
 unsigned_short                      needed_tailroom
 netdev_features_t                   features                    read_mostly         read_mostly         HARD_TX_LOCK,netif_skb_features,sk_setup_caps(tx);netif_elide_gro(rx)
 netdev_features_t                   hw_features
diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
index d728d26076c6..ce4212812822 100644
--- a/Documentation/networking/netdevices.rst
+++ b/Documentation/networking/netdevices.rst
@@ -458,6 +458,17 @@ Packets built by ``__ip_append_data()`` or ``__ip6_append_data()``, raw
 packets with ``IP_HDRINCL``, AF_PACKET and AF_XDP copy-mode packets reserve
 ``tx_extra_headroom``.
 
+When the peer of a veth or netkit device has an XDP program, these
+packets also reserve the part of ``XDP_PACKET_HEADROOM`` (256 bytes) that
+``needed_headroom`` does not cover. The kernel sets ``xdp_headroom`` of the
+device to ``XDP_PACKET_HEADROOM`` when an XDP program is attached to the
+peer, and to 0 when it is detached. Stacked devices do not inherit
+``xdp_headroom`` either. This part is computed at each allocation, so
+after a bridge or openvswitch changes ``needed_headroom``, the next
+allocation uses the new value. Together with ``tx_extra_headroom``, this
+part is at most 512 bytes. Native XDP on veth still copies locally
+generated packets, because their head is not a page fragment.
+
 NETDEV_INTERNAL symbol namespace
 ================================
 
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 084fb1d28259..8669b01e38d6 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -1934,6 +1934,7 @@ enum netdev_reg_state {
  *	@tx_extra_headroom: Extra headroom for locally generated packets, for
  *			    headers pushed after the allocation, in units
  *			    of 4 bytes
+ *	@xdp_headroom: Headroom that XDP on the peer needs, in units of 4 bytes
  *	@needed_tailroom: Extra tailroom the hardware may need, but not in all
  *			  cases can this be guaranteed. Some cases also use
  *			  LL_MAX_HEADER instead to allocate the skb
@@ -2198,6 +2199,7 @@ struct net_device {
 	unsigned short		needed_headroom;
 #define NETDEV_TX_EXTRA_HEADROOM_MAX	512
 	unsigned char		tx_extra_headroom;
+	unsigned char		xdp_headroom;
 	struct netdev_tc_txq	tc_to_txq[TC_MAX_QUEUE];
 #ifdef CONFIG_XPS
 	struct xps_dev_maps __rcu *xps_maps[XPS_MAPS_MAX];
@@ -2783,7 +2785,13 @@ struct netdev_queue *netdev_core_pick_tx(struct net_device *dev,
 static inline unsigned int
 netdev_get_tx_extra_headroom(const struct net_device *dev)
 {
-	return READ_ONCE(dev->tx_extra_headroom) * 4;
+	unsigned int needed_headroom = READ_ONCE(dev->needed_headroom);
+	unsigned int xdp_headroom = READ_ONCE(dev->xdp_headroom) * 4;
+	unsigned int headroom = READ_ONCE(dev->tx_extra_headroom) * 4;
+
+	if (needed_headroom < xdp_headroom)
+		headroom += xdp_headroom - needed_headroom;
+	return min(headroom, NETDEV_TX_EXTRA_HEADROOM_MAX);
 }
 
 /* Headroom to reserve when allocating a locally generated packet for dev.
diff --git a/net/core/dev.c b/net/core/dev.c
index d44e7a24c1ac..d984d8abb9a2 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10638,6 +10638,21 @@ static void dev_xdp_set_prog(struct net_device *dev, enum bpf_xdp_mode mode,
 	dev->xdp_state[mode].prog = prog;
 }
 
+static void dev_xdp_set_peer_headroom(struct net_device *dev)
+{
+	struct net_device *peer;
+
+	if (!dev->netdev_ops->ndo_get_peer_dev)
+		return;
+
+	rcu_read_lock();
+	peer = dev->netdev_ops->ndo_get_peer_dev(dev);
+	if (peer)
+		WRITE_ONCE(peer->xdp_headroom, dev_xdp_prog_count(dev) ?
+			   XDP_PACKET_HEADROOM / 4 : 0);
+	rcu_read_unlock();
+}
+
 int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf)
 {
 	struct bpf_prog *old_prog;
@@ -10692,6 +10707,7 @@ int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf)
 	if (old_prog)
 		bpf_prog_put(old_prog);
 
+	dev_xdp_set_peer_headroom(dev);
 	return 0;
 }
 EXPORT_SYMBOL_GPL(netif_xdp_propagate);
@@ -10919,6 +10935,7 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 	if (cur_prog)
 		bpf_prog_put(cur_prog);
 
+	dev_xdp_set_peer_headroom(dev);
 	return 0;
 }
 
@@ -10945,6 +10962,7 @@ static int dev_xdp_detach_link(struct net_device *dev,
 	bpf_op = dev_xdp_bpf_op(dev, mode);
 	WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0, NULL));
 	dev_xdp_set_link(dev, mode, NULL);
+	dev_xdp_set_peer_headroom(dev);
 	return 0;
 }
 
@@ -13725,6 +13743,7 @@ static void __init net_dev_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, mtu);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, needed_headroom);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, tx_extra_headroom);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, xdp_headroom);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, tc_to_txq);
 #ifdef CONFIG_XPS
 	CACHELINE_ASSERT_GROUP_MEMBER(struct net_device, net_device_read_tx, xps_maps);
-- 
2.56.0

