Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199063;
	b=R40Gzd1XrWAgb0PK8HSjUGcne4eNXNMWep5iHf2dzn5Riwhbz/rWxPrk6iFG8nzkuO1k
	 iH1X7iGXrBPC5WASDblVLXZWNZcn6LWDFYmtMfLJP07HguP++7wGnE/niqZqCuZ0wE6HB
	 g8qTqNVLGlCcWVa9ligSyDyBcJcNH/zwtNhnPRkH6JCtfgDjHa762kZDADi+DXd2Xfh8L
	 UNWW9Y3tV9N9RTyMQKthxBVXZBUY2SIiv9RViBg90ijoO3UorwIvxzbChzcLvpyuHuaUb
	 tYG0VfLk0nD5NXdYaTHu1QOXczhSnj5dr2kjBDUisLqYpC77WtTkrRGfb16LechmvXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199063;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:DKIM-Signature:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=0WM+lSU2T8L/uSNIUVQMPAoP0h+VklOI5xG7blYJkUo=;
	b=toqB8hMQ+z+G/9Pdxgf9XrvWFk8FqWdsO0CYSvulzYyHcmdC/dxZR449ZZy/T8p3W8Vy
	 pZvJCIYk1rHBWzFlkq9l/124BS6mgPKN/SvBuldl70ilw7sbbVuSuOGm4N+2gMfQOWjWR
	 Jsd3K05DifNBInAoLB8FxMpTAgse9oMmZwtiF2jDiAsMz5K7lOTIpkvTgxuZ7Srr/k96K
	 s1Vp7oQikR5W3dDAVm5Ge8nsOEg0nUL5jcTn7pCUcI8LdbMp9cDcPWFmqZcnplstDBwFG
	 J3becug1DX2E9zJwlpJvzKjU865eYA1W4Qrbn97gvhpmy4FVnz0APYfW5tUoQhPg21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=KzjaHj3w;
	arc=none smtp.remote-ip=136.175.108.212
Received: from mail-108-mta212.mxroute.com (mail-108-mta212.mxroute.com [136.175.108.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22F8606A32E
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22F8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=KzjaHj3w
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta212.mxroute.com (ZoneMTA) with ESMTPSA id 1a271693d74000d084.018
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 21:57:32 +0000
X-Zone-Loop: c0ecd47def5af0dfe9de9a7a510af385fc54f09328fa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=0WM+lSU2T8L/uSNIUVQMPAoP0h+VklOI5xG7blYJkUo=; b=KzjaHj
	3wajtFyJJb0q+B7ch8l2cmx5IStwueZ4IyT+HymnRRLjDVwLnj9peNqGrBzkPf1tT2QpvUm72plB7
	22cvfHYfXduciN3/jqXUroh29WRm4VYTmiuqgyyOZKNgyvWIv4Pcx0HKDFB/hv2mgbmtYLt2gaP7N
	gAzRvoZgSSgIAfZuQweuCGdi0miak1exo+NNfyiRTBrK+Q17fFakF1A82bCIa6EteZhazddMmLFZI
	yRLZpM8ulGk8OpC6DWdu2qidsDI8WnvXmAbU73dE4XYRDjHrppK3q+6o/zihPLD3R9mxfPwxjGEU/
	/3E1D5oE07fQBd2nyuy6m6VFDmNA==;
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
Subject: [PATCH bpf-next 1/3] bpf: Use synchronize_net() in tcx_entry_sync() and netkit_entry_sync()
Date: Sun, 13 Dec 2026 22:57:07 +0100
Message-ID: <20261213215709.286145-2-valentin@devling.xyz>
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

tcx_entry_sync() and netkit_entry_sync() wait for a normal grace period
after a program or link is detached, and when a device with programs is
removed. Every caller holds RTNL for the whole wait, so closing many
links, or removing many devices, holds RTNL for one grace period each.

Use synchronize_net(), which waits for an expedited grace period when
RTNL is held. That gives the same guarantee sooner, at the cost of one
IPI to each CPU that is not idle.

1,000 TUN devices or netkit pairs with a link each, on an 8-vCPU KVM
guest (HZ=1000) with one vCPU spinning in user space, median of 3 boots:

                              before   after
  tcx, closing the links      6.23 s   15 ms
  tcx, removing the TUNs      6.56 s   0.21 s
  netkit, closing the links   4.35 s   15 ms
  netkit, removing the pairs  6.42 s   0.39 s

The 1,000 tcx detaches sent 1,000 IPIs to the spinning vCPU and took
3.3 ms of its time.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/all/DMV63QDBPR8M.OQPRTU7QTUUC@gmail.com/
Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 drivers/net/netkit.c | 2 +-
 include/net/tcx.h    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
index 75a1a561e5a..18bb7a3b205 100644
--- a/drivers/net/netkit.c
+++ b/drivers/net/netkit.c
@@ -705,7 +705,7 @@ static void netkit_entry_update(struct net_device *dev,
 
 static void netkit_entry_sync(void)
 {
-	synchronize_rcu();
+	synchronize_net();
 }
 
 static struct net_device *netkit_dev_fetch(struct net *net, u32 ifindex, u32 which)
diff --git a/include/net/tcx.h b/include/net/tcx.h
index 23a61af1354..226d855babc 100644
--- a/include/net/tcx.h
+++ b/include/net/tcx.h
@@ -50,7 +50,7 @@ static inline void tcx_entry_sync(void)
 	/* bpf_mprog_entry got a/b swapped, therefore ensure that
 	 * there are no inflight users on the old one anymore.
 	 */
-	synchronize_rcu();
+	synchronize_net();
 }
 
 static inline void
-- 
2.53.0

