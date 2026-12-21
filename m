Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847058;
	b=Xgb7KRIjNuF5hiJChP1fg2KFtBMC8w/TwuCYyofCpf7YGzHinqihgYYCnhx4hEsbFkwI
	 XkFBYU3OM+v34F3H4vPv+jsIKg9SKcX5l6geKrvZ8lYUkXAJkDnEfNpnpMjspWO3aQNU0
	 eF8lZw0m3rgi6PFBN1U6UWbRnvx+L9L9CfEGvvPUaDMZ4+aFJ2jjwKGyLNGkl2O9pmuU/
	 KTx0lShyq79atDqAXm6/G19jfK/G3GR1hKF/U22TKHiqTKfPyEjdCiE/08znssy0dC5AI
	 q/3ETmTABqd91CFXtQFpFoofjXXJp+K95VuLayE+80bPATkK00ipjk1MOFNdU8uLKJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847058;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=wRqPROV17kQwIxcEpmgX9gfoqAZsLOJmPnCEsG4DVVE=;
	b=BXSvaEw03610iWCuwTPLVmEKJvvUnD1f0Xpjn8DcTAK8BnTwPfbrqETHWTDLSa/Lh07i
	 +g8wQ4JHucgg7Oj/9gO+CKnK0764Ee/PeokyG1cdAMF+KnJ7htjOmPAWKaGf9KwlVG5J4
	 FLCvPM0mIvNs7PqnbUF8T0MTrZ6na67oYRgwrPm3B0vMpnwOfMkkWYB1f1yG5g9XlQWKA
	 HtyB3cuqDA5OTT2My+uaGrxGDNw0A97U/4eXvMUJOirsAYCmwS5jRR5Q5Eqtf9O08N3su
	 fLaPlUwEc5Rwa3idtVQBCYUnTZQhY4IsDl9KTkD0xDNWJ56jJKN87V/uz3AmLcmIp1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J6p5fn2F;
	arc=none smtp.remote-ip=95.215.58.112
Received: from mta1.migadu.com (out-112.mta1.migadu.com [95.215.58.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001E0606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 09:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J6p5fn2F
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=J1ESGkT3YlWi8Ak0bzIMowu9x1hcZcTUNnOM4VQadrI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847055; v=1; x=1798451855;
 b=J6p5fn2FDkClA1RfU40++eYRVAA8ed+Vf8BUnu3DIVIP3aXTxna9Zbk/7fZoUkhOupALK+Px
 JGvGGPGOLiLHMx15k8vRgINAScoOfzbY5ufHtxPKGNCR4F2ZBgWqOC42NoJHpqwLFrERZPT6wjO
 RSUP33ELQmIL2rRWd8FvyDZo=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 757af507f9034213;
	Mon, 21 Dec 2026 09:57:35 +0000
X-Mizu-Trace-ID: 757af507f9034213
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 21 Dec 2026 04:57:25 -0500
Subject: [PATCH bpf-next] bpf: Use synchronize_net() for XDP dispatcher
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
Message-Id: <20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev>
X-B4-Tracking: v=1; b=H4sIAAT4KGsC/x3MQQrDIBBA0auEWXcgTiCmvUrowujYzMaKI8EQc
 vdKlw8+/wLlIqzwGi4ofIjKN3WYxwB+d+nDKKEbaKTZEBmM7Cq2kDGIZlf9zgX1TB4TV7QzLWY
 a7dMuFvoiF47S/vsVthx71Cq87/sHYbelQ3gAAAA=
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
RTNL and keeps the normal grace period.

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
Nikolay's multi-program XDP series [1] reworks XDP attachment and
leaves batching these dispatcher waits to a follow-up. This change does
not depend on it and can go in first; batching still applies on top.

[1] https://lore.kernel.org/r/20261217134102.1002987-1-razor@blackwall.org
---
 kernel/bpf/dispatcher.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/dispatcher.c b/kernel/bpf/dispatcher.c
index 79f0c222c5834..feb15d2c11307 100644
--- a/kernel/bpf/dispatcher.c
+++ b/kernel/bpf/dispatcher.c
@@ -4,6 +4,7 @@
 #include <linux/hash.h>
 #include <linux/bpf.h>
 #include <linux/filter.h>
+#include <linux/netdevice.h>
 #include <linux/static_call.h>
 
 /* The BPF dispatcher is a multiway branch code generator. The
@@ -128,7 +129,7 @@ static void bpf_dispatcher_update(struct bpf_dispatcher *d, int prev_num_progs)
 	/* Make sure all the callers executing the previous/old half of the
 	 * image leave it, so following update call can modify it safely.
 	 */
-	synchronize_rcu();
+	synchronize_net();
 
 	if (new)
 		d->image_off = noff;

---
base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
change-id: 20261221-feat-xdp-dispatcher-sync-net-762813079787

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

