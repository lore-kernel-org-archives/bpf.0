Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514875;
	b=EZth+M+8ArhXQe2Q05QaecLoAqZSfD4UjOgqTZUDFWu1ejARlbxxJRmSeii2rwfuJEKx
	 N6IKPlhMHRGrIg41dkk/SGs2CP6UCFupc2O47q+yuX+L+lX0Z28zP2ydOtAYKvYOVeiIe
	 hjV1Loi8MiuA4NUuC9zdlZaSTexkNzD3BPxi81JoKnxBwbYrpJM3hfRw3K4UwwC3nCnZh
	 ckGpgXHvx9OeqfkEcLtkHhuc/4cfg5sVjSQFsqiowJ+Iua/HGbaJzoQ50XEhqol/Lz12l
	 uGwZ6YmwC8JqFTEpq2LRUC7Omw0sXXtrxecBpDuAeQUKLV45c64UXjOzO+Mmr9ath+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XcUzebkFbWdJTnir91lLB6dWb/4wNjzIwOngTIICB8g=;
	b=YHtAVpygYe6dfWkYt59ckhwaxbruXuXbKgKZlB8je2LNV7WPnPbD1OkMS0CJb8BgrCGy
	 O12et4Y1hc4/tG0MjblAmu3j967psjZHE5IRYGnelOH0xE40+0Z55nUGyleVCHM/SDrDG
	 Cns2yVKszCFeQIavtkboU7pZS6IoaFXFuUGScjGxoa8J8QJ8neV0cjF6ufA1dCPaLJcgb
	 apEXXXMxJdkdt8JY0uNUwwwBH74Wn+PlEmSb9h3jC+kzDvaCwYKdnpk1kPOvlyQh13wkP
	 CX1usZzo6EXUmIkpXc3vCcAlJqcDliqby7V27EwzPKdyHLZnJOn+cpbA7qmCcSi13nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=HQ14SvmI;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25892606A68A
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25892606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=HQ14SvmI
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491846221ffso562675f8f.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 05:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514873; x=1798119673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XcUzebkFbWdJTnir91lLB6dWb/4wNjzIwOngTIICB8g=;
        b=HQ14SvmIetbv7lzYoGHOY4YVoFslcvSWUsvfU7Gi+UvPtD2H+DEgui5TganTK7tk6+
         jzMdfZv7bA68YKVKgCQaXt11+xAa1i5SGCe1X7r6q5e82FA2CapqB4CCJTiOSuG8Qzdt
         VcuoyJ2B+bCeTkvMA3DRtOvCtASDvMgEyp9CBvcmCX49ymIC0nHQ3JHNTZd2u3vbKttb
         xSilDeX0Krq3fOQ6sdm4t+eBDS7Fz3vykzBOltN/lWDZDegQBzgxm5BBp9WFrklV4HRn
         jY+kTlPHPio4xUj/hXcolfjbGExtXBWaJiyYeeQUe2Kbe+QnZDfAYnovBZGEFYngSflQ
         4Qig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514873; x=1798119673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XcUzebkFbWdJTnir91lLB6dWb/4wNjzIwOngTIICB8g=;
        b=2FXNuOAh8J2yhFBB55PvwF0DYGYV7Z3b/pVYprPv20VnTSSBoM6UBzVbSaWzGbOpWJ
         cevfaNpv8mfKPjJeNjmElaEOFzwCsGizRRNhBgE/rU7bHX591HIIvy/51PtSJaYh5jgk
         s4Ln2zD3XUe2u7y78ISDCKZ7Eh0pgQxqnCG4rLg3tA0KXsxE6Xw5z+4T5yPx2HTwyF2O
         HfsSN+wF51ZoELkPQgyY2ZjcDyGBCHE23ISZoEfYAy5QTv00wqFX0LHyXTx3GguZQUYT
         U6nG9mOZZuSb8bHExZGq9tjRcqyQFkd4vK6ZWgBlT27hgzNTyLwjI51+HNbcO3cO2838
         6T/Q==
X-Gm-Message-State: AB4q+uHP2gB5jJBbrBXlWqGkA9TjNrsKafT6DIvHvLR7+ftjj0JJOxbX
	KgGmLAzG2isJPgych7IpUcWyNxT6bTHd/StM/RqplM4Jp0GqrpaOzFzk0LIu2BF2e4TGSn78HRK
	L/7ib
