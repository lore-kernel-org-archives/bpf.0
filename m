Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426292;
	b=DTNcseUetGHXR/T+7LOTuR5VnUGIYS+YgUP1JWsL0DkOtJSQ5lT57Ucj1Ix85dKT01BV
	 mYBhemV7Y7/DJK0V5wS2aNKIat5TBvhEbKMelXXoLmjtufc1uwrUc0dqjvU6rWxDnN4Ko
	 C9+Ara3l4hKTjC0uCWjSYtSLOJZ3O2TyOkCJQlBfo5V/ZSzeFwGaxA1QrdrsscEDADh2/
	 MpPvZAuiJgvKzbsxh1H36JBlk4/ocAM5igVPIBRnyixhRyCT7JeQ3dskcKiPPck2EC6eC
	 yftNnO7Ye0N74vfzBuHeuNvtmXzmnrq/Fc+s5mD1xgJbc+bOsepzu2BYezRRdG7+Ocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nAVcXBchRpr2Bkvix2dDt1m10DmuBj2fo06zGynFBZw=;
	b=dLD2h3hzBMSHYMm2PkRw/xTFFfIhwizgFV3wG9AbX4QeCf4hyjx3sGAhTOyJODZ3qHAu
	 SUvnNxwAFSp5RMbM70J/n7t+iSXir7tYc8q9WEwA0CXfzOtQhdM0pK1/7/gU69ncCFBQc
	 LtXLm4UysdMqtghQuI1F43XGI+KzBOKQjEQeP3FjsPlcAsGBBUhzWdGYUo9EcdRVpwYyl
	 U/72dnBIzLBP8rFPgqlPk95W3ZlE3Jujx7AeCO5Uqh6Guae5VADKN68gAk9f/zQ90xM/G
	 7cmcTSISPucxmrUF8sFTotUl2MoPUIiSlwCKcj5XwVdHIe/yOU9av1bk2BU7gE2yBdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVz8JpHg;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A19B606A32E
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 13:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A19B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVz8JpHg
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d28f75d62so281459966b.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797426291; x=1798031091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nAVcXBchRpr2Bkvix2dDt1m10DmuBj2fo06zGynFBZw=;
        b=SVz8JpHg7cs7MhR8jZO31A5Mw0GnBCA7D91N0MKJEnzSFa1wg0kJtXxR1DeCTai2Sp
         vMmyJPfxDHLF4N2m/lMPAxAgRsZRMwXKUVNBTXTpjMg2ABzFRbW+h8KwqSl9dyMyjNH+
         lLSchVrv6cJUG5li0WS633fsTBi7isTGXlKLFSYQftUlNA3CIuNTwk1IlKz3AxDbcO5A
         KwIforZO4o71mNDgzktCWUeNyWf8ixkpagueW4znisp8NMwnMY1ccnot0STTtvX/j1ev
         hzHFLVem5IMvvyWXoLmmNS9e2geos2uGo+ZhXQpe+F0WllS0eAu/9lVY/C28jndMip1B
         Afyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426291; x=1798031091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nAVcXBchRpr2Bkvix2dDt1m10DmuBj2fo06zGynFBZw=;
        b=QLG3yR+AN7/rRK63NcS/JtxEKCXqliw5WVhkC+y+JMX9R8XSTzIALd+mfMEwQedikq
         PSIj14+hyd6q7+wK40lUQ+HWSo30JKPgajlFdzBBLGHLxrppAM+iSFXnZMUQF5fj8ScC
         ZQDXXzzk3EmbxBORiXLCzbRIQVgyfp529pc21bwag9dWlJq2J738j8QJNY7jYv6cHhoD
         hioqFlFGh+bBokq84uvkXRoV9oZiNOQg1umnGDsxKm2cNEkw3zf0ASjKzYZ3QVt+xRqY
         s2f73Ttum08Oh6S+RkKMrb4Yox42NnK6th63GvdgRO6hHz9kQEFMT9SKjLcTeISNqbuM
         MAbg==
X-Gm-Message-State: AB4q+uEIlZPCbVSog6/b5c9M0iYsECivwnQVcttynau+z5muXwfm3ZoH
	qs4fQAovrCEPPJKGjHVZFGaK6BkWJopNgjQD97uFdMybM50VN/ZOnh1/Muc5LJEM
