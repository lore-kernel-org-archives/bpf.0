Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171568;
	b=aGZwfUqwvgcvh/LJ9r3/Fcw2BGjijI3TuhKzv/YaKnKSLy1+X/m7LJx10a6iXhj7Qk+R
	 5VUFMSJgfvqidb62lIPiwFpH0aq+9v2+1pVR9pGp371sQCgWDTXrKkkAyHl6C2Pnq0x6h
	 zGwhvMQ6hh8wpagqFlXWYX3YjkXndv1FdJ4W+eFkS1ihlmALijozvNjc/ZutQCYiJc2WI
	 1hjqWFLwg7xILRfgFiVXCSS/jx6zq1UOHPQyzszep36qXUbalVAI8X5Erb6y4X3fEE1wl
	 iqvTf0cAalACKwmhVzPn/94kXweDqFPOqd6UJyWeE4mnK/WdxmpSlOum6ywBz1BSv7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=foOnMgcJmTTmuwUX0M7FXgDSzmzgxfdS8K7ZKGHHSak=;
	b=FgTMPfzGU/2jQ3MhAyau4BybXe/C8O29HOdm8AJ6W9U7aYpJXJswDsKBrtzml20mXKFb
	 JIbEXA3wL7vXGH/9ZAUDDVI4KGrL9tFa6wa6A1vj69G7N1MTR4eYJacKRUnfePABrGdeu
	 W7Pc2uSmO5yC6eEYl3QKlgHrRWBJ9FpyL9ndvQsL+M9MyU+O4eyh5E7Bp5SmrHFkqhPYv
	 yMuUELNEQvCZGQDYJYQRF6Gdbfgn13jEsUR1Dv4L4OymIbw3zjAWMVRuGlS4+SPV57PR0
	 +trsQ4t+dDKiY9bRF1/JvI5sovhZjQI6xyzAT7RBQ4Ifi31dNDL6lPvh/5F59vR+XKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T7M9tImk;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFEC606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T7M9tImk
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd4dafdcf3so5993298a12.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171567; x=1796776367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=foOnMgcJmTTmuwUX0M7FXgDSzmzgxfdS8K7ZKGHHSak=;
        b=T7M9tImkRKoA7qj/GUUj3lyb2+Q6iVw1iQb9LPDF15Hwqm2F3A/i4onPQ+yqmst+f1
         5f5tseBHO4Mk45jig3odW77CDoR7Tp8Ge1KiGEbmAMtxpjQWpj3NfdHsaFDkzrfppa5F
         L7QXvQkjB3ReZ8JP34bTr3bhsdU36BMvgTUePz9mfN2YsFzox642W/WdW8N/N+XwXL23
         b2dchY31b/fyniU/t8fGv96STjxsnNpjcHAEA9v4Q38XO0wcyDwInJy1oHSgK0p2hwSH
         DReAsYSMWqdbpMz6zT5wVn1VDViWlBMTToJHLwARCYxFsbcqDHSvJj2Fwy0NcVPPeWy/
         Skqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171567; x=1796776367;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=foOnMgcJmTTmuwUX0M7FXgDSzmzgxfdS8K7ZKGHHSak=;
        b=yNIiYIMkiHZcKSvPWDSpNevUqospUAszZXseLMSC2SwGHIhVfiGK+SrLUiXV7tGM+6
         8op67LMwAlDNju944eLMPPJS+qN1husrS26E1PFpQHxALPDQQiZd2N39mMjL20Qsm7ja
         xGtrJfqoPz06SMnA/bLgkOVtB+2aj6RQ0g4Ksmk6gwGszQvkIZxW69/CyZB3fe22mdZN
         7+OsHroT4ii1u3puQ4RtVsbVSYV84lfbTT1YhlT7D+MxanlqsGzXVVos8y/pskuIXBmK
         zuxCqNUZ7DU07jJ1CujwCqfW93HjbLr9W8E0UyACW2HDUuDLUguBPMlWutz4Ci52OEfO
         6Row==
X-Forwarded-Encrypted: i=1; AL+hErHj6qSEOh0Ur+jQQ2KPDzL1Me38AiOrE8/Mu8bXRinjy5WjSO4AJHxR/1p578+e7W+KM6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z++PP0nIRwc+o98K+iHAtFMKVrlBlaaGs4iYTcrYf23JVXjmhdo
	18hPA6PaPEg3zWmqCGRXrliOJuWov0z3otmV4T7ZH+zirO9bpFW+sCO551r1wVKlNCXNVjOb3qd
	AiA==
X-Received: from pgcjt3-n1.prod.google.com ([2002:a05:6a02:8b03:10b0:cd8:b4f6:1c8f])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:4308:b0:3e2:21c0:3dff
 with SMTP id adf61e73a8af0-4014e7557efmr47284253637.65.1796171567214; Tue, 01
 Dec 2026 16:32:47 -0800 (PST)
Date: Wed,  2 Dec 2026 11:32:32 +1100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261202003234.2630157-1-tweek@google.com>
Subject: [PATCH bpf-next 0/2] libbpf: Skip host /proc/kallsyms for typeless
 ksyms in gen_loader
From: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Siddharth Nayyar <sidnayyar@google.com>
Cc: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

When generating a light skeleton / loader program via
bpf_object__gen_loader(), libbpf is supposed to defer kernel symbol
resolution to the target kernel at load time rather than consulting the
build host. Typed ksyms and kfuncs already short-circuit on
obj->gen_loader in bpf_object__resolve_ksyms_btf_id(), but
bpf_object__resolve_externs() still reads the build host's
/proc/kallsyms for typeless ksyms.

This breaks offline loader generation in sandboxed environments, rejects
strong typeless ksyms that exist only on the target kernel, and leaks
host symbol addresses into the generated loader data blob even though
emit_relo_ksym_typeless() overwrites them at load time via
bpf_kallsyms_lookup_name().

Patch 1 renames bpf_object__read_kallsyms_file() to
bpf_object__resolve_ksyms_kallsyms(), skips reading /proc/kallsyms when
obj->gen_loader is set, and makes emit_relo_ksym_typeless() ignore
-ENOENT only for weak ksyms so missing strong typeless ksyms still fail
at load time on the target kernel.

Patch 2 adds a test_ksyms_strong_typeless light skeleton and
ksyms_btf/strong_typeless_lskel selftest verifying that light skeleton
generation succeeds for a missing strong typeless ksym and loading it
fails with -ENOENT on the target kernel.

Thi=C3=A9baud Weksteen (2):
  libbpf: Skip reading /proc/kallsyms for typeless ksyms in gen_loader
  selftests/bpf: Test missing strong typeless ksym in light skeleton

 tools/lib/bpf/gen_loader.c                    |  6 ++++--
 tools/lib/bpf/libbpf.c                        | 20 ++++++++++++++++---
 tools/testing/selftests/bpf/Makefile.skel     |  3 ++-
 .../selftests/bpf/prog_tests/ksyms_btf.c      | 19 ++++++++++++++++++
 .../bpf/progs/test_ksyms_strong_typeless.c    | 16 +++++++++++++++
 5 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_ksyms_strong_typ=
eless.c


base-commit: ac69c149f965b55e85798e516cb66e2bceb63f00
--=20
2.56.1.987.g2ec0ab4260-goog

