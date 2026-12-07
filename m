Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659837;
	b=HMGh5E6aCNO0qJqX2sdpYNMD+nUYVnw8NwKZ5YsFsN0goTASKz306s2aBsyMzx/7dbEa
	 vRRs6RFhOqrcwTghLVWcpfLqrIohu3wqykeNhWwcQQcLGG1dRT2pgfr+xAZAfcvbKMEcc
	 hu1Xxhwwoj78FXn5PJRt6VBaEkZuNKEgSNima9bYcb0VQ6Au4q1MeWuSg/6DM2r0Yd7TL
	 1d439RJ8cvGk25D9KlZj+i3u65dJ2gSEMJVRcvNhWw9FtZf58kunIUCB6ElcAeWsGlg8b
	 /gTd37yYcdWoqNwUhwFfq1rsC2GH6P9oLwPeSCftIPdW/4/gnZIww7oom19VpBWCDag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KT30R1cM8xUdxrqDikVv8w+qwTHjJVC57uwZOfBJN9Q=;
	b=3eOddNGJBHniPl2dwNG+50tlUW+TgxkDT0kDbucbq/JA4H9D8jOEOcTeyiBnCV3EBM08
	 vQ4ME2ifhq4NGNVJ4z+1FtZ/dZJ+wC7j1F5n5tBPeeSvRmUUdmKG7Fx4WmUOhciXB4JsN
	 wQqNdqPvgL4G7jwN716rDPQ9zh1KQUVkweHV7ft62ULnePjHbQZ0Uu3hC7MtBE/KIvKML
	 w0k6Z4GfvT+x5OXyDoAD9rqZx7hKV2dQ1Kejn2NpDK3fWhFXW5VT68QHe5eQKWIn7hlwk
	 T5JTNQgv+T4AmOEuGZB9O4LjPquobiAfUB1liIttlE9wV+3jj0rY1JpMDC7GaXvlTXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RroMEyJo;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F898606A326
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 16:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F898606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RroMEyJo
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492690dd5daso2573752f8f.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 08:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659835; x=1797264635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KT30R1cM8xUdxrqDikVv8w+qwTHjJVC57uwZOfBJN9Q=;
        b=RroMEyJo7GlaJotofmxDpyzXGMkS3+BJ2g8Asuk8/begUIV1M6xNal0NaMSUN7mMpg
         9JUSvxzqvv+XrbVAu6s8y1ctdt/Qgsbtq7WiRPomvty63W94ykAFmWkGBpOjvNy7ZIkk
         +Sb5rSUh+itcnvspgslK3IF+HluLvmFEzRChyJAP0V1/8GgA8+pThTh/x6u6mMkf0T7n
         J5ZChhiRMOnzvjP5fN9bz6YK6zXbZIyIE8FzMzNdv/v6iRINcp6sWWI3mjaXsV/WFCP2
         UDIyEgzbg+B7UwXnqVabl+/AerP+BORyN2gqlsAkuZWplOwP5/QjiwqH3sNbAs+mfzFb
         whow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659835; x=1797264635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KT30R1cM8xUdxrqDikVv8w+qwTHjJVC57uwZOfBJN9Q=;
        b=ixm7xy12qjpka23fFECLU7r6uXqB3kyac9uH6rMTHemzjnEdCoIm581BK2jZM5y3vx
         XBUTBBwJrO/hnW+SUP9uY2E3KBvZYUZN/x8fDeeVlNElwsEeZwbowULdPTdgTjFFZtsG
         iLgMYQqoVDL2MahW1ayHd+w2znYYrgxB5f7xUqODZ4JOjmG5KkFh0UfR8UIpIB+cG84M
         yAhLEws+HdLQEpqYDoLXRWY5vhYLExp4AKEQ2m5sHnkgS5gJQfRd6gq11ilD0ECdKNAN
         H8i+Vkk7zq44oYQvVF2WMMSNmXE36St7O2CN9dhoIy7WBuBAia5EYDZpUfxTm09ME+v1
         l1Ag==
X-Gm-Message-State: AB4q+uH+LPb+QejNKyL/UEZNfOHlcj8hE4S1Mn4c8z2gGfbV/I/s/qva
	Rp2L2zmzJN/lZUsfyGkDyDpuKT+0AE0sAxf/0o3z1FogxTlLeahH2dS95pyEvs/q
X-Gm-Gg: AZFdTZd30zulk6GuRHd5o8t7El/xrw0Yd1ng1w2pI9nUhag2wbQDvvVSysQns9WFOmA
	fqlQ39lXTxuCq1JjTqo9H/YdQgf/dAepbTlhNVa+pTknliR0rY3IdjNr0QEp+CoSduy64OilYUI
	bYOInH9hH/a8nUjeOsrIdnC1YUls9nd1nIfZz2N9sSzvK9ArHNQGGlvMiXiHVviZ2Vy5VXb+GR2
	CgVfXTO+sI7PQE18YxWVR23zr3/fqKl7f40l7YJWmKPHiIUROqCU0XFaFsdh/ndqIlmfyJpPE0U
	kgqW+N0X1njtdDVMXzy/FG66RJDWI+ntISe52ve+imG6DmOYg02c3gV+f8e0wzOEJOI7WNxixmV
	4O6/SIoVcBhbJXESxMt9Dlfl/LfI7Vgb5x8pHvGy7rhCcmZQZ1MGrFqBtRVVOzqP7hZPDdOccXv
	zYFtVWXvXcllxG0/0OI7+WOuxbcqwoZkCXOeEJQSyuKc3g1uvm8243qSBx8kALTfbPOYuIQaug8
	2IfYTWtw7/MBUpRMQvPRaPYx2Q3Aeer7FcfalagwWRVjVUZkyGOye8OmIc6w9RKoH5ukHaDMKPu
	tFn/DKiubNmQw790w6EGCoQ2G0ktzyAlvQIj/AIhTN+2rBX9fcGtsE2CNLGnnLM9u9nPAw==
