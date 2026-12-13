Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196436;
	b=NXo4icd/jdVfp5fFEZIX6cO0vhWdqISBZeuopyydDCegbbpNhtSmFlueUqdXlcdLtqOI
	 mD/sRfBZDDvfW/GA8oBPFkR2Qnl0I1yXg5HGySI/Bm09nxfmt0hunUjZzv2NZ9k/zCIMC
	 a5r64QwGN/MJM1ZfYVUNWtMZ9ZAo5RfiWI/flEKNDMs9GU7apFksDY8p/bKDOVrI+FuZO
	 zL0Y82Yd5fPfr/pBYUs94Ay8lyYP49sDJywF3PoU4I8GUGPo+uhC44Xmsl6Jq6DAVJ6+S
	 S/F+k5LWB05CdpTfMX7h/IPmDZPNmDugy5ObLaSMoCZvPK2YEf3nuCFIJqyTD0hRivA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zNDRQ59Uoz3mzxJvjzhd1HtDAH68qJy0BvddiO9APH8=;
	b=bCWpGlV4etMOPLfaC3s6iuuZDgAF/l+GBSQ4gyQ2StmDJYG9T0j2Jxg0pvf2lBGaYkzs
	 7MgiPyPjUIbsMgBWoJZchgX5tadO7it+OnSEEh4p2EfSbuO5jjbIUJ2DiycFvt3O4HIKw
	 H7VCGIalnhSwykXTtBLvU90ouhZe2bIjO1nrMumrakMSYy6B96grW26HnJTXrsT1MzGTv
	 yPZ+LsX3maCiG7ZWvhW4RxDUAWPsW2U79+J5eyp4ssdA25IM1bdMO+YEB9jn3SHdj3gZ1
	 4GTp9x7wBBB5x6jmT0Yb10hXJ3hG5FN/UYIXRAUe4yBgNZYFa4NdNPqx1oxVPBWxIww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="b6qC/g8C";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3D7606A68C
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3D7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=b6qC/g8C
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so5926325e9.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196435; x=1797801235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNDRQ59Uoz3mzxJvjzhd1HtDAH68qJy0BvddiO9APH8=;
        b=b6qC/g8CpVFIp2/xPD4Eaoibg/ddNaFrY8vZqF5F4W1S8uF5XKJnUNY039bBMdZVdS
         7M9f+ogB3KQ9dtq50zwD3a4lJWP6OpIpJY7Ag1OPwGqktR6N6GK1CYhBYXVhyrP5Aej2
         GoPT7DxzuCPfQY28z0BSyNohWzjI/su3C1WK1q4JXyf75e6xVxT+ppTmCLsbHsI310CL
         H9sl/LmocyiELaPmkTnasORQtyuKpErFCZpDyg4SJWwksRv+rGSCGOzrjfyayxvwjic2
         7GORbCUUABz8goCVh+znC2Oya2EdxZS+nxxqdrQS4YbPo4l+B7tw2JZjFFeALVEdn3x8
         NqlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196435; x=1797801235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zNDRQ59Uoz3mzxJvjzhd1HtDAH68qJy0BvddiO9APH8=;
        b=X3Z3hcf4TmMCMgLhq/W7SRFqn6G6bi9rTYTQWszlp9xPlVbyK2CIotldmhGvxser+Z
         ZsV9qRbgBLdLDHfHsB2KNdMK0n8ZtBo+jwZq4HekGlzsQbBR3J646s2hEFmR4jThCjLm
         tDX+dqDPj8FIZsHRKZ+21WpRoQ5jOO0/mcpqiZLVfrlQnd6n4VjrBeVMqm74ZQCnTZdY
         KR6JVo2gkI0fbjxLnztq3b5ads9nu+F8m71V0lDYCCThEAu77Fl6ThbSPra181w077vx
         +Q5WtCTwzgpRm+F0qshx+UjztJdYMx9ubkFLcu+6RdHDkX6gKs/2t8gu2Ir96oT4+R0u
         Fbiw==
X-Gm-Message-State: APuU4Z89DULc8IzjEYW7zVrG1JKbGHgqJeFOFP4LJj77AIDCoZrutNOU
	thCA0IHrWCLxOvs3mg9Q1SAuFAsWiW0/4dNZGSLmTBIPBYk6JjPLn6lj479LvOmu4Ts9fTzIRte
	xPJwSMHg=
X-Gm-Gg: AZFdTZeRMOGOLDP3XMZ+mZud2XFgfQ4zmlNaiuLNy3mq8wa+QgjwA3Kv9dLBJ3jAB65
	yESM2vnN3dWJOgpbo7zxZKQOzOIU6WRchSCwrgdRIg6N7rstnEgFUJ5SRt3J+Vx9En0qi8abYLf
	bGq8Qk6W6XM6XOxd0XAmxkETKMtu2H2sOG7kCOE3h73BRNQuH4SILiHWIFc7nFTyXxSG+fVfDfH
	mptloTSQgL1R3qpP7S4evgm9j5HbUISNLsP3SquugBQc34fwQt5kXWD56h1r887cF/LHna5nM+J
	p7JHuEcQ3G6kfYn6YxvnUn4TrhOs5T2tM3iJuW6zg7eRzHa0wS8/Fus6qUaZIxvQF3uFUEhJLdK
	vNGbYrY87QVO/qZAUu+b7uhEJn9aeEdXryqFbocdDvyWKKpXbT4VVbKfFm6Sy8bIkRZJma1gUhz
	OdQ/oRzyjJAzqzhn0aUCOXcSpjEc694hpy4csCXAWGc/aM6L1uuGTDi7vwHMtaEKi4oCkvUtUOO
	jhL+4v/YLEQ6GQ3sFPuUFyEe+ZSbaaHkWdMkd/XEW38mIrGzzs/wDC3d6AZsVJljRm+FZP6DTe/
	8t9rPxXkmrvvnEk6RwB9llpOFi3M3xtOSE0giiSVAtv3LsjfyXsB869zAgurK9lsJ+2gF733IQ=
	=
