Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880036;
	b=B/UpllSvA84YSRkogxrqvyyLSmfCXEADghrd95Nmc92evjITTl5KM5kRuNwRvQp4eNKX
	 h+eIACu2MlhT5/nEAcf8gU5ERCphJxdVx5y6asq9BZZidnVj5mAE2FZZvVDvLfJJfR+N9
	 736zebVtJCMm7AGjNuOlH/0MoRhmy3zf46tt6hQGPs2lHzGDmh6w2WG71ESNkyVxDRTsV
	 G+hPC89RYucitutgr7MNnIHmFy8XHUiS9B5UsV2Lijx5suJyPUwP5+MjadjEuDPU2kd0+
	 1yRI7CbEBX8TSE0O0g/18ac7nBaCHLYcuIHNu+6JndR6bm8JQ+9FqczUkKBbT2H+GKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qBC/keh/0UzRrlGUpnkxNN6Bn3LrgeER+gUFIkRvkzI=;
	b=s1URkZ7FBnQKqzutdlK93hvlo4k1m8DpnOYbjgRz6xKBrpzy/wxjvgl3Ax9HLbzyCMMh
	 wVYIlHlGeFVwXMy3XgafRXBze5RFiWwDZXol6NARgAMlRwDAM1eKJLOpH/2TbK8hL3iUC
	 70EBWezuEDsy6lPJwIqRSmbeNvh2nFx8E6On3keXFv8X3gnVejNlXI+CEklzu63Z21yLW
	 3mf/DFMMPbZvtzjGV+wfTqQfEAIzxIHbSJhuq4s3tvcyydGdnGsdRV3zsroLTTB415ePg
	 7rp+x3rX4+9SlU16Ua34Zk1AZQW1yi66xAi+jmEMZ8LQybw4BWEwmHFbjrXhWsh2B9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGAN42ZU;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0276606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0276606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGAN42ZU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1160743f8f.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 21:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880034; x=1797484834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qBC/keh/0UzRrlGUpnkxNN6Bn3LrgeER+gUFIkRvkzI=;
        b=qGAN42ZUkq0/8uGabYYk/gzBO1sNh2sn690QJO3cJFvOy68UYovsw9Gm3dHm+fSuJC
         s9nATMOJqu/B8Z0UJ8+Sg7KiVuUWgHilGtcKhjpMPEgXmDjbnPRBzojI66BsuVvRVZhs
         pUJI+6I+0vmnKgiys6UwF7jeUZary1GycoTdFgO6zhiG+T3mtFvOt41aKqJmiNOYoVgv
         p5HQ9sWxGNkxhbLt66H9RlawdNHzeQpl8BMJvM1zmjj8FsorDWvot/Ce2x9CD8C1xbjm
         8wjipJc8ar9m8cCvOWzoPuMFhiVqDpKCgbKsZg2rGEiayfWLmIddjblZ86HflBx1Egs+
         sfgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880034; x=1797484834;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBC/keh/0UzRrlGUpnkxNN6Bn3LrgeER+gUFIkRvkzI=;
        b=tZ7ina3Ddf2E+scG6V7cz8FzKT8oKgzkYx6G7K2+vor18mz713RGVSEqK/cokZNv68
         vqtAE3SltDZJes2Jw9kKCpw6JD8dgO3YTqIMJo6T+csJ66avJBNUtuByk/JcUE5igJcB
         2UCXl8/V6aoMlHEyxWkNjCVoHPmniA8OE1RaaTIhmoU5UXUPzMHuCxYtya6PKBJ+/9tw
         Rr+mcGbmZagGa3PNbJbpqEyMz2L7nsX2DoBv/U60p+iwhmgBLgLd6MO0s60LXujBKy34
         f/vWnOoiZCqM5A5cLj7kRApWrAU+Xbviikli2FYuTq5AYDZXa78EsFWdNCSlnj8xSESA
         odgg==
X-Gm-Message-State: AB4q+uGtd70l6DQwMmgF0uw6gyu07dHCJZA7VYAe3gLs2YPHPFM8NGTM
	XshVhJ3L/Ml59wZLD9oo3WKBom7E3WY621mv7GgOCkVUgCfvFg1DVeBcEcaNKuwoUvyIwePh
X-Gm-Gg: AZFdTZdBvH8wW1G3GNfpirWvsQNP/XjBUUr6rK1OWc3YEiqPcG2IttZg4krhr4ReKNi
	P+W2EUCL2v0N69l2feqy76a1GE3Qw/3dJq5W9StUFExdRouLB5o7DntXFr+S9ek7lf9s63h/h+L
	dKJL7isz4ACwcDjcRNNAGtl+PZ5smDYin8ThahhtAYUnqUiWSCg2Z8Xsg9RgvyvtHU3fFvbESBL
	/VQw0PFgyg36RV1psFg4sRQe6M74w6lAUUwkvZX8l61KuNlENgMIjP+KcZjSY4dRvOSpA5h1jhd
	rJ2IxuII8Q/kDEMiJoMD1MBiDdatgQY5gQ2XfRJXOTulS+NshDYkcybE3NiiHk0+iIbZjo5qyNG
	G4t8JMz6+poFmV3SDJzDuGAzYx+NlsC14yN5dMZZ11eoDjYGd4yqC2XCsWuCDHvX0v7hk2+5Epm
	mvVJTQ3fy7pyHsZZYQwlJmevU+w0PeQ/Jc5TcoSpWpjipB3eUsVNTMVI46p1ZuRzAyfZM6q/8GC
	1T5cvX/gOcHICtUFnkD1v8NyFu+MTlf//ixXscVbmt/GK4lVl4Z71/81PUahKLPykxQukmApNHv
	TzfyQCvxNhgbAy5pS+DBYnvtD1gG71z/LCMCT0cdQuy2cNQJrGrOcHy51orL1X3nlVgQ
