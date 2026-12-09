Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841190;
	b=2JIIS95zWZBDfvP1VW6SKcoLo1TTvKdo8NCdymS+eZkpn2xj7knl6qWC6mnuyESvJ9Tc
	 6zo93ypziwKiBCMBoI2JbgtvdRxIkx15xEMWj356fPh5yIeeCfhnghkdQRvJcfAiAC53+
	 AXei0ygdu5o4Rxd9p/1NdMmZagaLX93Siy27uE3H/1kQlJSN7/Q+0NQsKheiZkq5GA4vL
	 aKP6YG4hMrSSZMsfVycpLBQAeQjYV5Kf3i5SAfaGjhWZr8qYVGLZVZC75SDfiGBFPZYHo
	 XkhYCZbgdBIh4Eway+xqYgQN0g7dKzMitdIIGyyTFo1l8Wq9gmSBn1K/jbzGrBszMUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9xglPSrSjYacw+gFEF6Aeh7/kAQvii8B/1cgQUAS/0U=;
	b=VREFWXKXyLbC+K40E40Kwq0Jp4HFTsJt7TPqUdYeDZeuS7y2saE2M6wDJ2NsUjSCDnGo
	 V4MMmdm7fldeqRhnfJ7GLSbTA2zN1mFrgXYYhoD8InZeBJVXbQK0KatDN/+Fl/eCTuZoV
	 U4z0ZsleKDMrmeiD/1HtYxup7bQllg1QW8MjWrlqClN32mlZNFQEl1jSvnDWwAyzwzqtQ
	 /AXnAu0HCIuBLrYcvVJfCXlzw5UruQzI6eA7CusYXPR2ZJTY1+rm8JyFwd+lKMT15iXiL
	 KnaMonOhHGb8c7NGQytS4IWZzsz9/oi1tXiXjFECGa1Wh0o22T9JY2xwJp7drcAPhAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kmvWtbZI;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607D9606A68A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607D9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kmvWtbZI
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e9eso1564971b6e.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 10:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841189; x=1797445989; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9xglPSrSjYacw+gFEF6Aeh7/kAQvii8B/1cgQUAS/0U=;
        b=kmvWtbZIr7dJD0FpHtQbzcoeK0UKIZOxVUxmUgE+9FsFVP5FzdQQmqP6vK2OTvi/Dw
         YiJj0qDdYQu117BANTLeIMW9a0CMTjEleldE6mFPlY9sjDk36xiHyFSCNoTb1YmgAFAy
         JqllSHTS2eEDVvSvtkjpMH7WtdHuOMrSj6zuOM++PqM1tKSdbOykGSTFRhiJEPnqE3IS
         TJgSmuzTUR4R2xQhyhbog5D7Xf9Cg+SdaIbSMX71CAwiAgZ8rHFouEJohhqZVPDHROGz
         f8Rv8KaqzPCKhNskMfGfBE8PHWV+LCKW7C/lyPQ+bGPIWxNlbF0h2+bS8RW92bVpGuwG
         FHpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841189; x=1797445989;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xglPSrSjYacw+gFEF6Aeh7/kAQvii8B/1cgQUAS/0U=;
        b=q6W9kw3GhZKCbvxl1CYRrQ6XvHrzBpjzNdkGxGZVYZ11AP9AzgvPrW+INy5GdSpjBU
         fixJXR25zLdUVQ4NvpQ9TtBAeMaD1vppNtwjjd1G/cNXd4+dAt4bvtyRy8w1EdCU2tMR
         +79jGn2yuUYSQxLhmVPvd/BIfAShT1Vnk1v82zspmC7NTya0vwA/1elyKJp/rkcdKaJw
         bt/qgyb8vhcSWpp57pwgancJNq+EU/CP+nS5T6wzOKfFhLBw5lClwGQfHXfZhcMlbjWJ
         dsufBe49gsOMTtLzlcRSXo/XotQDm3j47Bz0U8/5RajG5d9yobGaeZ9nozFWiXmi0qS/
         WpGQ==
X-Forwarded-Encrypted: i=1; AL+hErEUuFupND0NvrQFQwEk85povOH3DHJkrt9RrHeO9/P73Dm7QcR4pLwfjLHAuZQT/kAaqlM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XcFxrPCktElE1usCsXpIyXxb8GwB9t63UJ+Yu6/8vSimNfnvE
	TcIqr5MEiSIkX6TQFlPYati/NAnqT5nDKsIDxePbbviKteVljy4NGjYJcetl4hUFEYlB2dIciyV
	MNukAjmD1GQ==
