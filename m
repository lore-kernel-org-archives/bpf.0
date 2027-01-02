Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798861385;
	b=RihaKJ6xcCxWtW0m5g2qUUglT80F5cc/RvjZR0TjG5q79POeSMP4G7tiR/+iH0tPbswM
	 HJng2ddWiRq4ua2szQer6Jyk7LiXCroomhwY/wE0z1wGerl3eCaFkQJvgQqDLPqTwo2mz
	 U7aKXotYt6hUS9rLq9LCfKnAwZNgn5ZJAReZYyOYP9TIe0w3Kj/c/0jVmVf0Gzjy+nU4G
	 XzDB6LbtT7Dyp+uItDlsAjUxsJSxOSR+7hMr2kHwoXP9yBA7NeVCIh31DXzUDIgnTfKVY
	 WCIO6uPr6R6mZPgiTcbYcudRwqHaNXcXYTRNdEEXQ2XUdwPQGL6zf/jh+1unJtw3I+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=A4768PoZ6vJVgJEebYuOZ2H96e9oOYIOBRJz9/riZwg=;
	b=wwaBRx/BjRbKduU57YQAT/9OCFOb5xStrFP03I4ktzzbTBXh9rcjGx4zL4IWCZbK0sTV
	 LQvYDTkzdvOPEQihNU12mU9LgNHpvEeDj3eOQ4qTcqadxRG8WzvVgzmdomYXu5OQJ0c+Y
	 RNq5GyHc7Mzo1M1iPlw0yvlqCNtYBBK6xnYJaHMiHtoMG8fVXZzmPixfjJQp/htRhjgPx
	 tBpwghOrE12XLL5QB0CPTDjMCeJbWOt5VsClnsHkoR3sq4BztzmlmPd/XYZnqZJ5JOwbO
	 ygBJzpWeGbmD89jp6jw18UDsMqVVsU40yNDDNLKCajhiZ1DPIidWHxr3u4Aexd1BIsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFZXRqeg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A572606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 03:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A572606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFZXRqeg
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f04b691931so3065961e0c.1
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 19:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798861384; cv=none;
        d=google.com; s=arc-20260327;
        b=DG38wmjtG1pk9vGSkuslVj8FvpcN9POXG8CmZRMvTHT/Y3Fiys+wePJ8oylrF4qPFU
         lmxC0DmjgAH1npyLvZ1q0+8/1aQqqMJ8L66hUn7po61TJWzKP0cGO5Tl1nLXcyueIn0y
         vjF8rPm+n3MthHRrt22HmCqQOWmbMDGyxYW+4DitW5YkbBApZhjXle3HP1Otta3C09Ca
         QnM/iV6q45XOB76AInH3QNopUDB79wYs9p0874iPZBZ3m0UDNvfdWZtMoteJu4lZq5xr
         /3I2pASuQc7eUTX5QbmFSrFMkbUu4Zh6sv5dd0Sc0PwEB0IX19eWTF4DLzpfHqXFxnVO
         MBEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=A4768PoZ6vJVgJEebYuOZ2H96e9oOYIOBRJz9/riZwg=;
        fh=1t2juRapHO0RG4oOKRYHI4bwT23ZuKc6EQDI2zGZvzo=;
        b=PD5xwJA/ztBa74cVc9pZWWF1IvhMPatA/xaikaBIfGTA3REmFRIsKShx/LT0gRSoeG
         u3kJaO0leObeGv/Gtg22q5bKy33D/sBFB+DJ3axgLI6ADYszG/c6ZYVCvuPCIpDlyada
         224Mvj4x9uC+DvWh4+UCVBaeIVeAtp5jJUi/kVeIRF97eq7iY6RlFckFWeo6dIlQ3IvN
         PQrijIglt+KjWPrqCuCSvnG/4lAPS+f2m0Val2tPUgw4Anm3dN3tYg+yOZhCXPSVYrDb
         1DcGHHhzOBRxxZISe1bY0dvBrSEzJmG3StJZKRHe2NjsZOAvbWRSqrQRbAVT037Rk1TL
         EbWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798861384; x=1799466184; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A4768PoZ6vJVgJEebYuOZ2H96e9oOYIOBRJz9/riZwg=;
        b=hFZXRqegHZ1bxXipubJ66Of6XkUayEL6q80/zg4Yt0+jwT9kowXyFfIkLBkJefk7xh
         5qusEIFLOLdXhnpKqWdh0yohT7rRYxhi7JCbJ2Ae8o/AAHoyYOKdf855M32u/AqgnXBj
         0dQBowjDnCuCiK4RGbpK/zYBYeRdyavp5+ocVZlYTE2pgkc6ftxlFAlNmfyxGvBSWL8O
         alNAl7/cpMvTfb6v6fWqlK2VddRf2eQt3MgSDfs70IzLrNjO+E6fjIYitGLGoVou/eyt
         h/B9Jll2/hOGm94Ugqtg9ZMpBSPkBtGXdcFK1zjRmQVyQtIQrWu4DkPVNKpgjoejDt0j
         e9ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861384; x=1799466184;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A4768PoZ6vJVgJEebYuOZ2H96e9oOYIOBRJz9/riZwg=;
        b=g66MdrnLburMTxVpQLQZJD+BSyMb8uj2Th8FHzrz6e8511LSDGV9lucJq+oCKD5CNo
         Oo4KRduoyQmbHgoehMyxMpKt1jVslSMLKgZL1bLRJsd+V2mr0ufgOL7vjgFBy1Wh0jM4
         vctd//NQIx+qJ45UpSLVrJBGStDVhSuMxW+cRNki+Kn1noNuz6cZ8fWVuMfVq3Zr1MdH
         ufMI0PbY9qkbTU0OHBXm++ef8UTzG3DAJ7Gs0Atziad0iyKWiRxYmkghFWa6xpD4wV73
         NYG/iNCUkMGpzR/KoQboE0hnKYpqu0UkmFBcr5jJZSI79CqtEm8VPKrkEgT0kMCtEkwD
         b8iw==
