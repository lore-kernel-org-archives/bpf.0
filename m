Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196430;
	b=s+mC3BfvLjEBRNwVMJOizR/MY0QEDw/HumTSkXhJ6nyqbtc4a7zx/zWzl6TIQ+knLt+A
	 xff+/QGCOKnGGOarq81mobA0yz+hRPvw6THxxpPnzwHr/CHTkbFfMtFP5s3oFp36MXruF
	 8OPjFiXwomHsE9D3oxajlGstXiguuqLGw04+WNH94j9lRlMKFO+Gf2sf2yVPTqkA+lOrM
	 MOvjwfZTjNx0EevVUmVLOBGozhVhHw+4rZY/IUZPNP3VUmLLGp3e027ob8SKyl43/iEgW
	 OV7QJVvKu+/eCGKRcNOhQft0zKluI94IUtf7BQRMJC1hmxLZF6yQ8lVYFi47PVnuNbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sSLr8cmyDXusp3xO696i8S6jCXw8+ALhm/5fuZJQR2Y=;
	b=127X3Avp2RGd1ymf3lW9ZZNsrG/ooix2lfcoCNxbS22RMNMQQly7fAZvWK7sZ192F7Ip
	 uKKySaWXdIdWbMZSmgYCNCpAkovbXWnWTnXbRxOCSf5nxFKNYU7gcNc+sFZLefMpMup1U
	 s60vya7VviaPDriezBqIxHQOz3CGcburWm77b96Aiu0rKoCUulDgxWXyHClcPyKhSDWab
	 Z6bVQL1ndflIk5gIzAeFVyOGit2J7u4+ry/ZXoScpaDtg0sJ9z79Cv6xVNmhQ9jDiHkk1
	 Em4k6r9uXJQAn2whDUew240o1tAvfEzjUdJEmD4wl0OwxLrnYK3izVoD6Ip/mOZ8p7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Mxmqbbni;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0413606A33C
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0413606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Mxmqbbni
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1906397f8f.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196428; x=1797801228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSLr8cmyDXusp3xO696i8S6jCXw8+ALhm/5fuZJQR2Y=;
        b=Mxmqbbnik4DqL4DFmFh30i7EMjTAKC4TCL1U2tl7BR71rYJ3QFkNpMk6GETblTJ5xX
         wRvvqM6Dzsdstl1FlWazucjhFnRG6f0KXd8Pqa9h5/30wsJoUV7lyLyiraAolzBhc5by
         4R27nW8JufI7Em/81a6XC9RFbkqmUQJpIPdwYRaf/XHdXhWKMbBIIQ96Ei8GSW2dtkeB
         Eg/pQsPAC6g59lnfD4sa8EaU1IxEdC5KnXpTQY2JOO5uTHWxNWQin9ZmujHYVqj85jvN
         DcuQfduau8C/fNgPF8O0Z3i6wwCXZFhuJWiB+2O2cBCPnppDTGmX8u7BV1kBIDp1l/ek
         mz5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196428; x=1797801228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sSLr8cmyDXusp3xO696i8S6jCXw8+ALhm/5fuZJQR2Y=;
        b=JLpf2RDCSQYkV3mbgr57bpbobRAlUwyMKGwFqSdF3GP5FuE8wDfkzZMS6evqojdzfE
         FAK5Sav6UFpBrw27n4oArXa0PlcJRLugdjZxfoyEBVSjEzJeLN31nkACEJcD28kKdALo
         xrj8Cm0P70W4e1MuzuKiqYp5lo1Nl8AqL+4IepyGsyst7SrwuUvHX1sfO90wLv2VqlkV
         dZUZZzT2Iln8MV7Lmuh2+oRvxFp6VnD9REtJHZPhWMj5gD9wf9/7/s5EWl4t3pyCR+bc
         aIH+r6O/yIfPd4yMQZDa3ppfvalNBO9K32WykUyHhpdSWgaS70hwT+zHoK5nR4U2fDNP
         5FnQ==
X-Gm-Message-State: AB4q+uFgYdfGkiAKL2wMATsV+rukSR0vvt1bU34VsAD8AGKrdiH6lGHi
	8UU2Oqt0T/zbmrizuf0y1YtIS/49q4J5cwEYOvNPmdtJ2C1w76yQiOAwNsWoye6ANj6SzJ8iQ0U
	D6PWJdKY=
