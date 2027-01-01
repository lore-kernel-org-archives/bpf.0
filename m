Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780551;
	b=YoPYoev0yXLOD2H5MCCeNWm44A6e1KLCRLz9kt6XpRa1c7ZqcqnDcV8CGAQY1ZlSdiXY
	 bV4Efw5lmlXXmlEVtj5w+T8KrxlHh1i6ylvndFATScZyNbccLZvHkhOTtHgzly6WR9hHU
	 PzQqcLzZQoLit4aOC5R7MZ02ogGr590qjrz2zBHuOaSrPFo96J5X+9FPu4+TYmIfZxtne
	 yWaFEiM4gt1Pi7Cdfy61Yk79IO4ik0kIHitG3beljTsdaHkzxSdHDTtJB3n6VMLMaJEPI
	 eZbGPbL8mc8Cj/POvai0vEoYRv9pObBQWH5r6vtMOI4xcIo0iAOS6pny2zCUAV3hdHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nta9LKTyoL+hy8Ec+MHMfYaI4doDozXjZF4lImjyj1g=;
	b=x0yfsRcp6ecz4wHIMG56G0bcGhcmfDQALwOiPZW8I5ue0wQ0KHaLotqSEvzMo6iRcnAf
	 BpaBhLGLINhj8fvLsyZAxsUbZ+ERfiS3mP8Hl5U5Mupt2hqmwyjHhl3H13F4cp16Tb/Zm
	 CAUjEhhcxBBmVPQ8HKIMK8p/yc4YnrWYZhUeEPvxOdfKA4rs4RGTg2E+j8Yv3ojvxiM0W
	 D0KklEOCNhnMoymtgDEQsw/WmAqR+e/8rxAev9cWjC/SrdBqvaDijdV70+rAnaVE/1mWd
	 /zis4oYiZ2WLqwLagoRfhBPGY4xYP2udjLuN/aMl4iXikiMlh3vL+koOOxJlZ5ahKgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbAB+nhr;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC73606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 05:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VbAB+nhr
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bc1c80b8b9so1909130a91.1
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 21:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798780550; x=1799385350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nta9LKTyoL+hy8Ec+MHMfYaI4doDozXjZF4lImjyj1g=;
        b=VbAB+nhrSPsmSpQIV8KWIC/9RbR7u9wO2AnIjhR8I/Y8VFVbIzp3vPy4/83VqxP3F2
         NEyuokXGNzH8N4RuD8O4SHSrM/W6V9eHkoA2a4W91BxNt3riiYYdLX9dQ5JMMAF4i3K2
         ehp/iyYQGgmTi1fEvmOdyTrfjHpTOuQ5Nn47vH+Ch+fZKCj7m3+6FgYyPkGXlZocE5lP
         9IUreiEFuCYUvpGJQTvwaWSaEeOxxtH/Z99C+XiTFdMoVU4OP9X8uTdaesjKeDqUv4xt
         WlfkSyzG/mwrhmCiUOB9CmD/Q2g9icZUjKJK8ehaaHePYnRQQaZixCQgmTS2d1PeSbb/
         uaBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798780550; x=1799385350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nta9LKTyoL+hy8Ec+MHMfYaI4doDozXjZF4lImjyj1g=;
        b=SnxaUUK0t4mcmYQzf4YHEqpA5wk4SmnwZ5dVcPzNGUEgH/o5BzmtfOga/acGZSVmbI
         JoYkWlHalVVuh47Wb2qT0/4HcasIm5cgXbIUO33pId3w7qwNZWU6K7g+j7nkgSrJfFSY
         XdnWMoxo/C878WZ/56zQ8AfpihszQVsLiURX010g4Kghu0HuXI3hDmlAB8hksSy05BVy
         C0FfFB5aqc/NmtgD7BWl4IgevunsOdFVldDvzQJaaStsHZiXX+52v2sCuciofMWnhJvw
         uyyjmCjNaYZP8wvVwRIfCwsozUmlOhxsOoWKz6rLk38NsrYhRTWmNn+/zRl3f8Q9oAzx
         pM0Q==
X-Gm-Message-State: AB4q+uGwMQmcj9kOmWPkxAWi0uHUW6+SEPD3qkBjdwc9OkmfhtpUcr23
	GyPb6rcz75HbyvhHXFNwkb3DgAMnXXTT20QaQncHVGT+XZhmlNF22XWKX2i/KLR8EW79Pg==
