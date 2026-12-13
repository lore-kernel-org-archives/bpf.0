Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201161;
	b=akYkwGw/N6aemaD7nmdIhoUIzp2VygbHxPNnZYUxnU0YVxXs8QupV9ONR29dxmtzzM7p
	 rBr0+xfwCaq8AGa++k2VOJqgVbwlUAT6A2UtNj1miJML+y92YBEvR8nwFOw+W/gOD61Xo
	 MOKi7b2c1R05t8p2woY9DtoHfW5yDoIx1fKDDSl6H8PrbmB2N5XMhM5QA661e2WIQSlZU
	 xS3142WVcT8Ifxdzd4aObBF1J4+2rvgxLIXyKLwMdnaTrqf1w64xnxGdiKdxmyccJvAkz
	 zczmnQnU5N2r0QrSDSLaw95B9Cv6egT+KEMP0YOk9Rz5LezszJ55mBjPXrliEdnApCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tv2HzNkAZ8XoXY04hQcMWlzIwZ/iue7Y3pbMHjpGbLs=;
	b=lLb22T8lh2dJVnY57VONKMAKvq4nwYKR7WRVlSvsACDhHtv5rXzS5qA9Hau8irpnAYLH
	 ctFOn6Dk7UAbYo9E+m3sYJ7XSd2Q2Vv5JTsz7XX9YevI6SFXM1XLM9qHUBFPLbU63pfkv
	 Rt4gJOMp45l3XRSU5maQakvHqFyaaN7b9YdS7OuHVlbavWZQK0GTZAZO0zgrUPXDbBDKi
	 1FPX/pWZk8EH0rccP1tLAW+dEYWUyH+nMn+SLfgeuRPoG7LtJfjnJbmsGst0+qQvArDf+
	 MEkFFYB1PiruOUaTggM6rCT9rhtoWZOFQzF4moAsfo3NLietzBKuG3CJSzQ1zpAVf8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Baec4y+i;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29B3606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Baec4y+i
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so1235265b3a.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201160; x=1797805960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv2HzNkAZ8XoXY04hQcMWlzIwZ/iue7Y3pbMHjpGbLs=;
        b=Baec4y+iTHojltWNBT+6CQHBu0X/o8r8LlOM1mPpg4at15SFdnvWtroXZr2lyZqJ5a
         u0W2JCd/sQZXnsjbaDhsdZH8VUtteKlrJKKCoScjusafhY4AKL1IL92+38KGTugKH5Co
         CTp3TBZaIduBLaak20OJFZxThnpvULLXcDpQFpFD4JrTvPnvfT1kgpjUs/IMZmafv25f
         6e9OhTDSviay1r/bBcnvzMxXul+YjKTI5z1RRRHG7ZPvILccfoViLfojjs8m/thr01we
         nYH4XAkLuRDT+mhK0c9oPWzCQxLDd2mtApCy0DVlGuJiUA4IcCjO39JLhMBriOAaJfqB
         3djg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201160; x=1797805960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tv2HzNkAZ8XoXY04hQcMWlzIwZ/iue7Y3pbMHjpGbLs=;
        b=GMjjY51ISaNUlZStUu3/bctdsMxUkDrtmpFakyWQABPtxn4NB8DJfXvkdN7nzHJKFx
         DYO831TFRkKixnQer0Q2OnY/x6UVz/D0EvkQQRzX6KQndf3xEafGT/puEUVVebI6BEfz
         foeM/l5R3x/BCvy5CZ8jFDeqSR03bt5s/S9nFlxdEv5DK5X3KmURZ+7XHl0neHoRpw+O
         2nlmXijoh71uW5HmOHWpxI1ea3bzY9kifLvbsPG+cn/n0AZmcg0tc/lrQqLMW+aY3NtF
         yd8rMgspOfQCwastitxYzHGEH4EZXcBM48UHEMEKz0b96UkgXBdlWkP79a0e/FVcPdET
         KkrA==
X-Gm-Message-State: AB4q+uFAu5YUCL3iJWprm4itYl74G57S8ds9JNNZUoiS6CWcFt1UWAI2
	cyExzbL9qNmBJcRBmx11Al1PWtm0TnUwQqM7je0tZ7kGINjMpBaCOZrObENH/A==