X-Gm-Gg: AZFdTZfxKBvKJCjKnpx+0mSMaK8akVux5s1qJ+eZVJUTtobCx6sgRRsb8VPnJ757MG1
	s++FgAboRLGIxGx7oFRNaLTzmhgfmxgrkz2BKG11AEgBHuMqJJ4BJQSAhLtYag32wHk1RaeL2nt
	yrWL+wfwiaCZldU9bmRTRtfW3R4YE47voMEOWSeHsYZPis370QFqiBut/EhxGGCQe+euLIhQTap
	5Pz4hvdYWqSAPDxIe2Hsb9hHfS5+zYcf0ZOkHlYCtvf7MxPmZfM90s+ysQM00o8LNlOwHAN9R8D
	0/yIf7E7p/zN1KNAAn5X7RvE9cXvuO4nwvBI32YoLHU6Z0UB9VBSbkFwmDI+rKR59W7vq+9dPHb
	Ldjbi3tdtdClz+rzhh3zZzcZfF/KuAyia+vNTad0wrgzgej67PE7SY+mkxFbHXrTskvaXI9lwxh
	ISGFUTcgIZM5AyYvqU9SiZYH6RyojjqdsGaRUBW4P2CZa21WOlmR8ww3j6rwRZvGegeSdKC+bCL
	A7JTOgR9s993LGNILmTaQoP+BRfQ5K9dE4ck0gkEPrgEtfgIaZnrYRqdyvKIbreHd0AH5sWwo2Q
	eC4D0dYb49l4PtwW4jGqO/RabnCiYn/hYbPk8agYq0hHfj3tZi0=
X-Received: by 2002:a05:6000:4211:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4e4e5586cd6mr9585521f8f.11.1797196428426;
        Sun, 13 Dec 2026 13:13:48 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e64a152790sm5706784f8f.5.2026.12.13.13.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:47 -0800 (PST)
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
Subject: [PATCH bpf-next v2 04/12] net: declare the XDP attach helpers in dev.h
Date: Sun, 13 Dec 2026 23:13:26 +0200
Message-ID: <20261213211334.3483437-5-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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

Netlink attach, BPF_XDP link detach and BPF_XDP link update each look
up the driver callback and install the single program of the mode,
called the legacy program once multi links exist. Fold that into
dev_xdp_replace_legacy(), so a later patch can route the legacy program
in one place. Device teardown in dev_xdp_uninstall() only removes
programs and keeps its own path. Detach and update used the callback
without a NULL check before; a BPF_XDP link only exists in a mode the
device supports, so the check added there never triggers.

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
   calling dev_xdp_install directly.
 - The helpers keep the rules of their dev.c callers: RTNL and the
   netdev instance lock are held, dev_xdp_setup takes its own program
   reference for the driver and dev_xdp_validate takes none. No
   kernel-doc, as for the other helpers in net/core/dev.h.
 - dev_xdp_validate runs only the device-level checks of
   dev_xdp_install. The attach-level checks stay with the callers:
   dev_xdp_attach for netlink and BPF_XDP links, xdp_mprog_attach_link
   (patch 5) for multi links.
---
 net/core/dev.c | 58 ++++++++++++++++++++++++++++++++------------------
 net/core/dev.h | 10 +++++++++
 2 files changed, 47 insertions(+), 21 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index b733838eaff0..c0a20946f8e3 100644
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
@@ -10513,8 +10513,7 @@ static struct bpf_xdp_link *dev_xdp_link(struct net_device *dev,
 	return dev->xdp_state[mode].link;
 }
 
-static struct bpf_prog *dev_xdp_prog(struct net_device *dev,
-				     enum bpf_xdp_mode mode)
+struct bpf_prog *dev_xdp_prog(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	struct bpf_xdp_link *link = dev_xdp_link(dev, mode);
 
@@ -10689,6 +10688,19 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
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
@@ -10720,8 +10732,7 @@ static void dev_xdp_uninstall(struct net_device *dev)
 	}
 }
 
-static int dev_xdp_check_upper(struct net_device *dev,
-			       struct netlink_ext_ack *extack)
+int dev_xdp_check_upper(struct net_device *dev, struct netlink_ext_ack *extack)
 {
 	struct net_device *upper;
 	struct list_head *iter;
@@ -10736,6 +10747,21 @@ static int dev_xdp_check_upper(struct net_device *dev,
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
@@ -10743,7 +10769,6 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 	unsigned int num_modes = hweight32(flags & XDP_FLAGS_MODES);
 	struct bpf_prog *cur_prog;
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 	int err;
 
 	ASSERT_RTNL();
@@ -10808,13 +10833,8 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 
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
@@ -10841,7 +10861,6 @@ static int dev_xdp_detach_link(struct net_device *dev,
 			       struct bpf_xdp_link *link)
 {
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 
 	ASSERT_RTNL();
 
@@ -10849,8 +10868,7 @@ static int dev_xdp_detach_link(struct net_device *dev,
 	if (dev_xdp_link(dev, mode) != link)
 		return -EINVAL;
 
-	bpf_op = dev_xdp_bpf_op(dev, mode);
-	WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0, NULL));
+	WARN_ON(dev_xdp_replace_legacy(dev, mode, NULL, 0, NULL));
 	dev_xdp_set_link(dev, mode, NULL);
 	return 0;
 }
@@ -10921,7 +10939,6 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 {
 	struct bpf_xdp_link *xdp_link = container_of(link, struct bpf_xdp_link, link);
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 	int err = 0;
 
 	rtnl_lock();
@@ -10951,9 +10968,8 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 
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