X-Received: from jabjz12.prod.google.com ([2002:a05:6638:a38c:b0:624:50b2:7d52])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f48:b0:564:4d77:7051
 with SMTP id 5614622812f47-57f93e72b18mr2996452b6e.26.1796841189155; Wed, 09
 Dec 2026 10:33:09 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:27 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-9-bgardon@google.com>
Subject: [PATCH bpf-next v5 08/13] bpf, cgroup: add kernel-internal cgroup
 struct_ops attach helper
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Extract __cgroup_bpf_struct_ops_attach() from
cgroup_bpf_struct_ops_attach() and expose a kernel-internal helper
cgroup_bpf_struct_ops_attach_cgroup() (in the BPF_INTERNAL symbol
namespace) that attaches a cgroup struct_ops map directly to a struct
cgroup * without requiring a userspace cgroupfs file descriptor.

This allows built-in / preloaded BPF struct_ops policies (such as a
built-in BPF OOM policy) to attach to the root cgroup before userspace
mounts cgroupfs, without overloading target_fd == 0 in UAPI.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New patch extracting cgroup_bpf_struct_ops_attach_cgroup() for
  built-in/preloaded cgroup struct_ops attachment without overloading
  target_fd == 0 in UAPI.
---
 include/linux/bpf-cgroup.h |   9 +++
 kernel/bpf/cgroup.c        | 147 +++++++++++++++++++++++++------------
 2 files changed, 109 insertions(+), 47 deletions(-)

diff --git a/include/linux/bpf-cgroup.h b/include/linux/bpf-cgroup.h
index 13a74791be46..71aeaf27b07f 100644
--- a/include/linux/bpf-cgroup.h
+++ b/include/linux/bpf-cgroup.h
@@ -135,6 +135,9 @@ static inline bool cgroup_bpf_is_struct_ops_atype(enum cgroup_bpf_attach_type at
 }
 void cgroup_bpf_struct_ops_register(int atype, u32 type_id, void *cfi_stubs, bool mult_trace);
 int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr);
+struct bpf_link *cgroup_bpf_struct_ops_attach_cgroup(struct bpf_map *map,
+						     struct cgroup *cgrp,
+						     u32 flags);
 
 void __init cgroup_bpf_lifetime_notifier_init(void);
 
@@ -515,6 +518,12 @@ static inline int cgroup_bpf_struct_ops_attach(struct bpf_map *map,
 {
 	return -EOPNOTSUPP;
 }
+static inline struct bpf_link *
+cgroup_bpf_struct_ops_attach_cgroup(struct bpf_map *map, struct cgroup *cgrp,
+				    u32 flags)
+{
+	return ERR_PTR(-EOPNOTSUPP);
+}
 
 #define cgroup_bpf_enabled(atype) (0)
 #define BPF_CGROUP_RUN_SA_PROG_LOCK(sk, uaddr, uaddrlen, atype, t_ctx) ({ 0; })
diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index dba22e99197d..48e21e2cabe0 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -3230,48 +3230,18 @@ static const struct bpf_link_ops cgroup_struct_ops_link_ops = {
 	.poll = cgroup_struct_ops_link_poll,
 };
 
-int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr)
+static int __cgroup_bpf_struct_ops_attach(struct bpf_map *map,
+					  struct cgroup *cgrp, u32 flags,
+					  u32 relative_fd,
+					  u64 expected_revision,
+					  struct bpf_cgroup_link *link)
 {
-	u32 flags = attr->link_create.flags;
 	u32 pl_flags = (flags & BPF_F_PREORDER) | BPF_F_ALLOW_MULTI;
 	enum cgroup_bpf_attach_type atype;
-	struct bpf_link_primer link_primer;
-	struct bpf_cgroup_link *link;
 	struct bpf_prog_list *pl = NULL;
 	struct hlist_head *progs;
-	struct cgroup *cgrp;
 	int err;
 
-	if (flags & ~BPF_F_LINK_ATTACH_MASK)
-		return -EINVAL;
-
-	/*
-	 * Attaching struct_ops to cgroup is through link only. All relative
-	 * position must be corresponding to a link id or fd.
-	 */
-	if (attr->link_create.cgroup.relative_fd && !(flags & BPF_F_LINK))
-		return -EINVAL;
-
-	link = kzalloc_obj(*link, GFP_USER);
-	if (!link)
-		return -ENOMEM;
-
-	bpf_link_init(&link->link, BPF_LINK_TYPE_STRUCT_OPS,
-		      &cgroup_struct_ops_link_ops, NULL,
-		      attr->link_create.attach_type);
-
-	err = bpf_link_prime(&link->link, &link_primer);
-	if (err) {
-		kfree(link);
-		return err;
-	}
-
-	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
-	if (IS_ERR(cgrp)) {
-		err = PTR_ERR(cgrp);
-		goto cleanup;
-	}
-
 	bpf_map_inc(map);
 	link->map = map;
 	link->cgroup = cgrp;
@@ -3288,8 +3258,7 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 		goto unlock;
 	}
 
