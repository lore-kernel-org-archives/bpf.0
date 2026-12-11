Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992502;
	b=k0QBUsWstljcdEICA3pYzmwSkzfhpHfiwNHZCv796snUaFedR/5XgbJE0OG8CDAatkRh
	 B33QXvvYbVAjIO4lNAsn0SqP9blWKJf3v+SWzLOj/Hyo/z61GE1FRk+I90/2A4f8FE2GH
	 lIu0PSpJXh4yjmvNvPXr0oqjRHeH7TE0PcIrrLvMr8QLfPHKwCidFnni+LhgI3pnwpypP
	 bjExXmk7+D9ypYzgzvO1iyZneifQYt+4xer6/kM95kmh+5mVgLepv0iyGtSyndOh5epxX
	 WSVyYOet0Oszd38KeDMrIyX/aKpeUOTsln45jS9TK9j9FCN51kL94Uz622CBP4LGpRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WUHAnA0gAvKXYfWP90/LlqHxzUcO5kSdCeWrBgOLLt8=;
	b=a8t2rzwkN79dp/M9iYi/Hnf6CoeAp2QG8gsBYDtWluklE5YR5T4eLye6XBAYuIID3AiV
	 fWow0EJWK33FteMZI7+UhrNJM1967cW4ERld/T7qkOxAR8sa2vCr8XFH+kLP7NtJ9L+eO
	 kZ6MIr5KK5hfYvtISEkSeT77ennOd3+XXxfdm7JNxIZbsZnkXot4xjV+nIuDg4DjBlIzg
	 MgumNeHAqKKoL5H1x+tzhJr97WtTdk1OUa6uICPXgI4JQ4Xw60+BU/U5Owr+rNkqHUUUw
	 I6ONDd/Ur7165LhBHp6WPYSyKC4qUwAq1ZIw+Ophw/lFwpf1d86N47R974JcKt1LevA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=NuLMbUri;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E467A606A336
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E467A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=NuLMbUri
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c526cd606f0so131373266b.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992500; x=1797597300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUHAnA0gAvKXYfWP90/LlqHxzUcO5kSdCeWrBgOLLt8=;
        b=NuLMbUriyJ2hD+QOkG6XTw/+82tPFJ8iJbw53ALs0uTT2Ew2z1YjHupr+dSAs+6yFB
         /+Ed54SSV1L8rgqZXXiIE2VKW0XIqqlFL/rUKDAMRoCSNHZHx8LCW8mOkDB0vfFT7Nz7
         MY+w2zF4hgH1/bJwwI44zncwC0934BeEeXhmTQo7bICb4xi+J2HiHqfp6qB8YKVlFupH
         aYM4ynJzhH7QDx4fyX3moSpJTAzk9ZJaFcHsJRnyhKWVW2BQXIP8CxtnWAT315EyQHmY
         +gtxiCDMt73iqh7qo0AIh25PwMK0G/UnkX6zQnKtu+wb30Th0E0tM3+8UgtEwcSOWWAI
         +jNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992500; x=1797597300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WUHAnA0gAvKXYfWP90/LlqHxzUcO5kSdCeWrBgOLLt8=;
        b=HLl3FvmLlp6L0aOI/l2knu1jZSAsVdylo5j9uANSmL+1LB7peXHCfd2ajRoPdnBi/i
         z4DPKJkQU+iKBUqG4nPac7mYETW0Bn6itRtpI/vYqGHJkjfycW47cwklOoenmVJ0wJRC
         Y1IuaRIRrVd2bxJBLe8lNXnjcS0x9CLt1A91qCFkvkmkV2g2buMmDITqxXaCXTe5JfEt
         DoGKr2HxKV56nXEmirp6chn+wjO0HDy7fEGpuuBDBj7CCmLQMhppaa6k0E1q5iSZNAI6
         seas098ilJ0IoDGEqYD6TB4wzDKggfhQ2zBb8gscLP1FrihcYVRDE98vQXtAuE4W1n0M
         QnPQ==