X-Gm-Gg: AZFdTZdap1Kn3gIKpWsgRKeUEemUNu0tu0YejCCdYMRzpzRaIYsL/kl2vocZNNdc5At
	Por+Zc1zURkMMPo4UcjdkjT2MwZ4AJW6/ASH45NnLKxFZ5mwR8Jp/atU8/9D5PerUv4eRKtVN+H
	faI1i8648zTrm9L9ObpZOdK/5g5+NLR6f/wBx11FKZluEUk1hDyksgRjwlcB+WKEPyprfC8OTLo
	JuXGQI3ZXX6jf3rUJa04Usa/tNbeeUEPc6kmqW4GGvEB5rHlvs56H7LA8qXhmR5vzr6L2VBKtov
	sNVebS3gZiZjpL5LN6NrbMVfkUrvr2bciafweYBJ9VbUzVwQfTXLiVDVPuXvdpMaI/RSO2XpKrt
	GfQYcwX59RHAnEuSSgbaBMKgUF3+2TjS+IMeQm9j92kX4dH1eVEhU7+bvw6RdLZ+bdkd72lM5jC
	R847cNchWg/gwvo3AO+ZqxLumxhSaLqrwZXElQHXxKuUXyvtZdynLZx5Huu8ObMZB8GZ9/u3ahl
	Y5+8LVgCZbfxu2fQ+OSxD2X7pNKGeJ1T6aJfRVxsEVTjECnxsERVXIlAoPP8E6Nz/NFI6Cic3sG
	MSyaBTxulzMOd808YZlqKWih4e0xT9Hb5tnSXgvwEAgVYCb5Y0J63R3U04ffua8ZgtbI/EIn
X-Received: by 2002:a05:6000:1846:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4ec1e2384ebmr3684521f8f.36.1797514873402;
        Thu, 17 Dec 2026 05:41:13 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5c3280b0sm14200994f8f.39.2026.12.17.05.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:12 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 06/12] net: run the legacy XDP program after multi links
Date: Thu, 17 Dec 2026 15:40:56 +0200
Message-ID: <20261217134102.1002987-7-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

Let the legacy program, attached through netlink or a BPF_XDP link,
share a device and mode with multi links instead of failing with
EBUSY, so existing XDP users keep working and do not have to move to
multi links before anyone else on the device can use them.

The legacy program runs after the links. Its owner knows nothing about
XDP_NEXT, so whatever it returns stays the final verdict, XDP_NEXT
included, which drivers treat as an invalid action. A program cannot
be both a multi link and the legacy program of the same mode, so it
never runs twice on one packet, and its native fragment support must
match the chain, as the driver sizes its buffers for the wrapper.

While links are attached, changing the legacy program only swaps the
program the wrapper runs at the tail, so the driver is not
reconfigured. When the last link goes, the legacy program is installed
directly again, so a device without links does not pay for the
wrapper. If the driver refuses, the wrapper keeps running the legacy
program alone. Link release cannot fail, so a driver that refuses to
remove the wrapper on release of the legacy BPF_XDP link leaves it
running an empty chain, as on release of the last multi link.

A new legacy program waits for an RCU grace period if a link changed
within the last one, otherwise a program just moved from a link to the
legacy slot could run twice on a packet already in the wrapper.
Changing the legacy program next to links is rare, so the occasional
wait does not matter.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v3:
 - Clear the legacy tail whenever the chain is freed, after waiting for
   packets still in the wrapper if the legacy program is still at the
   tail. A bond slave that kept the wrapper after a failed propagation
   called the legacy program after it was freed (Alexei)
 - Store the legacy tail before the driver publishes the wrapper, with
   smp_wmb(). gve publishes it with WRITE_ONCE(), so on arm64 a packet
   could see the wrapper without the tail and skip the legacy program
   (Alexei)
 - Take the flags of the reinstall from dev_xdp_mode_flags (sashiko)
 - Hold a reference on the legacy tail. Every change of the legacy
   slot in bpf-next updates the tail first, but netif_xdp_propagate()
   in net-next (f564749b3b26) replaces the slot program of a lower
   device and drops its reference without updating the tail
 - Drop the dispatcher user of the legacy program from the program in
   the legacy slot rather than from the tail. netif_xdp_propagate() in
   net-next moves that user to the program it installs without updating
   the tail, which left that program with an extra dispatcher reference,
   so it was never freed
 - Wait, if a multi link changed within the last RCU grace period,
   before the wrapper runs a new legacy program while multi links are
   attached. A member detached or replaced in place and then attached as
   the legacy program could run twice on a packet already in the wrapper
   (sashiko)
