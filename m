Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528425;
	b=P6+YpqVWgrovSifsp3XIGFAQUQpA9NpWoEgNHyHG1WxxvRKjMmLPfs/7o+fkeVeTmJEy
	 5tAvubp+LkYg/LsyDDt71zqZyYbkQBmXpmNgE6w3ETa6x5e/9gviO8hi5X0ksFm7ejeWb
	 CkNld3o7qMEAl18eB1DeZIctZstGqSZJ6XMHbKByQR9Iq35SI4ohEx9AQ+ZCP6EjUbxXC
	 M73+03p4Vw/vKB56bJ8Mg4P7IukwVAhjHaKnfb2aR1aV5zRfiOxQyJG2V3A8GJV30K2yP
	 ua6AqrcYw4dIyc/yHBV49u+0FdUBs2Y+W8b+BQNRG5EUubMPEZG/fUaWueXsWliGITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Rup5W2qBXzy1+ziS41La0uje1Hhf/xm7UziGUo1/Jho=;
	b=YyBSYe9sMMogT8SYOCKLFmzwPi86pd0YX9trqwkMLRxOZwLOoZ2JIWwuVMp2jushRjze
	 9RL8XC7+RYOIX3KRDS6a7B5LS8Aq/Hf/GNjnZVdR1upoJYh2RqLER11cAslV9OZQtJQHY
	 dj1bHBUpyTCq0lHQcChtRCVNJNGHoo87t8ICpNM7gU7z8q4Dbr5Uc17NI0l3vC5coWT9N
	 ZnF98W4TYZ9VoGuwd9E6S31YzW+l22OXY/zmzkuoArX14eZwvY0GyjQbwBgPdeyoX8G0l
	 Dr369E3saFww3GGgaLKETAlAboMCfPzI1YwgXPGXc5849jmngxs7jqKQinfoXb/UKfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ab8lo1Jv;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49195606A32E
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49195606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ab8lo1Jv
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94cae523e11so100208585a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528424; x=1798133224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rup5W2qBXzy1+ziS41La0uje1Hhf/xm7UziGUo1/Jho=;
        b=Ab8lo1JvLrRpvuyxDPWEPMs5b0LgbreVApTHGkut5CPt3z7VTZoh4L6vOU9hnZAALQ
         uAKuV6SEIdEvM9vaWsl/kSkF2vfnYuPiIgv6nLI1mdQ1Fibg9clVdDFzXoF1x+gYahaS
         kxv7XbF+j++QLG5Dxeh3aW3RnuSB94l7/2q1/4cVEMhnCLehl8OUNFoEN38QvlNnZq6E
         YmgXMNJ8AdMW9g0TfdB0AJ/Q+5KAy0FchmMg8gxHTYYo4ZNzkwj3U3wJ4/qjQ37aZgr/
         ajvpvpzGRhvuYOb9TFE3Vx1mspR6AiA23qHKt5F24apOW0u5KdrdLRKv4rXgEsXjgYdI
         59YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528424; x=1798133224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rup5W2qBXzy1+ziS41La0uje1Hhf/xm7UziGUo1/Jho=;
        b=Qu/KXV9QsG/K7YsY4esi+exREP86P5Xx9BE36n0v22mPqUN+NIgyM3pRtIDaNE6FZ7
         Gj9f9uAw+7E7JmEZg1NhkS1CJPrwFxpzctTwaIccZdeEVZ9XyI44JF6+bTIseH9DH09A
         S12INb1MlJ5MLwvwFC9uItrhK/DE4WMcXFAEFlnCcygsn31FePT7bKc/5PJd44aORq9o
         w/qjTsJZrrfhwkAQ2F2GnqaG5oLKCkyaPcsVFcFYlOImb+Mqjbng8f94drTSPQtAPGKg
         4hO0xIdRrY91XqMlY5kNPYs4by5QVTenwqY1XNatM52E7XITrJfpnyLPM03w/9UYdYiO
         qS+Q==
X-Forwarded-Encrypted: i=1; AL+hErElqu+1UkUK03vLFFiBWDKkfFoE+PYBdEmcg/MgkNKong2x1hl0tYTpS8jQLhyvk/+fVec=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4CxfQmy6O0JG4svoaRsKSD6ILAUMoEL48Gn5jx946LHFs74PN
	Q5RbZpGwrmM+yl5wbIaMN5TztzrTFnUyXwpmnoVuGV9TPTAblbq5Jj1nsFTRpYJJIsg=
