Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196436;
	b=WzzCF6zklLzHAdhNg1DWMEuM4zBxHePPxCHmBSmNDYVoHrFWBswDd3kc6FA7r2W4Z95u
	 gjbht8n2SB1DH5E4bvZ+mEVqjTX7m2oIH/AedCw0PXSq0b/yLc7SxFY2DxnE9QfPwuZbl
	 JF8DfooRt7Hmb8NSdZt+B0F+wlCcBH66pyluganmRBSE4oHPFepSbnbaMaamoE9DFDxky
	 TLHxLPiBDo+aObCZ7t7tHxAs2ByejxpmRPrOmiJA3817Kpjb7IW9SN78BhDpZXZ8/g83g
	 GFIXIikTELM+ZtFLjDiy0r4SeeGcq8ZE9u58ZjZxrWd9InpQIrQE5O2zpjF3+810oPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tQHu0QxlapmCp9KLY/GbTJIxuQTsVzChmlQFRkY3yYE=;
	b=lDP9wO3QApKdHswORVcbs7UlhA8S5p2EocPepRekrnxC4rv7IhZwOGwSwCn+L0EKGSUu
	 +ezhi5XjQxQPlCCVieLjAGJrFXjsEYtNeiv9Bb0V/Wmpyq+uI+l9sB00/nj4uii1fVH6b
	 l6X5XSFJlIe2uwVEzWejzLf9tuOw17SXPaxm0iBxBJSEGivXbSSE0jXuuyHt0PGBI1trZ
	 WLa53aeDPaZcM3vr0o4vKiADxwYW33U/DoBv5HI/gvWUky7agYf/BrhXp/4AXzPAeXZJi
	 QAEL/3vDAlnDSRYG93qQPwYK4ftJf7Tt7kDc/z7sfPcYcGhpt846jPuF3CXzIGiuNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=iXc840TZ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BF4606A6A4
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BF4606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=iXc840TZ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so497845e9.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196434; x=1797801234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tQHu0QxlapmCp9KLY/GbTJIxuQTsVzChmlQFRkY3yYE=;
        b=iXc840TZsX4pujo72P5aESonkTIfmqm/LtWrdeFDCmEpwDTwAThr1XxA6kVJsjmf34
         NHGzJXVMNwHO0AKwL++b0mjhFU8Bq+RTvC65kcfBECWjROnPLQyLChHUKEDGPVfKL2Wc
         +1SpGAtAF1X8pdPioYq4aKxkmtORqu8efzPvpssf8k3bRg5TjGGnh5G5qBv8LzaRhgXk
         ybU1ZUOS9tKFlCRTQM+xEkxxJ6L5kntbg1SxNGfuzF0fvuUaleIJEgg/WeJV3WPbC/7X
         doJApIKqJ2Iiy9pvCasujF2IZTDheqIYEMj8y/FnpKM+d3fd0dcHpWdD3sFmvu+NLJsQ
         kqGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196434; x=1797801234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tQHu0QxlapmCp9KLY/GbTJIxuQTsVzChmlQFRkY3yYE=;
        b=mn9XHAScdKr3YSpfmdYroLJv3cwjQgdlh+SZdEB2zwpMkogM+99drOoShttK7z+YiQ
         wQu2B4/wOlksSPvPsAt2dcIi9abWIj+QIHaaR6noFFaCL0eKvTcucHtnihsZIASf77qm
         f4UTX5lI8TbtDo+6Ljm28lAZ9RrOTVzCvWEomWUYW1y9JbUI37RQhM1yS3mBLF+k497z
         29KLQDi+BgNRlWiZBChh4sUpYmgQZBbBuFPIwEJtQJv+r2qshdbe8rBN+/etR83iz/Q9
         rvtNSKbCCxSVtbwkiAW4N3uG5KgN5NfAjJqOISxNqgdkFBryVwTaRPsZC9iKB7LmifTV
         nb1w==
X-Gm-Message-State: APuU4Z9ktsQh+XisFcCgegIgt1Vv3znXboeSkm7kopEa39ipxLu9xl/z
	SjiST+iLoNDwvNpRTfu0uyOrRGysSiVv3/odA1/5sBfRmieBFPQPjl34B7ddFSqdzzV9rNEObja
	NqAWatOM=
X-Gm-Gg: AZFdTZdQE8pOeoVLjZPH4NfX2OzJ8+NwdmsMIL4gihRr1ZUN5MGjs2KfzaUgM7hCoi6
	qa4gWdfM7nkOSEJkOBVYSgclnkA0KdZEm6G74NVKzxqeIeqqAVq8KGXrgEdKaQMNpqAvTkcrBcH
	iWRqoWDgqpLvIDzuqoIfb8EDsi6BjET2X1cyhF498LFWIIltj+7wQ628EmQZdZtw3FbvUGziAOv
	0UIP0WbmP942HmIT/fMQ1QF/nsfymxCa07LtDrBockOWj5JvXOl4waYaMSH2Jt6Qoi1w1Y5C31v
	5pRSKyn9ni7K1ULZ8U0sAOJSnm/9SsAsWWPkZmzJvKJfdz+Ok7+8796EMlUAJNsPomM0fzYwpUH
	9eeUzADITimsmchFjBFslnLlpN4eJaIa85UPui8Sj1SxF+hbr9mfLTw0N2Y/bRU7MQrwwmvpUzo
	qT25FiyRzeVcxf3fYSg9N5YvCnAfl0MOV3ZchXoWel+dQiLaaJ7XCLMSlv/qq7AeuEu2XTdrO6q
	Yw9yDMMIwpKtCYK2XkZSxkAPfEDABFasVYXzCYMEwwFFqWG/GPtE+bbwRpbdTvm9nw/zFycy1t7
	uBKRSCHeZyxOn9g8XXt8k0oTMNC9Oo19RfzUKyTWHkakq3Cw2LU=
