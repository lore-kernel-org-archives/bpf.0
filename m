Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034195;
	b=WgIOAIxliw33qP2LuYi4PNkV7poV1AwefzBtSD6zokU9z250wWgsvQSD5xrLNDWRj0PM
	 +sOEzTO7qIR0Jd6UvKRruBPeTaeTXE/MYp/silU0T+QyHATDVlXd4aPQ5368/AImaFiyY
	 edP5OVvRO1rXtMfhuRrpcDumn6kIxMnGb5kNE2tkqII+iyeSExwnnirAIR0WmTDWlsCQW
	 DDb0tvXHjfvvBt8ZbfetRtktj05m6YPFwYWF5nKNtayTQ+5dZzt5Z/okPlZGP5zzAoNWn
	 DR5aHPxNZsImkNujSG7f2fNU/p43PApXkugiqLvWUGax6BxJEW4kOc651+MZvX/mU9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=W+zHU3kZIWlKht/Bk9nl6YJAtaNrPv2T1sDGg2I9eas=;
	b=uGGe0dS/xofk+GZ2AcWprNmxKTKL8RMCfG02MNhHeAkZ6QWqHk9oVMoUgD2pS9r9R7yE
	 bYsfvunjRrM1yKhI6m+5MAQlL/0dPH6DaV3rrtf1mZnSqKM93q4cqZaypEjbe3kpa3rcL
	 tcjbMaQKs0bOTj+x8EXGsPCadjmpvvY+OuSLe2GJUEqx/oxrVJjmOz43erKCwlyfqm+ux
	 ffK4FUCDgwdQx9Lo4dwa8MEpVMTNq5sOZ9cFdnFSwrGGTKuB4wMmXdqtl9V8TOxNbMTUQ
	 whWuO2AtTI7N3aOyB5SN24TsLHuQJJPGlW5n0dctL7rDvF2VTqWZ+HZlzw9v3ybJB5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYCaIyb3;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383C7606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYCaIyb3
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-849c2965b9eso430883a34.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034194; x=1797638994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+zHU3kZIWlKht/Bk9nl6YJAtaNrPv2T1sDGg2I9eas=;
        b=IYCaIyb3PWWx206O+j/MTXeUHLFNVC4WpNF7Zibp2+u0/I6RA32xjYyG6SEn1DADke
         cc+UmECGwwxY5xd6m7xpwzUM89Vzt5io9O/29msvTvtahgwTVkJt+Q+4FE/Q6ZLk5Xjs
         hJFT59T4qnIYAr6sCUS/sVLAJcGgI0EtJ1ZEwg1S2/NeV4QtitPImGo/jYNNdlwYzFo+
         eh23mvG3TKazIS0cLx+KtR0xFnFOO/vsS8nwqaRoTVSsCJZT/CdlKG7ZWFyio7/HTRxn
         TFJ4AsSETaBwd/M2PAI9Y9wsWMG6T9QYXWE0bujI6KWDCVpBeAdkc27UDJekuvPFxtcP
         +V7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034194; x=1797638994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W+zHU3kZIWlKht/Bk9nl6YJAtaNrPv2T1sDGg2I9eas=;
        b=H22Fs3WY+mThinMgrDr3kZvfmGxSnCFwvYwhw49ZNwal3u2XXkk7MsenDoWPZnTgRa
         +EADUh+9Slcl2GK7wYLE7U3A0eGBDUJiRdsA/Nq4bGzl8U8Vs/u/XOvG79dsbwBLEEjS
         eJzgRuIqzAiuR5xhgHnHKAf/5KEA1awNoafJ/G+xMNH04Ly360wEEd/Iszejg25IIm7c
         N+KSqjpfJYO6Xoxw69/H6yASya0EUlBC3x/uisgbMtrYP4Q0Xj7dfTXXDuRrSEhB50UN
         bFV9ab0UcNdZRSTkxaZPEh0jzdiBsuuyagiHyte6IrxEYFX0zPmx/f14qXqEDS5GHDXr
         7VMg==
X-Gm-Message-State: APuU4Z+NqHnhh24G3kpmgvA240wx+itktUOTz+3voVZstJSTn3i1EmxU
	Ju6YPVs056QTvTnHcPC7zaXEspdGtPnLL96DI2LuQhOSp4Fc2f93eAzbec/B+QmfZ2w=
X-Gm-Gg: AZFdTZfggYz+MooImF4K9nklKAm8qrA6wOPWytx1o48U5bTldMNKmmwZRfLwYXM6rx+
	5k2vSlL3hCIURoaiR7h8Bhvwa8yIuX4MdMeLDysI79+x1OkZUj0+11qZXsaLiIZ0OaO7vuuy6BY
	Z0oqkfV7zWNdZVd8mPh9OItBa3pakWv85mfnKgkfWYd9E44yCLGm6cXjMGr/7BWCYZv60rWG8OM
	Scjo6fq5h1pwrENvsBTadU5VobN9guWrOZwORpSfUAp02pHXkgxfueic0S3X9Yk3p8AnIzb8IwH
	W3yc4MUJ0r1LDpUFV0X4M3vWfdqsZ/0jbXZuiLMLQ1cKTxkOV7scG022F1N7w2HMxXBuxG4VDSY
	ncPjNjdboDXXPAsVBizTuuM9PGFN3Br+UysN+iw6lHbnCOGtxS8lCGUPOp0dAhJGj38L0Pk2obS
	6K1AbaS5pZqUxAC8Wv8w3OCzppwZNmoBtZpNW9eFTJy61w9Prr1XYbSHd1jSMFq0a5o8iQ9gLQw
	DB/hoNUr+z5aDHeswYd5YTV4HKCwEBsAMTfyjjYphG4JB8yF5na3QkMJ0ji5eSmQZ2pDZfem3sC
	ycujXg3iN23aJe7ET1taQi6dwDmq1SuM5pWbYFzmmtQ9o9XRypCUio0S2vIkYkUuxF0ASXXTIcn
	IZV/EM8cK530ngSACPE5rAB8q8lJ095+z+pdU
X-Received: by 2002:a05:6808:22a8:b0:4e4:627a:e0a5 with SMTP id 5614622812f47-57fc62d09d6mr4914056b6e.40.1797034194016;
        Fri, 11 Dec 2026 16:09:54 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:56::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe712f772sm114611b6e.7.2026.12.11.16.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:09:52 -0800 (PST)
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
Subject: [PATCH bpf-next v3 01/12] bpf: Don't repeat a pass because the main program can be cancelled
Date: Sat, 12 Dec 2026 01:09:35 +0100
Message-ID: <ffcbb1d0d5b9e036cca6122c40bd76f4ff9f77a4.1797033492.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2570; h=from:subject:message-id; bh=YhKCJuj9+qeJCnEgn6A+LuouMeJDFdPrAGoNGXbKlWY=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumT2TXm/ci89iyHjj/+e8w573d0eW8qt673ztHfFlbE7xq eZV8RykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACaSeYnhn431jvzmRf+8Pj75POeUDJ fPmslmGR/VrnT3KAVO/GUoGcbwP+prg8KfHTM6NTXlWJ51F2dypNzd83yV8JJdHN7CMhZWPAA=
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

