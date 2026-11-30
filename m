Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038052;
	b=3D/BqSCrWAEKmVXv48H0ACxnGc5dwsRPFpimPJFQEpxwVsFzLj+Fa/uSxOp0MUYHdfSI
	 9yhm7Lr8tjQJ219hvcyqHssQ77Cvr+8taUXZja0hmry/MEe9zl4+gmuQQ/i2L34XuSQMg
	 CSvkNbMAU+GMwlUVwqXAGcXJdIeerY2OpHKQIOppv0oJvPv3YCNLlhg9qdzECAHSD7uTl
	 nymw8kNnaVtqD/n6LLH3b8b+4hk+yRfGFifJEOQ9K388dolMwGhtDXUIQ3r4ZNuzJrWDT
	 prfjIWy6ujQYdDizyJRCghnRVAEFRzKYn1+v/Xg4UtbJ0EhKDCnjTt73ufYhgGsz/wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038052;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=kIrS07iIABC3a89ogYjYF8Xk9VR/Nho0bafEt42/NKA=;
	b=w07iOr5+Yc4HBSOAhE7XhxgQlJye+wvDpn8eWf/d/EBIdFNbZEMORM57r0mpGNAB4ezR
	 Sz6psaXeK0mG0DbMzFbnLlAA+sIhdEJo1nuS7aioI4BetfiWQ053gDDX/wGfDf3GeSOz5
	 K2XPQxbnmAN7C4nFnCy2LI0xJBhVk7Rd5Xjjepouk+EmfTp988kvU8KoaJrvNMswHFSxy
	 L1LjMSCfFAHTlab4nszwZiNTKAU9Peo20DOKVQ69eaVyhXFGSdxlebSNzhm6O4QmHt+Al
	 Loa28AF3EfrW6VIJub4dxIMBry6236MD+DVidqyoqjn4RNZ6+l6YdO1qWI4Ouo/gwZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=tpcAW3xQ;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF323606A320
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF323606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=tpcAW3xQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796038041; bh=4m4jEAeTwLRi5qOfO4NFlyOnEowizvWLBNeENKIq4qI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=tpcAW3xQXjmdu+eB+zGTVgajCMk7mgO2504PCsPbNH9EWMBV7p89SApCfAka1skey
	 Hu0M68Xez7YYrY16X3U+J5Em9G10OP38QZ2/baVajUeZkcmdHToRBRIB556Lg3lZXF
	 aIGzGAo+G7H4WDRVEAcIDtVhLRS2iPV7vBrwHpzsBv15WqYa0EUA7FfYl62z16qmx2
	 0sU+YmJy/wHRQaj03h+jNUG33Ocyg3gf1f3o5yygxrAvL0YmbemxRKUJkvtabKhaZq
	 AKfsvlx0klt+pLMvlrBNWPjjF1Fm6hVNu/NH2o7x49cc/6ADT7CM+Edfq4spBTyant
	 8URvYACAlYiBQ==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Mon, 30 Nov 2026 12:27:00 +0100
Subject: [PATCH bpf-next v4 3/6] libbpf: Move bpf_object_prepare_token() to
 object creation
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-bpf-relax-get-next-id-v4-3-807e2b53cc22@toke.dk>
References: <20261130-bpf-relax-get-next-id-v4-0-807e2b53cc22@toke.dk>
In-Reply-To: <20261130-bpf-relax-get-next-id-v4-0-807e2b53cc22@toke.dk>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 John Fastabend <john.fastabend@gmail.com>
Cc: bpf@vger.kernel.org, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>

Move the automatic acquisition of a bpf_token from object prepare time
to object creation time. This ensures that the token is available for
any probing done before loading the object, in particular for BTF access
in bpf_program__set_attach_target().

To avoid the move re-instating the token fd into a generated loader,
clear the token fd in bpf_object__gen_loader().

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/lib/bpf/libbpf.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 61a388868373..2aa3d3e33cc2 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9284,6 +9284,7 @@ static struct bpf_object *bpf_object_open(const char *path, const void *obj_buf,
 	err = err ? : bpf_object__init_maps(obj, opts);
 	err = err ? : bpf_object_init_progs(obj, opts);
 	err = err ? : bpf_object__collect_relos(obj);
+	err = err ? : bpf_object_prepare_token(obj);
 	if (err)
 		goto out;
 
@@ -9876,7 +9877,6 @@ static int bpf_object_prepare(struct bpf_object *obj, const char *target_btf_pat
 	}
 
 	err = bpf_object_check_gen_loader(obj);
-	err = err ? : bpf_object_prepare_token(obj);
 	err = err ? : bpf_object__probe_loading(obj);
 	err = err ? : bpf_object__load_vmlinux_btf(obj, false);
 	err = err ? : bpf_object__resolve_externs(obj, obj->kconfig);
@@ -10546,6 +10546,11 @@ int bpf_object__gen_loader(struct bpf_object *obj, struct gen_loader_opts *opts)
 	gen->opts = opts;
 	gen->swapped_endian = !is_native_endianness(obj);
 	obj->gen_loader = gen;
+	if (obj->token_fd) {
+		close(obj->token_fd);
+		obj->token_fd = 0;
+		obj->feat_cache->token_fd = 0;
+	}
 	return 0;
 }
 

-- 
2.56.1

