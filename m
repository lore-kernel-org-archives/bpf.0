Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753105;
	b=U0UXRfyB3l2t5n+K+z4KxJdci5sjFTxlUqi6klF5S0A/PLG0k8fPGoWrBoHS90523LrO
	 eyq/t/FJKpzd2bjvgzjUdrE3lDaNNOHxXuxcDUHqgaqcEX2mLiDKx3gH8LHsBGq93FvSe
	 wVbprazcv1RChmLQmPgFDWKSoMO4M3otpf3ijXVnqvk9VM1Hq6OxXZmUa7igtuzYqowlv
	 HVV7Go93oz//yZcuteddjeUZzPHE6CB1Je8+L2OfiZImoAStiWgzQoCziizFe+Ud4Fud/
	 ZPDfuwEpE0RouGCNaNWnR8IuxQ9QALryeG53VuuOeK0X/vmlGgabzd9uTjAQ1mTN4ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753105;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc;
	bh=U65s7g/ZiRrt0kdb4pXs5xYW5D1jgdiBLlt61QlmhQg=;
	b=M4ME87Y071V8TND3Cjt0rTje8GHlq7gSvqKghrhRwzacRYxJK8gTPiXp/T68oKKcrO6o
	 mP1d+1gpHiLBjdTpn15oyBYQpK4YhG35T3iBB7E2NCxPxgXK19r3vxLW9aMuMbd+OmndX
	 q0TIuk76vCEaMPXCjv0c6WQxqS/Eh5lBAtvyyiqV6N73TjfDR2tSaafuc4OFy3P1y/0q0
	 yI5h79Aj+xpih6GWLEFf/oH+mtcdsy7ffpTLdG3noZNl7AGeGdXsttXzWbn7ekvTbBBmw
	 hUlnYYGXIKQkryfxNSlQK3RvMmrHkyg5BnxjAHenZi9/V806wC8k28eUPo7EloYnGdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=yoPq7JFv;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFE4606A334
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFE4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=yoPq7JFv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796753100; bh=sgZxxph+W1tlj2usIW70MORzaIcrj2SUiwG0W1AMpJU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=yoPq7JFvRv6r3G+vNfK2ooFtkufaf7LF6WoDhf0TD9VvhMsmLyH4FS2W/t62bacFV
	 jqW+OPsr3GkR+fqlvMyBmGWYX+HX5xQfDCG8sRTAW3RPPwzWK7Iv7JIT7mlv9/n49P
	 xXlX6940smEn9KP//5ZNIAt/hp+rH47ZwEAbXrSgB0v2+QHoAo4d9egFzq1oi8Yk9E
	 bW7RvzAJTQIgDvFsO7BrLswveyS29y5QRe4r70qZkwUXgX/bkDuQ4StusbTYd4dlWh
	 csZd9DsJIFL+ZRGNcStkEvlEk5qyKQeKhM1w+C0WqmB9rqZittBCRfw+1BT+QlhW+B
	 3PIytxnhXaF2g==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Date: Tue, 08 Dec 2026 19:04:58 +0100
Subject: [PATCH bpf-next v7 3/6] libbpf: Call bpf_object_prepare_token()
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
Message-Id: <20261208-bpf-relax-get-next-id-v7-3-92919eb64f08@toke.dk>
References: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
In-Reply-To: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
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

To avoid the token leaking into a generated loader if the attach target
is set before generating the loader, clear the token fd in
bpf_object__gen_loader() if it has been set.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
 tools/lib/bpf/libbpf.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 4fc5cbdd5a5b..761f57151c50 100644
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
+		return libbpf_err(err);
+
 	if (attach_prog_fd) {
 		btf_id = libbpf_find_prog_btf_id(attach_func_name,
 						 attach_prog_fd, prog->obj->token_fd);

-- 
2.56.1

