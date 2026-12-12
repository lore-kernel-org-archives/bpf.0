Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034208;
	b=IBXw2n1rPD3eens0f5fvJnWPSoB1+rfhIlhvVsOdFoXpxrT/fNF0fv8ox9g/yNV/4hDb
	 03r8oH2UVbaKMmjc+tygGIkszohqEk444xjYVYYvagCHZYO3l7WNyGY+ch1zfsfHwWANI
	 ixnGJLM7e6hL2BRBFSHk7L+ZcSWvjeFc9MhKTjs2ZcFsEl71xkBRmuTMq3En/RrNP8b+y
	 13y7jnISgJzQ/YfzFQ1Y5q7jUqnwM6WmPDzrj7O1KjafEUD0n9HR1batfzREvDra8NjA7
	 b57Aoe22GWtnPj1m03Eoexrwfq6YRDJiE0zBvpEyWiUo1bx6Qr1sIkRGjRvwHANxPfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=KayRfbKp1oIG3gp1kHo5/Ap1PCQqvEBd+uxHhkdZdVo=;
	b=zQvbln8VWJMfoEjoOdgYfkKR7aKS21gOVfNqMXnYEx1/XAXRFwfgJjWkURnOt21TV8gK
	 /duvvDoSpGnneHpoQtvfLoeBwoMS5vlbCKb4EG37D2L+YQNyVFKib3FQUxE/RQ+BVojBa
	 QF/KbC1OMaHdWoaLp+OwNKJSP/+8e6kZ0w0cKCELsxsU+iUI9ZvrRtJHURd7ifa7dFkuR
	 CtldgLsAc0vaDafQB1/BxpMutO6z8vyNPy0FscrOaRJmiVvm5TuJGtRJfWZ8prRZ9ZUlo
	 tvildbpjLKxBlnEAbDyYzHhmNjvmKc4exCG9pmfi2iYYjMySH7fGGV3C+9z3mSFOB6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kluHuCV3;
	arc=none smtp.remote-ip=209.85.210.68
