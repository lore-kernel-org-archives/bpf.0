Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295657;
	b=RQfffCkwrcYdA9LPRMBwslO72z5hVv6On8Qg1dQ3FKgymXwXvdqiyQSH88BHFIy5NArv
	 Xj1/wzGyT4ZDOUoXxbp7f49u/7VX1ERcf+BuRh/oW4hLF2vvfHgN4lEAs6aL4FyDVvhvP
	 HeUtYVKgUy8IBGqzKcljbRkZb3s9uZWHPp7NwequAfYkhlN2invnuEfFA6WvDUX9VoU7t
	 CL3dK1hFiCyPF28ZP0lCAM6cDPzodWs1Ai7NWpTAxhtjgejVe77vMVo7A5JwV4KTr4BTk
	 Fue8gSUNNyBK8VbeT68pKE5HsPQW8iThEzog6VvjLg/oTmikF+h3eWHWfoz3a04mnqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8YyYckM6xchs9ElOfWCNAO1GaUgklVoI3mxzNjfP6Bo=;
	b=Tp/Ned8eF57TRDTNi8a2MXGSFPSS0Xq/py6i2BJgOz2jgQNLow5LMUmsGer2VohOBA0A
	 jMYsSMeBChWVTpfbuZsOhwMi9mb/8F/P0JkhkrImBWAGsUcDVDHn2GtxgeVL9uS5XX0ki
	 YhBFywG7W5/F8kXyAbUf+Cd0H38MKEWHZRUqor74JeumUCkJhRedqOoC/PoKDtKIDSifI
	 jEzuQ7PmdyjeO7vpaWlNwtZCW1EtF2dh/EoINoKOuw5HhRGmTvV/E/Tg4dcyrbq7m8inZ
	 FRtawJsIzpGTgIxJnCYh/jQyVe9pU0wwdOuFLt3+SeBWFLF489MNNopZSt003iUmnEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoDlTtdU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129F6606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 14:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 129F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoDlTtdU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso661779f8f.2
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 06:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295655; x=1798900455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YyYckM6xchs9ElOfWCNAO1GaUgklVoI3mxzNjfP6Bo=;
        b=MoDlTtdUhzXWzuwwEME/wt6XKHpX/2gTKpYrMlCLTVZpPZtfd1UiCQ8iLWuJBJfWgD
         jKoxHD1Sq2eQaKLDOkYyu9b7eyh7hXTm7MGUIk445EtA/sdQ8yPbmkEkvanTPuYRKcMM
         kiHcXlQ5WETakZn6rqliiT+13T3N8MpU1xMBZ/oyYcSkWQE9rPYaIsdtbVL73S0zjQxL
         02uT6f2viYKMtdABrqE+06E5oYhN0O05hWIEu/zFokv6u42qb04ooW4XfPZvtLEKeqkb
         tJNIXXu9SrKc4uKwLhS4xm8EUPDpFb3G+diGg6OAd+80u7Oaq4bSa7p7nRqyQa9LEA0x
         vs0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295655; x=1798900455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YyYckM6xchs9ElOfWCNAO1GaUgklVoI3mxzNjfP6Bo=;
        b=MOSEHawCvE+rJzRfDfLRN/lq3gm7ILsoK1O0D+BkIWcD1OVhFDEQ+naTXg6ga1eVgM
         siLfPlngyGAcg0U0lLQM5GmPUycXDk5+CPLkIyhPTePdY/ZoaM6eOMivfeR/9nFkG1k0
         UyOuJQSZyJfkXvRikOc+wHx4WDOOIQ+dtFgfpb9IysJ0mXTX6iUIj6jzalpyn88pfAbN
         z/I0VXoqo9fx1r/sRLRmQRTVxwdNMR1S9I43tOPHW6zt/cKJG7w/4uH96gEY/PQfS1Oo
         LXMPi5DIcG23gn962uxFH54itBdhuU83M/txyYw+PCo+hzuWEL56TCefW90akGBPi6w7
         Hwww==
X-Forwarded-Encrypted: i=1; AL+hErGfNjMTHRRpiKoOchvpiwti5OYB15HbH4ODX3/nkH5+0A2SpSjovFs/futLDwtZPgYttkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG92nDwID2h1feHJE1UiJIRBJNSDkOVsm3YEg/Uh6nAoHEYRQrG
	blmmCPgQ9Tg5klcT2Mj2Ny/WraAMALPOlHN2gePu8jCVXoprca4D5MiJ
X-Gm-Gg: AZFdTZfXDa1uSBpjGmA8HimaWlZm9bcsgtBdWOWaCEO3STR+CxYn7fzaonZa9Cm8l98
	7noVjQwPGcDLyiQawnxaGjMpEczUiXfjZIJ43Pfw5Ucy56PeGh8nHs7w0mk0YvpDs+jXcZcmNp8
	GROik1dCVUh0PLQoqvcoOlZaf1+fBafdpTMR74qvdhytbryjs6PAzx33H1w99YLF1eDp7EMNjDJ
	tn8dRDTg9yQO3gS9jD7Aff0E8M8ZxJ2wShBPboUL95nI0DKH0/BfhwdxdfQLtPkf9PNHg5f0NsP
	7MEjLEpBh4AAIsPFzRFAFCsdHgp22uXlyQ/YvU2SVJb+d5rOJHjE8XQpzLcpUG/hHhzfwIFNoHm
	FqXeLOqFpULEr6Xw0cRbOCPoTqfVrj1z5x4+ZD/2pKLAV6poMBd6Hn5P/8R8ewftD4c0Lv43Hxe
	wgff6BbpC+fjKup0IrX3nWDTFqndEHDo2lmeM/0XEA+oYd+p4vT37MenkwbIpVqIzdJvlkuhUlT
	aExjr0gxh5rWWU6YPN9+R2640KAH4vmE9fYHRASErafYVbSB3QF81aIYi/nH0en4yxZtiJZS7qV
	pehQa+Mu0wW9YZDxEvAGRh/jCZwp+DQA8JpbSqRKxzhMRWkkW/KPNA/OtM3jTsSWI8LBdQxFma2
	IHD9BHYdPu1C5Wtq5ZJA/2Rp16pSP4F/Lf5YN
