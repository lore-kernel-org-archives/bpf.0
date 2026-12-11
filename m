Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992508;
	b=TU9eBIeJVCzZUZjYmGt4P2xpAXxMPgRVUWq70HKyS+vBmSs8ZC7LanfG9IniIcYzi091
	 5T7rMH5ZckVR7eO4qTZ0NdlzI7ta4m0g1tLToush3WJvT6g4q2e974Hf/7EYd+14XUazs
	 +/JJPjK2DC9OAEc9qJkehlcc5URDZBTTrupaNt7obl4g0kbs5+/yT+ZX7bQP2+v2DJ7JI
	 cK5w9ZYN6TmS/bkSOoouwGayZ4v6tY8uFRgTLghkSQwyzwZQZTz4X3Td0YuPH3ESD34cI
	 biEVHwSgPR4qWShHwwY//vD0vbMo6iailh2H13ogS/1Y1JcoNQ1yFx1hVRzGGgbg3xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WJw4yjG0Sh6H1Oz5j8Rjbf4iG4AELEDxBINkm+wMa8Q=;
	b=PXXo99r7OI+NNNeJResXdUOLh4Gbq4ysj47XI398mq1NLEqJbsm/qF7vPY3dx/uIKJFQ
	 XLTNHnFZv8xSI3Ht4mDTPVL6h+/rt+wRnmYAYNsyxnzgwXDT9b34/J71Ed7p3Cp2RaoaE
	 GziwXaH9Kr85WbUVes5dTjoAkLn3XKf3WAAQzJp5gMnrIozSvwm8ldsmBdYMTejXtg2Pv
	 z1/HSIHoCJ1Tc+r/KwUkxvwbIqQxIBpraiso2uW0WyuvZoIRTwFDuTYksurA0Mx5eoAhY
	 wNnIXtDIK7hbqjxu9SBta7e24+btsPsiQCOiH21WkVyA0STfpMmt349pAHmAsfdUGOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MrQ6Wb85;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9961D606A689
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9961D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MrQ6Wb85
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so751387a12.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992506; x=1797597306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJw4yjG0Sh6H1Oz5j8Rjbf4iG4AELEDxBINkm+wMa8Q=;
        b=MrQ6Wb85QIEPU6AdsobH4EHu1PL9r4vpnhpaoXhyhOV7O4LGZiOGXS6f4kW3GcQeaA
         iu4T3PMqAyQJnfWnPT1Gd+g8mpH9E7oaa62+1+uA6qCjZSODQVXABuMJ1KfIgfgSBAHF
         hmAmqsB05NgF53jXeo7CI+Zi7QijLe8f5RLndEEvl018FEK1roc52VOqjovJO91vgkFG
         x3SoWAMximyU5GiTVtQYL8EX0oHNpVE9jQ/zzQV+LT1mCeqbgh0UERXpf/ZuM6D5YtvX
         DQPXMDWeYNhxXisC7kek7IAJRWYupl8cdG53hd7Wjlg7L5o33BaawohSMLL21EJayC9P
         vveQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992506; x=1797597306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WJw4yjG0Sh6H1Oz5j8Rjbf4iG4AELEDxBINkm+wMa8Q=;
        b=0M+NR4MtoPLaVHB5e77PsWbHfYcpRjg8FBuMMcL93jyzpzHY9nmRwFvT7cSGPKN2xH
         4TTDibVRtFz6r2oU7xECUhzyigspJlixapG1h3HF+CBKIb0lyscAcNdRyxr4OBcSHwr9
         Dju5C20ReYxVbnFmgR5YAnqHX8Ey/pB2wIljIdS0PTVFIKtCIDl23X8cfPocmeulBegz
         HUzXG2ZHgkzZx5pXiusSyuxRXNUl9cq4Kv/OGvnsF/t+QZn59BKR0bM0nT63e4BQYfnM
         FbZ3wZiTdoNFQ0V6JqpJDlvqX2bl7oQEZIfES2ZL5Heo+rz2RCnIyL7pfNK8vMq/vEAF
         LMAw==
X-Gm-Message-State: AB4q+uF2JAxGl8j4n7ht8J2xv+G0+C2J8mXzS/PFkp76IQF9+CZTg2kV
	5KJoyx6bC7jivrc8EBiqDoLzDdicljFOFUugeQilzn6v2J1AjMYWGG+7M2jzfey2dgTG0ZAgA2o
	lwMnQBkk=
