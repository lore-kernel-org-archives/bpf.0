Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422048;
	b=y6i/HSquQShg1Itf1/pBGJnX9vjsn1n+77RhfdF1GEU+uIUhjFmGrJggV4Vvcu5iC0BW
	 ybCqmgUaDo/br1gswzPb5m/WV2k+i9A+sPxRAlS7UVhR8J3+SwQN9NNhMKuusCHNje8XM
	 bCnpFSGBONho4Az0EtWZDwCPgqT60Tkm4/dz3yBZ+6AnAmNp/U85h+M7GHuHjW/Xxp8iA
	 FjlycCYzzjjl/mp1+WWf/534DUqT7Cd3aTcRJxtUiIn8BvPBAssM+gmpRxeZzp6S2mYa0
	 +pTr7EfUyORu5c8AD5h9Q3r1tG3KwoE+w5/0MxR0chHz1LeWUp8BRXH3c0x6YhlModQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wnVgevnJ0gmPJ36xxnyG6FeucUwoEqOcGDwXYE7o9Vs=;
	b=uxXNZVWfAJzp0RsaVCldjcOR3rDewhu/eEDgjZiEZN5BKK884XAepQkOhlkXUGUAbqdv
	 VdXfROzjrs0Ovd73pCl2PEJIVL91jR++geXalsD5FoqelJltVVia2mpyK57d2mGaWx+Qx
	 9GG7MnKKBnjeHytMrzbZd4+wJTOoTh24dqWB2C55k9yydMaQOIKLaHpWBCmPuQ8I84EqW
	 2eiI97wJHtCSKxp4ok7tec73d95wmba5Cw3ZnpiLu2uhQd+gwt42tjzbPA4sGy9rRhs0I
	 0nrYTcj0oPjon1lasvzv+fmukBfM9ZnYtOsOnZB/YL4hcgh2Wj4Ul/XwXMFZ6f3nQQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kkUwxq1y;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB05606A322
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB05606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kkUwxq1y
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1524554f8f.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 03:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422047; x=1798026847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wnVgevnJ0gmPJ36xxnyG6FeucUwoEqOcGDwXYE7o9Vs=;
        b=kkUwxq1ygQc4NedpzuJVRhCkFHeIHelcsRL+EcDeD8SN+8bz/N9ak7KmU/Jtmixe9r
         3Zd2Xb38YQFYBncJMvZFIYopJRfRo4QaDFxJ7Me4QMayvz7gcCvbTORKEIMLsxhlBD0q
         YKtf8z1LPeAS1UuCDPfjIrZV+n52KlZTkQfrMNNrspqpzhYKlT5J4QWoEv8V2a6hdUm4
         iLeL9RArLTYagV5s8+S8TmxdqmKhBrI3Qa9tCBzEXiMuDYQ17c2zKt3PO6Q5vXjwnRwS
         8POGUxxIKAD0jZ67Ipqd+1uYPUmDOB8tlryFSnGAvGeUPUnBgsWcL9mK6sVUL1dfdv7b
         SpzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422047; x=1798026847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wnVgevnJ0gmPJ36xxnyG6FeucUwoEqOcGDwXYE7o9Vs=;
        b=23CfM/Q8ry7N8V94TKwDHk3rbGiaR7VIRVOkwWP40VkobBVH502GHl1u7h7Jt+GXZu
         tzZFrw90H9jbifN4xVP/4bkdsybnscJ3wnIYVrjzSbmAVkeb0Hs0S79j8u3gAOpuvIl7
         JCe0M7s9rB3KgDqu6r1N3xR0cMLYVC0c0xY9auE/ZKs4x0hfs13h8IFrozEkR5E9R6D9
         wYMQYQwU9h5VY9o1NSHsHDlvGysvo3BT+6dRCrIqMZ4jx2/91teXvbAkhj0XPKhGfPjT
         76ZMmqVzVolbh4ZNwgmTPPnImu7ISdB6uFman/g1/XBqvoMr/N1imNDlhBPTN3wtVqcZ
         8asw==
X-Gm-Message-State: AB4q+uGWAZ4zqYLfCWNbRutFZ+uzxGf/MPWTaoUXzTPh5n6BbmEQD/iY
	cZJoKXXCh5Fs968RgMPKSiT8/+V3sbygQPOObjpbm2JpMJPaaQ9gfWNtbgJUVnFb
