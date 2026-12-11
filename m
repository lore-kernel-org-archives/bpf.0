Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968248;
	b=ZPx3T6lS3uBDj4rJNa37syIqVkwcnp3znf8U+ns6vaQ9P4IId00x3ACb55g12hExfwb3
	 KvWyEoDl7oJ8v2X0cjIECgRFGgChY9bRaZUTCXAf2OePXRlgVvwy4zKdkNLyYvz27iHsX
	 ptxbjciy594Br7l/WseqzWgmQOPyHtXJxmqn9L/7IX+pavimM11Vqh+g/o1c0daxW/BF0
	 nyLMq5xsXLg7V64WQXT2Ft4SzuiRlK3N30PGUUhHpdmVaYTTaLyIXmwFt5ECTd0IOCtO+
	 sxRwDmJDMoXSA58nHOei3MF+GBJxKA/FasOel06KIyAAWJ8xjW4D6d3xnq20fUujfGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=sE4UUHkNS8bBe5poOXDLxozfyHA82QBmZdBiGqRpqsI=;
	b=oI7ZCANknI1xPo/3ff3v/Ci03EXX4G4ZtwlvY1RaRuiHqD7IkUq+PK5NdENEbPxw3tuj
	 7m+1/fw3n9/ghUkw/dpmYiKqj0Cs6erSaUszjKImetKERspXOlvkcsoLdBY29M/6CkbZT
	 sCBtyAcRhgl702XIryEGgO6/ljyW6517UbsTbj3VKbBXitHfWNuOVLppDDAlGQmgtzo0l
	 XVrdoSw9rdJ5iDUkojbU3jDqU9EZ3+XZehTOTUp07rN1O0do5F7iTcR3TNRb63tBe2b5h
	 p309GhLhZcscPdxrzUd0n9RfEvagIlWjFd/88KvTeyF9JTE3ZXbWWEXzCCPQbln5rAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AyxP8xX;
	arc=none smtp.remote-ip=209.85.167.196
