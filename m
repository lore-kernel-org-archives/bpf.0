Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196429;
	b=tXs7HZv6An8NHHmqNNf5IM8XyV4rwbGIDVUc52Lthh4pIeg3wOtjzUUhbyZvn2C9MzTb
	 kfcGRGhXYadVP8xHnI8AxKLt7rtiMRlwXPAWRoZVbaT8/CCmkle7G6EIIVymvdKOwicQf
	 Yk1YjizvF496K0uGrzttlFRDnYO82aH2G4uyJD3n4mAI3KRC4pnskeE0jDk5rNoGOJ/je
	 8PQMM5lFOEsnI7cy+EEOyfAq8cjrty6yisozpodEo1ZL6RkTPLwCBymyDS2Pkdaz7cYdw
	 OaJ3dloAp+C7m3WqjGA79u86b6IrmekDrAhcqTteCMNpPYOj8j7FXX01H+LxSjQzxEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qGkvbxgkqrXKG6t9nWYCuHZTQ6SEdRGxsSJ2UDcl5yU=;
	b=d7b+GZ0k5x9v11Cofuysi4KmHFpcp9ta0pWPygNQmn72U0ssxnec6tDykVXXwopmIcfd
	 GqaY2SyclsPQLg07VC46VCXBbvLn5nghGGEsEPrh2aMrC3LvoHkwFN6617YkaVFnLaKK8
	 033qpgiPbO9rx4R9c+SGho+v+wwyCarU18dlz8lC01h1zg/xuERvB5t7uYNIwbo2ThcxN
	 4mLiKVAdJs/8wnB7BpHnZ59SiyZz/RR/CVadFZHRfhzDBdduYI2mqsCAnot4HGBTmnZ5+
	 WGbsZf6jk7kl5RQyG3gOsVm4PG9QPRR/14FIWRfxc2jlckkqhtC9Hwxkskhdrpj2jrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=H+cIcD6M;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEDD606A32D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=H+cIcD6M
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1475975f8f.3
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196427; x=1797801227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qGkvbxgkqrXKG6t9nWYCuHZTQ6SEdRGxsSJ2UDcl5yU=;
        b=H+cIcD6MJC6BccuMYW5HGTuRcUR2Q/ThrW3C54hvkmHbEXD74scpz8pkt9zxGbQ/OE
         upcBLxXU/DPDFaS7V/Ypbiv+BlwXSrac7FPm7DaNFFes98B6gYDY9MkyAuS/35fDKbsl
         OQO9/ZeNjr27wqEYexgMFazaspsuS/+K/afut2iRBLV3HB63W483bofeDu2GaF6hnc89
         vDVZIMsi7QkSQ1WroyguU9AeyQ/TkYUJoRrsBXtQea89W3nbAi/b51ixtKgCl21cMJO6
         3lU3W7j0BHwuyB3HmgFOXQmBKILtzaD6lSYqqHKg83qskdWqrTYJBB++lG1Sxa0QWnru
         Rznw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196427; x=1797801227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qGkvbxgkqrXKG6t9nWYCuHZTQ6SEdRGxsSJ2UDcl5yU=;
        b=WkJ1uD9coYZuXMyxzNtHs5XHxkLsuM69VOtCIzMs3XAjI6NtdDXINDhSQ48LbUQJxE
         iVB1XGlOY+SBg2r/Kda2AtzoHUc32lr9b+3Grd48KQ6mQaS2d6H2CN9SUgdWVexZM5q5
         ODE1hD9GVcgI11j5MfvcmRiDMvtId9M+la4v3YsXhK2yzQsMmiyar416RwplUmrvndwa
         /yjzX4Q7dju38GonTKW+TfaSQe/TFRiLM++ZcsqQ/7KElraXoHiL+DRKCqp38GQZ3jVW
         fr5GnIsb9rJ9pC6pusrw0hrUcN94h6TOZJjCnU94mXhKxp+qKyvMO4Pv9/q281jwIjHI
         RI/g==
X-Gm-Message-State: AB4q+uFtK5D6hLHaxsrwtsi2ufdeG57SGDqPsTfMjdh77JTveUFVKiFP
	vzELjkoR9gM0OvWZA/d5pX0cJkJeQF3nMsNG1nWA+JQAq+xjcUhlyoJ4aR/q/UdOep7NdLc8z39
	pzpDLk5s=
