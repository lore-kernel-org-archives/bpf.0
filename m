Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005041;
	b=NMwxIs7J18x8OplC9TwtjRFUDuP2qtgQFlWJGmaAJb3jLUfEpxlhHZivz8AKtRLnbOiu
	 E9mNwYBtYv+AK+3HwjW2JGzO3Zb9Y26nfvQPjSekd7yOoHH6QuocpXGZg3TpoDSHwhhCc
	 Fpg/JI9jTQ+/4w6IrZSp8IuC9INgQmUdTfmnVztqUguFNs5FGh6cHUOPpH5dfVPtYi/N8
	 2vO/LNH2tk494TWhobH2fLBJEsOQQRmLUkec9nJ9dA90DEegnH+kicIT0g136BBWZVGLE
	 ia2nmGEW1SM0qSgyvvXqMb3XSoFGU3kupCLwa5ukxQVtcTxWD3WkAbOjNuAwDosOLKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=W+zHU3kZIWlKht/Bk9nl6YJAtaNrPv2T1sDGg2I9eas=;
	b=ci+pRUB+4RyOa3+dyUs2qXG4WwoX6tslALgTk+AspFc0gPhG8qfFpnsTsdSLO5TUtctl
	 9w5m0twiGOImMDDUtRsJrSbxp9nqz7iO5GO5gXrAUF4INfI77RuqHSkyhrsnNXfpbRTfg
	 sgjjFlBsDfSh4D8eTPY5LS4PUJ5ZbDq9atOVaXPCnyfYM+bsYUxLkJjTHKX521NU1VuVr
	 e0dVRloPiYqJ0/k9QwoLmTtVCgLo6pfdURX/OjStiaHJ6WKE5A9P/ouhbClAW1/JMstsa
	 Hk41mN48bQ3ZF1G6N/C9wW19UWN6OZ7lRar4GZhMl9DHP4rEfjYmJkNdEigS/pUTLJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e78bwayK;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CAC606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e78bwayK
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso341051eaf.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005040; x=1797609840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+zHU3kZIWlKht/Bk9nl6YJAtaNrPv2T1sDGg2I9eas=;
        b=e78bwayKy1Sgxh7xPPw1cTqd+9QYAM/vK2yH0lwXIso0ePYVBXfEOxiRhhlpLcKf1M
         xisgFwh1UUgGIu6OYfEUC7QGcc3ZE8NRH1jr5ynLkQVG+83YYfsxLa6n7Wevho4AQGpB
         L+3S0JU0ZX86Qz9b+rk760P7srTlWTljJQFMiVem4xpY3He7IjB2WC0L83wCd8Jlsk6X
         mVBPKICdsse7krakpKsfoZvYLEzSlWmonVtVLeyPLcIwUKfegz3wnVzz6oVypqQa8FjJ
         Fyke9uJ4gXLCt5fivvp4hzdZdJnWuxP5qDkdN8seKeMOPm72p8UQHjQTZXJ7hcrW7Fkl
         gIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005040; x=1797609840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W+zHU3kZIWlKht/Bk9nl6YJAtaNrPv2T1sDGg2I9eas=;
        b=g2zCmFx4uAeEcssg30qq+NIptKvtTEJQ/1SzlrlfDF1ymyEyiPv7lK7hawDt95YMBE
         b5cRlJ/AFGjKeNmK1lp4u7f12ePR7GqU4HfONnmB34vWwkUntYougKKxfFeVaaHKPaUM
         mn6Qxw7GRox9+YMWr54pj0WrLTKabYb12IX1Y4paAS+L+5peKLdHuDiiQFzDjWwEHpR6
         6QiaUd36MaMamwCuXdSF8en2DmEIIcjqs7IMt+GZzqn4RdkiR1BPXazGJiS5RdYLHnYw
         /OnA2r5VYa28n6S4UT0p3OvHQYAzDOOhykZQ9DqdLiET3myd6zWZ9qc6rlPtUI3YyF4+
         Iuhw==
X-Gm-Message-State: APuU4Z+b8JfRcbax1/y18haRf/HoxJ9BxNrcwPTJp8QD7twd5X9Lqg0e
	fNkvxvdpJU4OhVymqW4aNzG2jtwxaqrQfBdFPmpD3YC2gN5BdJFGg8c5xXxYD6Z9MfQ=