Received: from mail-oi1-f196.google.com (mail-oi1-f196.google.com [209.85.167.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE00606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0AyxP8xX
Received: by mail-oi1-f196.google.com with SMTP id 5614622812f47-51f2e9e6987so238515b6e.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968247; x=1797573047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sE4UUHkNS8bBe5poOXDLxozfyHA82QBmZdBiGqRpqsI=;
        b=0AyxP8xXAWHoT9YE0u1EWE5kWsxIA8xPgfztNzWHUVnVSvh4mcVy2qJcE6CDztRAz/
         yimeEpHKY1GnQUH7xEznMNUEcGlR8pzKabF2ig6ZF2mHOaAZQygHyc1zn/Wjnq7YIp0J
         fdG0j0gxjEc6Mgb0m2Qrlrct2P2CA0Ou37bP5TSdpCxncy4PefWLi/KK0ZgYsFr8vC6t
         l/im5rR+aeEFagFKc5bL1Ys+FK3q7uzObRXlsEyBp4Wr0o7yz+OdPjQ5cnQrxAmfw6SB
         SudBfJ4WC98DPvVtKRWDqESAjg2Rlxjty5d7fXQFB5rYSCFnNIvdOwp8uti1Et6TEcXt
         ietw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968247; x=1797573047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sE4UUHkNS8bBe5poOXDLxozfyHA82QBmZdBiGqRpqsI=;
        b=MCkYaDPHPY7SdaVJohUZKJ++fF9mzC4W4F0tDxojQF4WQIltRdtzuiV9m8ofErTrzS
         OUWp1D62UERDlNIZ2Ubus5H39BeD/Px4CnybEZOMkHpqRJoPXU1hJ/6I/RW57c1yEoQL
         R9zjmsIZeF8TeLBDyD8PL13+rcSkO+ercwaiotEq17qPo9ryUYhMbgQgyc62JdPE/4M4
         buCN+9wo3bz1XtQXgrZyzouLibcT30h2zOYPlVGl0GC6qLhbxEpsDQDUDfcH7FJimMWW
         CoI/p+cZSKuzgg6mt+cMMKhBnZ5M3XQy0NjWZ+s8Z26PwffAocCht4LxURmXWaTGTuaA
         26gA==
X-Gm-Message-State: APuU4Z+n5v4VubH5awRtVp5T1ce2pV+bS+lAmCZxCzixxM211TyZfpuz
	n6EN57CR3LzPiK9QUV3STuI70fOSAg4rHarekOrG+qyUQ1nL98nUFEWFe/4fklWKNaY=
X-Gm-Gg: AZFdTZcpf6K7y/wP8BnE00TnOtYrSXUS7ZUjZLcgC/DST/wTFXyfMzxyvIB6llfcjCb
	aWk0HaDmkz33NmQR7mor4iECboT+CChNSjkMBfJH7lGbBL++VyxqrccDGdVf1ew/KeRsF0O9v2Z
	HPUfggVa2XxO2AWn99qOImIYKLzn2Xg6fatLMLIG7/eiyltTwi2SrcZp/4C+GSB0eGkv7EaKQHW
	blTvnkQ7C05FI5q8BhdcgWH3DbLSQcVdfk37hpf2hznLvlvgqJaavAdwNcCmW4GFPG/PFxDxyiF
	O+6Aq0fWWfg4lmHY3k8/cWr7LVfhzA6ussCr/FX7zpD8abKYXbV7/fWCd5GFf88GrUsDoJyQPxi
	rUiUcI+QSr7KrHTD3pb3FiqiiH758NJq/L0b70bwb74tyQD+np2tiNbaf8JKYhhDNGiGmrVrCtr
	VI0dgudo5DJpLA0yPe0N/mj/o8bjaJxQwM8gcYBM6OSJv87azMXhIHTL978o0WiRGFKAn8aC67O
	MFF8416mFE9WUkYyG3B8d6PfFFg3BHPj5zGOSq3vJXwGQzEtkoUe3UtZi2v9vmn+kq24W4x9CJX
	9KbTnIXriRmyZP30CQ+ZH45HRRASrbKqpQSlBGJnlMJtjmJgmoZUuBFkmVFoxQ75hdiRf8OScsR
	KszRDLhVCr7LRSiOh0X1ZJ9HZKAJxXsxMkSHG
X-Received: by 2002:a05:6808:f0f:b0:574:4cef:ddbd with SMTP id 5614622812f47-57fcf528991mr347573b6e.39.1796968246876;
        Thu, 10 Dec 2026 21:50:46 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce091947sm425754b6e.4.2026.12.10.21.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:50:46 -0800 (PST)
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
Subject: [PATCH bpf-next v1 05/12] bpf: Log no limit after the error of a pass that went over its budget
Date: Fri, 11 Dec 2026 06:50:20 +0100
Message-ID: <420c98d7eb526b89203f7b88c13762da5d4f4917.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2403; h=from:subject:message-id; bh=u5KUTA1KcNOo/6/JMn7AL2+lOp8FplP7J6Y1JHkQW3Q=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r3Xz+pmJvJM+ZR846HhFgX13+pO+za82m3SFGmjv7VJY 7DW5o5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABOpUWZkaJ194SXTovqI5fP+fi3+r8 Y/1bjMTIFDOOx79o5X9p16bQy/mLcf3uNzRD7lVjPH/0d9C+2yOZnU/2d80D31q8DNes5mLgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The level 2 log of a pass can end with a limit that the pass did not
hit. A program with two loads that fail in pass 0 shows it:

  r0 = *(u64 *)(r4 + 0)         <- on one branch, R4 is not set
  ...
  14 times: if (bit i of r8) { r6 += 1 << i; r7 += 1; }
  if r7 != 0 goto out
  r0 = *(u8 *)(map_value + r6)  <- fine if the values of r6 are apart

Pass 1 keeps the 1 << 14 values apart. The first load fails again in
it, then the pass goes over its budget, and the log has:

  pass 1
  ...
  R4 !read_ok
  BPF program is too complex: cost 2630826 of 4520302, memory 59178 of
  271657168
  pass 2

The first error of a pass turns the log off and lowers the limit on the
cost of the pass. When the rest of the pass goes over that limit,
bpf_check_limits() sets over_limit and prints nothing. check_funcs()
turns the log on again and drops the limit of the pass. Then
bpf_pads_note_causes() calls bpf_check_limits() once more. It finds
over_limit set and prints the line, with the limit of the load, which
the cost is below. do_check_all() leaves its own message about a limit
out for a pass that has an error.

Call bpf_check_limits() in bpf_pads_note_causes() only when the pass is
not over a limit already. Then it reports what it is there for, a walk
of bpf_pads_note_causes() itself that takes the load over its limit.

Fixes: 3cb2e97f646c ("bpf: Record why a callee is cancelled when its call gets no landing pad")
Reported-by: BPF CI <bot+bpf-ci@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/pads.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 78ee643ac2d1..95a3a86d1297 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -3764,8 +3764,12 @@ void bpf_pads_note_causes(struct bpf_verifier_env *env)
 			if (plan->failed || (plan->used && plan_rejects(env, plan)))
 				note_causes(env, i, plan);
 	note_causes_below(env);
-	/* The caller checks the limits before the next pass. This is for a load that ends here. */
-	bpf_check_limits(env);
+	/*
+	 * The caller checks the limits before the next pass. This is for a load that ends here. A
+	 * pass that went over a limit after its first error has that error in the log, not the limit.
+	 */
+	if (!env->over_limit)
+		bpf_check_limits(env);
 }
 
 /*
-- 
2.53.1-Meta

