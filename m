Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933488;
	b=GKKN3LzqapqEydwSxhbWn2RbCk9jxOXTuvXYpq/kyf4Dtvtee6J+OdeAXhs4eC1FKiSi
	 oIHh9GhIZ86UXL9q4/53BTP1k/X9qTHUgBGHB8wxOKJ2dHm/zo2aS6PNSkOdeaiDXL58t
	 sfpEomWK1QdZXkVg8ilJB4iTnk8lBdgyh7Y4m8ZPnGfvVj43cRhz+gwI9QX4IDefWio8o
	 k7lhQHzxA5fdT5aSXsRD3h9kkQ65k4ukZdO0opsML8a4BQ1qPvxzmorA+zPn/94dhFNn0
	 lhXB5x7NaJOhZ2iKp4GAfnDSaHo6VL+XB9v5waD0+zjnm1c0L9D5SsN1CPzqfrU8giw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933488;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=nUsY/+EAMoxk6eNuDuhrtuL3vSHhYxsQLE1RK0qQQJc=;
	b=zkWNtQqb56H4NenN9ZuQjdaOCe3aPXSp3ubg0mFcXdwU2ro02vjhZCUHxmFtAlVmtPoT
	 N22aGovkVXxOFQZaktW6yY0pG55eJb0qRDIVFDY1gcUth6xVVz0K09+5TAE66FH6Li38a
	 GLVAkvLfCFc+snT24Rnyh1P5Ry6tzx3yMJhkoHoteLFTWj1JxLTXl/lsF9k293E0ZeVaL
	 Ts9Cmx7O6XchISbTHS1gbCcxFppteTkhXEr0Yy2avkIbQOQfXPfnV/gXzL1yrubeakjpT
	 5B9bheyJ6o8AJG1YEQuYzXIlzZp4SdvwV15uW/oOi4s0YR8n5SAfQbZ386D758+wOsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dMjPMN+S;
	arc=none smtp.remote-ip=95.215.58.191
Received: from mta1.migadu.com (out-191.mta1.migadu.com [95.215.58.191])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4808E606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 09:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4808E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dMjPMN+S
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LARPgMSPfFdABZSbQ3fin7PNt2+IDgJLr/DUK+3x3tw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797933481; v=1; x=1798538281;
 b=dMjPMN+SdqTzrnZTb/H36Xv6SjvhBSyk1sLE9lJKsKU9T0Vkl5JMjM5M3U28cesND0asTTs3
 R6gJ2U6t4H93tC8kaeQLW5WbeMmZAZ4FO9UOGpI0WXYhpiTszQZYul10L/yy/wDdgOiLTVghBBG
 YIUXgQ9bYbkGH6JzOaDhLjKw=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a6ceb1a8ae1c4d1c;
	Tue, 22 Dec 2026 09:58:00 +0000
X-Mizu-Trace-ID: a6ceb1a8ae1c4d1c
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 22 Dec 2026 04:57:47 -0500
Subject: [PATCH bpf-next v2] bpf: Use synchronize_net() for XDP dispatcher
 updates
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-feat-xdp-dispatcher-sync-net-v2-1-65f2d86e5874@linux.dev>
X-B4-Tracking: v=1; b=H4sIAJtJKmsC/42NQQqDMBBFryKz7hST0kS76j2Ki2gmdaBESdIQE
 e/e4Am6fLzP+ztECkwRHs0OgTJHXnwFeWlgmo1/E7KtDLKVSkgp0JFJWOyKluNq0jRTwLj5CT0
 l1Ep24tbqXncaamIN5Lic+ReMq6ujkmCoZuaYlrCdv1mc/r+LLFAgtaMRUt2V6t3zw/5brpYyD
 Mdx/ABHET8Q0gAAAA==
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, 
 Nikolay Aleksandrov <razor@blackwall.org>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Attaching or detaching an XDP program updates the XDP dispatcher, and
bpf_dispatcher_update() then waits for a grace period so that callers
leave the old half of the image before the next update rewrites it.
dev_xdp_install() reaches it with RTNL held.

That wait is a normal synchronize_rcu(), so every XDP attach and detach
holds RTNL for a full grace period, and so does device removal for each
device and mode with a program attached. This was found by timing XDP
link creation and close on a guest and tracing synchronize_rcu() with a
kprobe, which fires once per attach and detach from
bpf_dispatcher_change_prog().

Use synchronize_net(), which expedites the grace period when RTNL is
held, as tcx_entry_sync() and netkit_entry_sync() do. Readers run XDP
programs with bottom halves disabled, which an expedited grace period
waits for as well. BPF_PROG_TEST_RUN updates the dispatcher without
RTNL and keeps the normal grace period. Kernels built without
CONFIG_NET have no synchronize_net() and keep synchronize_rcu().

Creating and closing a BPF_XDP link 200 times on a 32-vCPU guest,
the first of two alternating runs per kernel gives (medians):

  operation               before (ms)  after (ms)  change
  attach, dummy, generic         8.01        0.26  -96.8%
  attach, veth, generic          8.01        0.24  -97.0%
  attach, veth, native           8.01        0.21  -97.4%
  detach, dummy, generic         3.99        0.26  -93.5%
  detach, veth, generic          3.99        0.24  -94.0%
  detach, veth, native           4.00        0.23  -94.3%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Keep synchronize_rcu() without CONFIG_NET, which has no
  synchronize_net() (Sashiko review)

v1: https://lore.kernel.org/r/20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev

Nikolay's multi-program XDP series [1] reworks XDP attachment and
leaves batching these dispatcher waits to a follow-up. This change does
not depend on it and can go in first; batching still applies on top.

[1] https://lore.kernel.org/r/20261217134102.1002987-1-razor@blackwall.org
---
 kernel/bpf/dispatcher.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/dispatcher.c b/kernel/bpf/dispatcher.c
index 79f0c222c5834..9c6a04f5c1366 100644
--- a/kernel/bpf/dispatcher.c
+++ b/kernel/bpf/dispatcher.c
@@ -4,6 +4,7 @@
 #include <linux/hash.h>
 #include <linux/bpf.h>
 #include <linux/filter.h>
+#include <linux/netdevice.h>
 #include <linux/static_call.h>
 
 /* The BPF dispatcher is a multiway branch code generator. The
@@ -128,7 +129,10 @@ static void bpf_dispatcher_update(struct bpf_dispatcher *d, int prev_num_progs)
 	/* Make sure all the callers executing the previous/old half of the
 	 * image leave it, so following update call can modify it safely.
 	 */
-	synchronize_rcu();
+	if (IS_ENABLED(CONFIG_NET))
+		synchronize_net();
+	else
+		synchronize_rcu();
 
 	if (new)
 		d->image_off = noff;

---
base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
change-id: 20261221-feat-xdp-dispatcher-sync-net-762813079787

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

