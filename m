Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514872;
	b=v1TirSt3T8FYzSpHTPjn+7c7crKgCDwUvd48LJ7G7hl7cl8RbA6WscNQ4iLxOk/U+nHq
	 NjkMnTzQ60hqoX8uzYCiYuECF6GBfXBW+acX4kTwIoLasxDQ5mJGr/hZahlobrrnfBfrn
	 3vDao56jinENomv4xyhCsv/F1Qh5AttQ/p2bf3xgDjqYSaXB/puTMcChRvWzOurcv2EEt
	 EgWPX2rD/uEiqRjSBY6idLx5IsqPZAlARqngG36exrlQOd5LDUR18cAvtlEP1Xt5aAyTJ
	 4EVC24v5lApIsJbGcFUK78+3ujDzBvQ3NBABtVbALW0HQ1yJNYus1XV1hhQkGWZAnyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b/dbE0pZcciTj27Xce9ULyUiIMvvRbT4A0iz21h1WWA=;
	b=q+PsB+Xr76cNQ6K+f0ia8/TcY9wMIipAWn0yiSkiYMMy/FdTmcENyye+0Q+I1Gh/Bc7p
	 4L6hAvvF7EdEMx5R8ZeVi7fB4Q53LjMWdokSQLf6R3zDj25nZO3y1TT91OYjE0jToR/2P
	 on2nHyYxLz/Oi9f0xVtTXDdSccGso5ulqb4dd4lmuk/uBer9a3kOsGrAC6ZSIz8SqnKC1
	 1hqJZAMU6OzO1zIQwpCnkt5v7HIhm7DPHy5yFqQyT2RVAXHMO0/SpPEttPPTlJz+APcgi
	 eoPO9+yIBofvmoZWF6dqUGid/K+H9QyaABptMa2h7IZnqgnNKmfkIl9jZz9tAXf7UIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Uyt1g1fA;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A2E606A32F
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A2E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Uyt1g1fA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso471056f8f.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 05:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514870; x=1798119670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/dbE0pZcciTj27Xce9ULyUiIMvvRbT4A0iz21h1WWA=;
        b=Uyt1g1fACFll6IVxmKg1j08bOjRIy5a8yFW1BvuvzMtqy/k+6UydfB8oC7awe+Bajl
         8whiEIc85dUD6T9E8Jtwri2W4IfRSbVJCBizUqirkaoxOgb4x96it5Yh6U7T0f94dDSg
         p8vpbooTKNPU4NRM/PdgcezjztegNkLnxfeNhrkXBMhKB8JwakspZCHVvMlfhVLCMCqd
         ARVk3+QHtLloQq06sYQNc4tXuxUWx6EFf/bk+iWq6NqzPFc1ucviaU4o290WWq6eiQ6k
         N4aSy/xWyClYXiXScLtibdpyD76GMSus9JeWGvZ+ZaatcHweue/ivTZpqULnSw7GeSUT
         9JTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514870; x=1798119670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/dbE0pZcciTj27Xce9ULyUiIMvvRbT4A0iz21h1WWA=;
        b=quH+LukSglJWGoCWaRaw8uUgUKSWCjcmi3GyCgbwxzYI+8SFLWa0KfCWpiLusjzuvt
         JOE2/3p3TsU0/QuLoZuvMPFSpEGOnBofWaIpboAtLl7igCGuomjY/bHAs2PvW/kaaoZJ
         bdEI+X0vogQNUZsYgoEr+1Wy9AmgL9RURl8K9mjg7ojt7NfNfBsSlFxAI2oIUwJCVore
         /ptAZoVgVXis49p/Z4FEhCUCW5MQkm2swCixA7IccdKnNoO0Q+sH5YUQOzjfO5QdFFu8
         2msNzkZZwTLyALa1KqTtcLjCtUEDHolCIsnJsNYUwo2LBGO6xtt1K3mqrSyGNunZz/5s
         8QoA==
X-Gm-Message-State: AB4q+uHd/gZuqwVtMMv0G019ePqPlGwxEFlx7NYz76XP7hgWCAto/hJR
	dOTlv8dCJxAWcWqJB9yMn7BrOrdP3yOMHBF0Chu/hFAHNh2jU+GDrxNt/CiwLt3xoL+cBE2rK5T
	k8tZ/