X-Gm-Gg: AZFdTZfWx5jDe+WfJf5Abxpk5vtlJ90RwOyFHjtMqrMia20mnHvdonnNlA0ia/mGQw3
	i3QxoJEqAoZx9mMkVczmwE3rVWf+d6RElQFf6kazP4nzBOkaKybvjZySZUyx+HLIBDibMNF5eM6
	TiN0k2RmKxKxCLoxyEbt2aAZT6svsNglCxXxNVHLMeqpmqS0bE0ySlqDfx+x6k7wGYD0S6iPFC+
	rs7o2WImHGtE6JzNuXv6G5fWupxFVsni+ELSiphKb3TVjCVF2g317sdpELJoZUP61VvIG0qfpDE
	KmvzoMULFHKAqSKE0xGMyLTQHs5O7TDKpWl3idqb7Ca2UOSKIoDp2QAu8ZHrPs6ZfeR9GZEFfaZ
	SaoEjio1yd5aibRtRUltGAntAP1aUfZKonQcacYlb6PyptjRah6AXXMBbyvmjPw5oxf1Kqc/fpn
	XDmF3tdCRuEaBXrVW1MvzzExwKWE7tePY1zMmW1v3Lfog2OFcAVB2CGO/A7cHPd45Ecb80EmvGz
	CM18KdxR9qxhHMIqgnVhElvRYxtXgTTciqq9AMMZppRTQVCFMfHdiU8TowqeZglP/2P4N9f0Q2X
	ZCI5QCyxdHWA+uTr1qHZDbFsFJQ7GDNWsVB2hFj4IU7NTDedWD4=
X-Received: by 2002:a05:6402:11d0:b0:6ba:2b11:9e21 with SMTP id 4fb4d7f45d1cf-6c16cc96364mr1556755a12.23.1796992506110;
        Fri, 11 Dec 2026 04:35:06 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e3418b1e65sm5465303f8f.17.2026.12.11.04.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:05 -0800 (PST)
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
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 06/15] net: declare the XDP attach helpers in dev.h
Date: Fri, 11 Dec 2026 14:30:35 +0200
Message-ID: <20261211123044.4037985-7-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

The XDP multi link code added next lives in its own file under net/core
and needs the XDP attach helpers of dev.c. Make dev_xdp_mode(),
dev_xdp_bpf_op(), dev_xdp_link(), dev_xdp_prog(), dev_xdp_validate(),
dev_xdp_install() and dev_xdp_check_upper() non-static and declare them
in net/core/dev.h next to dev_change_xdp_fd().

Netlink attach, BPF_XDP link detach and BPF_XDP link update each look
up the driver callback and install the single program of the mode,
called the legacy program once multi links exist. Fold that into
dev_xdp_replace_legacy(), so a later patch can route the legacy program
in one place. Detach and update used the callback without a NULL check
before; a BPF_XDP link only exists in a mode the device supports, so
the check added there never triggers.

No functional change.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 net/core/dev.c | 60 ++++++++++++++++++++++++++------------------------
 net/core/dev.h | 12 ++++++++++
 2 files changed, 43 insertions(+), 29 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 237c6c9fa477..1b208b408506 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10483,7 +10483,7 @@ struct bpf_xdp_link {
 	int flags;
 };
 
-static enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags)
+enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags)
 {
 	if (flags & XDP_FLAGS_HW_MODE)
 		return XDP_MODE_HW;
@@ -10494,7 +10494,7 @@ static enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags)
 	return dev->netdev_ops->ndo_bpf ? XDP_MODE_DRV : XDP_MODE_SKB;
 }
 
-static bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode)
+bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	switch (mode) {
 	case XDP_MODE_SKB:
@@ -10507,14 +10507,13 @@ static bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode)
 	}
 }
 
-static struct bpf_xdp_link *dev_xdp_link(struct net_device *dev,
-					 enum bpf_xdp_mode mode)
+struct bpf_xdp_link *dev_xdp_link(struct net_device *dev,
+				  enum bpf_xdp_mode mode)
 {
 	return dev->xdp_state[mode].link;
 }
 
-static struct bpf_prog *dev_xdp_prog(struct net_device *dev,
-				     enum bpf_xdp_mode mode)
+struct bpf_prog *dev_xdp_prog(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	struct bpf_xdp_link *link = dev_xdp_link(dev, mode);
 
@@ -10607,9 +10606,8 @@ static void dev_xdp_set_prog(struct net_device *dev, enum bpf_xdp_mode mode,
 	dev->xdp_state[mode].prog = prog;
 }
 
-static int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
-			    struct netlink_ext_ack *extack,
-			    struct bpf_prog *prog)
+int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
+		     struct netlink_ext_ack *extack, struct bpf_prog *prog)
 {
 	netdev_assert_locked_ops_compat(dev);
 
@@ -10658,9 +10656,9 @@ static int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
 	return 0;
 }
 
-static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
-			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
-			   u32 flags, struct bpf_prog *prog)
+int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
+		    bpf_op_t bpf_op, struct netlink_ext_ack *extack,
+		    u32 flags, struct bpf_prog *prog)
 {
 	struct bpf_prog *old = dev_xdp_installed(dev, mode);
 	struct netdev_bpf xdp;
@@ -10728,8 +10726,7 @@ static void dev_xdp_uninstall(struct net_device *dev)
 	}
 }
 
