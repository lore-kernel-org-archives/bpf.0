Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199068;
	b=a8/GtzTp3oWENN477Fm6Rw32pfHMsErwzzSzPKHqha6x+SP3gRVTl/0UgrxDjoexHjgW
	 QtPQ+aCftgUwZWntOdfMyp5kG+a1/N9jo5tBK2/L2GD6MDXR8RfnmGPtCMU/Dz7rH0EiB
	 Z18LgX+K4xqX/Y7jnVBWSKTI2B4L8zcOFbgytIjutZlbLOs2PnJOig87QyqmVUkM33jED
	 6A7IpogLWHWY+fXeoEfc3NvN2IjzEf57QQ8urcntbmIwfLKsH6P5BzCTSgSaTtyhFD9Ra
	 t4gjCIqoXqDT6SZqxMU2/nKu1WonQ9GeKKpTVLoBRYsa0xBhomFS/MN7fP4+IPV/qtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199068;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:DKIM-Signature:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=s8h1h3B2Kh22NCijg0oSfWhnwiqWLvb37ZyAdGe81q4=;
	b=FUTvH91LMi34m7LW39luAuRoqy6ledurImSQpkc87/Fcz7CfItq73Y6vQ0bqWfofbh8C
	 AC1dtRoR6P1lhD+M01d8SdyYl+5PAXAt+sxN6mqrigCuJBYtbinz3lMfro3ak4pDkC5/B
	 R+CVHciEythTdmHuvepC8/nXVydeoVwLQfgNoN+2WrXZA0wkmSXgxHWwDf8d9n8LIhuDd
	 FFqMcYqZzD3B4J0hjFU6/15PXtP9yhGXCg388wW05CV8Q8Co9TkDxqPPB9VpDuxmtPuZx
	 EEUh4F2VEhbiKtjXFt7ZqDVWkH4McHg4VmeXqEs/HG8Mp/sn8AXMcjI2G8/QKsXw8Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Rp6f2ZqQ;
	arc=none smtp.remote-ip=136.175.108.249
Received: from mail-108-mta249.mxroute.com (mail-108-mta249.mxroute.com [136.175.108.249])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31020606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31020606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Rp6f2ZqQ
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta249.mxroute.com (ZoneMTA) with ESMTPSA id 1a271694eed000d084.018
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 21:57:36 +0000
X-Zone-Loop: 2d89c383d2c0314f58b11890b4a2b8dc377976c0515a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=s8h1h3B2Kh22NCijg0oSfWhnwiqWLvb37ZyAdGe81q4=; b=Rp6f2Z
	qQsskSNXv8VsjPUtqJONf0KjEFXaH1yNFZRhx69CtSojeGDEzyFVaJcPsr0zTBVp+oP0uKrcrqRSR
	fCUGQfSdBMG5fSwVRJcDN705lc/YzIWN8Ny+8L2tfrs3/rwqHF86z0F7Tj6kazAoJOJ18lUTPbCK4
	0LMWH7K/AEArIf5vusx/rBQdTdNilaDmkC+TFHZ0TtAtXuPb4o7pG40hiwbVIhxgH+dqj/byOnPYb
	hGASMRIOeLI5HZW7QV7m5vx72q5ATL2ekOEvyAABNOulfgvWxT3txyu3aUecNVGXRekXnuHYg4Cjp
	XC+yUYoK7azlp8K/DAYyKCOIjDwQ==;
From: valentin <valentin@devling.xyz>
To: Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Alexei Starovoitov <ast@kernel.org>,
	bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Qi Wu <shijing.wuqi@linux.alibaba.com>,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH bpf-next 2/3] netkit: Do not wait for a grace period in netkit_release_all()
Date: Sun, 13 Dec 2026 22:57:08 +0100
Message-ID: <20261213215709.286145-3-valentin@devling.xyz>
In-Reply-To: <20261213215709.286145-1-valentin@devling.xyz>
References: <20261213215709.286145-1-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

From: Valentin D'Emmanuele <valentin@devling.xyz>

netkit_uninit() runs in the loop of unregister_netdevice_many_notify()
and calls netkit_release_all(), which waits for a grace period for each
device that has programs, an expedited one since RTNL is held.

No CPU can run the programs at that point. Every removal of a netkit
device that can have programs goes through netkit_del_link(), which
clears the peer pointers of both devices, and netkit_xmit() runs the
programs only after it has found the peer. The synchronize_net() that
unregister_netdevice_many_notify() does before the loop has waited for
any CPU that found the peer before. The programs are freed after a grace
period, and the bundle is part of the device, which is freed after the
removal.

Removing 1,000 netkit pairs, each primary with a link, takes about as
long as before, 0.38 s, but a busy CPU gets 12 IPIs instead of 1,012
(8-vCPU KVM guest with one vCPU spinning in user space, median of 3
boots).

Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 drivers/net/netkit.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
index 18bb7a3b205..d587a516e6a 100644
--- a/drivers/net/netkit.c
+++ b/drivers/net/netkit.c
@@ -1048,7 +1048,10 @@ static void netkit_release_all(struct net_device *dev)
 	if (!entry)
 		return;
 	netkit_entry_update(dev, NULL);
-	netkit_entry_sync();
+	/* No wait: netkit_xmit() runs the programs only if it finds the
+	 * peer, which netkit_del_link() cleared before
+	 * unregister_netdevice_many() waited for readers.
+	 */
 	bpf_mprog_foreach_tuple(entry, fp, cp, tuple) {
 		if (tuple.link)
 			netkit_link(tuple.link)->dev = NULL;
-- 
2.53.0

