Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069668;
	b=YXbOXVDowY3VZfvQFIJ+OPqv3kCZ6+Q/wXmkgbyDsy/fHU80utV9gZuQKlV4nX2OiyYQ
	 1qu/gGfbRjOwmeDYtyG4bkGjAQXeTz3TydOa8M1nH341Vn9gaC335dc6a3n3pcNil8rF7
	 asc403l83ttZ3SLQkeSjvyeR18ytnIF1Aqfvqv9oW5qF4ExtHiDVYhj2q8UfD/EELPnzl
	 SHLBGCwneoexA0xq1SGiY22L3x1oenE2lEIcp7WA9ZTQCpp+9AObsYUO7QmKwm7n21WHA
	 CtFl7J8MoeWkm+hFXZvpWI9DF7t1Ie8jwHWqKNCLyMwdb6O3vdiBzjfQhO9PinCUfYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RwiS6VXSmlefn/SNLCFjyoAjsigf9Ncyme7rHUkWjdg=;
	b=lpsqX+3YuMPuIi9c64UOm1KlRmARN8OSJIHP7F0Iw9beVnkQxY7NWg6Zw2AGsqiTVueh
	 IT7fNMZGdVqYMXBTt/Iy55kSDVOnI54wV1ct6/4NZDmV/11npr8eCG9VRwPptA7TDqIxs
	 4jlchGbNqaQN2H3hdcMUonxLf+xIfv5xr8Cl/2aqov3a3LgDRKijj0i5HCEyoqOlTIiaU
	 YqXN1DBAAzkoBXmGvXD1WWXd8Wm+vzTnTDjwLXnXkC5RZ/Kg3aY2C4drTfWvd2E79mTdV
	 8SAlMC4sG5Er2yppVPDY0IGo6enp7/eZQwEP6bbEJGlDP+PRYu3rcGNzJvKRHNtlGDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HEXR0AG5;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37ECF606A32E
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37ECF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HEXR0AG5
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so66797605e9.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 12:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069667; x=1796674467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RwiS6VXSmlefn/SNLCFjyoAjsigf9Ncyme7rHUkWjdg=;
        b=HEXR0AG53V40+cKXyu2wFI4RXZ0w5MNWZSBrwsJtDGBiZrccZ1aydp5zPuttMs/01v
         u/LHAOhoWjK2msxq+e3yBs7ZdxHl/DYwgELADFYFkNCQ3Wlc0BCxY7VOwMwx2MV2c0V9
         Jq2bV6TA+jODOr/p+V83gzL/sPCBtrduqqRTOYNTeV+3j+5mFoLfcSqfkcVKUZtej7zT
         HnXpQmZPGkfHkl1r6py6tn7CS7OhsEvIkPrEKlT7UWsgYccR+jZE75SJG/TxqOz6Hvkm
         PBt7FdW6kxJai8XpqONMGWbgR/hZiqcflleXDNPq/Y2muXU+j/qNknwQuBiEkybxY7vi
         v3fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069667; x=1796674467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RwiS6VXSmlefn/SNLCFjyoAjsigf9Ncyme7rHUkWjdg=;
        b=KbDutqHF4T90yGe4rdnR4Dak/p9BeQhThej6U9CPlEncmyGnNP1vn6ffGuoy6AADog
         KGgEdYVJBAy1vHbO+jNdTApYKxxRy21PAlLW9Akl/OVxvgMZ2VMFxAiLg6XJal6MGy0o
         CyYxYwR4OPgw6UIeoGrx7lsOosO2nkkQ84npcuDs8I7i2V6HAywoyjrdB8Za4WRkTZ+B
         V9lZnSQf9SqRWw0hh8iJoL+RHQ638FTWwvwa5EjQV6eZtw63KTI4Wl7fU8HSEkQJy2gM
         tGAh/Uwa6a6JiD9Cs0JZD1x2GPho5s2Ta/3wWcX1izEetSKCMRaXPnhWqm5MXWo9SI4P
         BYKw==
X-Gm-Message-State: APuU4Z/tU8vAKpSeTqep4YV+nAtXYz/tng27YYc8tCc9XDYY6Auniauo
	ISqWL+lN556MoNf7AIuC8cXg1TgeCpCN/P40rcZu2kXd4D8UmZmu6KDhKTVjXRvVf4FDiQ==