Received: from mail-ot1-f68.google.com (mail-ot1-f68.google.com [209.85.210.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C031D606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C031D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kluHuCV3
Received: by mail-ot1-f68.google.com with SMTP id 46e09a7af769-864496f9cffso865633a34.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034206; x=1797639006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KayRfbKp1oIG3gp1kHo5/Ap1PCQqvEBd+uxHhkdZdVo=;
        b=kluHuCV3NXMDla2L4DGHcjNYrfcpIwqHEEO7bFdIpcpv8Ad1Tp6Qxxg6usussQCTOj
         6h+tjQML5QXGO0u1EZuoRW5dKkrEZTlWTMjTKMCqXc0LTpVeLkK0GyO6rgFORCnf96C9
         +NBZLHWHnFhS50VirSnP2Wt/CneC2jC8EwZxQPbG007iCYhbk4BWOPsjFaMdu8mABYT0
         MWfqOfkHI62kLb2nvvFla8sKlyISyaIro9Lyz+eXa+o7tQGyZs0ZVPKrIq2xFJ+lnfro
         CPk425NyZOoP/5xEgfgJde3ohyTQjoRkUzDy0o5AclZAsYyIUWrwCjeBy7lavVbmWTQ5
         2m1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034207; x=1797639007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KayRfbKp1oIG3gp1kHo5/Ap1PCQqvEBd+uxHhkdZdVo=;
        b=Fu22xt470nKFT4KohFEKSZHm4+lJMS/sSHvz0i+4ajsncTQkiggMzb9z3g7AlN5QD0
         SWiVoQ2UIQBMoXuT5Jwz9sjJCkA5LB+SVnPmvut9TBlFBt+0gqXG1v708o4qxEg07gG5
         cJUhizqLVBvuUhRsQM57QrnX163aN1gX0UEbQlHF86Ix0Nj4ynMMCKDc3fGQDo+KHAYV
         sGMwc61uxLGkVdfx0+iVMNub0+5t+LguVTWAX9gqLFukRkfBWZVgBWalBtIn+osERAcG
         ofl24xvwht6yrgIJA0l6OwExXR2DYAYGU9cfhmMFMDC6wZtcHlANt3387aVp3BzACbIb
         C+Ow==
X-Gm-Message-State: APuU4Z/fLfcdY7YO1x4yGLRKr3jpnrFJEoh6L3MLaW8R3bqmo/OJqhEH
	+JTVTICEvlTgB+j5N92NDn4al8ufor9YbR0vJYujapMxn9cWzVZOJ3toCqLZl/6DY6s=
X-Gm-Gg: AZFdTZd45TKFxyMI3rPvjNp/eya1FpITCcYfhdYjbAa/zuYsmPv03cltgaEKJPEHKgC
	heHCP/ZY/J7duDtDcFTEuKLNVrRHDmGmVM2JxYXOWLgGeBhoITGPdl95gYCW9M5Apbs+u4aXERo
	oNaYcjuoMkLcVPLumrkbSiwfSMgY+FyfDsQisUKyWGwqtLAYUgTY60KbU77fNxkPm3Tl2++vsE4
	KRkllRJgVFNnbo/QUzFgWyUigwaYz0QH4UGlawmY9HQ72gSWz2gbL922bw023EL7teeWRO997p2
	jSKxoIDgRV/tAnvrn3O5eOAzmO++114QQWyYKGr2l8HECkm0q/W05iE/8T9Ira3x4vbr1EsrieJ
	7c4JAy3ce6+t/Pt4mJg98mag7kYVuLrb0XHlAJCPHmc8P3WVHl0IsKwmfVNiAohAMcXp5BP6tkt
	kaA5B8W8AzL/cVySqCh2frTK1oE6rVKtUTyU2iJB/U747CJ60di5RsmyUryavNICb5jEmsu+/bF
	21AC/DsrRi0DCtW560/olx9daicmOjWqMCQnC6YbF7yiOeMy30lwa0QzOuRNQjmcYu2nRumuv1Q
	+b5cxTjSOntMXUUGQYq8ETIFjQqmZMJVEA4RXZuSPAIlvD2v2L8FmkdSIcTVXWT7tozfE/jvczW
	NFKFfgEdwmTgnZbH+xbAayNFkQOshB0hy+a2uQMD0PoE62nGH6BcMHACXhw==
X-Received: by 2002:a05:6830:4126:b0:862:c9e7:2d9e with SMTP id 46e09a7af769-8646be59d48mr910056a34.2.1797034206634;
        Fri, 11 Dec 2026 16:10:06 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4c::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd0fcf2sm114513a34.7.2026.12.11.16.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:10:05 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: BPF CI <bot+bpf-ci@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v3 06/12] bpf: Fix the reason logged for a callback that cannot be cancelled
Date: Sat, 12 Dec 2026 01:09:40 +0100
Message-ID: <2dd6d1b750d250729ba67d1bc8e56d1cd0752ecd.1797033492.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2597; h=from:subject:message-id; bh=spo+VrNglORbHuNBijfrd6CG4Dg232J/QRJmIAFvlQE=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumT3TVPc97O3TWMNds0J/yWTVK/2Vu6szMXcVzGw4KnFax nr68o5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpADd5DyPDn4bDN4x6FfbO7jdTMfrt7S HU6SFkfdFyjuLUA+oGk4InMvwvT1Itl5XNcO86In8qNFL57cG9TZ+6X7D/FN8w8dTs1SqsAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

At log level 2 the verifier lists the functions that cannot be
cancelled, and why. For the comparator of bpf_rbtree_add() on a node
that contains a list head, it prints:

  func#1 cannot unwind, the call at 14 has no landing pad for it: its
  may_goto jumps, its arena accesses are skipped

This is misleading, because bpf_rbtree_add() does have an unwind label,
where it drops the node. The comparator cannot be cancelled for another
reason: the destructor of the list head must not run under the lock of
the tree. subprog_cannot_unwind() records BPF_STUCK_NO_PAD in both
cases, but the comment on that value and the log message only describe
a helper without a label.

Reword both so that they cover either case:

  func#1 cannot unwind, the call at 14 cannot pass on a callback that
  unwinds: its may_goto jumps, its arena accesses are skipped

Fixes: 06fee2f8f7ce ("bpf: Log why a call is a site and which functions cannot be cancelled")
Reported-by: BPF CI <bot+bpf-ci@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h | 3 ++-
 kernel/bpf/pads.c            | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 7e5e93963b16..9ff88b5e1323 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -521,7 +521,8 @@ enum bpf_pad_conflict {
 
 /* How a subprog was found to be one that cannot be cancelled, see 'stuck' of bpf_subprog_info */
 enum bpf_stuck_by {
-	BPF_STUCK_NO_PAD = 1,	/* a call passes it to a helper that has no unwind label for it */
+	/* a call passes it to a helper or kfunc that cannot pass on a callback that unwinds */
+	BPF_STUCK_NO_PAD = 1,
 	BPF_STUCK_CALLED,	/* a frame that cannot be cancelled calls it */
 	/* a frame of it that cannot be cancelled reached its own may_goto or access to arena */
 	BPF_STUCK_AT_SITE,
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index b1556dd16c3b..2068f1f76009 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -3780,7 +3780,8 @@ static void print_stuck(struct bpf_verifier_env *env, int s)
 	verbose(env, "func#%d cannot unwind", s);
 	switch (sub->stuck_by) {
 	case BPF_STUCK_NO_PAD:
-		verbose(env, ", the call at %u has no landing pad for it", sub->stuck_insn);
+		verbose(env, ", the call at %u cannot pass on a callback that unwinds",
+			sub->stuck_insn);
 		break;
 	case BPF_STUCK_CALLED:
 		verbose(env, ", func#%d calls it at %u and cannot unwind", by, sub->stuck_insn);
-- 
2.53.1-Meta