X-Received: by 2002:a5d:5f46:0:b0:4e2:720d:e7fd with SMTP id ffacd0b85a97d-4f00e1d6a49mr23987103f8f.45.1798295655389;
        Sat, 26 Dec 2026 06:34:15 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm49135186f8f.17.2026.12.26.06.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:34:15 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>
Cc: Jordan Rife <jordan@jrife.io>,
	Yonghong Song <yonghong.song@linux.dev>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf 1/2] bpf, sockmap: Fix sockhash iterator resuming inside a bucket
Date: Sat, 26 Dec 2026 14:33:40 +0000
Message-ID: <20261226143342.277184-2-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226143342.277184-1-aaron.ilift@gmail.com>
References: <20261226143342.277184-1-aaron.ilift@gmail.com>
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

From: Aaron Lloyd <aaron@iterationlab.io>

The sockhash iterator only remembers which bucket it has reached. When a
read() ends inside a bucket, the next read() starts that bucket again. Some
elements are then returned twice. If one read() can't get past the bucket,
the iteration never ends.

A read() also ends when the output fills the iterator's own buffer
(PAGE_SIZE << 3), so cat of a pinned iterator repeats elements too. With a
program that prints a line of about 80 bytes for each element:

  elements    lines before    lines after
      1024            1025           1024
      4096            4098           4096
     16384           16401          16384

Save the key of the next element in sock_hash_seq_stop() and look it up in
sock_hash_seq_start(). If the key is gone, start its bucket again. This can
repeat elements, but every key that stays unmodified is still visited.

The key adds 512 bytes (MAX_BPF_STACK) to each open iterator. A count of
elements to skip, as in the hash map iterator, would be smaller, but after
a delete it can skip elements that were not returned yet.

Fixes: 0365351524d7 ("net: Allow iterating sockmap and sockhash")
Reported-by: Jordan Rife <jordan@jrife.io>
Closes: https://lore.kernel.org/bpf/20250909170011.239356-3-jordan@jrife.io/
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---

Please queue this for stable.

Tested on x86-64 in QEMU. With the BPF CI config, test_progs, test_maps,
test_sockmap and test_verifier show no new failures. With KASAN and
lockdep, I iterated for 15 seconds while two threads added and deleted
sockets. Before, every iteration was given up after 20000 reads. With the
fix, all 52971 iterations finished and none missed a key that stayed in
the map.

 net/core/sock_map.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/net/core/sock_map.c b/net/core/sock_map.c
index ac62174e8e01..071f1ed03058 100644
--- a/net/core/sock_map.c
+++ b/net/core/sock_map.c
@@ -1328,6 +1328,8 @@ struct sock_hash_seq_info {
 	struct bpf_map *map;
 	struct bpf_shtab *htab;
 	u32 bucket_id;
+	bool has_next_key;
+	u8 next_key[MAX_BPF_STACK];
 };
 
 static void *sock_hash_seq_find_next(struct sock_hash_seq_info *info,
@@ -1364,13 +1366,23 @@ static void *sock_hash_seq_start(struct seq_file *seq, loff_t *pos)
 	__acquires(rcu)
 {
 	struct sock_hash_seq_info *info = seq->private;
+	u32 hash, key_size = info->map->key_size;
+	struct bpf_shtab_elem *elem = NULL;
+	struct bpf_shtab_bucket *bucket;
 
 	if (*pos == 0)
 		++*pos;
 
 	/* pairs with sock_hash_seq_stop */
 	rcu_read_lock();
-	return sock_hash_seq_find_next(info, NULL);
+	if (info->has_next_key) {
+		hash = sock_hash_bucket_hash(info->next_key, key_size);
+		bucket = sock_hash_select_bucket(info->htab, hash);
+		elem = sock_hash_lookup_elem_raw(&bucket->head, hash,
+						 info->next_key, key_size);
+	}
+	/* If next_key is gone, start its bucket again */
+	return elem ?: sock_hash_seq_find_next(info, NULL);
 }
 
 static void *sock_hash_seq_next(struct seq_file *seq, void *v, loff_t *pos)
@@ -1409,7 +1421,13 @@ static int sock_hash_seq_show(struct seq_file *seq, void *v)
 static void sock_hash_seq_stop(struct seq_file *seq, void *v)
 	__releases(rcu)
 {
-	if (!v)
+	struct sock_hash_seq_info *info = seq->private;
+	struct bpf_shtab_elem *elem = v;
+
+	info->has_next_key = elem;
+	if (elem)
+		memcpy(info->next_key, elem->key, info->map->key_size);
+	else
 		(void)sock_hash_seq_show(seq, NULL);
 
 	/* pairs with sock_hash_seq_start */
-- 
2.53.0

