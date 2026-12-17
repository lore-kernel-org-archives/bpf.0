Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514877;
	b=HnRZMCqa/XXclGFHk8nittFUf8OtiyzRqxBiVM4yeSqpxXD07tFC0/1iH6CsLvO/nX55
	 Fs/7F/FoaUS3eX/xO4mwUR2M+eU3N4hD3mqIX14GWYTe2YehjTP1LtDxBxZcL6/Z3vqYw
	 P+VeJDPGJ4RhNVmmg1p93tOMOMuwMw6KRQc7RTT8z2MjjjDfcMboPcbvzQPQhO9LVVf4r
	 eCzrjB1i/unFWDqdxLLa2v4g6lwfjlPVk8VD4kCY2VitpI6YC/DxUhQEXmbXWhWchh3uU
	 Xi0jx+HLrEOQvtm079UN0E16VkF5jrISYZ5+oLu3HmtxZ0DzOVpfHxbsi+HDOxS7GFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r9mWMzNJiksn+ZajE3KqrjeaNbWM0qa8eEpBsxEwVwI=;
	b=JJW8IBqjQs02GAUMzNiD31/HKLbCt6Kv6oDlpUsc4aYtkRcX8zBZQ8miyv3ABLGtHqNt
	 ksxYkidjevRqtw2PF5kfSK8cdvDkmj8BCeI+87y7ajQBtsiByxgr4bPE6EWXxzXEDRCrp
	 nKVvinj2BcYa9h90Y4E8OgszSPG4jhY1i/5BZPUBRNLrMhX8atZrKmA0amOdkDw0drRkb
	 N858QjCF5WoV4o6HmLw6pTstQe4U+BhV+nNY2DHKQBOubwydlvMGfC72pHUbcazlN1HFy
	 zD3xsvUcpjfab8zSRyejZ59ge8xwtw9y6U15lWsbgzfYPr9jTCE2stUUIVxiZ/ty2Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Y0gjhKxJ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55605606A6AD
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55605606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Y0gjhKxJ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so9576835e9.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 05:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514875; x=1798119675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9mWMzNJiksn+ZajE3KqrjeaNbWM0qa8eEpBsxEwVwI=;
        b=Y0gjhKxJvOCmTfbqRQA5h/UZK41TwwelsaSn0v7MSJC6psNTNBALSCo9LQBcet56Pf
         pOtHiV/aAg7hhHa9QyXVvI4uExIC+7S0/WJvk1MKTraX0x3yF5BIPgGcJnNWr7NdqRSA
         hkbmEmkwi4ex8N3cpOBsoIXsZ+bVc5cQj5IMY54vjG5Irt5SRt1OC3rONnKrvEu9sdGa
         Hp6QrYNWwp7k5ohFu3n6EFhE6B31zOnWgwMDqf1x11T8RzfPIcpOiJXq4yV0IWADdPZ4
         h5XX03AMMG+efZ0urAakD1ARvIecNjzfHcPws+/Yj9R0PSpBJNqtYUB33MILqPoHFA7U
         /vaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514875; x=1798119675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r9mWMzNJiksn+ZajE3KqrjeaNbWM0qa8eEpBsxEwVwI=;
        b=hE3seaFK1NZGhtkNKUo1M7NJisWnws7RblWVYrpkKorupcZNxrIewX1PzuV6jG1lLi
         WwbTKGyi1CgW7lRSHhc33gsga1nOtEsVEey2G5v+YRKzQsyjL4zcDnwZIEtG1vD+kWhs
         pvXsq12fikIGb3HKQjwkdlwbhUTy4lt7wUVcjJYXqNZdOciI/5Ds4r7O8gPbtWfA8Iw+
         nWdkDUF/YaVI1ZH2iM/ANjyXIH1biI17xT5GKBq/DHMs4jhxAx801Z4+6tplWPdzy+NA
         4EZL0TckLOzPUj5rP54BT1OQybkEY0Bn9chSc+N2y0KS6CXKlAm6nZX6aB4fx3FNNtco
         yIXQ==
X-Gm-Message-State: AB4q+uH8t+dyPsSZrfQ1XAYe1aMmL4q/1oJUIQjyVQ1IfdFrD3Voq09e
	+zH8Wva/oQAjylg8NSzuHtDgwUfclGJK5winQEOjZtQDgkU+ZsQQCVkXTuQVXkY3xd8clguB4ha
	1mkLz
X-Gm-Gg: AZFdTZdPRiYGkYcDhhO3HDDiEDyv8yE3ftEiqx1e1mKlpicmlvDt3Ir+dOsrwwxXnSy
	2tePh0hYoWnMebj3nUAlxiK9muVMcWFwH9OG2qMA7lpRlTNdSHYiijQ1Y76GA0PbwGOcSLkQX6x
	lEkrwnbTM+AVy/Ed9iSQclQtvJgLorZhQs+58vqe1cTO5XXAJTXULp5y/iPhdMGc4lkQMsCPsDc
	J130ibZXJg3sRJnwGtE5YOyn6Y4wLLqpryZ806UTWYynsTglZTgShz59Ewg+0w8RNHCJ5X15ZqB
	tqzUj7oeh/kFWI3bYJ5lpyonRzhldgNRE1+aCrSY292PDw8jgcmbFo1VTtvtPEKOdLrlZbcGcMs
	y9AvVdQrwNue6yAPVKmlAvuBkRd+0ZVbs60gVUjN8v1yJW9veAZxKzraVHNTfyCk2eJijcIZjuO
	/RL9xCllG9hggIcprRH3QU7LFZkKIDv6RkQ4SqSs66GVRSDT1vGoYW8ansok6QlwlNROuMDs5oh
	SFMMulagAasphnRhqXnGrbTr7Pjbqig+GNKU7S6C5/wZ7na3LvmoP8PoyF8UiI4GgzbHP09Pq7O
	v4YEzbeqxUJWUy28C4CMhhTc8g1nIVnfCXm91hCr2EDl0yX/ZGrQKr0HSZu4rrMFcFONgLXAtw=
	=
X-Received: by 2002:a05:600c:524f:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bd9e10c444mr32710065e9.8.1797514874660;
        Thu, 17 Dec 2026 05:41:14 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm12869980f8f.58.2026.12.17.05.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:14 -0800 (PST)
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
Subject: [PATCH bpf-next v3 07/12] bpf: query XDP multi attachments
Date: Thu, 17 Dec 2026 15:40:57 +0200
Message-ID: <20261217134102.1002987-8-razor@blackwall.org>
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
   again. Same as tcx, which frees its entry and bundle when no program,
   link, ingress or clsact qdisc uses it; documented in xdp-multi.rst
   (patch 12).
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
index c04673d8726b..fdc3dae1bdcd 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4460,6 +4460,8 @@ struct sk_buff *dev_hard_start_xmit(struct sk_buff *skb, struct net_device *dev,
 
 int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 			struct netlink_ext_ack *extack);
+int bpf_xdp_prog_query(const union bpf_attr *attr,
+		       union bpf_attr __user *uattr);
 u8 dev_xdp_prog_count(struct net_device *dev);
 int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 250e7a9cf602..ddcf2688aae3 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5088,6 +5088,10 @@ static int bpf_prog_query(const union bpf_attr *attr,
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
index 6729cd44e376..34fba465a416 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -11071,15 +11071,16 @@ int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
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
index ee9ca95ff1a2..15f3b62bcabb 100644
--- a/net/core/xdp_mprog.c
+++ b/net/core/xdp_mprog.c
@@ -424,3 +424,25 @@ bool xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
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