v2:
 - Run the legacy program from an RCU tail pointer that the wrapper
   calls after the members, registered in the XDP dispatcher like
   them, as the member snapshots are gone (patch 5)
 - Reinstall the legacy program when the last multi link goes, and keep
   the wrapper, with a warning, only if the driver refuses it; the next
   change of the legacy program then installs it directly. A device
   that once had multi links kept the wrapper, paying an extra hop per
   packet and a dispatcher slot, and in generic mode the legacy program
   lost its fragment support. Packets still in the old wrapper run the
   legacy program as well (sashiko)

Notes to Sashiko:
 - XDP_FLAGS_UPDATE_IF_NOEXIST succeeds with multi links attached and no
   legacy program. By design: the flags only apply to the legacy
   program, which replaces nothing; documented in xdp-multi.rst
   (patch 12).
 - A driver refusing to remove the wrapper on release of the legacy
   program's BPF_XDP link keeps running it with an empty chain after
   the device drops the chain, as for the last multi link.
 - A netlink XDP detach with only multi links attached succeeds and
   leaves the chain running. By design, see the previous patch:
   xdp-multi.rst (patch 12) says netlink manages only the legacy
   program and removing it leaves the multi links attached.
 - Updating the legacy program's BPF_XDP link while a chain exists
   does not run dev_xdp_check_upper(), as without a chain. Netlink
   attach checks it in dev_xdp_attach() before xdp_mprog_set_legacy().
 - A generic chain runs on linear packets, so a fragment capable legacy
   program sees linear packets while multi links share its device. By
   design: xdp-multi.rst (patch 12) says generic mode chains require
   linear packets and run the legacy program after the multi links.
   The legacy program gets its fragment support back when it is
   reinstalled on the last detach.
 - If the driver refuses the legacy program on the last detach, the
   wrapper keeps running it as the only program until the next change
   of the legacy program installs that directly or a legacy detach
   removes the wrapper. A new multi link joins that chain.
---
 net/core/dev.c       |  21 ++++---
 net/core/xdp_mprog.c | 135 ++++++++++++++++++++++++++++++++++++++-----
 net/core/xdp_mprog.h |  21 ++++++-
 3 files changed, 153 insertions(+), 24 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 62f58b4f36c8..6729cd44e376 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10723,14 +10723,15 @@ int dev_xdp_setup(struct net_device *dev, enum bpf_xdp_mode mode,
 static void dev_xdp_uninstall(struct net_device *dev)
 {
 	struct bpf_xdp_link *link;
-	struct bpf_prog *prog;
 	enum bpf_xdp_mode mode;
+	struct bpf_prog *prog;
 	bpf_op_t bpf_op;
+	bool multi;
 
 	ASSERT_RTNL();
 
 	for (mode = XDP_MODE_SKB; mode < __MAX_XDP_MODE; mode++) {
-		xdp_mprog_destroy(dev, mode);
+		multi = xdp_mprog_destroy(dev, mode);
 		prog = dev_xdp_prog(dev, mode);
 		if (!prog)
 			continue;
@@ -10739,7 +10740,9 @@ static void dev_xdp_uninstall(struct net_device *dev)
 		if (!bpf_op)
 			continue;
 
-		WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0, NULL));
+		if (!multi)
+			WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0,
+						NULL));
 
 		/* auto-detach link from net device */
 		link = dev_xdp_link(dev, mode);