X-Gm-Gg: AZFdTZf+JSPV68QrBZ2ucsvCxYPXg8OrUkWzomYEQxOnNt6CfHiSfFpcqiHMhevY9OC
	2LQ+sTnJ+88zH9XbjVHONpGKDQAbXPlPXQwvlje4ISKdkj8rkOInoJFKQzoVSyw85v0pVM8pkRl
	wYWnCgBuFwhSScp2C5Zeb2OVYMmzHm19a0v46ulu8VUGO7iRs8QuBASAnekPi9BSmj1W9RCJRtw
	ujCfcIxz38nItZN30k+p8/fewWolxhXGqOHBil6juHTGJL0ktJWbEXwf+7lkmUz/Evs4cLgCmSs
	PgpnqBTpr6W50Mqd0NbSravmLXJAtwNt00EfsBuemZSoQuPM3YjjFGLJr5Xf+xfUSIUV7Kj7aAj
	uqQ10JfACwOlEylaHQG4YL5jEFgHNSLAbxAoDvdSOGduFlEER77wYABXLcOMlSiZb820y2vHRgO
	aGmVqBR4IIAqNU+ZwT70nZYVosMlhXbwnNxa9t7u2ZYNAakFVw4Ir24Ity9/qxgQcVK2Voe2zBy
	vrAQLDQfqKEj+KbPFmZYqI0xWtOcnjSTXKNgAg4uGfV/JSHHLctzXbJqADVQ68i3FxppYVHQnv0
	W4jVXQIwStX0aUSpMvIpCKjbDaET+vv8IjF0VjM9zDKMqac/IJW/vaGCgAfrpxFzd8v26DyOeF5
	X8BWvFVS2DLuBP858f8LAUqZIIkjOBW1cE8s029jAoYrvE5Cdv2TLWKuaw93O6ELkspK69UCbAa
	0=
X-Received: by 2002:a05:6a00:4092:b0:8e2:4cfb:d156 with SMTP id d2e1a72fcca58-8e9ea6cd7admr3123853b3a.31.1797201160136;
        Sun, 13 Dec 2026 14:32:40 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea457481d8sm1890268b3a.52.2026.12.13.14.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:32:39 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 11/22] resolve_btfids: Do not tag functions that return size_t
Date: Sun, 13 Dec 2026 22:31:15 +0000
Message-ID: <20261213223126.3689016-12-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

A function returns an errno in an ssize_t, not in a size_t. zstd returns
its own error codes in a size_t, and the scan mistakes them for errnos.
For example, the tag of ZSTD_CCtx_setParameter() has -60 and -40:

  skip ZSTD_CCtx_setParameter()
    -> btrfs runs an error path that has a bug
    -> zstd_compress_bio() oopses

Do not tag a function that returns size_t. This prevents the skip. It does
not fix the btrfs bug.

This removes 90 of 17277 tags on x86-64 with clang, all in zstd.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/fmodret.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/bpf/resolve_btfids/fmodret.c b/tools/bpf/resolve_btfids/fmodret.c
index 5220ba944690..9222c7feb2b4 100644
--- a/tools/bpf/resolve_btfids/fmodret.c
+++ b/tools/bpf/resolve_btfids/fmodret.c
@@ -44,6 +44,14 @@ static __u32 return_size(const struct btf *btf, const struct btf_type *func)
 	return btf_is_int(t) || btf_is_any_enum(t) ? t->size : 0;
 }
 
+/* An errno comes in an ssize_t. A size_t has a size, or a code of its own as in zstd */
+static bool returns_size_t(const struct btf *btf, const struct btf_type *func)
+{
+	const struct btf_type *t = btf__type_by_id(btf, btf__type_by_id(btf, func->type)->type);
+
+	return !strcmp(btf__name_by_offset(btf, t->name_off), "size_t");
+}
+
 /* As btf_distill_func_proto(): at most 12 parameters of at most 16 bytes, and no "..." */
 static bool fits_trampoline(const struct btf *btf, const struct btf_type *func)
 {
@@ -387,7 +395,7 @@ int fmodret_tag(Elf *elf, struct btf *btf, const char *deny_path, int verbose)
 		/* Skip functions which take or return BPF objects */
 		if (has_bpf_types(btf, t))
 			continue;
-		if (is_seq_op(btf, t))
+		if (is_seq_op(btf, t) || returns_size_t(btf, t))
 			continue;
 		/* Skip kfuncs and helpers which escaped the previous check */
 		if (bpf_funcs[id])
-- 
2.55.0