X-Gm-Gg: AZFdTZf94uEMKkKreIJ1lrHmLrSrGEKXoY2QOf9Y2i3y74mP8zWLFWk5ob5OtjqYF61
	Z52SwTB769XdRg0IqmffT24pM4X62/owtqD5+xgk4jZ+APYTkB5IkKFSU2Y/KqmYtpvhNHMqkkO
	bjFyWlVtZ3dO8QfWpfeOZFzNo9Vb2XtNeFR9yqagwkLdJ0TDYYHEtlLoFRhNcwhNYrG2cdl3JEg
	NhGhWmnG/7tIW2ujXFICOPMQ1vqYL++zkuxVdixKaik4SoIkTOHeIegCW4Vt2rT96FN9Or1f1u8
	SvAOXw0eM0hfZOkh4Fu3NS0LqtqzVyCYc3YH46PZB7CL5gTj5ZTfALZFlyiU+2IbN94QuuOg3eP
	Si49merYwo8BDLPJzBrxpheRN6uOBGuCYga8y5QnlA5g7Ez9a6aUCA6B9FlfK4eFdMMeHnN8+g1
	g5eV7jHJLkqK9UqGKHet5TQGdVQINL/pzX+EkdHqSeb+2ocQRbXCE6IV6C5HT28E6UZxedvd8t4
	tQhNfF9m5Kq0gqrBau4VTcJ+JK/zEwnqjEfrUD+NJcmAzTqAPSH77N92uA5PwTKnquyqgNWPMig
	H9ZliTOtF/m3I06+/1gaZ1cVVIoqsZy0ihYdloDM3bKCLm4LOmc=
X-Received: by 2002:a05:6000:2901:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4e4e7add17amr8476670f8f.36.1797196426100;
        Sun, 13 Dec 2026 13:13:46 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e64c209b4asm5729100f8f.16.2026.12.13.13.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:42 -0800 (PST)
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
Subject: [PATCH bpf-next v2 02/12] net: track XDP activity through the installed program
Date: Sun, 13 Dec 2026 23:13:24 +0200
Message-ID: <20261213211334.3483437-3-razor@blackwall.org>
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

A later patch installs a wrapper program in the driver or in
dev->xdp_prog, while the legacy program stays in dev->xdp_state. Use
the installed program for single-buffer accounting and dispatcher
updates, and add dev_xdp_is_active() for the generic/native exclusion
and program counting.

rtnetlink reports the program ID from the attachment state. In generic
mode it falls back to dev->xdp_prog, which is set first, so the
notification sent when the first attach disables LRO or GRO_HW still
carries the ID. The wrapper has no ID and is never reported; a mode
with only multi links will show as attached without one.

No functional change.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Declare dev_xdp_is_active after dev_xdp_prog_id, away from the line
   that f564749b3b26 ("net: record XDP programs propagated to lower
   devices") in net-next adds after dev_xdp_prog_count, so the set
   merges with net-next without conflicts

Notes to Sashiko:
 - With a HW program and multi links without a legacy program on the
   same device, IFLA_XDP_ATTACHED reports XDP_ATTACHED_MULTI for
   either software mode. Netlink has no attribute for an attachment
   without a program ID; a later patch in this series reports the
   mode of each multi link in its link info and bpftool link show
   prints it.
 - dev_xdp_is_active callers hold RTNL and the netdev instance lock,
   as for dev_xdp_prog_id. No kernel-doc, as for the other XDP helpers
   declared next to it in netdevice.h.
---
 include/linux/netdevice.h |  1 +
 net/core/dev.c            | 24 ++++++++++++++++++++----
 net/core/rtnetlink.c      | 35 ++++++++++++++---------------------
 3 files changed, 35 insertions(+), 25 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 76fa36f1c52b..31b911df20ee 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4449,6 +4449,7 @@ int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 u8 dev_xdp_sb_prog_count(struct net_device *dev);
 u32 dev_xdp_prog_id(struct net_device *dev, enum bpf_xdp_mode mode);
+bool dev_xdp_is_active(struct net_device *dev, enum bpf_xdp_mode mode);
 
 u32 dev_get_min_mp_channel_count(const struct net_device *dev);
 
diff --git a/net/core/dev.c b/net/core/dev.c
index 6bbcb368fd83..b733838eaff0 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10523,13 +10523,28 @@ static struct bpf_prog *dev_xdp_prog(struct net_device *dev,
 	return dev->xdp_state[mode].prog;
 }
 
+static struct bpf_prog *dev_xdp_installed(struct net_device *dev,
+					  enum bpf_xdp_mode mode)
+{
+	if (mode == XDP_MODE_SKB)
+		return netdev_ops_lock_dereference(dev->xdp_prog, dev);
+	return dev_xdp_prog(dev, mode);
+}
+
+bool dev_xdp_is_active(struct net_device *dev, enum bpf_xdp_mode mode)
+{
+	if (mode == XDP_MODE_SKB)
+		return rcu_access_pointer(dev->xdp_prog);
+	return dev->xdp_state[mode].prog || dev->xdp_state[mode].link;
+}
+
 u8 dev_xdp_prog_count(struct net_device *dev)
 {
 	u8 count = 0;
 	int i;
 
 	for (i = 0; i < __MAX_XDP_MODE; i++)
-		if (dev->xdp_state[i].prog || dev->xdp_state[i].link)
+		if (dev_xdp_is_active(dev, i))
 			count++;
 	return count;
 }
@@ -10542,7 +10557,7 @@ u8 dev_xdp_sb_prog_count(struct net_device *dev)
 	int i;
 
 	for (i = 0; i < __MAX_XDP_MODE; i++) {
-		prog = dev_xdp_prog(dev, i);
+		prog = dev_xdp_installed(dev, i);
 		if (prog && !prog->aux->xdp_has_frags)
 			count++;
 	}
@@ -10596,6 +10611,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
 			   u32 flags, struct bpf_prog *prog)
 {
+	struct bpf_prog *old = dev_xdp_installed(dev, mode);
 	struct netdev_bpf xdp;
 	int err;
 
@@ -10606,7 +10622,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 					       ? XDP_MODE_DRV : XDP_MODE_SKB;
 		bool offload = mode == XDP_MODE_HW;
 
-		if (!offload && dev_xdp_prog(dev, other_mode)) {
+		if (!offload && dev_xdp_is_active(dev, other_mode)) {
 			NL_SET_ERR_MSG(extack, "Native and generic XDP can't be active at the same time");
 			return -EEXIST;
 		}
@@ -10668,7 +10684,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 	}
 
 	if (mode != XDP_MODE_HW)
-		bpf_prog_change_xdp(dev_xdp_prog(dev, mode), prog);
+		bpf_prog_change_xdp(old, prog);
 
 	return 0;
 }
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index e141340172ce..78356815f9e5 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -1792,31 +1792,24 @@ static u32 rtnl_xdp_prog_skb(struct net_device *dev)
 	return res;
 }
 