X-Gm-Gg: AZFdTZcGJP0RTXLhrF0CMEf9jwop+tlT/oO2Oey9ndkbBtm0ZcEPg69Ta9L52mNCFTr
	Kz6wieHlaN3r/d12mHwk8b5wZzkISQ0hYL3RL6qEJN61mR8XbbKBFKT1MtNq99RpxF53R0/WMrF
	9jPopG4tnxYZBMFzQ+/BVUnV/rI8n68ssF7gQH0dQzppYwJOW6jg/VCumJQCF+MLH1lsU3ccLtQ
	oFgSZ8GdwKIdgdgocuVlu3kGgU3RmY083RwIJzv9fQizZIk4Rh59pxtywQXg6CDjjwtbtdRmgac
	0HUYrKslLqukEsRqnDK+BiYzwXDHsRgbkqkBOlkmsavhc3q3wHV9KYc96uo7K4jtDSe44FRt3JT
	poA7OEaEGnu5RhvPomScdm0qazfYhH6nmvqwDZ1ereKupZN1wYdBiAnO78WURkZTduxOMzsPUhe
	4VvEmuPw3tP32n9Eod+ATjLQzMV0SPom1+GkacuCZW75qLQsHDlfPoQHjrO20B4eDY8rxjK6Tly
	aM8vgd9H1TYL6tOUnMQhHkY9x6n4rR9pywj/qSeJdp4r1LhSLc6xAou4cjMpRjqsjN+Q4jwarnJ
	ifbzK0aPnZchquOcSyO22dsgLhAFpSD1p/I8WWXqnA==
X-Received: by 2002:a05:620a:4554:b0:94c:91ac:3be4 with SMTP id af79cd13be357-94f0e884239mr392629085a.12.1797528423953;
        Thu, 17 Dec 2026 09:27:03 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:41::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm457673685a.4.2026.12.17.09.27.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:27:03 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Thu, 17 Dec 2026 09:26:44 -0800
Subject: [PATCH bpf-next v2 1/6] bpf: Make a NULL cache slot mean that
 local storage has no value
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sk_storage_prefetch-v2-1-20d342ea2f4f@meta.com>
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
In-Reply-To: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Andrii Nakryiko <andrii@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, daniel@iogearbox.net, 
 kernel-team@meta.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>, bpf@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797528419; l=5609;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=5s5t553WSY/vt8g6qs0IzcTaOnvM36x+LdncDOggDsk=;
 b=Fn417FVVnwzRT5TaN7YswosjpkGu8txsvB53ZlF6K7Ap22E+G+W474LQSIKfiYeSYG1FfhxC9
 NGEQ6Y0XaoBDSS+jI69eXL8wH2ZYK9zueBrZ1vqhUX3HYoy0jzTm4Rh
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

A lookup of a value that the owner does not have walks the whole list
of its storage, with one cache miss for each element when the owner is
cold. A prefetch cannot hide these misses, because each address comes
from the element before it.

Fill the cache[] slot when an element is linked, and refill it from the
list when the element in the slot is unlinked. Then a NULL slot means
that no element has this slot, and the lookup stops at the first load.
This applies to all local storage types.

With more than 16 maps, maps share slots, and a lookup can still walk
the list. A delete and map_free() now walk the list once under the
lock, to refill the slot. An update could already walk the whole list
under this lock. A create of an absent value no longer walks the list.
destroy() does not refill the slots, because the owner goes away.

On 64-bit, the copy of cache_idx goes into a hole of the element. On a
32-bit CPU with 32-byte cache lines, the element grows by 32 bytes.

The local storage benchmarks in selftests (1 to 1000 task storage maps,
and creates) show no change larger than the noise between runs.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/DN92BUAQMX7H.3NKLFY0FRORT7@gmail.com/
Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 include/linux/bpf_local_storage.h | 14 +++++++++++---
 kernel/bpf/bpf_local_storage.c    | 23 ++++++++++++++++++++++-
 2 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/include/linux/bpf_local_storage.h b/include/linux/bpf_local_storage.h
index 6c643ac510799..83d849595805f 100644
--- a/include/linux/bpf_local_storage.h
+++ b/include/linux/bpf_local_storage.h
@@ -85,7 +85,8 @@ struct bpf_local_storage_elem {
 						 */
 	};
 	atomic_t state;
-	/* 4 bytes hole */
+	u16 cache_idx;		/* Copy of smap->cache_idx. smap can be NULL */
+	/* 2 bytes hole */
 	/* The data is stored in another cacheline to minimize
 	 * the number of cachelines access during a cache hit.
 	 */