X-Gm-Message-State: APuU4Z8A3WPCXDcihOlvdY9b7O94l1MaMwM0Y7hiyjB8vOns4Id39nrA
	BCBQ+kcvB40WBuRxcpHEwBxJnRjygZf3OYf2BvF/wng1f7Sc6P8TAb+NDu2b7qQY6FP/PpfHdrB
	QG3IQSzA=
X-Gm-Gg: AZFdTZd9jGgvZNajWUQegjb/c+vZavkjc5V57oMF7aOWLkDHGO0jT4xOMWjkg01yObZ
	8+U02ILgWPEEmfU+XZjNYNeVMc9kPWfits/9iPWJgVJxqDROJbssXQa409enniTS082iRz2sFNY
	hZdCPxXQQnYg3dsHzSdKQdlvXfi/FBo4WgWgLql0pTd4uf3FNztFiK+M/9fpwiA2hU6KeFWuZ42
	TvmWZ4awJXLmn6u19EUgKd/6ig1x7CJtTvEqgkqCbQZ3qbDEwbrycBD23BPWQEUMbTXphL7voO3
	6D9Mdxzy7nLDNoAEHUAlABU327+PbkHTnMiX978jamm+ZUGoNa3pmJj51XrJhKj1e9ktl1caqmX
	KORyWO7NFIerNmMMmIvXcGvkjTmqz289FrItW/rO5BAGgt3d+CKkr1aqd/l0QSPIP6CqsYuMRMi
	xU+fJRfjJMGCK9uZbwnYN+Sv5+sf1ULAUUnRX8zzb72lJCoLH+tyZsjFkDW9I9pe/xp5UuQ02rx
	zhVj/sCwbvfUN+H6kk/yJW3O89dlpiUEOsFGDz/bJ4ti5gqoSsr0GlqRb6Y8cbXmH7BRczP67Sf
	Nmsl4M54zNN6w31Rs7w4E/3HbQJrTI8+ZsnDoiaNGvOtHqqPevRfpC/aojScZRoV+36x3/JD
X-Received: by 2002:a17:907:ea8:b0:c52:594e:f283 with SMTP id a640c23a62f3a-c55d115d4d8mr166535166b.34.1796992499971;
        Fri, 11 Dec 2026 04:34:59 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e3418b1d99sm5400582f8f.11.2026.12.11.04.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:34:59 -0800 (PST)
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
Subject: [PATCH bpf-next 01/15] net: separate XDP program validation from installation
Date: Fri, 11 Dec 2026 14:30:30 +0200
Message-ID: <20261211123044.4037985-2-razor@blackwall.org>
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

XDP multi attachments need to run the device checks on each member
program before the driver is asked to install anything. Split them out
of dev_xdp_install() into dev_xdp_validate(), and move the upper device
check into dev_xdp_check_upper() so both attachment paths can use it.

No functional change.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 net/core/dev.c | 51 +++++++++++++++++++++++++++++++++++---------------
 1 file changed, 36 insertions(+), 15 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 161f7c14c14a..0f9d7de90e1f 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10592,13 +10592,10 @@ static void dev_xdp_set_prog(struct net_device *dev, enum bpf_xdp_mode mode,
 	dev->xdp_state[mode].prog = prog;
 }
 
-static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
-			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
-			   u32 flags, struct bpf_prog *prog)
+static int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
+			    struct netlink_ext_ack *extack,
+			    struct bpf_prog *prog)
 {
-	struct netdev_bpf xdp;
-	int err;
-
 	netdev_assert_locked_ops_compat(dev);
 
 	if (prog) {
@@ -10643,6 +10640,20 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 		return -EBUSY;
 	}
 
+	return 0;
+}
+
+static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
+			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
+			   u32 flags, struct bpf_prog *prog)
+{
+	struct netdev_bpf xdp;
+	int err;
+
+	err = dev_xdp_validate(dev, mode, extack, prog);
+	if (err)
+		return err;
+
 	memset(&xdp, 0, sizeof(xdp));
 	xdp.command = mode == XDP_MODE_HW ? XDP_SETUP_PROG_HW : XDP_SETUP_PROG;
 	xdp.extack = extack;
@@ -10701,14 +10712,28 @@ static void dev_xdp_uninstall(struct net_device *dev)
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
@@ -10747,13 +10772,9 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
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