-static u32 rtnl_xdp_prog_drv(struct net_device *dev)
-{
-	return dev_xdp_prog_id(dev, XDP_MODE_DRV);
-}
-
-static u32 rtnl_xdp_prog_hw(struct net_device *dev)
-{
-	return dev_xdp_prog_id(dev, XDP_MODE_HW);
-}
-
 static int rtnl_xdp_report_one(struct sk_buff *skb, struct net_device *dev,
 			       u32 *prog_id, u8 *mode, u8 tgt_mode, u32 attr,
-			       u32 (*get_prog_id)(struct net_device *dev))
+			       enum bpf_xdp_mode xdp_mode)
 {
 	u32 curr_id;
 	int err;
 
-	curr_id = get_prog_id(dev);
-	if (!curr_id)
+	curr_id = dev_xdp_prog_id(dev, xdp_mode);
+	if (!curr_id && xdp_mode == XDP_MODE_SKB)
+		curr_id = rtnl_xdp_prog_skb(dev);
+	if (curr_id) {
+		*prog_id = curr_id;
+		err = nla_put_u32(skb, attr, curr_id);
+		if (err)
+			return err;
+	} else if (!dev_xdp_is_active(dev, xdp_mode)) {
 		return 0;
-
-	*prog_id = curr_id;
-	err = nla_put_u32(skb, attr, curr_id);
-	if (err)
-		return err;
+	}
 
 	if (*mode != XDP_ATTACHED_NONE)
 		*mode = XDP_ATTACHED_MULTI;
@@ -1840,15 +1833,15 @@ static int rtnl_xdp_fill(struct sk_buff *skb, struct net_device *dev)
 	prog_id = 0;
 	mode = XDP_ATTACHED_NONE;
 	err = rtnl_xdp_report_one(skb, dev, &prog_id, &mode, XDP_ATTACHED_SKB,
-				  IFLA_XDP_SKB_PROG_ID, rtnl_xdp_prog_skb);
+				  IFLA_XDP_SKB_PROG_ID, XDP_MODE_SKB);
 	if (err)
 		goto err_cancel;
 	err = rtnl_xdp_report_one(skb, dev, &prog_id, &mode, XDP_ATTACHED_DRV,
-				  IFLA_XDP_DRV_PROG_ID, rtnl_xdp_prog_drv);
+				  IFLA_XDP_DRV_PROG_ID, XDP_MODE_DRV);
 	if (err)
 		goto err_cancel;
 	err = rtnl_xdp_report_one(skb, dev, &prog_id, &mode, XDP_ATTACHED_HW,
-				  IFLA_XDP_HW_PROG_ID, rtnl_xdp_prog_hw);
+				  IFLA_XDP_HW_PROG_ID, XDP_MODE_HW);
 	if (err)
 		goto err_cancel;
 
-- 
2.47.3