X-Received: by 2002:a05:6000:1847:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4e0496ea9b4mr8477990f8f.27.1796880034240;
        Wed, 09 Dec 2026 21:20:34 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm10562283f8f.56.2026.12.09.21.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:33 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 3/4] libbpf: Reject BTF with reference loops
Date: Thu, 10 Dec 2026 08:20:14 +0300
Message-ID: <20261210052021.119122-4-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210052021.119122-1-mehmetozkal12@gmail.com>
References: <20261210052021.119122-1-mehmetozkal12@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A pointer, modifier, typedef, array or tag refers to another type, and a
chain of such references has to end in a different kind or in void.
btf_sanity_check() does not check this, so BTF in which such a chain
comes back to itself, for example a PTR whose type is its own ID, is
accepted by btf__parse(). Code that follows these chains recursively
then never stops: "bpftool btf dump file X format c" on such a file
overflows the stack in btf_dump_order_type(), and in bpftool's own
btf_type_sort_name() when the output is sorted.

Walk the reference chains once after the per-type checks, marking each
type as on the current chain or done, and reject the BTF when a chain
reaches a type that is still on it. Each type is visited a bounded
number of times, so the check is linear in the number of types. Types
of the base BTF are not walked again for split BTF: they cannot refer
to split types.

Tested with the vmlinux BTF and all 97 module BTFs of the test machine,
which still load and dump.

The fix was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author.

Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/lib/bpf/btf.c | 70 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index 189d0496d..25438adf0 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -820,6 +820,74 @@ static int btf_validate_type(const struct btf *btf, const struct btf_type *t, __
  * kernel's validation and validates only properties of BTF that libbpf relies
  * on to be correct (e.g., valid type IDs, valid string offsets, etc)
  */
+/* type that t refers to through a pointer, modifier, typedef, array or tag */
+static bool btf_ref_next(const struct btf_type *t, __u32 *next)
+{
+	switch (btf_kind(t)) {
+	case BTF_KIND_PTR:
+	case BTF_KIND_TYPEDEF:
+	case BTF_KIND_VOLATILE:
+	case BTF_KIND_CONST:
+	case BTF_KIND_RESTRICT:
+	case BTF_KIND_TYPE_TAG:
+	case BTF_KIND_DECL_TAG:
+		*next = t->type;
+		return true;
+	case BTF_KIND_ARRAY:
+		*next = btf_array(t)->type;
+		return true;
+	default:
+		return false;
+	}
+}
+
+/*
+ * A chain of such references has to end in another kind (or void). If it
+ * comes back to itself, e.g. a PTR that points to itself, code that
+ * follows the chain recursively (btf_dump, bpftool) never stops.
+ */
+static int btf_check_ref_loops(const struct btf *btf)
+{
+	__u32 i, id, next, start = btf->start_id, n = btf__type_cnt(btf);
+	__u8 *state; /* 0: not seen, 1: on the chain being walked, 2: done */
+	bool loop;
+	int err = 0;
+
+	if (n == start)
+		return 0;
+	state = calloc(n - start, 1);
+	if (!state)
+		return -ENOMEM;
+
+	for (i = start; i < n; i++) {
+		loop = false;
+		for (id = i; id >= start; id = next) {
+			if (state[id - start] == 2)
+				break;
+			if (state[id - start] == 1) {
+				loop = true;
+				break;
+			}
+			state[id - start] = 1;
+			if (!btf_ref_next(btf_type_by_id(btf, id), &next))
+				break;
+		}
+		if (loop) {
+			pr_warn("btf: type [%u]: reference loop\n", id);
+			err = -EINVAL;
+			break;
+		}
+		for (id = i; id >= start && state[id - start] == 1; id = next) {
+			state[id - start] = 2;
+			if (!btf_ref_next(btf_type_by_id(btf, id), &next))
+				break;
+		}
+	}
+
+	free(state);
+	return err;
+}
+
 static int btf_sanity_check(const struct btf *btf)
 {
 	const struct btf_type *t;
@@ -832,7 +900,7 @@ static int btf_sanity_check(const struct btf *btf)
 		if (err)
 			return err;
 	}
-	return 0;
+	return btf_check_ref_loops(btf);
 }
 
 __u32 btf__type_cnt(const struct btf *btf)
-- 
2.43.0

