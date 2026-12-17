Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514877;
	b=IIkTECY1HxJK4j+9xslWihsPLxV8hMX0EgjDbX0N5VGNgvBdTkzayAXhWj1s0EFGaEq9
	 d01k5ud5USEPZPNKGlQtdoVdNUlFDNhdECU4gfq8dS9jeq4KBbkJhju/EURXlQ0XfaL/9
	 whr59nUtWMJWPuHE17N5otE4LQPr4M4pQ046gNCjH9Gh/F8RTIRrK4wJhq50vuo1N5AEx
	 J4aM15zbjeB3PnJLdLMzyY8owbjt7bwPJ0VsXFn6coHAMbyMWWZfBZBzUosruMqdp9qqP
	 R3YcfbWgfrXls14I4erh2KJNz2x9JxsWbADegQnRYYTOs2kJY3g53kAPujpUc1USlDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nhj/ZMHPle0rQ2eMfxqXYMN9pSsAPUKS0FOTNaB1YnU=;
	b=PaaurkGHMxi8iy1pErTtvPyvsBsoiBPo7WwUnsq6qzl/m855bEd5DZP//0rpVW/DpJ6I
	 FrUa7OVgZabnMWh5HsVWCVY3DK+eut0XTVbwBng00fTTAj9pp1Yxg4P6bHN9/jqz8mzcv
	 6zNWg/0lpH/f7+Pdj9TDeYXyxK/Hl2J+2oWCfa8Elfd1ptLz3meK9nQcxmKnPcbwwkSpH
	 9AEU9j72Y4B/6VdcvknSQgAc1NuXZq0EhPN48ylnAzeIDUeIhBLRVViMnAzfmoF9Ycl6m
	 hJ8Aw4Q3yygY/ntYAZ1yPF9v0vzNxkbn4HMzv9oTdlzAqGRNiAFMswpcDCMtk4+grgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=UuJTRjzx;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FD3606A6BA
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FD3606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=UuJTRjzx
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so5999895e9.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 05:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514876; x=1798119676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nhj/ZMHPle0rQ2eMfxqXYMN9pSsAPUKS0FOTNaB1YnU=;
        b=UuJTRjzxcW47PwaFPEilXo8Ai1dQjpsSJ/HcWSDylUi0hGpUHDDWvVPPJYahb0SBDQ
         qg+YanVZSf4WYtpU5Q5FZGpP/gZb990LELTzRS3no0XY8NjOc+Y2WFsbA5Ia8OaaHgl6
         UMq1fyP+yD3IgP6Itn/y+xdrJ13nFZ3hTJwD/Q6cDcNcgi6he8yb3lUYQpr2hc3qqGUe
         gqKOSTxmGtoJLA9n5IVFH69zxPZcteEXrBxjKmhIsvw/61XDMoAQZKm2ke/rUxaggMz2
         1vwPKBCGU4sdJacrH/7p6PsMpupLHARjLzmEXJ6Cuj221SEPfNkYqGw5zF+hggpmTBPH
         vKCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514876; x=1798119676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nhj/ZMHPle0rQ2eMfxqXYMN9pSsAPUKS0FOTNaB1YnU=;
        b=g7VyczKu7CFp8TEK/tCBJ0Hd80a/i52YUB+Lei7t8+gKbXiZWyUPLALE8ueKrIE1Js
         yld/8UduOmQGdPWeA2tpXXjxgoucf+QVlU7Xyr6MQzw98Bds70GsL/bwdKbr6MSOOS1j
         Sw80sxAxadkXKlUu6E0/+J99LsAlKCRlNbmTs77Kg424TgtnX88hKxP3ygXP7MQ2oqAy
         uRGw9l/gxWhh0MKI5+X3u6A13XZqqsiBF7ApZ2LELPlz1WaV39i+re0oKxXv28UoyXGM
         aPzfjulo9/dN32DNMzks3iVkVbmY6Pw0QKMrTgub0HYn8s5PYUi/1xq+i0SJs0WQSeip
         ng0A==
X-Gm-Message-State: AB4q+uERQkujOcsR9ow+NmEcnOl8QzJUfAMKhreoTvWN/ly118mtKTEq
	Qut/OtNjDTANB2tV+M0y6vkIi4J64aAzVEVQrWNOdKYvlmoYeOcVnQnyDPkrHVCivUTymlscHML
	kVmPE