X-Received: by 2002:a05:600c:620a:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc36878633mr73002655e9.11.1797196433776;
        Sun, 13 Dec 2026 13:13:53 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e64c6d91cdsm6156710f8f.23.2026.12.13.13.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:52 -0800 (PST)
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
Subject: [PATCH bpf-next v2 07/12] bpf: query XDP multi attachments
Date: Sun, 13 Dec 2026 23:13:29 +0200
Message-ID: <20261213211334.3483437-8-razor@blackwall.org>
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

Report the multi links of a device in execution order through
BPF_PROG_QUERY with BPF_XDP_INGRESS, in the same format as tcx and
netkit. Native and generic XDP cannot be active on a device at the same
time, so the query takes no mode and reports the one that has multi
links. The legacy program is not part of the query; rtnetlink reports it
as before.

A new link is visible to a query as soon as it is attached under RTNL,
but bpf_link_settle() only assigns its ID afterwards. Settle the link
before releasing RTNL, as tcx and netkit do, so a concurrent query
never reports an attached link with ID zero.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Report only the multi links and take no mode in query_flags.
   rtnetlink already reports the legacy program, replacing it did not
   change the revision, and native and generic XDP cannot be active at
   the same time. This drops BPF_XDP_LEGACY_PROG and the patch that
   factored out bpf_mprog_query_member (Alexei)

Notes to Sashiko:
 - copy_to_user() under RTNL can stall on userfaultfd. Pre-existing:
   tcx and netkit queries do the same via bpf_mprog_query().
 - revision is written without checking a short attribute size. Same
   as the other mprog attach types (see 21c4b99b27f3): BPF_XDP_INGRESS
   is newer than query.revision, so no older caller exists.
 - The revision restarts at one when the chain is recreated after its
   last multi link is removed, so an old expected_revision can match
   again. Same as tcx, which frees its entry and bundle when empty;
   documented in xdp-multi.rst (patch 12).
 - The BPF_PROG_QUERY description in the UAPI header does not mention
   target_ifindex. Pre-existing: it does not cover tcx and netkit
   either, which also query by ifindex.
---
 include/linux/netdevice.h |  2 ++
 kernel/bpf/syscall.c      |  4 ++++
 net/core/dev.c            |  3 ++-
 net/core/xdp_mprog.c      | 22 ++++++++++++++++++++++
 4 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 721b79b5087e..aa374145188d 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4446,6 +4446,8 @@ struct sk_buff *dev_hard_start_xmit(struct sk_buff *skb, struct net_device *dev,
 
 int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 			struct netlink_ext_ack *extack);
+int bpf_xdp_prog_query(const union bpf_attr *attr,
+		       union bpf_attr __user *uattr);
 u8 dev_xdp_prog_count(struct net_device *dev);
 int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 4cc601d1eb74..4bae46b9f5e1 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5082,6 +5082,10 @@ static int bpf_prog_query(const union bpf_attr *attr,
 	case BPF_NETKIT_PRIMARY:
 	case BPF_NETKIT_PEER:
 		return netkit_prog_query(attr, uattr);
+#ifdef CONFIG_NET
+	case BPF_XDP_INGRESS:
+		return bpf_xdp_prog_query(attr, uattr);
+#endif
 	default:
 		return -EINVAL;
 	}
diff --git a/net/core/dev.c b/net/core/dev.c
index 8f6baad7424d..674824ed1d26 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -11053,15 +11053,16 @@ int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 	else
 		err = dev_xdp_attach_link(dev, extack, link);
 	netdev_unlock_ops(dev);
-	rtnl_unlock();
 
 	if (err) {
+		rtnl_unlock();
 		link->dev = NULL;
 		bpf_link_cleanup(&link_primer);
 		goto out_put_dev;
 	}
 
 	fd = bpf_link_settle(&link_primer);
+	rtnl_unlock();
 	/* link itself doesn't hold dev's refcnt to not complicate shutdown */
 	dev_put(dev);
 	return fd;
diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
index 99dc494b5e26..85c177944225 100644
--- a/net/core/xdp_mprog.c
+++ b/net/core/xdp_mprog.c
@@ -416,3 +416,25 @@ bool xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 	xdp_mprog_remove(dev, mode, chain);
 	return true;
 }
+
+int bpf_xdp_prog_query(const union bpf_attr *attr,
+		       union bpf_attr __user *uattr)
+{
+	struct net *net = current->nsproxy->net_ns;
+	struct bpf_mprog_entry *entry = NULL;
+	struct xdp_mprog *chain;
+	struct net_device *dev;
+	int err = -ENODEV;
+
+	rtnl_lock();
+	dev = __dev_get_by_index(net, attr->query.target_ifindex);
+	if (dev) {
+		chain = dev_xdp_mprog(dev, XDP_MODE_DRV) ?:
+			dev_xdp_mprog(dev, XDP_MODE_SKB);
+		if (chain)
+			entry = rtnl_dereference(chain->entry);
+		err = bpf_mprog_query(attr, uattr, entry);
+	}
+	rtnl_unlock();
+	return err;
+}
-- 
2.47.3