X-Gm-Gg: AZFdTZdmpxP4+at8TBJTpURIVG0MLdvVxv516EknPCNIeSsXJwZadl7x7BYZevbG++P
	OmuGoRniWlieTn5F0ffL+Td+M3fP7LT3e7C1zcmGmgGa8RxWlwGFBBO88mRctnDH0ZeP0OWmZwx
	S1zDqfwHAu707roL9cy9qDUnC+WetCLxqPpJ1Z0H/rxu7pNmv1ngSD6zxu1cU73zUZww/TERAIo
	IMBNRyrLGtMjkPr0MgHQDjFEUR1NARtA2I6EfTTSK6y+uCHLiptMqFat59JmMLOPHnhco7/keuL
	/v5kNAWk+riju6agkrGmHa0f9De9pgGMWFXi0dUorp+Tgxa56QrLdl/iNudO1iXvoUsaDDbi+kp
	vcDdR2Q2EBJiDZUiwBkgFIrpfSS8FrEtFqL2tDuPnmaccTsVYujRg7fqlM6EJo1kgCztx+NUw/e
	1ffwNP1CX+DYkb8Fd9zFDpb5f4VhhYm3gNpi9EK2E+JmXARkrYdgKt3z9IzRKhY49pTmYi00Gbh
	Ll7tjSnsViBvtYlOWZxo6L4VrhUhbiQaZW6lWWzaakK7xIKE5/6E5oHTLVJKGqDvX5DAAXmcRdp
	QEfWa/7ugcVMnxWhbLKbo3nqdNZ1lRm3aVuoonuz9zAOzF5u3AGqqjo9EErqjQi5LlUCetYP
X-Received: by 2002:a05:6000:29cd:b0:4eb:b329:ea73 with SMTP id ffacd0b85a97d-4ec1d79d5fbmr2702886f8f.19.1797514869953;
        Thu, 17 Dec 2026 05:41:09 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ecb42d4648sm1431608f8f.48.2026.12.17.05.41.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:09 -0800 (PST)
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
Subject: [PATCH bpf-next v3 04/12] net: declare the XDP attach helpers in dev.h
Date: Thu, 17 Dec 2026 15:40:54 +0200
Message-ID: <20261217134102.1002987-5-razor@blackwall.org>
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

The XDP multi link code added next lives in its own file under net/core
and needs the XDP attach helpers of dev.c. Make dev_xdp_mode(),
dev_xdp_bpf_op(), dev_xdp_prog() and dev_xdp_check_upper() non-static,
add dev_xdp_validate() and dev_xdp_setup() around dev_xdp_install() to
run only the device checks or a full install, and declare them in
net/core/dev.h next to dev_change_xdp_fd().

dev_xdp_attach() for netlink and BPF_XDP link attach, BPF_XDP link
detach and BPF_XDP link update each look up the driver callback and
install the single program of the mode, called the legacy program once
multi links exist. Fold that into dev_xdp_replace_legacy(), so a later
patch can route the legacy program in one place. Device teardown in
dev_xdp_uninstall() only removes programs and keeps its own path. Detach
and update used the callback without a NULL check before; a BPF_XDP link
only exists in a mode the device supports, so the check added there
never triggers.

No functional change.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Add dev_xdp_validate and dev_xdp_setup as wrappers around
   dev_xdp_install instead of making it non-static
 - Keep dev_xdp_link static; nothing outside dev.c uses it (sashiko)

Notes to Sashiko:
 - dev_xdp_setup only wraps dev_xdp_install so that dev_xdp_install
   keeps its static definition, which net-next 63e4bfec2cd7 ("net:
   move dev_xdp_set_link() and dev_xdp_set_prog() up") changes next to.
   That keeps the merge with net-next free of conflicts; dev.c keeps
   calling dev_xdp_install directly. It keeps the same arguments,
   bpf_op included, so a non-static dev_xdp_install can replace it
   once the trees meet.
 - The helpers keep the rules of their dev.c callers. The attach,
   detach and unregister paths hold RTNL and netdev_lock_ops();
   dev_xdp_prog also runs under RTNL alone through dev_xdp_prog_id
   for rtnetlink, and dev_xdp_mode under RTNL alone for the link info
   (patch 8). dev_xdp_setup takes its own program reference for the
   driver and dev_xdp_validate takes none. No kernel-doc, as for
   dev_xdp_install and the static helpers they were or wrap.
 - dev_xdp_validate runs only the device-level checks of
   dev_xdp_install. The attach-level checks stay with the callers:
   dev_xdp_attach for netlink and BPF_XDP links, xdp_mprog_attach_link
   (patch 5) for multi links.
---
 net/core/dev.c | 58 ++++++++++++++++++++++++++++++++------------------
 net/core/dev.h | 10 +++++++++
 2 files changed, 47 insertions(+), 21 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 9117352f3905..1c19fe78b0ff 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10501,7 +10501,7 @@ struct bpf_xdp_link {
 	int flags;
 };
 
-static enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags)
+enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags)
 {
 	if (flags & XDP_FLAGS_HW_MODE)
 		return XDP_MODE_HW;
@@ -10512,7 +10512,7 @@ static enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags)
 	return dev->netdev_ops->ndo_bpf ? XDP_MODE_DRV : XDP_MODE_SKB;
 }
 