@@ -93,6 +94,10 @@ struct bpf_local_storage_elem {
 };
 
 struct bpf_local_storage {
+	/*
+	 * A NULL slot means that no selem on the list has this cache_idx. Link
+	 * fills the slot, and unlink refills it from the list, under the lock.
+	 */
 	struct bpf_local_storage_data __rcu *cache[BPF_LOCAL_STORAGE_CACHE_SIZE];
 	struct hlist_head list; /* List of bpf_local_storage_elem */
 	void *owner;		/* The object that owns the above "list" of
@@ -164,10 +169,13 @@ bpf_local_storage_lookup(struct bpf_local_storage *local_storage,
 	/* Fast path (cache hit) */
 	sdata = rcu_dereference_check(local_storage->cache[smap->cache_idx],
 				      bpf_rcu_lock_held());
-	if (sdata && rcu_access_pointer(sdata->smap) == smap)
+	/* The slot is NULL only if no selem on the list has this cache_idx */
+	if (!sdata)
+		return NULL;
+	if (rcu_access_pointer(sdata->smap) == smap)
 		return sdata;
 
-	/* Slow path (cache miss) */
+	/* Slow path (another map has the slot) */
 	hlist_for_each_entry_rcu(selem, &local_storage->list, snode,
 				  rcu_read_lock_trace_held())
 		if (rcu_access_pointer(SDATA(selem)->smap) == smap)
diff --git a/kernel/bpf/bpf_local_storage.c b/kernel/bpf/bpf_local_storage.c
index ed849546afd1f..b61183c0c17b4 100644
--- a/kernel/bpf/bpf_local_storage.c
+++ b/kernel/bpf/bpf_local_storage.c
@@ -172,6 +172,20 @@ static void bpf_selem_free_list(struct hlist_head *list, bool reuse_now)
 		bpf_selem_free(selem, reuse_now);
 }
 
+/* Another sdata for the cache[] slot of @selem. local_storage->lock is held. */
+static struct bpf_local_storage_data *
+selem_cache_sibling(struct bpf_local_storage *local_storage,
+		    struct bpf_local_storage_elem *selem)
+{
+	struct bpf_local_storage_elem *pos;
+
+	hlist_for_each_entry(pos, &local_storage->list, snode)
+		if (pos != selem && pos->cache_idx == selem->cache_idx)
+			return SDATA(pos);
+
+	return NULL;
+}
+
 static void bpf_selem_unlink_storage_nolock_misc(struct bpf_local_storage_elem *selem,
 						 struct bpf_local_storage_map *smap,
 						 struct bpf_local_storage *local_storage,
@@ -182,7 +196,8 @@ static void bpf_selem_unlink_storage_nolock_misc(struct bpf_local_storage_elem *
 
 	if (rcu_access_pointer(local_storage->cache[smap->cache_idx]) ==
 	    SDATA(selem))
-		RCU_INIT_POINTER(local_storage->cache[smap->cache_idx], NULL);
+		rcu_assign_pointer(local_storage->cache[smap->cache_idx],
+				   selem_cache_sibling(local_storage, selem));
 
 	if (pin_owner && !refcount_inc_not_zero(&local_storage->owner_refcnt))
 		return;
@@ -228,6 +243,10 @@ static bool bpf_selem_unlink_storage_nolock(struct bpf_local_storage *local_stor
 	return free_local_storage;
 }
 
+/*
+ * The caller holds local_storage->lock, or no other CPU can unlink from the
+ * storage yet: a new storage before it is published, or the storage of a clone.
+ */
 void bpf_selem_link_storage_nolock(struct bpf_local_storage *local_storage,
 				   struct bpf_local_storage_elem *selem)
 {
@@ -236,8 +255,10 @@ void bpf_selem_link_storage_nolock(struct bpf_local_storage *local_storage,
 	smap = rcu_dereference_check(SDATA(selem)->smap, bpf_rcu_lock_held());
 	local_storage->mem_charge += smap->elem_size;
 
+	selem->cache_idx = smap->cache_idx;
 	RCU_INIT_POINTER(selem->local_storage, local_storage);
 	hlist_add_head_rcu(&selem->snode, &local_storage->list);
+	rcu_assign_pointer(local_storage->cache[smap->cache_idx], SDATA(selem));
 }
 
 static void bpf_selem_unlink_map_nolock(struct bpf_local_storage_map *smap,

-- 
2.53.1-Meta

