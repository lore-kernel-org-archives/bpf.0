Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992503;
	b=zz0NACOYGMlYVp5bqsr2gdTu8S5JQGYoqqC4/0jwfU9b8JxBmIq4WstJbGVaPMVAGK9g
	 hNQiFPzfdbcPUHLBOjaq/rfwjnVrakBE0zxovPfhS4zIxwEOnxrtqagUDtt6CGpugHUHu
	 vetkQfuFpw4SGlJUfdiJ+aeLuptPu8BWfpJvYGuB858DjN7GsnpBbKbLv7mTOU7HmAGoG
	 cTIfWDAlM6gHQZq/x+wXSw6CZLlwqJbqUs3caCdFzdjHQgr4oQVJwn7SMeTNdjvggHOIR
	 obNfZ8M1sFnNDt1MOVsukfLcppowBCvNIJwVvx/2kU8ncKAFTJxgwjn6DGoHr1N6Ewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cGVuKTomL+uZRv8dmFGF69X11WvJIDDS6LQU9EZHgyI=;
	b=A+F7/lUEi7A22aTWjq8DWtv+fwlxle6VQ+m0j6ApbZxC1fAfRIf19AH4mHPYkIBMUdd+
	 Ea+uGxzwjbRQHa+dJKA7AzA2HYKudGVKyLmf6Oqwt39AD3CUi3/20LfuN4fNbl/JU+5LH
	 JO0US5XrD+DrV2bmRB0/h6uNUALub+S0DjZI1o6+daGaLDPEPW968zqTuPNt+sj8oEH3k
	 gr2Gff7HWakss3eprHmnWRLfD8XEUGYOVh9TiiiOIYhlEtzYonYtA+HluAP5iL17Fm0BG
	 f5QnSxrmGBXBqm8ZNI3myyPsLQd5C6Wf5jqvLJCuiwyUwXcvZSNkRLHHgYCdoviAsIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=mbrKF67X;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC8B606A688
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC8B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=mbrKF67X
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dee593f18so601142f8f.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992501; x=1797597301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cGVuKTomL+uZRv8dmFGF69X11WvJIDDS6LQU9EZHgyI=;
        b=mbrKF67XyKGrTjMay7jTPt1isSXvLX9kV1rJSkIgYAmDkkhq4U+rpwJjvADuoEIpMW
         5dRTFJdaPkLTONQCRT/MeahZNCLqqU25v0Qx6LFIbglsw3Uyo9bXrEmA2M13VOdNPY6c
         MfvWnWnAn6uPiBnlFNmeIjxDLr7Xdk4T8XHcvCuc8ATQUWvbOIW1MzPSInhUCaF/7htv
         jcYVmSnesvUWJj2tzULBL67/cs0mEzlB0vQoSrq1b3eAD9z+wDP+wYL/brCPFPgNvrmN
         a9E7TOuSgDw/2kJ0z4W86GKzHvH4ft6EyoK4QS238NmarYxlSNf3xr+pTYdnLWXlc2iH
         ToAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992501; x=1797597301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cGVuKTomL+uZRv8dmFGF69X11WvJIDDS6LQU9EZHgyI=;
        b=XZ4ZSGa4dMiHf9zn9gyw+JbWXdZjlTcKWe3ICX5mvo+Eg5lAaZlhr53YjcV/ApIYXm
         TqdNdfac6LbCtI7kLH9X/pvHYlbHK/8Exdtva+KReswfVnkWyOwKMwXx55xWB4EX/cFr
         6lENYGhwLAeNkPe2zDWh1r7qKxDp5a/U6QDHjRHqSjs4z/IivUkO83tk5oYRIlFv15lR
         fFRQSxfq/6We4K8VkOA2TiEYnMUSqEVBQSi4nADONJthAuyHThNo3OFv1iH4dqHIAASi
         AhE2bB7mzjBzbJ4DQ0v+F5ZjeuiKlD8sm7mEbRoy3jolDd7do5Smvib9YXDD2ZL7rKm3
         jy4g==