X-Gm-Gg: AZFdTZdqikROXAKApSv2pg2jDuhce5nOqoZpYSisdPsZQ1EelrEial5xan0R0h+rq1w
	ie+oQh58D+UN9KoTBOKuCOE2UI/8cLmWzEt3Whx8w47Lf6qEpjhzlNTHlKE1+UzQMpqVAl9LOTf
	8AxMKrTVHbvudy8fL8k8qurajTNkzrOq6epe0/za+/USBdIY/ZjuLSkkNy/yH0bUyCmjO1P2qYU
	p75WA5ns6OnVAcCF1wxd4b1HjQ0J30SKrsTidOszoHSKB8hDZg8RMiVqii6k1mI6CXt7VUyErqS
	sqKFd9aQy0fOQAaosjntK7IMXfgVXbgEhY9d10/Op2E5Wh6PHXF2jIF/dSld/UitVyqWfL11KC4
	901TPnF7OVi9HkHPefyirB/S13IvuoasfNhDqqzRfV8HVzIBCYvVOLnVAgI/ibDyNwYOJt2m16S
	2pL8s4F+BT6AN+U8TlyfIULmjjYaXgt1mpJqv9Nn+oBoM79Kej4FkNuoIJ7OGsBjdjDy9DM42kV
	y46JTxeKEqoonP2Hr0HypKhOOKSMl03MeeEwP2NN7fwfhIyUPMYm1f6Tjt5pMd3kWcyRmwL1XQJ
	IxvkjNKDGIHmP82ApMQq5n3hxc9+Z9PBErNy3c/qbqCLP4+D93J1LxD08d8t6laWxVJCTEKEBBX
	O
X-Received: by 2002:a05:600c:848a:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bb887fb678mr648153355e9.4.1796069666525;
        Mon, 30 Nov 2026 12:14:26 -0800 (PST)
Received: from mtardy-friendly-lvh-runner.europe-west1-c.c.cilium-dev.internal ([2600:1900:4010:1a8::])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm56580425e9.7.2026.11.30.12.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:26 -0800 (PST)
From: Mahe Tardy <mahe.tardy@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	linux-kernel@vger.kernel.org,
	John Fastabend <john.fastabend@gmail.com>,
	Mahe Tardy <mahe.tardy@gmail.com>
Subject: [PATCH bpf-next v2 2/3] bpf: account for local storage map elements memory
Date: Mon, 30 Nov 2026 20:14:03 +0000
Message-ID: <20261130201404.80321-3-mahe.tardy@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130201404.80321-1-mahe.tardy@gmail.com>
References: <20261130201404.80321-1-mahe.tardy@gmail.com>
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

Commit 7490b7f1c02e ("bpf, net: bpf_local_storage memory usage")
introduced bpf_local_storage_map_mem_usage() to compute the memory usage
of local storage related maps but left the accounting of the allocated
element aside. For users of these maps, the elements can quickly make up
the majority of the memory usage and make the reported memory usage
quite wrong.

Maintain the existing per-CPU map element counters[^1][^2] when linking
and unlinking local storage elements. Sum those counters to report
memory.  Note that the existing maps.debug iterator also uses the
counters to report cur_entries.

[^1]: https://lore.kernel.org/all/20230706133932.45883-1-aspsk@isovalent.com/
[^2]: https://lore.kernel.org/all/20230719092952.41202-1-aspsk@isovalent.com/

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Mahe Tardy <mahe.tardy@gmail.com>
---
 kernel/bpf/bpf_local_storage.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/kernel/bpf/bpf_local_storage.c b/kernel/bpf/bpf_local_storage.c
index e470447d6218..ed849546afd1 100644
--- a/kernel/bpf/bpf_local_storage.c
+++ b/kernel/bpf/bpf_local_storage.c
@@ -240,9 +240,11 @@ void bpf_selem_link_storage_nolock(struct bpf_local_storage *local_storage,
 	hlist_add_head_rcu(&selem->snode, &local_storage->list);
 }

-static void bpf_selem_unlink_map_nolock(struct bpf_local_storage_elem *selem)
+static void bpf_selem_unlink_map_nolock(struct bpf_local_storage_map *smap,
+					struct bpf_local_storage_elem *selem)
 {
 	hlist_del_init_rcu(&selem->map_node);
+	bpf_map_dec_elem_count(&smap->map);
 }

 /* Must be called with the owning local_storage->lock held. */
@@ -263,18 +265,21 @@ static int bpf_selem_unlink_map(struct bpf_local_storage_elem *selem)
 	if (err)
 		return err;