X-Gm-Gg: AZFdTZdrCRiEPtEvJx+9J2zxgf7uNjbX5Dz/NsheUVF3aKGV0af2d4g5Y79V7D5Gcfy
	kqf5SW1rdwsyNPnttS/UiX4UVKRWsOShtIllShkIwNkXYgBTqh+fxMhW9PPdGXuwT103GRHCL3z
	M7XUGTXuVDF7IMsWPKt1u0BrcCS2BPs2sD+DhD7a83uE7v60mQGSA4NsjB0Oj1WLMFxOU+V3Elg
	+NIsBH4o6qDeCJsD6ftMuJZipTZqGaBHUId8AmTDwlot9A9h6fDeqUD8jHksOkWu0AvzhbHqU92
	CYYvaxm13RkZUbr4RJ2x25fMkjvI6vHjQF+GpZPBDh7sIi9go5ZcLWpaf4SZXsTHHTPmAEhxN8K
	iSFvlRD9Z1podu25xurBu7vaLy0AIoJ2voyktqOMhKwPDvxCKF50XQl2I/JyeA/3EJ2lkBILF7U
	W5p/inPUiXoqFg0xwUXCjv7cOCMd5B1E7a8c1qMa006bcfqpaRppGzxXzGt5HhJttiqxqUaYyZ9
	kca+YJYy7h0yVEFW0ptTXY4hKqwcYzEddeQNuZ0o0bdhLPW/8ULda1R3B8p3rysf6atVQ5PBNIi
	msvWnp0y594b9OLWXS/i6qRbW+TKYWK4Q7OmEgiFmUXnXTqgfrCStrb/w1nJyPPljrAaNA1GtrT
	ldR3sbYEv0LBxamA2/nRRh8S8QQ7XcwNZ1iKa
X-Received: by 2002:a05:6820:f00d:b0:71a:fdba:b5c with SMTP id 006d021491bc7-71c4cf7bcedmr2370630eaf.53.1797005039862;
        Fri, 11 Dec 2026 08:03:59 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:57::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4faddfc9738sm2305756fac.10.2026.12.11.08.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:03:59 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: BPF CI <bot+bpf-ci@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v2 02/11] bpf: Don't repeat a pass because the main program can be cancelled
Date: Fri, 11 Dec 2026 17:03:45 +0100
Message-ID: <909e2fcb2840f3be69cec44b73c574704345552b.1796973424.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2570; h=from:subject:message-id; bh=YhKCJuj9+qeJCnEgn6A+LuouMeJDFdPrAGoNGXbKlWY=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6ccFMq2+7Yq7efBAzN3q63brjXZO13nzbpM8+beoOx/LM iTMrO0pZGMS4GGTFFFlK/u9jMj5R+TvQdhk3zBxWJpAhDFycAjCRn1KMDF888kJ0jG9+2S53flXgO9 7qp+nlt4/JruCWZOXW29Bgkc/wP+HjOiP1nK0zD8hbRZv3x3p/cFvqvNtq/a9LTt7TDi8p4QIA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

When a state leaves a global subprog with unwind_exit or cancel_exit and
the callers did not expect that, the pass is repeated so that they do.
settle_late_unwinds() decides this from what
bpf_mark_subprogs_that_unwind() marks, and that includes subprog 0
whenever the main program has a site of its own. The main program is
global according to its BTF, and its did_cancel is never carried over to
the next run, so every time it looks like a subprog whose callers did
not know.

This costs an extra pass in a program without an arena whose main
program has such a site and calls a global subprog with a bounded loop:

    __noinline int count(void)          main:
    {                                     count();
            for (i = 0; i < 10; i++)      while (!ready)
                    ;                             ;
            return i;                     return 1;
    }

The first run follows the may_goto edge in the loop of count() before
the trip count is known, so a state leaves count() cancelled and
pads_late gets set. settle_late_unwinds() then finds that count() is not
cancelled after all, but the main program is, because of its own loop.
At log level 2 the load shows "pass 1" after a first run without errors,
and verifying the program costs twice as many insns.

Skip main programs in that check: subprog 0 and, in a load with several
programs, the other entry points. A main program returns to the kernel,
so it has no caller that needs to be checked again.

Fixes: ea1cf56c9174 ("bpf: Refuse freplace on a function that can unwind")
Reported-by: BPF CI <bot+bpf-ci@kernel.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/verifier.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 6f25a6bb9780..fc5015bbf18f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -25063,7 +25063,8 @@ static int settle_late_unwinds(struct bpf_verifier_env *env, const struct bpf_sn
 		/* The walk did not finish: keep what the states of the pass found. */
 		if (err || !env->calls.marks[s])
 			continue;
-		late |= bpf_subprog_is_global(env, s) &&
+		/* A main program is marked as well, and has no caller that expects anything. */
+		late |= !sub->main && bpf_subprog_is_global(env, s) &&
 			((unwinds && !initial->subprogs[s].did_unwind) ||
 			 (cancels && !initial->subprogs[s].did_cancel));
 		sub->did_unwind = unwinds;
-- 
2.53.1-Meta