-	if (attr->link_create.cgroup.expected_revision &&
-	    attr->link_create.cgroup.expected_revision != cgrp->bpf.revisions[atype]) {
+	if (expected_revision && expected_revision != cgrp->bpf.revisions[atype]) {
 		err = -ESTALE;
 		goto unlock;
 	}
@@ -3311,7 +3280,7 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 
 	err = insert_pl_to_hlist(pl, progs, NULL, link,
 				 flags | BPF_F_ALLOW_MULTI,
-				 attr->link_create.cgroup.relative_fd, NULL);
+				 relative_fd, NULL);
 	if (err)
 		goto unlock;
 
@@ -3325,20 +3294,104 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 	static_branch_inc(&cgroup_bpf_enabled_key[atype]);
 
 	cgroup_bpf_unlock_hierarchy();
-
-	return bpf_link_settle(&link_primer);
+	return 0;
 
 unlock:
 	cgroup_bpf_unlock_hierarchy();
-
-cleanup:
 	kfree(pl);
-	if (link->cgroup) {
-		cgroup_put(link->cgroup);
-		link->cgroup = NULL;
-		bpf_map_put(link->map);
-		link->map = NULL;
+	cgroup_put(link->cgroup);
+	link->cgroup = NULL;
+	bpf_map_put(link->map);
+	link->map = NULL;
+	return err;
+}
+
+struct bpf_link *cgroup_bpf_struct_ops_attach_cgroup(struct bpf_map *map,
+						     struct cgroup *cgrp,
+						     u32 flags)
+{
+	struct bpf_cgroup_link *link;
+	int err;
+
+	/* Relative-order flags require a relative_fd, which this helper omits. */
+	if (flags & ~BPF_F_PREORDER)
+		return ERR_PTR(-EINVAL);
+
+	/*
+	 * Unlike cgroup_bpf_struct_ops_attach() (which is only reached after
+	 * bpf_struct_ops_link_create() validates the map), kernel callers
+	 * invoke this helper directly.
+	 */
+	if (map->map_type != BPF_MAP_TYPE_STRUCT_OPS ||
+	    !bpf_struct_ops_map_cgroup_atype(map))
+		return ERR_PTR(-EINVAL);
+
+	link = kzalloc_obj(*link, GFP_KERNEL);
+	if (!link)
+		return ERR_PTR(-ENOMEM);
+
+	bpf_link_init(&link->link, BPF_LINK_TYPE_STRUCT_OPS,
+		      &cgroup_struct_ops_link_ops, NULL, BPF_STRUCT_OPS);
+
+	cgroup_get(cgrp);
+	err = __cgroup_bpf_struct_ops_attach(map, cgrp, flags, 0, 0, link);
+	if (err) {
+		kfree(link);
+		return ERR_PTR(err);
 	}
+
+	return &link->link;
+}
+EXPORT_SYMBOL_NS_GPL(cgroup_bpf_struct_ops_attach_cgroup, "BPF_INTERNAL");
+
+int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr)
+{
+	u32 flags = attr->link_create.flags;
+	struct bpf_link_primer link_primer;
+	struct bpf_cgroup_link *link;
+	struct cgroup *cgrp;
+	int err;
+
+	if (flags & ~BPF_F_LINK_ATTACH_MASK)
+		return -EINVAL;
+
+	/*
+	 * Attaching struct_ops to cgroup is through link only. All relative
+	 * position must be corresponding to a link id or fd.
+	 */
+	if (attr->link_create.cgroup.relative_fd && !(flags & BPF_F_LINK))
+		return -EINVAL;
+
+	link = kzalloc_obj(*link, GFP_USER);
+	if (!link)
+		return -ENOMEM;
+
+	bpf_link_init(&link->link, BPF_LINK_TYPE_STRUCT_OPS,
+		      &cgroup_struct_ops_link_ops, NULL,
+		      attr->link_create.attach_type);
+
+	err = bpf_link_prime(&link->link, &link_primer);
+	if (err) {
+		kfree(link);
+		return err;
+	}
+
+	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	if (IS_ERR(cgrp)) {
+		err = PTR_ERR(cgrp);
+		goto cleanup;
+	}
+
+	err = __cgroup_bpf_struct_ops_attach(map, cgrp, flags,
+					     attr->link_create.cgroup.relative_fd,
+					     attr->link_create.cgroup.expected_revision,
+					     link);
+	if (err)
+		goto cleanup;
+
+	return bpf_link_settle(&link_primer);
+
+cleanup:
 	bpf_link_cleanup(&link_primer);
 	return err;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