X-Gm-Message-State: AB4q+uHduG6X4qlfgEV67JYbqHcnKAIBRw2pQP4cqZmFvAGM7i5jE/j4
	whahJOlHR86wg+BHkAtcExhm2GV455dRawqws2ozSB7glg+RjjE8mVEEX8SlMPs6hLIoaWuryW9
	U8bqoxdQ=
X-Gm-Gg: AZFdTZf85hTJC2ISMj/CQXm+nwm3fbeiAR0BFcAIj4yDam54eFektO7dZvS4emhH4Gf
	29kz9eASPonz+J2Mr3o0Gy9Pf3hmKveV1PKkZmSL5FXchZ6cVf8FCa9fh3XahngG+hWDTnsQG0r
	whfZxjBexGB24yHdumXOptl7B2gW08dqcso9kmAYHqs3bAj5pEoQgtkaC+wcLU/dP92bry6NkCW
	AtIPPs+9GqRL0Z6NaxZYtddIIjnWaX53YO2hOHs65GG+hirQAKBqZuVrtWlLN2u/7vzpPftz/mh
	aRodndc5DdybCa7/mgs7xzmemrEN//IX/TPDUcnYhTclXe5MTi/TgpAX0xcIO13WEsf4Bv3ebRi
	KbqfA+vrsry2pIx4GQP743isqaqcs2UNdS3+c/fCu/gjHhFbX2R/TLRSgMKgCmmc879RjkkrA2n
	/FGq8D1bRH5Xlv7O7BMAtTLUQ8W/L+RWsLtTL9/q6Xzp/Ekg+F9kSkNSmc9wfg3kseVLItdd6WL
	GzNgVL46YeaJJta8dT61PYKjGphLvNmtZ0doUZml8VKFGRpSCbsLT5VLL8F+iCJUKaWBnNpg1IY
	xeqdQ664qurZUhkNGLC2XFrx62jWa1Wv/4Ew2ZnnERvEDNmkr9Q=
X-Received: by 2002:a5d:4c49:0:b0:4dc:87ee:2aa8 with SMTP id ffacd0b85a97d-4e33e88012cmr3030422f8f.21.1796992501213;
        Fri, 11 Dec 2026 04:35:01 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e33f5f9596sm5179049f8f.7.2026.12.11.04.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:00 -0800 (PST)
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
Subject: [PATCH bpf-next 02/15] net: track XDP activity through the installed program
Date: Fri, 11 Dec 2026 14:30:31 +0200
Message-ID: <20261211123044.4037985-3-razor@blackwall.org>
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
 include/linux/netdevice.h |  1 +
 net/core/dev.c            | 24 ++++++++++++++++++++----
 net/core/rtnetlink.c      | 35 ++++++++++++++---------------------
 3 files changed, 35 insertions(+), 25 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 76fa36f1c52b..81c6deb33f5b 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4445,6 +4445,7 @@ struct sk_buff *dev_hard_start_xmit(struct sk_buff *skb, struct net_device *dev,
 int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 			struct netlink_ext_ack *extack);
 u8 dev_xdp_prog_count(struct net_device *dev);
+bool dev_xdp_is_active(struct net_device *dev, enum bpf_xdp_mode mode);
 int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 u8 dev_xdp_sb_prog_count(struct net_device *dev);
diff --git a/net/core/dev.c b/net/core/dev.c
index 0f9d7de90e1f..237c6c9fa477 100644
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
@@ -10603,7 +10618,7 @@ static int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
 					       ? XDP_MODE_DRV : XDP_MODE_SKB;
 		bool offload = mode == XDP_MODE_HW;
 
-		if (!offload && dev_xdp_prog(dev, other_mode)) {
+		if (!offload && dev_xdp_is_active(dev, other_mode)) {
 			NL_SET_ERR_MSG(extack, "Native and generic XDP can't be active at the same time");
 			return -EEXIST;
 		}
@@ -10647,6 +10662,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
 			   u32 flags, struct bpf_prog *prog)
 {
+	struct bpf_prog *old = dev_xdp_installed(dev, mode);
 	struct netdev_bpf xdp;
 	int err;
 
@@ -10676,7 +10692,7 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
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