X-Gm-Gg: AZFdTZeVL8AjcSW9ZXIp23nwf7KBfY9kUmcat2GfTgWcOHW/buzT9cZbEozjnAnxNSl
	Ouczz1pLYWfneMsJzvaowbBnc7Ax2pcwv8WMxNszwzZM0wi5wqCoZysNTGjnGllc1vJuBdISJZV
	047SX2dc6vEA1+Deu7xNGZEOOSZvGWs7S1GwO/PnvWyshFNlvql7GlTuLi0Jsha/DLR6mHlPyVO
	B8kYjIM2tTjiCBHgLJl6HpX6+EBRHhlyahPr+LtW6VLNiEDW2U3pOlfaOpyRaGA5l9wbAlTqcpi
	t90gusaWgOU67+EN4HOjmthe2a6gYkNR1GM+sBb+qfKc70ZUDEdF94udhnlGc59OX/g7puzD7IH
	reu/xqQgn12oyzRfOiQo2Ky7xcUarRPgH5+B/YOrotL4SmzxT5hGUcI8eeekd7qiddLUWkH8xmm
	pju4gNqVFw2XQVlL9jgvXxXdlYpdlJPBxasstRuelRT3HZbaZxLFFylv62F5dyl44+r7jEy3vC2
	o7N5hd/8/C+ZtT6u7ppTt4OojKbD1LKhxZPuKEIO9HPQ6ygDudq4ifrNc7vQIOxBk2uUbPNnHPF
	ALtGmJOazMMYSmcdgE9VdChtCJLSIt/91IXpNLXsGXOFY7198isOESptdChn+G75VBJE4CQMAP5
	2YQYh
X-Received: by 2002:a17:90b:48c1:b0:3b9:60b7:c27d with SMTP id 98e67ed59e1d1-3bbbb46ef5cmr18689858a91.31.1798780549910;
        Thu, 31 Dec 2026 21:15:49 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm19766673a91.1.2026.12.31.21.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:15:49 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: JT Wang <skyman-wftw@hotmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Subject: [PATCH bpf 2/2] selftests/bpf: Test liveness of a callsite reached at two depths
Date: Fri,  1 Jan 2027 13:15:40 +0800
Message-ID: <20270101051540.3670223-2-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101051540.3670223-1-ewilde1311@gmail.com>
References: <20270101051540.3670223-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

Reach the same callsite through two call chains, so that the callee is
at frame 3 in both but has static depth 3 in one and 2 in the other.

Without the previous patch the verifier uses the depth 3 instance for
both and rejects a valid stack read:

  reading from stack off -8+0 size 8, slot poisoned by dead code elimination

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 .../selftests/bpf/progs/verifier_live_stack.c | 82 +++++++++++++++++++
 1 file changed, 82 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_live_stack.c b/tools/testing/selftests/bpf/progs/verifier_live_stack.c
index b32463b73..43127baf1 100644
--- a/tools/testing/selftests/bpf/progs/verifier_live_stack.c
+++ b/tools/testing/selftests/bpf/progs/verifier_live_stack.c
@@ -3833,3 +3833,85 @@ __naked void helper_bloom_peek_input(void)
 	:: __imm_addr(bloom_8b), __imm(bpf_map_peek_elem)
 	: __clobber_all);
 }
+
+static __used __naked void lookup_depth_b(void)
+{
+	asm volatile (
+	"r6 = r1;"
+	"call %[bpf_get_prandom_u32];"
+	"if r0 == 0 goto 1f;"
+	"r7 = 0;"
+	"goto 2f;"
+"1:"
+	"r7 = 0;"
+"2:"
+	"r0 = *(u64 *)(r6 + 0);"
+	"r0 += r7;"
+	"exit;"
+	:: __imm(bpf_get_prandom_u32)
+	: __clobber_all);
+}
+
+static __used __naked void lookup_depth_a(void)
+{
+	asm volatile (
+	"call lookup_depth_b;"
+	"exit;"
+	::: __clobber_all);
+}
+
+static __used __naked void lookup_depth_x2(void)
+{
+	asm volatile (
+	"call lookup_depth_a;"
+	"exit;"
+	::: __clobber_all);
+}
+
+static __used __naked void lookup_depth_x(void)
+{
+	asm volatile (
+	"if r1 != 0 goto 1f;"
+	"r0 = 0;"
+	"exit;"
+"1:"
+	"*(u64 *)(r10 - 8) = 42;"
+	"r1 = r10;"
+	"r1 += -8;"
+	"call lookup_depth_a;"
+	"exit;"
+	::: __clobber_all);
+}
+
+/*
+ * Both paths reach the same callsite in a, with b at frame 3. Liveness
+ * analyzes x2 at depth 1 and x at depth 0, so the instances of b have
+ * depths 3 and 2. Selecting the depth 3 instance on the second path makes
+ * x's stack slot appear dead at the join in b.
+ */
+SEC("socket")
+__success
+__naked void lookup_instance_parent_depth(void)
+{
+	asm volatile (
+	"*(u64 *)(r10 - 8) = 42;"
+	"*(u32 *)(r10 - 12) = 0;"
+	"call %[bpf_get_prandom_u32];"
+	"if r0 != 0 goto 1f;"
+	"r1 = r10;"
+	"r1 += -8;"
+	"call lookup_depth_x2;"
+	"exit;"
+"1:"
+	"r1 = %[map] ll;"
+	"r2 = r10;"
+	"r2 += -12;"
+	"call %[bpf_map_lookup_elem];"
+	"r1 = r0;"
+	"call lookup_depth_x;"
+	"exit;"
+	:: __imm(bpf_get_prandom_u32),
+	   __imm(bpf_map_lookup_elem),
+	   __imm_addr(map)
+	: __clobber_all);
+}
-- 
2.53.0