-	bpf_selem_unlink_map_nolock(selem);
+	bpf_selem_unlink_map_nolock(smap, selem);
 	raw_res_spin_unlock(&b->lock);

 	return 0;
 }

-static void bpf_selem_link_map_nolock(struct bpf_local_storage_map_bucket *b,
+static void bpf_selem_link_map_nolock(struct bpf_local_storage_map *smap,
+				      struct bpf_local_storage_map_bucket *b,
 				      struct bpf_local_storage_elem *selem)
 {
 	hlist_add_head_rcu(&selem->map_node, &b->list);
+	bpf_map_inc_elem_count(&smap->map);
 }

+
 int bpf_selem_link_map(struct bpf_local_storage_map *smap,
 		       struct bpf_local_storage *local_storage,
 		       struct bpf_local_storage_elem *selem)
@@ -289,7 +294,7 @@ int bpf_selem_link_map(struct bpf_local_storage_map *smap,
 	if (err)
 		return err;

-	bpf_selem_link_map_nolock(b, selem);
+	bpf_selem_link_map_nolock(smap, b, selem);
 	raw_res_spin_unlock_irqrestore(&b->lock, flags);

 	return 0;
@@ -377,7 +382,7 @@ static void bpf_selem_unlink_nofail(struct bpf_local_storage_elem *selem,
 			 * is sleepable: see below.
 			 */
 			if (likely(selem_linked_to_map(selem))) {
-				bpf_selem_unlink_map_nolock(selem);
+				bpf_selem_unlink_map_nolock(smap, selem);
 				if (sleepable_users)
 					keep_fields = true;
 				else
@@ -556,7 +561,7 @@ int bpf_local_storage_alloc(void *owner,
 	 * such a storage through the map. b->lock holds off those who find
 	 * first_selem through the owner and want to unlink it.
 	 */
-	bpf_selem_link_map_nolock(b, first_selem);
+	bpf_selem_link_map_nolock(smap, b, first_selem);
 	raw_res_spin_unlock_irqrestore(&b->lock, flags);

 	return 0;
@@ -673,14 +678,14 @@ bpf_local_storage_update(void *owner, struct bpf_local_storage_map *smap,

 	alloc_selem = NULL;
 	/* First, link the new selem to the map */
-	bpf_selem_link_map_nolock(b, selem);
+	bpf_selem_link_map_nolock(smap, b, selem);

 	/* Second, link (and publish) the new selem to local_storage */
 	bpf_selem_link_storage_nolock(local_storage, selem);

 	/* Third, remove old selem, SELEM(old_sdata) */
 	if (old_sdata) {
-		bpf_selem_unlink_map_nolock(SELEM(old_sdata));
+		bpf_selem_unlink_map_nolock(smap, SELEM(old_sdata));
 		bpf_selem_unlink_storage_nolock(local_storage, SELEM(old_sdata),
 						&old_selem_free_list);
 	}
@@ -794,8 +799,9 @@ u64 bpf_local_storage_map_mem_usage(const struct bpf_map *map)
 	struct bpf_local_storage_map *smap = (struct bpf_local_storage_map *)map;
 	u64 usage = sizeof(*smap);

-	/* The dynamically callocated selems are not counted currently. */
+	/* The maps of an owner share its bpf_local_storage. It's not counted. */
 	usage += sizeof(*smap->buckets) * (1ULL << smap->bucket_log);
+	usage += (u64)smap->elem_size * max(bpf_map_sum_elem_count(map), 0);
 	return usage;
 }

@@ -830,6 +836,10 @@ bpf_local_storage_map_alloc(union bpf_attr *attr,
 		raw_res_spin_lock_init(&smap->buckets[i].lock);
 	}

+	err = bpf_map_init_elem_count(&smap->map);
+	if (err)
+		goto free_smap;
+
 	smap->elem_size = offsetof(struct bpf_local_storage_elem,
 				   sdata.data[attr->value_size]);

@@ -902,6 +912,7 @@ void bpf_local_storage_map_free(struct bpf_map *map,
 	/* smap remains in use regardless of kmalloc_nolock, so wait unconditionally. */
 	rcu_barrier_tasks_trace();
 	rcu_barrier();
+	bpf_map_free_elem_count(map);
 	kvfree(smap->buckets);
 	bpf_map_area_free(smap);
 }
--
2.43.0

