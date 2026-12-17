Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514868;
	b=AmP3iNpG4bzELdb36le/2mVsiflnW9aSGL5ubzMW7/5DuRNIShdCSdOPwKwLnefSLnHY
	 SXlI/p4bkM3GGF9uWKNeVZgr1BRwp/co8q3e4yeJK5qJp0+F42PEoFIf4pIomD0oOUHYs
	 JKqWVTdD0dRPWw1T40759b9guXHFmPb7IVOnrAZ6SUBhehyCtfqjfqYYrk9FbM1ioe1Hc
	 A2Lu2bUnOxG3BdctX3muNHXaBqiF4FDZ5j7w8siy7vCWfnvWbnUe/JnXKLbDGB3GYP9jH
	 ymBmjjL6uRk4zLw+Vxzaj8ZZ/dsMZ0coml4/lhTKCoglV9cfjEb7CH6X70icDJT/4Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o+3JUE68loHoCVGCdQtdQM8jUsIH8JAjVE2gH2XPEoM=;
	b=UrQz7yPkb6vW3BCjxqGD3z5TfmHV9EXokqou2bsaZBzuUmTkytrzajsL5z0lCGRSs1k6
	 QfyZVKctzWgI9qUTke/In+bu0uznFKZwph33B30K7rAHr6Qb84gUuAmSe+95x3W7H+Zf3
	 WVPRDJNNxoPVLA0hOgfJwLNPT5chDWL1Hyf7jzBSuq+1KdL/smgHl1SqOlyR/u3B67tbN
	 /AGOzj3YjlC7lLYvZrTpP2Ld61+T6gAftlYRJuOXAeGuU/8tTGMisaKNz8zz44mnPDkoE
	 4LuchSnJjqySO8VSnfD9jYH41hSOqOEtF/DsnVam4EwK0vDtAPKYnNAM2/pZXRr4Otg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=L5Pmkb7w;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152B4606A336
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152B4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=L5Pmkb7w
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so419729f8f.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 05:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514866; x=1798119666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+3JUE68loHoCVGCdQtdQM8jUsIH8JAjVE2gH2XPEoM=;
        b=L5Pmkb7wlmOiQOS5tibU9oOqHvgpMcpBI2mRlcY9M4r4c6UZ/8oTOQ+fTINrBGrvZd
         zz0tCdtr0XzT7MuFtNritMKOZ+5Rb08lZQOd4Om/q5kfFcEj5+PdLgirH04p0vK02/EG
         9Z0GkD4pt8Ru0zo+r6fnL2yc+51uM2Vc6MBprZP9u6897NwZSUUmqxNmOg3OijLCkNE3
         h6D5NAk4vdL0SIlzvbx7DpcCxB6ahWmDvB7EeRpzPEfSTOSR3dXFN7wB6dSehkYg3LIg
         tRSmjRhy0Fbm2J1GEl+Z5JA5DkPiMUGd0aIvwWPYM0JBfEduZxfpsJII2b0EBcr9NHSR
         Vixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514866; x=1798119666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+3JUE68loHoCVGCdQtdQM8jUsIH8JAjVE2gH2XPEoM=;
        b=wWJHUlQFEwgxmrFbX1ztZkdQrsaaj5EalrrGuYoJzIuqDSOoefKbVthHdBfFT+NQmy
         Z8usSAvDdoDFt1qwJ8zGiZRBQAemsw5djt8CaKoCBLq1qiBeqOIITqunWRCsuxRcjshu
         P3bJeSW1yINCZQlRXKL4MAUddNfC7wIAHhimZpDPqISbiNaacd5PjNuhzdieQEllmvld
         juy93Fgto01QgY+ZAjVfD56hZ7pHSm034XYMjretkVMIvClKubHHiNU/CwyZzf6j6rII
         EadDqER4YHI76qwhEsxXtgGhuEaNONEU5vyyinnPFLgVB6oT4j3IRNWZ63GEBrDpzEbO
         iF7g==
X-Gm-Message-State: AB4q+uHsKZMkk95VxrM6pwzKue3xTm25I9cyHl95mHszcCmY15NQWNnm
	sOo7z39Qh6wmXUdtjTfNe39whlcUg3aKZerMa0tmo20sMSiYxPCgR1nA4smXpo1cvPMctRXoMa1
	MQgwC