X-Gm-Gg: AZFdTZcHhks0f3O4NiyLuw3+evwKERTFIPchULCsnzebhwAU3cmssDNFzhuUAs6Wy5K
	y/uuPyDnu0zWKNIyxqD3eXCpptuMMJCCwL6FVLSqtSf1L2JwkHCg9Kt8+wNeP0TwussgZzTx12s
	gZ9NSmB6eVTS5J4zvHSUzMTve1dFIEaEG4qZD8oWJ/siZwvkswW8kN85H1ZNmGWkv9F/Acmzldf
	4TjRAAP0uR1DRJTwu3vVRM2LOYg0t5usY1t0pDU0RZK51e3QEKGWs5redHBFG5Bl5Wv4IAIfI+7
	eEXtFD9d0j4kZaav5SVN+MnD8jpzX93gyb0q6Zp0Zsb5Fk/NDtfDLDJAf1VbYqgsHWAKVnnIW1r
	LHMQyoaBGIJ0Tw7L3bcL2Ph2nWkUhoCA2nmeObUaXQFlrsTLhVEEd+iGxfHxno6DsSSegAN3cyo
	3WTjyRR9YZ7T9xPaKL8eEPRVRn+ggK1SDs4Ca6l9TOUE2HfbbrtM6lrUlnXEPtHhNXDg1FfdvO1
	AK46ANf5mRuON/GBTAZFO7oipoQ584+MprQz8q7ch4sSe9NOD5IVfIWUXMojUyFxb7ocfixl+8o
	cQqo1IdT44WG1VreTRUIBTo+uggVot6MLeQx3/aN9EuR+HTX3eD7lG6FVC9EMWTO6pzDoU0W2Tq
	M+WsVWzvnLxBk7w==
X-Received: by 2002:a17:907:7290:b0:c55:6b54:d327 with SMTP id a640c23a62f3a-c5675187cc7mr170173866b.24.1797426290609;
        Wed, 16 Dec 2026 05:04:50 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e640sm5590294f8f.16.2026.12.16.05.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:04:50 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Viktor Malik <vmalik@redhat.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next v5 3/5] libbpf: Look up the functions of a module first
Date: Wed, 16 Dec 2026 13:16:38 +0000
Message-ID: <20261216131642.27619-4-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216131642.27619-1-a.s.protopopov@gmail.com>
References: <20261216131642.27619-1-a.s.protopopov@gmail.com>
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

For "mod:func" libbpf looks func up in the BTF of the module, and
that lookup searches the types of vmlinux first. If vmlinux has a
function of that name too, libbpf takes its ID, and the program
attaches to the module function with the vmlinux prototype. The
kernel now takes the function of the module for such an ID, but older
kernels don't. A glob of a tracing multi program for a module walks
the types of vmlinux too, and takes both IDs for such a name. The
kernel now refuses them, as they are one target.

Look up the function of the module first, and take the one of
vmlinux only if the module has no function of that name. The dedup
of BTF merges a module function of the same prototype into the
vmlinux one, which is then the type of the module function. Only
FUNCs are looked up this way. The typedefs of raw tracepoints are
looked up as before, as the kernel finds a tracepoint by name itself.

Fixes: 8f8a024272f3 ("libbpf: support "module: Function" syntax for tracing programs")
Fixes: f2aa370dfe57 ("libbpf: Add support to create tracing multi link")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/lib/bpf/libbpf.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 11768129e5db..84f51ed00fd5 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -11915,7 +11915,16 @@ static int find_btf_by_prefix_kind(const struct btf *btf, const char *prefix,
 	 */
 	if (ret < 0 || ret >= sizeof(btf_type_name))
 		return -ENAMETOOLONG;
-	return btf__find_by_name_kind(btf, btf_type_name, kind);
+	if (kind != BTF_KIND_FUNC || !btf__base_btf(btf))
+		return btf__find_by_name_kind(btf, btf_type_name, kind);
+	/*
+	 * A function of a module first, then the one of vmlinux, which the
+	 * dedup of BTF merges a module function of the same prototype into
+	 */
+	ret = btf__find_by_name_kind_own(btf, btf_type_name, kind);
+	if (ret > 0)
+		return ret;
+	return btf__find_by_name_kind(btf__base_btf(btf), btf_type_name, kind);
 }
 
 static inline int find_attach_btf_id(struct btf *btf, const char *name,
@@ -13936,12 +13945,14 @@ bool btf_type_is_traceable_func(const struct btf *btf, const struct btf_type *t)
 static int
 collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 **ids)
 {
-	__u32 type_id, nr_types = btf__type_cnt(btf);
+	const struct btf *base_btf = btf__base_btf(btf);
+	__u32 type_id, start_id, nr_types = btf__type_cnt(btf);
 	size_t cap = 0, cnt = 0;
 
 	if (!pattern)
 		return -EINVAL;
 
+	start_id = base_btf ? btf__type_cnt(base_btf) : 1;
 	for (type_id = 1; type_id < nr_types; type_id++) {
 		const struct btf_type *t = btf__type_by_id(btf, type_id);
 		const char *name;
@@ -13957,6 +13968,14 @@ collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 *
 			continue;
 		if (!btf_type_is_traceable_func(btf, t))
 			continue;
+		/*
+		 * A FUNC of vmlinux only if the module has no FUNC of its own of
+		 * that name: the dedup merges a module function of the same
+		 * prototype into the vmlinux one
+		 */
+		if (type_id < start_id &&
+		    btf__find_by_name_kind_own(btf, name, BTF_KIND_FUNC) > 0)
+			continue;
 
 		err = libbpf_ensure_mem((void **) ids, &cap, sizeof(**ids), cnt + 1);
 		if (err) {