@@ -10774,11 +10777,8 @@ static int dev_xdp_replace_legacy(struct net_device *dev,
 {
 	bpf_op_t bpf_op;
 
-	if (dev_xdp_mprog(dev, mode)) {
-		NL_SET_ERR_MSG(extack,
-			       "Can't attach an XDP program while XDP multi links are attached");
-		return -EBUSY;
-	}
+	if (dev_xdp_mprog(dev, mode))
+		return xdp_mprog_set_legacy(dev, mode, prog, extack);
 
 	bpf_op = dev_xdp_bpf_op(dev, mode);
 	if (!bpf_op) {
@@ -10894,7 +10894,10 @@ static int dev_xdp_detach_link(struct net_device *dev,
 	if (dev_xdp_link(dev, mode) != link)
 		return -EINVAL;
 
-	WARN_ON(dev_xdp_replace_legacy(dev, mode, NULL, 0, NULL));
+	if (dev_xdp_mprog(dev, mode))
+		xdp_mprog_release_legacy(dev, mode);
+	else
+		WARN_ON(dev_xdp_replace_legacy(dev, mode, NULL, 0, NULL));
 	dev_xdp_set_link(dev, mode, NULL);
 	return 0;
 }
diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
index 8eb7c52cfa5d..ee9ca95ff1a2 100644
--- a/net/core/xdp_mprog.c
+++ b/net/core/xdp_mprog.c
@@ -12,6 +12,7 @@
 
 struct xdp_mprog {
 	struct bpf_mprog_entry __rcu *entry;
+	struct bpf_prog __rcu *legacy;
 	struct bpf_mprog_bundle bundle;
 	struct bpf_prog *wrapper;
 };
@@ -46,6 +47,9 @@ static unsigned int xdp_mprog_run(const void *ctx, const struct bpf_insn *insns)
 		if (act != XDP_NEXT)
 			return act;
 	}
+	prog = rcu_dereference_check(chain->legacy, rcu_read_lock_bh_held());
+	if (prog)
+		return __bpf_prog_run(prog, ctx, BPF_DISPATCHER_FUNC(xdp));
 	return XDP_PASS;
 }
 
@@ -98,15 +102,28 @@ static void xdp_mprog_commit(struct xdp_mprog *chain,
 			     struct bpf_mprog_entry *entry,
 			     struct bpf_mprog_entry *entry_new)
 {
-	if (entry != entry_new) {
+	if (entry != entry_new)
 		rcu_assign_pointer(chain->entry, entry_new);
-		bpf_mprog_defer_sync(entry);
-	}
+	bpf_mprog_defer_sync(entry);
 	bpf_mprog_commit(entry);
 }
 
+static void xdp_mprog_set_tail(struct net_device *dev, enum bpf_xdp_mode mode,
+			       struct xdp_mprog *chain, struct bpf_prog *legacy)
+{
+	struct bpf_prog *old;
+
+	if (legacy)
+		bpf_prog_inc(legacy);
+	old = rcu_replace_pointer_rtnl(chain->legacy, legacy);
+	bpf_prog_change_xdp(old ? dev_xdp_prog(dev, mode) : NULL, legacy);
+	if (old)
+		bpf_prog_put(old);
+}
+
 static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
 			     struct xdp_mprog *chain, struct bpf_prog *prog,
+			     struct bpf_prog *legacy,
 			     struct netlink_ext_ack *extack)
 {
 	u32 flags = dev_xdp_mode_flags(mode);
@@ -114,6 +131,9 @@ static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
 
 	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
 					    prog->aux->xdp_has_frags;
+	xdp_mprog_set_tail(dev, mode, chain, legacy);
+	/* Some drivers publish the wrapper with WRITE_ONCE(). */
+	smp_wmb();
 	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
 			    flags, chain->wrapper);
 	if (err)
