Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288353;
	b=zm/g2yHbOnTTplxnNCzJwZdQUh6c5R+67EwCyejcotxkQnnlvFDSEXtmvFZqYAH3jhi5
	 sTePMSSajqwc8pJMlKQyUB/0IJAghnRNtPlKTBhiGvdjKc8fCkM/F19H63X4f4g9uECWM
	 VmpAxqgqM+dRJc0l6aGPHbCfFGKwjwJHECPpAUezKHL87730XMKKOyBiGVp8ZJ/AVCnKd
	 Jto3IeBIT+qKvbUIgCUzeHDIGmeyUrGI95j0i4VIpH3mcu131X+GXNp4LcUOKhZpWKBie
	 lDTvHuKEuDxYJsrklrNzEkNKBYPfc7UkpqIF4xmRWTLkzB/BSc5VP3HJ1+BxRF3diuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=86GPJEAzcI3qzsWXJ0wq64Pz53LRysIWkj8bvcK4stg=;
	b=DnZd47pszvS8XYtS4jZcUCW+WBiuNsgd1VqeLUi7p0WtdpJR1YeiBgU1Br0dok6kqxxT
	 4oOvNCefsYcG7C/XqlyYZYTPW+f3oBnp4Qrc8kZk9MSXI6yKIriFp2uOvoPiENaEg/Y9Q
	 UvH/OCPwENdfup266SxHlToRE2QkW6FZtA1HB603OmArYZYNygAfnR5qU+XilTsKwbS7s
	 YkhOBKljS/6Xf8O303NC+OXrO8KwDpQ+CoF7nENkJ1DdbOeHaK52FskiPhb9tXgynRTPY
	 eJyxl2REfBPT5/HWAKVpXLGPNDnFlguf7mg8+huH34hv/GSUeRfInUu1ROK20+APyUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=Fu9dFrqx;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18BE606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=Fu9dFrqx
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so69637b3a.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:45:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797288352; x=1797893152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=86GPJEAzcI3qzsWXJ0wq64Pz53LRysIWkj8bvcK4stg=;
        b=Fu9dFrqx07l+AM153+JkLcokFjdu2v/rOWaOOfPg5ZNTfTx0tFMf/ozvYt7XBBkpvA
         IYyShnFDwtV4gE5te4ykp8ChDiPxRPGOoQbejVmrF8NyDOhz8yER+zHPb7iSqGZDtDiV
         BuCjtq0UV8mgKD/2ZhlLzj9cwfT8yyxRUL6jOJmD3VXkCYD73cUD4HzJn183lOroHHdm
         3SYzLQIXWtR3/MqsCqP509bpHHd06G/4PHC08EGyWKADRK/jUFPp59xuZm2kw75p2Dg2
         j8YveyVbFOWlRDY1x9JqXzsSawLhr52munIWYvCOsPEnqy3o4NprsVIEGHirlMizo67R
         QVrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288352; x=1797893152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=86GPJEAzcI3qzsWXJ0wq64Pz53LRysIWkj8bvcK4stg=;
        b=Sso9omL6AXn7nBKSvNJrv/Rqu1zsxOK3VUETaaadtZNJJzzpCHL/D7neaD2ZsOEQkg
         dajnEtLQkmbqMoRTMJFZqnh+GY76jzbnegPTYvP/7e+PW5kUrRe8hy3WXRLHjmFuH9Dv
         R3OM5qTrrA50TrGmxU2+cpegjV/P+wyBe9gC1sfhRBWTDCts21HF9VIfRXXASyMdJgs+
         Hlq7Jv/eK/WgacT31Hh8xMPGC0CbCx7tIEF88mta7aeFtO9e2EvbQxBVVl113F+7H2yl
         mmqvHoeBHkTY5a+KFALAGDWiWMAqbXU/94886BAC6dW3CBWEIVpQKMKIkE9wyMXq6ItZ
         FL5A==
X-Forwarded-Encrypted: i=1; AL+hErFkcE9dVVflevpBC4YWVgdqf438MpMbPrCpke4u6YDUUl/ztNN7vh26cVuYbCfsOu35jTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uENU+7qKU477r3snNP5dPsueff39iw/Q1wE/kktoVDc+EOsGtE4
	OmDGIu+FLNlXzPryo0YtIGo51He5PIkfGRA863zREg37sApzTg1rG6cDS+lFj95fxho=