X-Gm-Gg: AZFdTZdjzbz4g5jJ7RBajJxjHlQVP47f74dj6Q/6bXV1S/cbp+EDZP5rzPMkvqQn3Ii
	VxKw+oELppVEit3DVDuU1nyP5SoPh1DcUJFqJL7++Fy1m200X5n+J01CirDezxYi9NVYlNusDaP
	vW5kklJCnf1tPA3kRmYomt+etJA2zgp+LtftRedgVZ8Ko9lgBl1FODsF3o1hmjd1VxzE2sBT3e+
	B3hHgWPD3zl7bVTm0ECqctJNTMMb0SMMgM0vMkHT1hFsskUn2OhDtPc1AUq2mg4sQd1gP5FmzqP
	sBZi3ZPYFGhv0qgnPvpEjFA1ohLZAO4qdkZXP/w2ha3cDhLQW/bKO3aj0ATCBfYKpH82JQk53eX
	h6N1CWkijgJwtO96AlgJze9o8J8/4WssbdCP2FPb8dnRpJyIPpQqoreBkEZZY3QY19ly+McPAVA
	57MNYkGFd8AjkqcjJU4MEg89zsZKXBqM1MVjqBLEOkjDwMEgESiYLSgAMaUkZ+f1VIPsgViPGDR
	I7lLL0ViOH/MYsxxX+NmjISbZGq3yGKKoLqOwN5eVspg5qlQAzrW2KBWLNWoAqFwiRVEDqH9Kr8
	aJHuCIrHzB3ZpZbBclCKZDEXzJkLctVOWK8qWwOYp94EedY8sKgbVEctO+QedV5XlZSLK44H
X-Received: by 2002:a5d:5f49:0:b0:4ec:124c:4800 with SMTP id ffacd0b85a97d-4ec1b21a29dmr4014023f8f.8.1797514865887;
        Thu, 17 Dec 2026 05:41:05 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5b89e7f7sm12912877f8f.9.2026.12.17.05.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:05 -0800 (PST)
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
Subject: [PATCH bpf-next v3 01/12] net: separate XDP program validation from installation
Date: Thu, 17 Dec 2026 15:40:51 +0200
Message-ID: <20261217134102.1002987-2-razor@blackwall.org>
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

XDP multi attachments need to run the device checks on each member
program before the driver is asked to install anything. Let
dev_xdp_install() return after the checks when it is given no driver
callback, and move the upper device check into dev_xdp_check_upper() so
both attachment paths can use it.

No functional change.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Keep dev_xdp_install in place and let it return after the checks
   when it has no driver callback instead of splitting out
   dev_xdp_validate so the set merges with net-next without
   conflicts
---
 net/core/dev.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 31323a94f79c..9802aa831df1 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10661,6 +10661,9 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 		return -EBUSY;
 	}
 
+	if (!bpf_op)
+		return 0;
+
 	memset(&xdp, 0, sizeof(xdp));
 	xdp.command = mode == XDP_MODE_HW ? XDP_SETUP_PROG_HW : XDP_SETUP_PROG;
 	xdp.extack = extack;
@@ -10719,14 +10722,28 @@ static void dev_xdp_uninstall(struct net_device *dev)
 	}
 }
 
+static int dev_xdp_check_upper(struct net_device *dev,
+			       struct netlink_ext_ack *extack)
+{
+	struct net_device *upper;
+	struct list_head *iter;
+
+	/* don't allow if an upper device already has a program */
+	netdev_for_each_upper_dev_rcu(dev, upper, iter) {
+		if (dev_xdp_prog_count(upper) > 0) {
+			NL_SET_ERR_MSG(extack, "Cannot attach when an upper device already has a program");
+			return -EEXIST;
+		}
+	}
+	return 0;
+}
+
 static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack,
 			  struct bpf_xdp_link *link, struct bpf_prog *new_prog,
 			  struct bpf_prog *old_prog, u32 flags)
 {
 	unsigned int num_modes = hweight32(flags & XDP_FLAGS_MODES);
 	struct bpf_prog *cur_prog;
-	struct net_device *upper;
-	struct list_head *iter;
 	enum bpf_xdp_mode mode;
 	bpf_op_t bpf_op;
 	int err;
@@ -10765,13 +10782,9 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 		return -EBUSY;
 	}
 
-	/* don't allow if an upper device already has a program */
-	netdev_for_each_upper_dev_rcu(dev, upper, iter) {
-		if (dev_xdp_prog_count(upper) > 0) {
-			NL_SET_ERR_MSG(extack, "Cannot attach when an upper device already has a program");
-			return -EEXIST;
-		}
-	}
+	err = dev_xdp_check_upper(dev, extack);
+	if (err)
+		return err;
 
 	cur_prog = dev_xdp_prog(dev, mode);
 	/* can't replace attached prog with link */
-- 
2.47.3