@@ -129,6 +149,11 @@ static void xdp_mprog_free(struct net_device *dev, enum bpf_xdp_mode mode,
 	const struct bpf_mprog_fp *fp;
 	struct bpf_prog *prog;
 
+	if (rcu_access_pointer(chain->legacy)) {
+		/* Packets in flight must not skip the legacy prog. */
+		synchronize_net();
+		xdp_mprog_set_tail(dev, mode, chain, NULL);
+	}
 	rcu_assign_pointer(chain->entry, &xdp_mprog_empty);
 	bpf_mprog_foreach_prog(entry, fp, prog)
 		bpf_prog_change_xdp(prog, NULL);
@@ -154,6 +179,7 @@ static void xdp_mprog_remove(struct net_device *dev, enum bpf_xdp_mode mode,
 {
 	if (xdp_mprog_uninstall(dev, mode, NULL))
 		bpf_prog_change_xdp(chain->wrapper, NULL);
+	xdp_mprog_set_tail(dev, mode, chain, NULL);
 	xdp_mprog_free(dev, mode, chain);
 }
 
@@ -162,6 +188,7 @@ static int xdp_mprog_validate(struct net_device *dev, enum bpf_xdp_mode mode,
 			      struct netlink_ext_ack *extack)
 {
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	struct bpf_prog *peer;
 	int err;
 
 	err = dev_xdp_validate(dev, mode, extack, prog);
@@ -169,10 +196,13 @@ static int xdp_mprog_validate(struct net_device *dev, enum bpf_xdp_mode mode,
 		return err;
 
 	/* The installed wrapper fixes the driver's fragment capability even
-	 * when replacing the only member
+	 * when replacing the only member. Without a chain the first member
+	 * must match the legacy program, which is reinstalled in the
+	 * wrapper's place when the last member goes away
 	 */
-	if (mode == XDP_MODE_DRV && chain &&
-	    chain->wrapper->aux->xdp_has_frags != prog->aux->xdp_has_frags) {
+	peer = chain ? chain->wrapper : dev_xdp_prog(dev, mode);
+	if (mode == XDP_MODE_DRV && peer &&
+	    peer->aux->xdp_has_frags != prog->aux->xdp_has_frags) {
 		NL_SET_ERR_MSG(extack,
 			       "Native XDP chain requires matching fragment support");
 		return -EINVAL;
@@ -188,6 +218,7 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 	struct bpf_mprog_entry *entry, *entry_new;
 	struct bpf_prog *prog = link->link.prog;
 	u32 flags = attr->link_create.flags;
+	struct bpf_prog *legacy;
 	struct xdp_mprog *chain;
 	bool new_chain;
 	int err;
@@ -214,10 +245,11 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 		return -EINVAL;
 	}
 
-	if (dev_xdp_prog(dev, mode)) {
+	legacy = dev_xdp_prog(dev, mode);
+	if (prog == legacy) {
 		NL_SET_ERR_MSG(extack,
-			       "Can't attach XDP multi link while an XDP program is attached");
-		return -EBUSY;
+			       "Program is already attached as the legacy XDP program");
+		return -EEXIST;
 	}
 	err = xdp_mprog_validate(dev, mode, prog, extack);
 	if (err)
@@ -243,7 +275,7 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 	xdp_mprog_commit(chain, entry, entry_new);
 	bpf_prog_change_xdp(NULL, prog);
 	if (new_chain) {
-		err = xdp_mprog_install(dev, mode, chain, prog, extack);
+		err = xdp_mprog_install(dev, mode, chain, prog, legacy, extack);
 		if (err)
 			goto out_free;
 	}
@@ -255,11 +287,28 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 	return err;
 }
 
+static int xdp_mprog_reinstall(struct net_device *dev, enum bpf_xdp_mode mode,
+			       struct xdp_mprog *chain, struct bpf_prog *prog,
+			       struct netlink_ext_ack *extack)
+{
+	u32 flags = dev_xdp_mode_flags(mode);
+	int err;
+
+	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack, flags,
+			    prog);
+	if (err)
+		return err;
+	xdp_mprog_free(dev, mode, chain);
+	return 0;
+}
+
 void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link)
 {
 	enum bpf_xdp_mode mode = dev_xdp_mode(dev, link->flags);
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
 	struct bpf_mprog_entry *entry, *entry_new;
+	struct bpf_prog *legacy;
+	int err;
 
 	if (WARN_ON_ONCE(!chain))
 		return;
@@ -270,8 +319,18 @@ void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link)
 
 	xdp_mprog_commit(chain, entry, entry_new);
 	bpf_prog_change_xdp(link->link.prog, NULL);
-	if (!bpf_mprog_total(entry_new))
+	if (bpf_mprog_total(entry_new))
+		return;
+	legacy = dev_xdp_prog(dev, mode);
+	if (!legacy) {
 		xdp_mprog_remove(dev, mode, chain);
+		return;
+	}
+	err = xdp_mprog_reinstall(dev, mode, chain, legacy, NULL);
+	if (err)
+		netdev_warn(dev,
+			    "Failed to reinstall the legacy XDP program: %d\n",
+			    err);
 }
 
 int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
@@ -280,8 +339,12 @@ int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
 	enum bpf_xdp_mode mode = dev_xdp_mode(dev, link->flags);
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
 	struct bpf_mprog_entry *entry, *entry_new;
+	struct bpf_prog *legacy;
 	int err;
 
+	legacy = dev_xdp_prog(dev, mode);
+	if (prog == legacy)
+		return -EEXIST;
 	err = xdp_mprog_validate(dev, mode, prog, NULL);
 	if (err)
 		return err;
@@ -296,7 +359,52 @@ int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
 	return 0;
 }
 