X-Gm-Gg: AZFdTZedMnzZ0EDb6Up6G5BbPNkso5WzqvsRa0LwbeMdiWQFIShPyHYkI2u0LwmFPE4
	sx4NPryzYvinsczLygYuHUMYYqJEfJlJjvl210gQLpc3DulJEjkSfSaf3GRW5GEDHxAVvDt8E5B
	8MWWcsXlfaUSwzdi14Bf5YR4b7Jf0ZsiYWVuwNMTdPl2ZxlxflUGm4HI0ZoWB2EokACE9MDKlQC
	o+clfYua5Tf5/NvB0kynPzu0Y1AKZwHb3Ro/2kU2mAJmE2RtCmtYpDOxkhFQa5vRNRjRgMf2X0e
	Bi8s2kHs4cklJIGxFREAF/6ejbNp0wTMJW5pB89hTg39TYUYafpi5aSQ20k3M46oiqF948DxX8O
	zz/avVBgGHKDt7Vv7on2WAhKp8HlrN45dk5QWbmcE/AvAl8fLvl2/PeC8D6hOxjqhLA8haFTudi
	rgb6uDKAD//EpY5Sc8ciise/sXWLg/1i3/qi0CQX9wHSTqg+Y4Kr9v7oYAejgIQJDCRxIZmRbAr
	HbKl8M901Mbm/PbX6aqL4+Pbs5uzaZ4M3Y03HMHdTMRLJhtrjnvBRvensW8Ky09wRFVd+tIBgXR
	nadeYIGNF5WnpFF+Z338iqF/Fs2p9YtZiQxqX754dDNKoh7ER1Hd3n7bZeGWHjkitrd/+voG
X-Received: by 2002:a05:600c:6748:b0:4bd:9711:25d1 with SMTP id 5b1f17b1804b1-4bd9e0b3e80mr30827975e9.11.1797514875887;
        Thu, 17 Dec 2026 05:41:15 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5c327725sm12932160f8f.33.2026.12.17.05.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:15 -0800 (PST)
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
Subject: [PATCH bpf-next v3 08/12] bpf: report XDP link attach type and mode
Date: Thu, 17 Dec 2026 15:40:58 +0200
Message-ID: <20261217134102.1002987-9-razor@blackwall.org>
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

Report the attach type and the effective mode in XDP link info so
callers can tell multi links from legacy links. The mode is reported as
XDP_FLAGS_SKB_MODE, XDP_FLAGS_DRV_MODE or XDP_FLAGS_HW_MODE. Both device
and mode read as zero once the link is detached from its device. Print the
attach type and mode in fdinfo too, through a helper shared with link
info.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v3:
 - Use dev_xdp_mode_flags from net/core/dev.h (patch 5), which the
   multi link code shares, instead of defining it in dev.c (sashiko)

Notes to Sashiko:
 - The reported mode of an implicit-mode BPF_XDP link follows the
   current netdev_ops, so a driver replacing them (qede VF recovery)
   could change it. Pre-existing: upstream detach and update resolve
   the mode the same way through dev_xdp_mode(). Multi links always
   have an explicit mode.
 - bpftool prints attach_type and mode (patch 10). The selftest checks
   both on a multi link, and that ifindex and mode read 0 once its
   device is deleted (patch 11).
---
 include/uapi/linux/bpf.h       |  2 ++
 net/core/dev.c                 | 34 ++++++++++++++++++++++------------
 tools/include/uapi/linux/bpf.h |  2 ++
 3 files changed, 26 insertions(+), 12 deletions(-)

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
index 34fba465a416..553c5425a11f 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10938,32 +10938,42 @@ static void bpf_xdp_link_dealloc(struct bpf_link *link)
 	kfree(xdp_link);
 }
 
-static void bpf_xdp_link_show_fdinfo(const struct bpf_link *link,
-				     struct seq_file *seq)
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
 
+static void bpf_xdp_link_show_fdinfo(const struct bpf_link *link,
+				     struct seq_file *seq)
+{
+	u32 ifindex, mode;
+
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

