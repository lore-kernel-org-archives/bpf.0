Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064720;
	b=iaBfbz1DQtFlDiyLN+HsIJWp1YWgPLNJrrQGMMbl/ohBj9seVJPAat64EqXH2GGGt1Pd
	 oI2Ut4j7GpVhAqwq9WNYkz8Y4h7l5ysi49DgwrFboEvfCUsZcXD7OPFkpD+4ZmT+I3EZ5
	 t4Sx+tRKcoNzGds3KIywRZprrkWpk0UdBlAGXfocbsAW78GgHBN7fO0EynFCteleuGDV2
	 /ESRu15RCS91F52SMtbjkogS93kza6nK97Z9aTHRM7Mr0aY5aHskuCYpwxndIt0K6owPs
	 +HER6TB8640Nq4My7WFr8hzCQMhfgjdAfo0UIMHhvpMMUMkW4mhaUDSnTSeQVCUcx0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064720;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Assisted-by:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=Q1D20xra9a+iwQDH9G7OCPOhMKWduykXKwJXuuW2ihE=;
	b=vpIW5zT9ysT/55FmVtpsp/S5MzA708Nz6K/ZWQwi0LMpfKNO6y/uJLokBBiqteNVe3RA
	 QU8DDfe6imbTT0GnPaevit0Kyn1a+qDu8hQGdtXnf/2quPaoP4R+i2fMqq9i0BlcvTc37
	 +0/D5jnaGTOQ8wE8CuaPQfCF8xdaaZfiHUyz0UsO/fiTa79IAc2bAFAsPjvGfOtzk5kGP
	 SEyNNWVy2aBhSgVCfmDnB2qUkQOUZe/gglziFHrkTZCR+CAHkIuTR704s0HdH+hq/aGjb
	 GssQxhE85PE9Jcgrq/PTTXp+pbk+lWavvT67f1G2PEw8FXpezmKa0Ls9CxdZ2hEaPBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=GDIhBl4l;
	arc=none smtp.remote-ip=198.177.127.220
Received: from out-utut-a220.jellyfish.systems (out-utut-a220.jellyfish.systems [198.177.127.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE922606A327
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 08:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE922606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=GDIhBl4l
Received: from fedora (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmfwY0Ftnz2x9B;
	Sat, 12 Dec 2026 08:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797064706;
	bh=Q1D20xra9a+iwQDH9G7OCPOhMKWduykXKwJXuuW2ihE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GDIhBl4lfOLit/31u5hxMtMZchZRXVsrr1qTpZ+CJMD+n+DybnaZvfDwywDyu2cco
	 l6XttOcTRr4Wdu+pMaeYlhJ3j53ipXAJuDxtQWXLZ1k61kdfiUudicN/riMCJLy+C5
	 QX73LYuDIaqrN88T5gF64sPhgAH/Hx1GiVdpf1RCAygiIkSZRIKVZ+bxDB6DG+Psom
	 N+JTg/ZtPVdik4duFl0PfiZtwW0yJ9tuKNBpupNgKHYzRWcrjCD3XJtVFC1SU3l2Pd
	 DBsLnYmHCg844ViYEHcZdTS0YWrEWOYFTnMV/kNTJCBf5pXOuuK9fFD+FxM+xOTM5F
	 ur5KfklwmhgJQ==
From: Tianyi Chen <hi@tychen.cc>
To: bpf@vger.kernel.org
Cc: Tianyi Chen <hi@tychen.cc>,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	yatsenko@meta.com
Subject: [PATCH bpf v3 1/2] bpf: Report lost RHASH batch traversal keys as EAGAIN
Date: Sat, 12 Dec 2026 17:38:05 +0900
Message-ID: <12bc6f4d5bd7886483e005c5629a47fc19c15878.1797064657.git.hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797064657.git.hi@tychen.cc>
References: <cover.1797064657.git.hi@tychen.cc>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Assisted-by: LLM
Content-Transfer-Encoding: 8bit
X-Envelope-From: hi@tychen.cc

If a key is deleted after a batch copies it, rhashtable_next_key()
returns ERR_PTR(-ENOENT). The batch code treats the missing next cursor
as end-of-iteration and returns -ENOENT with a partial batch, so callers
can silently stop before reading keys that are still present.

Translate a lost traversal key to -EAGAIN, as for a missing input cursor,
and preserve other iterator errors. Still copy the collected entries and
update the count, including for lookup-and-delete batches.

An LLM assisted with patch preparation and testing.

Fixes: 818e00848227 ("bpf: Implement iteration ops for resizable hashtab")
Link: https://github.com/kernel-patches/bpf/pull/14700#issuecomment-6641291019
Acked-by: Mykyta Yatsenko <yatsenko@meta.com>
Signed-off-by: Tianyi Chen <hi@tychen.cc>
---
 kernel/bpf/hashtab.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 6e2115477cb9..346a2afb4ad3 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -3556,14 +3556,15 @@ static int __rhtab_map_lookup_and_delete_batch(struct bpf_map *map,
 
 	rcu_read_unlock();
 
-	if (total == 0) {
+	if (IS_ERR(elem)) {
+		ret = PTR_ERR(elem);
+		if (ret == -ENOENT)
+			ret = -EAGAIN;
+	} else if (!has_next_cursor) {
 		ret = -ENOENT;
-		goto free;
 	}
-
-	/* No more elements after this batch. */
-	if (!has_next_cursor)
-		ret = -ENOENT;
+	if (!total)
+		goto free;
 
 	if (copy_to_user(ukeys, keys, (size_t)total * key_size) ||
 	    copy_to_user(uvalues, values, (size_t)total * value_size) ||
-- 
2.56.1