-void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
+int xdp_mprog_set_legacy(struct net_device *dev, enum bpf_xdp_mode mode,
+			 struct bpf_prog *prog, struct netlink_ext_ack *extack)
+{
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+	struct bpf_mprog_entry *entry;
+	int err;
+
+	entry = rtnl_dereference(chain->entry);
+	if (!bpf_mprog_total(entry)) {
+		if (prog)
+			return xdp_mprog_reinstall(dev, mode, chain, prog,
+						   extack);
+		err = xdp_mprog_uninstall(dev, mode, extack);
+		if (!err) {
+			xdp_mprog_set_tail(dev, mode, chain, NULL);
+			xdp_mprog_free(dev, mode, chain);
+		}
+		return err;
+	}
+	if (prog) {
+		if (bpf_mprog_exists(entry, prog)) {
+			NL_SET_ERR_MSG(extack,
+				       "Program is already attached as an XDP multi link");
+			return -EEXIST;
+		}
+		err = xdp_mprog_validate(dev, mode, prog, extack);
+		if (err)
+			return err;
+		cond_synchronize_rcu_expedited(entry->parent->rcu_state);
+	}
+	xdp_mprog_set_tail(dev, mode, chain, prog);
+	return 0;
+}
+
+void xdp_mprog_release_legacy(struct net_device *dev, enum bpf_xdp_mode mode)
+{
+	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
+
+	if (!bpf_mprog_total(rtnl_dereference(chain->entry))) {
+		xdp_mprog_remove(dev, mode, chain);
+		return;
+	}
+	xdp_mprog_set_tail(dev, mode, chain, NULL);
+}
+
+bool xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	struct xdp_mprog *chain = dev_xdp_mprog(dev, mode);
 	struct bpf_mprog_entry *entry;
@@ -306,7 +414,7 @@ void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 	struct bpf_tuple tuple;
 
 	if (!chain)
-		return;
+		return false;
 
 	entry = rtnl_dereference(chain->entry);
 	bpf_mprog_foreach_tuple(entry, fp, cp, tuple) {
@@ -314,4 +422,5 @@ void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 		link->dev = NULL;
 	}
 	xdp_mprog_remove(dev, mode, chain);
+	return true;
 }
diff --git a/net/core/xdp_mprog.h b/net/core/xdp_mprog.h
index 74de28f7ac6b..0e6dd2be15f5 100644
--- a/net/core/xdp_mprog.h
+++ b/net/core/xdp_mprog.h
@@ -34,7 +34,10 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link);
 int xdp_mprog_update_link(struct net_device *dev, struct bpf_xdp_link *link,
 			  struct bpf_prog *prog);
-void xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode);
+int xdp_mprog_set_legacy(struct net_device *dev, enum bpf_xdp_mode mode,
+			 struct bpf_prog *prog, struct netlink_ext_ack *extack);
+void xdp_mprog_release_legacy(struct net_device *dev, enum bpf_xdp_mode mode);
+bool xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode);
 #else
 static inline struct bpf_prog *xdp_mprog_wrapper(const struct xdp_mprog *chain)
 {
@@ -66,9 +69,23 @@ static inline int xdp_mprog_update_link(struct net_device *dev,
 	return -EOPNOTSUPP;
 }
 
-static inline void xdp_mprog_destroy(struct net_device *dev,
+static inline int xdp_mprog_set_legacy(struct net_device *dev,
+				       enum bpf_xdp_mode mode,
+				       struct bpf_prog *prog,
+				       struct netlink_ext_ack *extack)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void xdp_mprog_release_legacy(struct net_device *dev,
+					    enum bpf_xdp_mode mode)
+{
+}
+
+static inline bool xdp_mprog_destroy(struct net_device *dev,
 				     enum bpf_xdp_mode mode)
 {
+	return false;
 }
 #endif
 
-- 
2.47.3

