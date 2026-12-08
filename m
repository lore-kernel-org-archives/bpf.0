Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738407;
	b=47BxyzHVKjxP2eje/qlcI+QQBWMARDDMn/w2JDR44XSMxgA+vWYgXtOJWyDDCrpRo0AY
	 AvmELa9qq1w+jy/2PJTmvtfkP/QMtWEaSDthVdQlPh9Qr8TnmzSLP2FWsxgMjSqlm7YhU
	 rxwzobT2PytFW0e+8mmEkwvazzrQyZhBPJIIxL72QdL15MkdG1QiW536z08z/fbn3di6i
	 8ybDGPwSgjyjvUd9C2BqSYz5nshfRr51//cSLj/dJr+wL5bN4kYdCNHUNLpW7hyTBB/pN
	 GSlaY4ebHxivrp7Zq0/9ZUwcEE8YApVqUERRzMIh7jyyqgcBDbgnKDyn5VwM/2jXHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738407;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=eyGTmVDwlQTlyvMhXpp8t9IG8z257AUA6mLrGAdZPWM=;
	b=dbwX7PDUSar8mBMbbMShDBd+xa+gnFPTgWsr/NR5QOQY87MBPuNh82+WS2Q9KHql4v5l
	 Fchf6jR1lIeGbEjrQmOjGaivalx4aEw/xPVK6dJnnohB+PLrE+xL53HCZzbA1d5gxPjqw
	 3bGKPNeDz/IUtzwNnxsuwO9V1Apt2kAXhlJkFNbGfLEQFSVH7GgQdtPh7D3HBt2lC/jJ9
	 Zij6r3FYCY5kT+f/JdU66Yp71ddcg+wjKLuiGmmWu1ItDwBbTNQZtnnc8lFMsEfuRbUIr
	 RiZ/jvmGBwlon3vmebX+/qfOEZqRW+zQDe4kINN813GCgs55C+0ZiUwgt5RU7TjGydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=bbSHpDYx;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016BE606A32F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 14:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 016BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=bbSHpDYx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796738405; bh=klAcawQ6XeO4r/b8N9DBDX9BnLpFvn8Vd3njr+DqLRw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bbSHpDYxo2TsTS37dwmxWnt3k1ewIZ/bQub6yifuRU00rrbusnjb6rGrTUkETd+Jf
	 fsNUmFdLImt4NJDAtwwNAFDZ4PK9YWHwmioCMkI4F0VMOesRgiP25ZpJoC45gGtfEd
	 j1M1DWNil1RWaPuMpuwlR5sAXKmE43cE/IywnkhlGX6yf0CroLT386J8L+v/Rp2Ns6
	 ENNxBr1PqbMtTjWisRrVIzWCWIXmkJVkacArisETUVZnCp0INwfIIumirW4W9q0NO2
	 FYJ5lQ1rZTxdce1QHqLkYzBx0WpLtfud2IH9kkQOdyFr6Kr1rK+9qy9eloHU2Z/GWS
	 4GGFaYlyS1QVQ==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Tue, 08 Dec 2026 14:59:36 +0100
Subject: [PATCH bpf-next v6 3/6] libbpf: Call bpf_object_prepare_token()
 when setting attach target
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
Message-Id: <20261208-bpf-relax-get-next-id-v6-3-e021465980af@toke.dk>
References: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk>
In-Reply-To: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk>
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

We need the automatically acquired bpf_token to be available for BTF
access when setting an attach target, so make bpf_object_prepare_token()
be idempotent and add an additional call for it in
bpf_program__set_attach_target().

To avoid the move re-instating the token fd into a generated loader,
clear the token fd in bpf_object__gen_loader() if it has been set.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/lib/bpf/libbpf.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 4fc5cbdd5a5b..7f300bf10661 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -5335,7 +5335,7 @@ static int bpf_object_prepare_token(struct bpf_object *obj)
 	bool mandatory;
 	enum libbpf_print_level level;
 
-	if (obj->gen_loader)
+	if (obj->token_fd || obj->gen_loader)
 		return 0;
 
 	/* token is explicitly prevented */
@@ -10962,6 +10962,11 @@ int bpf_object__gen_loader(struct bpf_object *obj, struct gen_loader_opts *opts)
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
 
@@ -16092,6 +16097,10 @@ int bpf_program__set_attach_target(struct bpf_program *prog,
 		return 0;
 	}
 
+	err = bpf_object_prepare_token(prog->obj);
+	if (err)
+		return err;
+
 	if (attach_prog_fd) {
 		btf_id = libbpf_find_prog_btf_id(attach_func_name,
 						 attach_prog_fd, prog->obj->token_fd);

-- 
2.56.1