X-Gm-Gg: AZFdTZdG0uG32mZX7A5hiC6ieIIu+fxm82xDHOMd/yPkMaZkliy4zlSH5kLXuptsbJv
	o1lls6xbksrN7F9cP4kugine4585Jj+GXK6jrankcJupYeB8xtDuaviwAANrwWop/Ligwjxcxtx
	0OgoWp+EvFwI55hOPjOSzROZn6HSNyPYjqdGjR06mjTtXCZ/1xc9+an+HO9Ce31RkAVTdWyFHzU
	bWjmBLTBAufKYAzN8jDwtNjQ9C87WRvDvKg9EVFmdw9rlpy9vj1PUxFeg8iddRxPYukRjRkoJvW
	j74aJ24vKCk6Y165hXFgVeKeXFOJi0aCTd1qlCfLA3Vg51w7kRnUIb32HUHbTNcYslthqr/nJts
	N/jjFZLGQWunR7tySwsemqejrE+XuTMf8Zef5XcpeU4HQI6ZcRxRUqLljxUNBOpphQPyJFN1Iu6
	zccpsl9ZJ42K3j1OML50L4XWOOZ3pQ8h/OcWyLCRjIaB1+pqbnnNgxLA9OmyIcpyMshwfzptJcQ
	jXHQA8+2Nr0C8cI1SZl4wZIWyetON7M/e2EBmaeBL1q1TpcST9Zl5be+3PRvvfnhGXtB7pl6Ty8
	UgKEOI5xHrJtIF9/d1NxqUhLvNQpSg7likvfCgq00Ot2NnmsLY8b489GP3DyDIWXBGckPmj9xzh
	CBgnqcpo23zlNkr+VGM1l698Iq7UogGruL3PSL6+pAIGL3pVRmTg18dNxM1Bb7lndQmcArI9/5n
	ztPZtSGGf+fXPT/KYXIFV59Uad01E8OU/+lKaRgJYQWT4mO/lFqIpObag4oaUjq109nK7DgOhZ+
	f/G1WwVPhL41MIfF4sfG83veF/rnk0BwJHT9/jtArSUJsRxjRh9VyUt54iMk5uJq5jLyWw=
X-Received: by 2002:a05:6a00:810:b0:8e3:ce80:8f39 with SMTP id d2e1a72fcca58-8e9eb3986f3mr6168166b3a.43.1797288352066;
        Mon, 14 Dec 2026 14:45:52 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef61c215f8sm25637b3a.38.2026.12.14.14.45.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:45:51 -0800 (PST)
From: langston@galois.com
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Langston Barrett <langston@galois.com>,
	bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Langston Barrett <langston.barrett@gmail.com>
Subject: [PATCH bpf-next v5 3/3] bpf: Reject tail call targets too deep for their caller's frame
Date: Mon, 14 Dec 2026 22:45:31 +0000
Message-ID: <20261214224538.483666-4-langston@galois.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214224538.483666-1-langston@galois.com>
References: <20261214224538.483666-1-langston@galois.com>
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

From: Langston Barrett <langston@galois.com>

The interpreter, and JITs without bpf_jit_supports_subprog_tailcalls(),
run a tail call target in its caller's frame, which is MAX_BPF_STACK
deep. A target deeper than that writes past the caller's frame on every
tail call. The previous patch removes the known way to build one, but
the target's depth is decided by several passes after verification, and
nothing checks it where it matters.

Refuse to add such a program to a prog array. It can't run correctly as
a tail call target, so this only rejects programs that would corrupt the
stack, and with the previous patches it shouldn't trigger at all.

The check was written and tested with Claude Opus 5.5.

Signed-off-by: Langston Barrett <langston.barrett@gmail.com>
---
 kernel/bpf/arraymap.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
index ff13a7449..d12da3132 100644
--- a/kernel/bpf/arraymap.c
+++ b/kernel/bpf/arraymap.c
@@ -1040,6 +1040,17 @@ static long fd_array_map_delete_elem(struct bpf_map *map, void *key)
 	return __fd_array_map_delete_elem(map, key, true);
 }
 
+/*
+ * The interpreter, and JITs without tail calls from subprogs, run a tail
+ * call target in its caller's frame, which is MAX_BPF_STACK deep.
+ */
+static bool prog_fits_tail_call_frame(const struct bpf_prog *prog)
+{
+	if (prog->jited && bpf_jit_supports_subprog_tailcalls())
+		return true;
+	return prog->aux->stack_depth <= MAX_BPF_STACK;
+}
+
 static void *prog_fd_array_get_ptr(struct bpf_map *map,
 				   struct file *map_file, int fd)
 {
@@ -1051,6 +1062,7 @@ static void *prog_fd_array_get_ptr(struct bpf_map *map,
 
 	if (prog->type == BPF_PROG_TYPE_EXT ||
 	    (prog->type == BPF_PROG_TYPE_STRUCT_OPS && prog->aux->jits_use_priv_stack) ||
+	    !prog_fits_tail_call_frame(prog) ||
 	    !bpf_prog_map_compatible(map, prog)) {
 		bpf_prog_put(prog);
 		return ERR_PTR(-EINVAL);
-- 
2.43.0