X-Forwarded-Encrypted: i=1; AL+hErEGrN/XZ7wkK/6N+wFvoVi0R+IN6/Sg6LfUX0n/BqbtMIccDL1m2ZL+o38ptf59B4zoJWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn/dE/iA3ENfSjj/rRCdLRcCbrCWZfT9LiEeonjlcbmura6GDP
	Bvrtk2hpfKB+cPh2xXrsjW3vq2RljOQN0jB7/MVw7cDzIgdianWiwSSrL5KWgcCj6iqApLRcNTd
	t0BTTL7zEPkg9sEX674oXM2tShL9wjZY=
X-Gm-Gg: AZFdTZeyiixh78+ir0UWFBqCMwo8IT/omFkxMhIzw7oiDs2/+Lfqgz+95Rm6YCtzQol
	76/GedVRZMCkusQfY2On/6Ldsa4Uax60mblU8B+m9iXq3ZBM5M7ZRwfgjRdo6ZQJ1r9PEk65Qvy
	bepF9u1sBdyd9PshUyq0ZbvTsRBpVjeGoegRt3AfZWIoQnbfal0NLeAqm4HljsxNpZ2v9V5VTgt
	IfaiZLYup5ns8sYQNECDlkWDCMTEFyHHXLxkT5hDi9P9c82IKCtHvJxRLZrRAIeqd5y0w1JIIAp
	r1ZN2NUEUVropi6SeZtmFXmK6Qw7aPRk2UFvSG6L/jmDCTQaPTPGSs8rPaRqObpOw0SHjy37gE/
	L2x8Ttb7M0HLg9JkE0pcu4YkkcaJx01benaBYSjdcYw4NCKUDzzR+VjKjYA==
X-Received: by 2002:a05:6122:3291:b0:5f1:cb48:3f54 with SMTP id
 71dfb90a1353d-5f1f4be1722mr10681217e0c.16.1798861384393; Fri, 01 Jan 2027
 19:43:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 19:43:04 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lorem CDMX <ftruncev@gmail.com>
Date: Fri, 1 Jan 2027 19:43:04 -0800
X-Gm-Features: Aa3M54qjf72jUjpKMQ3TVY1jzKpRx1WxtT8Yu-EEOoGCmd6nWpsYAy5raA1FBig
Message-ID: <CAMNKhA4AoWSr-ComQtws-8S7mH_err1AZWacMbPLQcDKaDGQ_g@mail.gmail.com>
Subject: [PATCH bpf] bpf, rhash: drop broken rhtab_hashfn_long() causing
 -EBUSY and HashDoS
To: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	martin.lau@linux.dev
Cc: yatsenko@meta.com, eddyz87@gmail.com, song@kernel.org, 
	yonghong.song@linux.dev, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Fedor Truntsev <ftruncev@gmail.com>

BPF_MAP_TYPE_RHASH specializes key_size == sizeof(long) using
rhtab_hashfn_long():

    return (u32)(k ^ (k >> 32)) ^ seed;