X-Gm-Gg: AZFdTZenHs0CcHB9gMTIX+CsuT3R1IsAV6+HK/oRslhAAU9Ka6BVuPLJuIscWl4e/r3
	V3bOVRH0w44fkg9SYSkxB0o8ipjKuLkD2mJIocW/40AfxD2m3/dWNvk1eNKr28ktwgS11Slk2Kh
	CP5ZsInqmCNTbJkhY5t8N5Y2lJX7Qc3h5kGJ1uTVEc95/s+vTD5uYSQ0/VILIyxwdUHJUp5mr3o
	uvqQ5vNmsl9ooCATsoIYvvvoFcCgjfycBf4j6XDbJ+IKZziJkPCqfXDtT15a2Ljv1LMcfyXdmQo
	Ni0p/9YZltruDFmpIOlVfZHlMMdbe0tjk1Ae3/40HjlNcYTPecOJB8pJLd2+HRTMjOeFkbixPSG
	GI9FulejYsu1kCQZHeIj2q9s0pcXEhnruFiGD0JEK5fHsRV14PD8LVaZ+8VPPy9y30Fd77Kan4h
	j/B11We6CCUB62TCBdIYrgs3w+0nr+2IEWQndTWWR/8+YnrfA8xzKhoRV9fnYvm9JpFryv9MC8j
	YKGU6jRwPkImo9GWTGd8fO31SLfzlvqlOmJQFQbpjPVYfWryVVV7Ov+gR3I49Iow3mMasDs8I//
	pqx9cj4hvV9aXzfTumSn+Ms6cTHwPVz9ZW/pulEgumcNq7PZarQcHd6clZ8nPrHw91e/
X-Received: by 2002:a05:6000:2b93:b0:499:527f:ce55 with SMTP id ffacd0b85a97d-4ea7dd699demr2789084f8f.27.1797422046529;
        Wed, 16 Dec 2026 03:54:06 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad3csm5250141f8f.6.2026.12.16.03.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:54:06 -0800 (PST)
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
	Alan Maguire <alan.maguire@oracle.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next 1/2] libbpf: Do not merge FUNCs of split BTF into base BTF
Date: Wed, 16 Dec 2026 12:06:01 +0000
Message-ID: <20261216120606.15089-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

btf__dedup() merges a FUNC of split BTF into a FUNC of base BTF with
the same name and prototype. In the BTF of a module such a FUNC
describes a function of the module and not the one of vmlinux. The
fmod_ret scan of resolve_btfids walks only the types of the module and
never tags it, so the function is never modifiable. Keep the FUNCs of
split BTF. FUNCs within split BTF are still deduplicated. The new
option merge_base_funcs restores the old behaviour.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/lib/bpf/btf.c | 10 +++++++++-
 tools/lib/bpf/btf.h |  8 +++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index 189d0496db3b..54d575ca9bfe 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -4309,6 +4309,8 @@ struct btf_dedup {
 	 * BTF is considered to be immutable.
 	 */
 	bool hypot_adjust_canon;
+	/* Merge FUNCs of split BTF into identical FUNCs of base BTF */
+	bool merge_base_funcs;
 	/* Various option modifying behavior of algorithm */
 	struct btf_dedup_opts opts;
 	/* temporary strings deduplication state */
@@ -4401,6 +4403,7 @@ static struct btf_dedup *btf_dedup_new(struct btf *btf, const struct btf_dedup_o
 
 	d->btf = btf;
 	d->btf_ext = OPTS_GET(opts, btf_ext, NULL);
+	d->merge_base_funcs = OPTS_GET(opts, merge_base_funcs, false);
 
 	d->dedup_table = hashmap__new(hash_fn, btf_dedup_equal_fn, NULL);
 	if (IS_ERR(d->dedup_table)) {
@@ -4939,12 +4942,17 @@ static int btf_dedup_prep(struct btf_dedup *d)
 		case BTF_KIND_LOCSEC:
 			/* VAR DATASEC and LOCSEC are never hash/deduplicated */
 			continue;
+		case BTF_KIND_FUNC:
+			/* A FUNC of split BTF can't resolve to one which isn't hashed */
+			if (!d->merge_base_funcs)
+				continue;
+			h = btf_hash_common(t);
+			break;
 		case BTF_KIND_CONST:
 		case BTF_KIND_VOLATILE:
 		case BTF_KIND_RESTRICT:
 		case BTF_KIND_PTR:
 		case BTF_KIND_FWD:
-		case BTF_KIND_FUNC:
 		case BTF_KIND_FLOAT:
 		case BTF_KIND_TYPE_TAG:
 			h = btf_hash_common(t);
diff --git a/tools/lib/bpf/btf.h b/tools/lib/bpf/btf.h
index d74c92056f0f..fd8284ac2ee0 100644
--- a/tools/lib/bpf/btf.h
+++ b/tools/lib/bpf/btf.h
@@ -294,9 +294,15 @@ struct btf_dedup_opts {
 	struct btf_ext *btf_ext;
 	/* force hash collisions (used for testing) */
 	bool force_collisions;
+	/*
+	 * merge FUNCs of split BTF into identical FUNCs of base BTF; by
+	 * default split BTF keeps its own FUNCs, as they describe other
+	 * functions than those of base BTF
+	 */
+	bool merge_base_funcs;
 	size_t :0;
 };
-#define btf_dedup_opts__last_field force_collisions
+#define btf_dedup_opts__last_field merge_base_funcs
 
 LIBBPF_API int btf__dedup(struct btf *btf, const struct btf_dedup_opts *opts);
 
