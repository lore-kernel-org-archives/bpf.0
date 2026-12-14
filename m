Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288350;
	b=Tk6EZF0Q+MbRIz+9NJjPI61QdHliwNRZpUvIchpp/92zXDgwO50E2nELNAxgEfOvJWxw
	 Jv1y6Su/424Lk1tiA30J93KLjc9kBFT61tOwgvplEMrqf5qncmvV7MbMRoNw9bs96LI3w
	 xITN5yLblsNqrnoozdtcpc8gxw5+3dOAB/WdG8npZDg6n8KysK5+Oiq+qahAbmBKvtLy1
	 Zf21dFljohUfP+OsTvqzAMXmBLoUw3M0l/tC/GAvPgl6zFG/TbOqw2P/yfI06msolzaSb
	 ECi9ma1BAhxEsGwzbBXI8fRffba1UUJOmTKOngvn26b/v+r+bn9ZCUQTSpCGFzL3COw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CWRgYbxEUoPN5+XRMbx8NQmaGSoF6qgkuJBt4yp7yjg=;
	b=h9Fs7jhYXy5JnnXgzLQ9I4HwZItW3jIGSF2XTymvGliNctR0VGK1qR1mHKASnBI3LoQ6
	 o1d1exsu20swqO3Wx6EdriOCYEhwGca5ZiQ+xXTY9dotEP6oEYnICbUMpWm/K0NHpL7qv
	 pO8TMGFrXh2tolKHIatzx/Gx2crGjGn/2xYlj2Ix77ZZdnEROWaAYcyYdZ7B2Cwrhz1Li
	 PkUkAYj377ZVsLSK8imGhtr67i1N3IOVgsahRlzDauISCqx7YFt1hp/VYCuEspSReKM7/
	 zidtBLVhKurVzPgAD2427hP4nI3A4dCbNW0DQ70ktJXsJTvCa5RLHjistewLNVywHeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=JLd2C1eh;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D030606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D030606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=JLd2C1eh
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so52449b3a.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797288350; x=1797893150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWRgYbxEUoPN5+XRMbx8NQmaGSoF6qgkuJBt4yp7yjg=;
        b=JLd2C1ehL7w2ZCuP7O5N8FabPDxgJmuQVlolyzjUIXtiCnmPifM0fV+0f/PbX3tK76
         DH1AL1NCNfDgs5fe+n6TxvkBOwQ7BqYWfJ7j4r94HaBjDswpjk62hnsj+/jufRsQYOJM
         c0Fgd26EJ10rX8c+EkPpaF+4S/W0l65bdddPBxDkv3aTDpgPQBFRhEpoB2nsdF8ZkUNb
         k5EhHMjVr8XVvJmc5BZgFJ8bp/b6DyKlLMfifrQisWwXDpT4cnxGTB97rKQ6uJxNnUsN
         lVWPvSCXlHKwGzk9FWK7gmPBlzc3oSE71cMKHVE0YMnIOvN++1ArdULgbfAgkgCXuTGK
         wt/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288350; x=1797893150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CWRgYbxEUoPN5+XRMbx8NQmaGSoF6qgkuJBt4yp7yjg=;
        b=Y6nusSW0ubQ3FxTJeJ2rJPGUcAOTtqHgRYXMqft1OtQTR2gAlerMTIh3nlfqYfleTO
         wFOXc6rDJ7zlL4uc3XsiGH6vmDr4XyOc0LkQHXa/8LX889ra/Y3WgbzUumeSucx8fYDE
         enGG5oc/wfKOLd4WeihN4pYGR9cQlFMiilP+833RDKP04+6P1KAmzs7aIuR81Mey9FaC
         d7FILB5iuTJQ06TF1gPBGf44emn0uJ5eQ1s6VR4HjV8ytfsCNxBr86FB+Qx3v3JpN85E
         Jrn6ANihTvt83n2cLml9iZGJlJQ2dphn4+t17v+Pew0dnKC4o46UTczt3tJ1YmwcSFc/
         zgpA==
X-Forwarded-Encrypted: i=1; AL+hErGQ1DAe+7FPnh68iH+Dq82IZrD3hMH66cV9vl2H91NuXTJy3l9GOY9OE65oKgJMCjWnaHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa0MJm/EmkwdxXQQQN6/jZkXIrcCL3J4L1aS1k2b2/rnlPJThl
	O7KYQU8VAokQadXMvdv33Nnd+j5MuIRm6nAGdCjd8t0YIiNvGGCVRgA7Ss7GnTOTjiU=