X-Received: by 2002:a05:6000:4207:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4d1e291e169mr21376117f8f.1.1796659835263;
        Mon, 07 Dec 2026 08:10:35 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm25427835f8f.52.2026.12.07.08.10.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:10:34 -0800 (PST)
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
Subject: [PATCH v3 bpf-next 3/5] libbpf: Look up the functions of a module first
Date: Mon,  7 Dec 2026 16:22:21 +0000
Message-ID: <20261207162225.83915-4-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207162225.83915-1-a.s.protopopov@gmail.com>
References: <20261207162225.83915-1-a.s.protopopov@gmail.com>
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
vmlinux one, which is then the type of the module function.

Fixes: 8f8a024272f3 ("libbpf: support "module: Function" syntax for tracing programs")
Fixes: f2aa370dfe57 ("libbpf: Add support to create tracing multi link")
Acked-by: Jiri Olsa <jolsa@kernel.org>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/lib/bpf/libbpf.c | 75 ++++++++++++++++++++++++++++--------------
 1 file changed, 51 insertions(+), 24 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 4fc5cbdd5a5b..0384057b54dc 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -11899,7 +11899,14 @@ static int find_btf_by_prefix_kind(const struct btf *btf, const char *prefix,
 	 */
 	if (ret < 0 || ret >= sizeof(btf_type_name))
 		return -ENAMETOOLONG;
-	return btf__find_by_name_kind(btf, btf_type_name, kind);
+	/*
+	 * A function of a module first, then the one of vmlinux, which the
+	 * dedup of BTF merges a module function of the same prototype into
+	 */
+	ret = btf__find_by_name_kind_own(btf, btf_type_name, kind);
+	if (ret > 0 || !btf__base_btf(btf))
+		return ret;
+	return btf__find_by_name_kind(btf__base_btf(btf), btf_type_name, kind);
 }
 
 static inline int find_attach_btf_id(struct btf *btf, const char *name,
@@ -13917,40 +13924,60 @@ bool btf_type_is_traceable_func(const struct btf *btf, const struct btf_type *t)
 	return true;
 }
 
+static int add_func_id_by_glob(const struct btf *btf, __u32 type_id, const char *pattern,
+			       bool skip_own, __u32 **ids, size_t *cap, size_t *cnt)
+{
+	const struct btf_type *t = btf__type_by_id(btf, type_id);
+	const char *name;
+
+	if (btf_kind(t) != BTF_KIND_FUNC)
+		return 0;
+	name = btf__name_by_offset(btf, t->name_off);
+	if (!name || !glob_match(name, pattern))
+		return 0;
+	if (!btf_type_is_traceable_func(btf, t))
+		return 0;
+	if (skip_own && btf__find_by_name_kind_own(btf, name, BTF_KIND_FUNC) > 0)
+		return 0;
+
+	if (libbpf_ensure_mem((void **) ids, cap, sizeof(**ids), *cnt + 1))
+		return -ENOMEM;
+	(*ids)[(*cnt)++] = type_id;
+	return 0;
+}
+
 static int
 collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 **ids)
 {
-	__u32 type_id, nr_types = btf__type_cnt(btf);
+	const struct btf *base_btf = btf__base_btf(btf);
+	__u32 type_id, start_id, nr_types = btf__type_cnt(btf);
 	size_t cap = 0, cnt = 0;
+	int err;
 
 	if (!pattern)
 		return -EINVAL;
 
-	for (type_id = 1; type_id < nr_types; type_id++) {
-		const struct btf_type *t = btf__type_by_id(btf, type_id);
-		const char *name;
-		int err;
-
-		if (btf_kind(t) != BTF_KIND_FUNC)
-			continue;
-		name = btf__name_by_offset(btf, t->name_off);
-		if (!name)
-			continue;
-
-		if (!glob_match(name, pattern))
-			continue;
-		if (!btf_type_is_traceable_func(btf, t))
-			continue;
-
-		err = libbpf_ensure_mem((void **) ids, &cap, sizeof(**ids), cnt + 1);
-		if (err) {
-			free(*ids);
-			return -ENOMEM;
-		}
-		(*ids)[cnt++] = type_id;
+	/*
+	 * The functions of a module first, then the ones of vmlinux, which the
+	 * dedup of BTF merges module functions of the same prototype into
+	 */
+	start_id = base_btf ? btf__type_cnt(base_btf) : 1;
+	for (type_id = start_id; type_id < nr_types; type_id++) {
+		err = add_func_id_by_glob(btf, type_id, pattern, false, ids, &cap, &cnt);
+		if (err)
+			goto err_out;
+	}
+	for (type_id = 1; type_id < start_id; type_id++) {
+		err = add_func_id_by_glob(btf, type_id, pattern, true, ids, &cap, &cnt);
+		if (err)
+			goto err_out;
 	}
 
 	return cnt;
+
+err_out:
+	free(*ids);
+	return err;
 }
 
 static int collect_func_ids_by_glob(const struct bpf_program *prog, const char *pattern, __u32 **ids)
-- 
2.43.0