-static int dev_xdp_check_upper(struct net_device *dev,
-			       struct netlink_ext_ack *extack)
+int dev_xdp_check_upper(struct net_device *dev, struct netlink_ext_ack *extack)
 {
 	struct net_device *upper;
 	struct list_head *iter;
@@ -10744,6 +10741,21 @@ static int dev_xdp_check_upper(struct net_device *dev,
 	return 0;
 }
 
+static int dev_xdp_replace_legacy(struct net_device *dev,
+				  enum bpf_xdp_mode mode,
+				  struct netlink_ext_ack *extack, u32 flags,
+				  struct bpf_prog *prog)
+{
+	bpf_op_t bpf_op;
+
+	bpf_op = dev_xdp_bpf_op(dev, mode);
+	if (!bpf_op) {
+		NL_SET_ERR_MSG(extack, "Underlying driver does not support XDP in native mode");
+		return -EOPNOTSUPP;
+	}
+	return dev_xdp_install(dev, mode, bpf_op, extack, flags, prog);
+}
+
 static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack,
 			  struct bpf_xdp_link *link, struct bpf_prog *new_prog,
 			  struct bpf_prog *old_prog, u32 flags)
@@ -10751,7 +10763,6 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 	unsigned int num_modes = hweight32(flags & XDP_FLAGS_MODES);
 	struct bpf_prog *cur_prog;
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 	int err;
 
 	ASSERT_RTNL();
@@ -10816,13 +10827,8 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 
 	/* don't call drivers if the effective program didn't change */
 	if (new_prog != cur_prog) {
-		bpf_op = dev_xdp_bpf_op(dev, mode);
-		if (!bpf_op) {
-			NL_SET_ERR_MSG(extack, "Underlying driver does not support XDP in native mode");
-			return -EOPNOTSUPP;
-		}
-
-		err = dev_xdp_install(dev, mode, bpf_op, extack, flags, new_prog);
+		err = dev_xdp_replace_legacy(dev, mode, extack, flags,
+					     new_prog);
 		if (err)
 			return err;
 	}
@@ -10849,7 +10855,6 @@ static int dev_xdp_detach_link(struct net_device *dev,
 			       struct bpf_xdp_link *link)
 {
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 
 	ASSERT_RTNL();
 
@@ -10857,8 +10862,7 @@ static int dev_xdp_detach_link(struct net_device *dev,
 	if (dev_xdp_link(dev, mode) != link)
 		return -EINVAL;
 
-	bpf_op = dev_xdp_bpf_op(dev, mode);
-	WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0, NULL));
+	WARN_ON(dev_xdp_replace_legacy(dev, mode, NULL, 0, NULL));
 	dev_xdp_set_link(dev, mode, NULL);
 	return 0;
 }
@@ -10929,7 +10933,6 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 {
 	struct bpf_xdp_link *xdp_link = container_of(link, struct bpf_xdp_link, link);
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 	int err = 0;
 
 	rtnl_lock();
@@ -10959,9 +10962,8 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 
 	netdev_lock_ops(xdp_link->dev);
 	mode = dev_xdp_mode(xdp_link->dev, xdp_link->flags);
-	bpf_op = dev_xdp_bpf_op(xdp_link->dev, mode);
-	err = dev_xdp_install(xdp_link->dev, mode, bpf_op, NULL,
-			      xdp_link->flags, new_prog);
+	err = dev_xdp_replace_legacy(xdp_link->dev, mode, NULL,
+				     xdp_link->flags, new_prog);
 	if (!err)
 		old_prog = xchg(&link->prog, new_prog);
 	netdev_unlock_ops(xdp_link->dev);
diff --git a/net/core/dev.h b/net/core/dev.h
index 4e9e8cd15697..26910aef24f2 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -165,6 +165,18 @@ void netdev_change_proto_down_reason_locked(struct net_device *dev,
 typedef int (*bpf_op_t)(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_change_xdp_fd(struct net_device *dev, struct netlink_ext_ack *extack,
 		      int fd, int expected_fd, u32 flags);
+enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags);
+bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode);
+struct bpf_xdp_link *dev_xdp_link(struct net_device *dev,
+				  enum bpf_xdp_mode mode);
+struct bpf_prog *dev_xdp_prog(struct net_device *dev, enum bpf_xdp_mode mode);
+int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
+		     struct netlink_ext_ack *extack, struct bpf_prog *prog);
+int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
+		    bpf_op_t bpf_op, struct netlink_ext_ack *extack,
+		    u32 flags, struct bpf_prog *prog);
+int dev_xdp_check_upper(struct net_device *dev,
+			struct netlink_ext_ack *extack);
 
 int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len);
 int dev_change_tx_queue_len(struct net_device *dev, unsigned long new_len);
-- 
2.47.3