Because rhashtable indexes buckets directly via (hash & (size - 1)) with
no post-mixing, and enforces RHT_ELASTICITY (16) by rehashing with a new
random seed, XORing seed after folding breaks both hash distribution and
rehash recovery:

1. Single-threaded bpf_get_current_pid_tgid() keys ((u64)tgid << 32 | pid)
   have pid == tgid, so (k ^ (k >> 32)) == 0 for every single-threaded
   process. 100% of these keys hash to the exact same bucket regardless
   of table size or seed.
2. Aligned kernel pointers (e.g. 64B-4KB aligned addresses within the
   same 4 GiB range) share (k >> 32) and have zeroed low bits, similarly
   collapsing into a single bucket.
3. Because seed is only XORed after folding, changing tbl->hash_rnd
   during an elasticity rehash is a bijection on bucket indices that
   preserves every collision identically across all 2^32 seeds. Once a
   bucket reaches 16 entries, rhashtable triggers repeated futile
   elasticity rehashes and concurrent bpf_map_update_elem() calls fail
   with -EBUSY (as well as enabling trivial unkeyed HashDoS).

Remove rhtab_hashfn_long() and leave .hashfn unset in rhtab_params_long
(and rhtab_map_alloc()), keeping .key_len = sizeof(long) and
.obj_cmpfn = rhtab_key_cmp_long. With key_len a compile-time multiple of
4 and .hashfn == NULL, rht_key_get_hash() still avoids indirect calls by
constant-folding directly to inlined jhash2(key, sizeof(long) / 4,
tbl->hash_rnd), matching rhashtable_init()'s slow-path rhashtable_jhash2.

Tested on Linux 7.4.0 x86_64 KVM (AMD Ryzen 9 7950X, 4 vCPU, LOCKDEP=y)
creating a BPF_MAP_TYPE_RHASH (key_size=8, value_size=8,
BPF_F_NO_PREALLOC) and inserting 2,000 keys followed by 2,000 lookups:

  Before:
    pid_tgid (pid == tgid): ok=361,  ebusy=1639 (first fail #66),
                            insert=33.16 ms, lookup=5.71 ms (found=361)
    4KB-aligned kptrs:      ok=406,  ebusy=1594 (first fail #68),
                            insert=35.81 ms, lookup=5.21 ms (found=406)

  After:
    pid_tgid (pid == tgid): ok=2000, ebusy=0,
                            insert=11.98 ms, lookup=5.27 ms (found=2000)
    4KB-aligned kptrs:      ok=2000, ebusy=0,
                            insert=8.55 ms,  lookup=5.05 ms (found=2000)

Fixes: 9dcbb5045fe5 ("bpf: Optimize word-sized keys for resizable hashtable")
Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
 kernel/bpf/hashtab.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 5b86366..fddd12a 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -3026,7 +3026,7 @@ static inline void *rhtab_elem_value(struct
rhtab_elem *l, u32 key_size)
 	return l->data + round_up(key_size, 8);
 }

-/* Specialize hash function and objcmp for long sized key */
+/* Specialize key_len and obj_cmpfn for long sized key */
 static __always_inline int rhtab_key_cmp_long(struct
rhashtable_compare_arg *arg,
 					      const void *ptr)
 {
@@ -3036,18 +3036,10 @@ static __always_inline int
rhtab_key_cmp_long(struct rhashtable_compare_arg *arg
 	return key1 != *(const unsigned long *)key2->data;
 }

-static __always_inline u32 rhtab_hashfn_long(const void *data, u32
len, u32 seed)
-{
-	u64 k = *(const unsigned long *)data;
-
-	return (u32)(k ^ (k >> 32)) ^ seed;
-}
-
 static const struct rhashtable_params rhtab_params_long = {
 	.head_offset = offsetof(struct rhtab_elem, node),
 	.key_offset  = offsetof(struct rhtab_elem, data),
 	.key_len     = sizeof(long),
-	.hashfn      = rhtab_hashfn_long,
 	.obj_cmpfn   = rhtab_key_cmp_long,
 };

@@ -3076,10 +3068,8 @@ static struct bpf_map *rhtab_map_alloc(union
bpf_attr *attr)
 	params.nelem_hint = (u32)attr->map_extra;
 	params.automatic_shrinking = true;

-	if (rhtab->map.key_size == sizeof(long)) {
-		params.hashfn = rhtab_hashfn_long;
+	if (rhtab->map.key_size == sizeof(long))
 		params.obj_cmpfn = rhtab_key_cmp_long;
-	}

 	err = rhashtable_init(&rhtab->ht, &params);
 	if (err)
-- 
2.54.0 (Apple Git-157)
