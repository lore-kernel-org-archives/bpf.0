Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992516;
	b=i6A2CR+x3d8IreGIWEjrZXYkPpKxcED7YQbyIm4ai+oXbVsCKUdx6j5cF1HPTTqYjTvA
	 7/gBsJRAnor4PWAx1629+cLAIxH3GuGQ3RpVgAdq2E8hykzkUidwTOS1c4eeMXyLAtv4G
	 HA0pFVGWVMHMskXvDpOeqPl4vBv2wSRN4sq2C0H+K3X+6PqnCVRuZPEpGl5KgQVaIphOB
	 sKEuBd79/ILG21mfPdWnDhE8nNn5pkzyZ9m+kjoZ5AIMjEgA8pqC9z1fL3FTGMLXli3Xk
	 zM4Zi6ZGn5QhD5jzkeKc+DRB5PoajOvgMXSn9jyiY1NpIZVSB1bcOBEd0offaTmSQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q/ki7XNDSpKMFBwXXqC/h+8eamO5oYPfDc7M5h6IWxE=;
	b=BHPQd9CaBvLZy5zRl3inwV1rJuHTQa5ibbqjKh4aFtHeR6dxHGd/6PX7QexXVwDKKw7R
	 vGeaVYgrUgNwCPgodKNtWKsq+MYbUD7kCEs+/22gvC5Yfli6aYYb+Z8PLZgnICm2kwN3I
	 y3wz/VV2/PXQT9GcN9c0dA6vSe6ckUvqqsACsybN2Ri8NaKIzG0gBuSxInXWQo/vi9Tqi
	 uRlCOFo6PP/btlthFIRckiaEyJ6R7xF+ziHFzegkoq6bYXo0j1pgzy8uQVXML4A8DHkon
	 GjVgp4evciy/ZeLQx3ESVroa1hvZrI158m4/z2Ia+uTvovPNkaHsOCYnEn9rPgcJkHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=LPLeSyKR;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3858C606A6AE
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3858C606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=LPLeSyKR
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so688166f8f.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992514; x=1797597314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/ki7XNDSpKMFBwXXqC/h+8eamO5oYPfDc7M5h6IWxE=;
        b=LPLeSyKRRuyquPccokfMCf0NqpN0euc6urUPSL38aGGBDHAIiWKwhGcq4rBzZABOqZ
         YEdvd2YIGqWROEgYYbX/7jsFh1GbCqPEKuwkV1qwtkGegOC6a3hCY2Cqjqr8z2gPb7Fx
         ZLUqle+2azYBtHbSsPupMjVkay0qpRMzowTCXdC17BFbqZZtJZKSyrRUhlVNgPbH3xAS
         8bjTXsPkV7Cg+/GagMFZpOmOMeH63H2TkeZwP1byazNIKA1BYy5OwZ8N1lOuqxTuUEZb
         YlCl9uPWNfQSfDx3oI1/WqSopy5P3xLP2JbGYMV3Bw0wdHObnUvlTBPtSzvBGT4sMcaq
         mU2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992514; x=1797597314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/ki7XNDSpKMFBwXXqC/h+8eamO5oYPfDc7M5h6IWxE=;
        b=g5MJL1G+Qae8KJ73ZnlfDeikUEkNXHLiIZEMFKWDT7p2hzS0Q98zoGAiBOl0+9BdzW
         LJTKkuk+n0bAy559oo1L6+8IiqLx4EDrtMRjQ9Od5fDcHSB6GWUM731+o4R2QgRpTn8k
         tkYj3d86Dd3Nd42P4FjOdoXgPBBDMdu83ut3rbpIIagM6xxCabVynl94Tist89gckW2v
         4LWR2kiFi4OuPBxElCD16jRfYRQTa+OtIDHUtxP3SFNEI1NtvKUutp3VZiHZbu789ivI
         W4JOBTc1l2y9QhcW+N208GXAR/bPo/KgbiuDmzL+6nGLNSe52CQj70tgVRFStLQiFwa1
         X3hA==
X-Gm-Message-State: AB4q+uGJQhNrcbf9yh+VCoefstKNkQKlnkzSVLwZM4GzgRm38UpoUGFC
	61VErPDozcslPN0kye79sb2z3ae35xqio1LCR60AaAzD/W8HqCov3bbCxD1unQ/WegOqRYz/naI
	J097u3Ng=
X-Gm-Gg: AZFdTZfiOHL8xXTf+uJKjTLwWceKUJKj7H7lzKKKIi5Mi1AQTGqreeWEoaoNRuWyNms
	M8fVqkbD+lVEc2WQZRN4gMsgtYl259NZOoZQAZSRAtbR2DOKmobuH+lZd113m7LDVFIa91R1XQC
	q3LPgU2wDZSiPcl4Y1QIyGepHpVFsBwBcwDpxU19ELfTxQWtzlAOqW1mWmaV0h5pTBbk3y8Dowd
	qVxsVDywuNTlCVZPTKKog7ZXnFyX/X1RW6McqFQapx2Cy+rLxaCWanhA9kEranudyZ6R+JFIay5
	Nn7xoeDLaLBAJfEmcgcJ50qz+ir4EF7rF/4jOOopeqtaKjCWjBa1n1QugGgNikTcG5PjD97etap
	3GLDqPnrg/5tmHenY4bIGtHtIiA9XF2cdLyjroFkXsgZj/WIPYCK2OeOmRk8wWma3XabQi2b0/N
	6DU45BIPpPU+7Q5AMFV8iQdqEEP362JKhuVysJvI67VzwKIGKoVh7331Zp6MDoGQPiRYCQnosDm
	CaL6fCfeq5xZfyYIl3ruum8JtVldcyylbRigDI/SkHVINe3mV+wFzt7i9HDF/q7YgGD6gejeryM
	k1KKzTWFaRAfV4Si3kgJ+O2X8VeRwRg+vqfc+Ao6CFwxm5FLWXM=
X-Received: by 2002:a5d:500a:0:b0:4af:cd40:6fcb with SMTP id ffacd0b85a97d-4e33fdb2b97mr3418380f8f.57.1796992514581;
        Fri, 11 Dec 2026 04:35:14 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e3418b33eesm5434299f8f.9.2026.12.11.04.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:13 -0800 (PST)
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
Subject: [PATCH bpf-next 11/15] bpf: report XDP link attach type and mode
Date: Fri, 11 Dec 2026 14:30:40 +0200
Message-ID: <20261211123044.4037985-12-razor@blackwall.org>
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

 include/uapi/linux/bpf.h       |  2 ++
 net/core/dev.c                 | 46 +++++++++++++++++++++++++---------
 tools/include/uapi/linux/bpf.h |  2 ++
 3 files changed, 38 insertions(+), 12 deletions(-)

diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 284b65015acb..960d963d97ca 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -7020,6 +7020,8 @@ struct bpf_link_info {
 		} netns;
 		struct {
 			__u32 ifindex;
+			__u32 attach_type;
+			__u32 mode;
 		} xdp;
 		struct {
 			__u32 map_id;
diff --git a/net/core/dev.c b/net/core/dev.c
index 0aa0378835a8..122a69d1add6 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10914,32 +10914,54 @@ static void bpf_xdp_link_dealloc(struct bpf_link *link)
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
index 284b65015acb..960d963d97ca 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -7020,6 +7020,8 @@ struct bpf_link_info {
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

