Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039905;
	b=q9Js+bUIOwjhomp7X+ako1d8oQ0BhayhRfJ+JgfpSL01hcWMJr7J8/Hw6SScNDpMcW6l
	 5+g2SgpXRhtBcqpAHN4FYmzUl0UIEPA4T3vIQewmwM+KPN8hGXe1Gcw+rqX0IL1/AXM+/
	 mNFDOvgb+pT/Sn+x6d5OS1wgaCyyBPG4L/UTQBnNQ3xHw1UixjCDEfqFGKdca51Lrtqpm
	 sh1sLnuN8cCltorq19fIZtArQy/unseXjuGUMQzWXgSbeWHEyG/yJ9VSgy8b9/ExJJuK5
	 hFr2Y1foxBNFEHo99/eLGoyTBByyoYYz3PUnlU90UPVsrXXBoIdaNmX2XK3xmccHVGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039905;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=utrWZRV39hsXmoZTvlMQqGqAfcN6zeM198DzKK2cHYA=;
	b=184Va6l4hIXOHovJwawkwtVVPT+VspQU/7iDH7axwq4Jd7Pu3sxCC3gp3vCZOkcgMGi4
	 NaXwvtDwRPtLjISrxtm5EzqE0KBY+a4Szptc88xXeTRZVZPazrKj7byc99JSbU+JY40m1
	 gNPxc/o3qQYoLudqbLW+XybjU3SBXvg1LcTvLM8n3UUAjaItzfd5qZ3MiDK2yC2QeoYFF
	 TnOED3jQv0O2KeQ04IUJAFApMdvhakq0Ka9xo1mvD9sbKRfw/S2qMK+B0w17Jnc2KcxZE
	 A0tMBWcu+b6k2G0NEDmgpOnCVy3JMALbJd8O03Cfm7vxKeeMUDkGB1OLMD335TRa+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=pNL6BOi7;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576AE606A320
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576AE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=pNL6BOi7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796039902; bh=9sSBvFTWs7yLRv2L/8xLbUa2VzmixE+21Z7WaNJ6Pds=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=pNL6BOi7Vke1RQST+jZlk7oBQlZji5ZofqKEhr7O5a3/hRwYc8bTRmn09ZHCcl+ma
	 L58m44DG7mKV595MT+y84ROvjqoZsaVLS78kGpdD9kjWj02WOVnCnQzgNhk72tyK0q
	 N8IuB50jRTkhi0NNdj6lltQc77xnOZtfANdp9VGaIrh1ipgOzaTa6ZMQNPCLC6rotw
	 fH006X69vA6cC3Txjgvmfb6Hhytrzh5U770c7jpj/julOBwsRV5xIr3KFlqNaNS+nT
	 CAO17pqanqTLviKeacQtYj1AqjYUxS0+Qo0YN14dn7soKC2caDg9z9P7SE2sIMtDr5
	 XPESfaJ2KsiiQ==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Mon, 30 Nov 2026 12:56:50 +0100
Subject: [PATCH bpf-next v5 3/6] libbpf: Move bpf_object_prepare_token() to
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
Message-Id: <20261130-bpf-relax-get-next-id-v5-3-0a5507bc4d6e@toke.dk>
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk>
In-Reply-To: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk>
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
clear the token fd in bpf_object__gen_loader(), and remove the now
redundant check for obj->gen_loader in bpf_object_prepare_token().

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/lib/bpf/libbpf.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 61a388868373..3967572ed75c 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -5270,9 +5270,6 @@ static int bpf_object_prepare_token(struct bpf_object *obj)
 	bool mandatory;
 	enum libbpf_print_level level;
 
-	if (obj->gen_loader)
-		return 0;
-
 	/* token is explicitly prevented */
 	if (obj->token_path && obj->token_path[0] == '\0') {
 		pr_debug("object '%s': token is prevented, skipping...\n", obj->name);
@@ -9284,6 +9281,7 @@ static struct bpf_object *bpf_object_open(const char *path, const void *obj_buf,
 	err = err ? : bpf_object__init_maps(obj, opts);
 	err = err ? : bpf_object_init_progs(obj, opts);
 	err = err ? : bpf_object__collect_relos(obj);
+	err = err ? : bpf_object_prepare_token(obj);
 	if (err)
 		goto out;
 
@@ -9876,7 +9874,6 @@ static int bpf_object_prepare(struct bpf_object *obj, const char *target_btf_pat
 	}
 
 	err = bpf_object_check_gen_loader(obj);
-	err = err ? : bpf_object_prepare_token(obj);
 	err = err ? : bpf_object__probe_loading(obj);
 	err = err ? : bpf_object__load_vmlinux_btf(obj, false);
 	err = err ? : bpf_object__resolve_externs(obj, obj->kconfig);
@@ -10546,6 +10543,11 @@ int bpf_object__gen_loader(struct bpf_object *obj, struct gen_loader_opts *opts)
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

