Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094406;
	b=YB3sBQ7IPZDAQj5UaA58G7eK9ZJ8zVuOn0cozBN//lQ5To0IfWNJcfcyw/wSWx1/8Rps
	 DTfZdt6hg+je+NegGr7mXPrB978v4le+QSMk4i4mTzkFJdjAOJrtYYw6f9BQLMgH4KI7+
	 NukGdwki3gbCREr83GmoiEXlcHVtl7P227hOMtlM9/fL+fCPTC8aqamA8E2x06Y26ljXO
	 qOE5OGcAxOMFkqj+E6Wvc6jrVlBtetsKqnm8ob0zFyLJXf7twqLObOlk5Ja+07w5LL1wN
	 zJX80ClINXwYP8BGHo4dJWOj3WnM7F/wxGiedPTQfRIx2E8H7jHCVMDw9CvEInIVXhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=vNkA+9n9a8TbTHdBwKSSfsyNYeAknIo90DPGZmdIwcE=;
	b=HPiVhKjGsENvE0R2BcMLTQ/UBY06s5/aYxZ0wL7dvLuL1Rb23YfAK2Lqh0AgPEa/V9+/
	 1IA3lIcItJRcc4Q+4uZGeX6/YzhN+Zhtmms0WinAsHLGLzvRQ0E9IcYXOCt5ev8vJp+Dp
	 NqfCAR3lAGjGgLJ4KE3dgjsiC1/hwnDx6RU4aHJaGcnClwsMd0kRkusa6b9BB3b40jVXo
	 llsBtQQEkc4rKlkI7QiguGZS0SlptujpjWEjrP/rc1MYlwY4SmEGr7WDrb4LAxOD/V1aG
	 8g/2vrFmTEolbkrCLCwwMnVUsaFfjAdsWnsYdPQ8dq4pQberjFOLsZKi3PQ7IfuiHbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GitD5Yeu;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C416A606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 03:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C416A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GitD5Yeu
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso2069089a91.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 19:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094405; x=1796699205; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNkA+9n9a8TbTHdBwKSSfsyNYeAknIo90DPGZmdIwcE=;
        b=GitD5Yeu2hYAmY+mOOYq0z+RbOKylRMnV1wPLpoH0tXyb+oqGO5BX+S1trIW0eaREh
         qGTMo6HikDIaFeMs8FIEGr8ssq4+W/kN8i9AIRq18EG/bOmFMVIg8mpRuwpSUUYXy1Ad
         X5gpY+wUpVoB8RXixtyplZbZHVJTaajn0wMt0QrlWMD0DNdB33mDpXzF1OsT8Phord3P
         PIPzsA/xcpIW3oxdGlPJeidk/c5IGCmargmPX+ANiTBELTZaujqOU2eDfPZJWDoAnNCF
         NKAdbzxed8QQxAp7VlSfjF6b3ktvQh1/UGyiUQcAtR/SFtzrLQPWhI5wW3E1/SKw1Qgc
         2qww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094405; x=1796699205;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNkA+9n9a8TbTHdBwKSSfsyNYeAknIo90DPGZmdIwcE=;
        b=tDFEmeccI04bKq0avjpUjfChX92tZI1LI3n3Dzgkmv43hpwqLoQk8Gz9TahP9DkamJ
         SFYGTMC4p183B6Oj1lBfe5zI3B6SB4NXAOVYbDQqRVamW6JHUr9b/9QA6K6ekFticLRY
         I3al2BPF2a+zgGarU9s6KyT529j5ox1zdy6CFX2c+jc+EaY4h8pHltW/M0MEbfKrk3mW
         B/tAonBVJYVIWhGKVCBfcdbBYilM2eBYwtTZHRod+Kz9kogmrIF/XX1oJ79zAFr0mifP
         GsplLelOVvP0u4OALcNZMEKkemprA0k49/LCos84DjEwCpuzLaE+0fVrikps7xGSc+oQ
         9SIg==
X-Forwarded-Encrypted: i=1; AL+hErHteZb3A8Cl6v/zvngOHxtQ5y2WdZzJFsQLJ3J959wLYuIxJcK7K1mcntT61RhgoF/LJcc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pXML+e0li8IBre/q4JZqWj9BKrCYXHWQVKe8BhAUR34oJe32A
	+Ug+rYWTiAwmLB/ZHYGeaZkmNLq8fVRoiwODtIvqlIwhcTaqp0vXYoBC