-static bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode)
+bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	switch (mode) {
 	case XDP_MODE_SKB:
@@ -10531,8 +10531,7 @@ static struct bpf_xdp_link *dev_xdp_link(struct net_device *dev,
 	return dev->xdp_state[mode].link;
 }
 
-static struct bpf_prog *dev_xdp_prog(struct net_device *dev,
-				     enum bpf_xdp_mode mode)
+struct bpf_prog *dev_xdp_prog(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	struct bpf_xdp_link *link = dev_xdp_link(dev, mode);
 
@@ -10707,6 +10706,19 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 	return 0;
 }
 
+int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
+		     struct netlink_ext_ack *extack, struct bpf_prog *prog)
+{
+	return dev_xdp_install(dev, mode, NULL, extack, 0, prog);
+}
+
+int dev_xdp_setup(struct net_device *dev, enum bpf_xdp_mode mode,
+		  bpf_op_t bpf_op, struct netlink_ext_ack *extack,
+		  u32 flags, struct bpf_prog *prog)
+{
+	return dev_xdp_install(dev, mode, bpf_op, extack, flags, prog);
+}
+
 static void dev_xdp_uninstall(struct net_device *dev)
 {
 	struct bpf_xdp_link *link;
@@ -10738,8 +10750,7 @@ static void dev_xdp_uninstall(struct net_device *dev)
 	}
 }
 
-static int dev_xdp_check_upper(struct net_device *dev,
-			       struct netlink_ext_ack *extack)
+int dev_xdp_check_upper(struct net_device *dev, struct netlink_ext_ack *extack)
 {
 	struct net_device *upper;
 	struct list_head *iter;
@@ -10754,6 +10765,21 @@ static int dev_xdp_check_upper(struct net_device *dev,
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
@@ -10761,7 +10787,6 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 	unsigned int num_modes = hweight32(flags & XDP_FLAGS_MODES);
 	struct bpf_prog *cur_prog;
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 	int err;
 
 	ASSERT_RTNL();
@@ -10826,13 +10851,8 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 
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
@@ -10859,7 +10879,6 @@ static int dev_xdp_detach_link(struct net_device *dev,
 			       struct bpf_xdp_link *link)
 {
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 
 	ASSERT_RTNL();
 
@@ -10867,8 +10886,7 @@ static int dev_xdp_detach_link(struct net_device *dev,
 	if (dev_xdp_link(dev, mode) != link)
 		return -EINVAL;
 
-	bpf_op = dev_xdp_bpf_op(dev, mode);
-	WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0, NULL));
+	WARN_ON(dev_xdp_replace_legacy(dev, mode, NULL, 0, NULL));
 	dev_xdp_set_link(dev, mode, NULL);
 	return 0;
 }
@@ -10939,7 +10957,6 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 {
 	struct bpf_xdp_link *xdp_link = container_of(link, struct bpf_xdp_link, link);
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 	int err = 0;
 
 	rtnl_lock();
@@ -10969,9 +10986,8 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 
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
index 4e9e8cd15697..9fe016055007 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -165,6 +165,16 @@ void netdev_change_proto_down_reason_locked(struct net_device *dev,
 typedef int (*bpf_op_t)(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_change_xdp_fd(struct net_device *dev, struct netlink_ext_ack *extack,
 		      int fd, int expected_fd, u32 flags);
+enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags);
+bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode);
+struct bpf_prog *dev_xdp_prog(struct net_device *dev, enum bpf_xdp_mode mode);
+int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
+		     struct netlink_ext_ack *extack, struct bpf_prog *prog);
+int dev_xdp_setup(struct net_device *dev, enum bpf_xdp_mode mode,
+		  bpf_op_t bpf_op, struct netlink_ext_ack *extack,
+		  u32 flags, struct bpf_prog *prog);
+int dev_xdp_check_upper(struct net_device *dev,
+			struct netlink_ext_ack *extack);
 
 int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len);
 int dev_change_tx_queue_len(struct net_device *dev, unsigned long new_len);
-- 
2.47.3