X-Gm-Gg: AZFdTZcVI/k4NzEfKK6IbX9ZNipgZu8LhYKgahoJihyEKf+obhgubw+51xM+dt2E62N
	FDK5sneGaO0Qh7lrSIYvfXssZENkRDLZRj5qjZxT2UAQU/+Vupdac4yy00rlkH+NAgNUVgGQqov
	o5UtIrLs+cRcGEaf5o+TlHmqAF5kHbv0GtCv90olfVaUprRg7tK7n9sdruUv/71EqAdxT2iDzSz
	PHl2E3qo6D26NuNld2JZhge5yV8v9/MD6JFPsDoj7JcIdCDpHBcJEUq2PoLiTGS7h7SulVVdv1n
	+/gx6PcOYQWZyxK2YkiL0ICtjOj5fVHuPiIvsbFCvGWff6LG+Q+NrbO1NqANvkgiQ1yVJNECc4T
	4JIOhECIvaIJPWSqeULB8Gphxa/FYx8QpAWZlcWo3eM66FI4eO7jEmRySCRxz96Zx0bxCcr7CiI
	IrlcQeu/VeBwU+z/XWyFqpukP9Fsf9lO6tit9pLiqw7q+KNBWPLXARAFfYxo29AGcRtz8bylYXC
	CqIG4wJ03FOKChH/toUIcO0f9qWuf2UF+qpFjVbMDeSK11w72i/Dm6xWchvOIawc77e578obcIw
	oEo5Qrg+mvIQtLm0e0XhHD6aOqxM4fL2+8LTJ3PGLY9ugv5uDEtBroH+n5szvhXGtswZXDKM6xu
	Y8OWgp/ocGW1mVFCqZTzL4q+ghTNH6ZAPpYOL999E3lqHH6ysoQW0XWIW6ff5oRGLLKXlEZG504
	ErV1iTqKF6+XmBQ4/V72T3NW5W4P85ZHB86k3v+CGnOpMN6LgzqfkG0diIt5Y+UhDNwZCxterT3
	Ggllg6z9s6zEzNUy1NnogVL0cfpydykdJG+1sN+VO9iSQ5EAb14m9Wtlp5Xp5T8PsmmHQ==
X-Received: by 2002:a05:6a00:4515:b0:8a0:1a6b:59fa with SMTP id d2e1a72fcca58-8ef4fae19cemr153798b3a.37.1797288349589;
        Mon, 14 Dec 2026 14:45:49 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef61c215f8sm25637b3a.38.2026.12.14.14.45.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:45:49 -0800 (PST)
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
Subject: [PATCH bpf-next v5 2/3] bpf: Limit stack depth on JITs without subprog tail calls
Date: Mon, 14 Dec 2026 22:45:30 +0000
Message-ID: <20261214224538.483666-3-langston@galois.com>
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

A JIT without bpf_jit_supports_subprog_tailcalls(), such as x86_32 or
arm32, runs a tail call target in its caller's frame, which the
previous patch sizes to MAX_BPF_STACK. The verifier limits a program's
stack to MAX_BPF_STACK on such JITs, but bpf_do_misc_fixups() can then
add more, e.g. 8 bytes for the may_goto counter. The check of the
resulting depth only applies to the interpreter.

So on x86_32, a JITed tail call target that uses all of MAX_BPF_STACK
and contains may_goto keeps its counter 8 bytes past the end of the
caller's frame, just below the stack pointer. Interrupts and helper
calls overwrite it there, which removes the bound may_goto puts on a
loop.

Apply the check whenever the JIT doesn't support subprog tail calls,
which is when the caller's frame is reserved. JITs that support them
are unaffected, since their tail call targets set up their own frames.

The bpf-ci AI review of v4 of this series pointed this out. The fix
was written and tested with Claude Opus 5.5.

Fixes: 011832b97b31 ("bpf: Introduce may_goto instruction")
Signed-off-by: Langston Barrett <langston.barrett@gmail.com>
---
 kernel/bpf/fixups.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 15c48bb84..6b9ef8c12 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -4004,7 +4004,13 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			subprogs[cur_subprog].stack_extra = stack_depth_extra;
 
 			stack_depth = subprogs[cur_subprog].stack_depth;
-			if (stack_depth > MAX_BPF_STACK && !prog->jit_requested) {
+			/*
+			 * The interpreter can't run a deeper frame, and a JIT
+			 * without subprog tail calls runs a tail call target in
+			 * its caller's MAX_BPF_STACK frame.
+			 */
+			if (stack_depth > MAX_BPF_STACK &&
+			    !bpf_allow_tail_call_in_subprogs(env)) {
 				verbose(env, "stack size %d(extra %d) is too large\n",
 					stack_depth, stack_depth_extra);
 				return -EINVAL;
-- 
2.43.0