X-Gm-Gg: AZFdTZd2WOcybDJal11eqvOU3s4V80+RmJkS9fzEm55zhEtRuQQJOrKxEt9j4kKsM3f
	9nWkcrXBqRpIopJlFzKbzQ3K84O9IxLTcjeKAOa8G511CQfCY4Hz3qXbeV7R+gHdg/hz61i5CUA
	OVjyayF2fC+8Lsm1/DtxvYRsjBzMRzAYYoh36Iai579n8JmyqZgwgAAuFqmspjzjHZ9btnYER7H
	75ipdty1InbbvMdDJFfca44TZi92oUitDrp3HyivcdtfICadQp9rOSIRRlibW5fZNdwQholh5hI
	wgia73VdwErL/fJAsB0xfJHwnTdIgRNNanwltIbLRuoSOpz17+F6K7RZUOuWgvUVdBZDJSnj3sB
	Y8zcqxlkPMR5F0yL3k9Ejn9kYeOkcBcAbLQHCpLIivFD63QWLUsLEilEIFzg8sdQL/ur6mcDyfW
	T59mDdXZIwPGzLUsoRa8y3cfkKLO4aMU84utCOx/h02vePQwIstTNCOtJWD6OIADwZwHYvNmDf/
	AoYB8LYVTIWUomwG1jLrfwMnF+a6BIdfur1p3Kxs29RDj5fHszyIhGNooNOvtnfctVToYRSjtib
	1zi08ImBsojhCDcyAy47t5JXbReO09OGN/ZPoVZv/0mg5kZ34+L+EBChESl2Km8VAwChMxQWwXu
	xtH57mMt+3+3UnZSL0RrvYQusEvPJQjPXFsvQrThA5dez+Hq0snq8EAE=
X-Received: by 2002:a17:90a:e7d0:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b41c8debe8mr34326863a91.14.1796094404888;
        Mon, 30 Nov 2026 19:06:44 -0800 (PST)
Received: from localhost ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm57000078a91.13.2026.11.30.19.06.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:06:44 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:06:43 +0000
Message-Id: <DN92BUAQMX7H.3NKLFY0FRORT7@gmail.com>
Subject: Re: [PATCH bpf-next v2 00/13] bpf: Embed local storage values in
 the storage object
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, <bpf@vger.kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <kernel-team@meta.com>,
 <eddyz87@gmail.com>
Cc: "Mykyta Yatsenko" <yatsenko@meta.com>, <edumazet@kernel.org>,
 <ncardwell@google.com>, <kuniyu@google.com>, <martin.lau@linux.dev>,
 <netdev@vger.kernel.org>
In-Reply-To: <1f34507a-bca5-4c7a-83ad-19b9dd5b03ce@gmail.com>
References: <20261123-sls_f1-v2-0-76474de9b052@meta.com> <DN84Y298SZZL.3GHOLS9WYETHQ@gmail.com> <DN8A36W906WG.1BTUYRC2FIIR@gmail.com> <1f34507a-bca5-4c7a-83ad-19b9dd5b03ce@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 04:33 PM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
> On my setup prefetch works faster as well. The only case where my series
> worked better was when value is absent, prefetch does not optimise that.
> Either way, I'm happy to move forward with the prefetch approach.

Interesting.
I explored couple ideas and the following looks the best to me...

Lets fill the slot at link time and refill it at unlink time.
Then a NULL slot means no value, and the lookup stops at the first load.
More than 16 maps share slots. These still walk the list.
Delete and map_free() do one walk under the lock instead.

Could you pls try it on top of the prefetch and send both if it helps?

It goes on bpf-next b7a509bd4470, with or without the prefetch diff.
I haven't built this one yet.

diff --git a/include/linux/bpf_local_storage.h b/include/linux/bpf_local_storage.h
index 6c643ac..4eaa76f 100644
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
@@ -164,10 +165,13 @@ bpf_local_storage_lookup(struct bpf_local_storage *local_storage,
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
index b12fcec..6cff8ff 100644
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
@@ -236,8 +251,10 @@ void bpf_selem_link_storage_nolock(struct bpf_local_storage *local_storage,
 	smap = rcu_dereference_check(SDATA(selem)->smap, bpf_rcu_lock_held());
 	local_storage->mem_charge += smap->elem_size;
 
+	selem->cache_idx = smap->cache_idx;
 	RCU_INIT_POINTER(selem->local_storage, local_storage);
 	hlist_add_head_rcu(&selem->snode, &local_storage->list);
+	rcu_assign_pointer(local_storage->cache[smap->cache_idx], SDATA(selem));
 }
 
 /* Must be called with the owning local_storage->lock held. */