X-Received: by 2002:a05:600c:294c:b0:4bc:283b:f4ab with SMTP id 5b1f17b1804b1-4bc3199afc5mr80374745e9.18.1797196434901;
        Sun, 13 Dec 2026 13:13:54 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e64cc9cdf9sm5787622f8f.39.2026.12.13.13.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:54 -0800 (PST)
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
Subject: [PATCH bpf-next v2 08/12] bpf: report XDP link attach type and mode
Date: Sun, 13 Dec 2026 23:13:30 +0200
Message-ID: <20261213211334.3483437-9-razor@blackwall.org>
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

Report the attach type and the effective mode in XDP link info so
callers can tell multi links from legacy links. The mode is reported as
XDP_FLAGS_SKB_MODE, XDP_FLAGS_DRV_MODE or XDP_FLAGS_HW_MODE. Both device
and mode read as zero once the link is detached from its device. Print the
attach type and mode in fdinfo too, through a helper shared with link
info.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - The reported mode of an implicit-mode BPF_XDP link follows the
   current netdev_ops, so a driver replacing them (qede VF recovery)
   could change it. Pre-existing: upstream detach and update resolve
   the mode the same way through dev_xdp_mode(). Multi links always
   have an explicit mode.
 - bpftool prints attach_type and mode (patch 10) and the selftest
   checks both, including 0 after detach (patch 11).
---
 include/uapi/linux/bpf.h       |  2 ++
 net/core/dev.c                 | 46 +++++++++++++++++++++++++---------
 tools/include/uapi/linux/bpf.h |  2 ++
 3 files changed, 38 insertions(+), 12 deletions(-)

diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index ce27aaa8bd68..84d97833b180 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -7017,6 +7017,8 @@ struct bpf_link_info {
 		} netns;
 		struct {
 			__u32 ifindex;
+			__u32 attach_type;
+			__u32 mode;
 		} xdp;
 		struct {
 			__u32 map_id;
diff --git a/net/core/dev.c b/net/core/dev.c
index 674824ed1d26..3ad024bb482c 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10920,32 +10920,54 @@ static void bpf_xdp_link_dealloc(struct bpf_link *link)
 	kfree(xdp_link);
 }
 
-static void bpf_xdp_link_show_fdinfo(const struct bpf_link *link,
-				     struct seq_file *seq)
+static u32 dev_xdp_mode_flags(enum bpf_xdp_mode mode)
+{
+	switch (mode) {
+	case XDP_MODE_SKB:
+		return XDP_FLAGS_SKB_MODE;
+	case XDP_MODE_DRV:
+		return XDP_FLAGS_DRV_MODE;
+	default:
+		return XDP_FLAGS_HW_MODE;
+	}
+}
+
+static void bpf_xdp_link_state(const struct bpf_link *link, u32 *ifindex,
+			       u32 *mode)
 {
 	struct bpf_xdp_link *xdp_link = container_of(link, struct bpf_xdp_link, link);
-	u32 ifindex = 0;
 
+	*ifindex = 0;
+	*mode = 0;
 	rtnl_lock();
-	if (xdp_link->dev)
-		ifindex = xdp_link->dev->ifindex;
+	if (xdp_link->dev) {
+		*ifindex = xdp_link->dev->ifindex;
+		*mode = dev_xdp_mode_flags(dev_xdp_mode(xdp_link->dev,
+							xdp_link->flags));
+	}
 	rtnl_unlock();
+}
+
+static void bpf_xdp_link_show_fdinfo(const struct bpf_link *link,
+				     struct seq_file *seq)
+{
+	u32 ifindex, mode;
 
+	bpf_xdp_link_state(link, &ifindex, &mode);
 	seq_printf(seq, "ifindex:\t%u\n", ifindex);
+	seq_printf(seq, "attach_type:\t%u\n", link->attach_type);
+	seq_printf(seq, "mode:\t%u\n", mode);
 }
 
 static int bpf_xdp_link_fill_link_info(const struct bpf_link *link,
 				       struct bpf_link_info *info)
 {
-	struct bpf_xdp_link *xdp_link = container_of(link, struct bpf_xdp_link, link);
-	u32 ifindex = 0;
-
-	rtnl_lock();
-	if (xdp_link->dev)
-		ifindex = xdp_link->dev->ifindex;
-	rtnl_unlock();
+	u32 ifindex, mode;
 
+	bpf_xdp_link_state(link, &ifindex, &mode);
 	info->xdp.ifindex = ifindex;
+	info->xdp.attach_type = link->attach_type;
+	info->xdp.mode = mode;
 	return 0;
 }
 
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index ce27aaa8bd68..84d97833b180 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -7017,6 +7017,8 @@ struct bpf_link_info {
 		} netns;
 		struct {
 			__u32 ifindex;
+			__u32 attach_type;
+			__u32 mode;
 		} xdp;
 		struct {
 			__u32 map_id;
-- 
2.47.3

