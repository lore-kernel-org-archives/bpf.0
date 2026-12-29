Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584205;
	b=f3zpsJotWejn2vwjbal1+dZaeRrAMeysQ/YxFxzT9lGVaGVGZYcPivFd3+LLnxZWEcKU
	 /EiJMghslezqZzvAYdxPKa0vfiTCe3XbfImciney//DHvSh9QtlyeTu8Ct2FMpo49ZK4w
	 LmraaAG96pOABzNm3N2r7a1mDfz/cy0/z3ajigkJnzS7B9ANHkVQRFWgJtGAcg/KuJ3EC
	 HktxZQubhLZgeS+ajS2ans2tErdD9wTT2zRx88eume5Ym7ruOf8bmgj1yXlntMRqpZ7/N
	 oFCBdgD1lnsc1l14cieThLv6R/a6B+M5NJr3qcsYHrXXFo2WFvlo4wZvRQA5huER8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
	b=GZrHJecgSLqvtOUJrXbT5lzeCnY/P5SVvpItjuLiGxXVq3BhJjttj6Lk0GHTD/pRQnR8
	 pvFc+PJ35olxPZn3iTsXtVdJhq6fFBM5Sh/NdyIbcoo+QqfudOvp5Jm8VuRS6oSCVjVmn
	 306qs7BnrD0mMunMRGQQgbLvC/6wsNaEPqTA0mdOBZqVPogpinTE+39e0fTPx8cSmD0k6
	 mIPkbOaZ5uZsroWfv5vVTihO7xdSLxd8FocKm+zr0ZKrZ12Myx0gNmUAXWGnpwa04Aoyz
	 Ut6mpjg6cF/z81ZUeMNxSlDIegqRxattxtKkOU/R2s+3IdhKEHgR2dQDNwPqPqkSifA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhQbK7CH;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16EB606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhQbK7CH
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c599d98db65so830052866b.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584203; x=1799189003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=lhQbK7CHGU7BwES1ySS5ng9Yx4kkVCdrYSxyt0LkI1uYfqVGwFr6WiP72ZY2fwCPtJ
         A58TQQCZAAdULmnIqcUYbucCHJd9d8Qys3Ld3SeMQe6vI7Uww7OgSHDbmB6VMUmJXfJi
         lD2+8d0Yzdd7NEDvDjVaicrM1X8e+vsVxSofArKqVgEPklaHQnn/O3VkWaL6+/7akSW1
         IAmDoG8fpTzoES+C1oPU/Q9SPSaFLWGilOd49a4STYdT6CiIE5qfm+kZnDJUDdlGrAK1
         d/Rt3avftFr+m5cv5atAZq17XXZgjE4xN7VRCAL4s7mOd/34JvjG68O6Yy3vZeuWTxtf
         6FAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584203; x=1799189003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=yDsFNg+EH7pfzfGxWA+T1RhZIwGkpTt4fhK2wZ/hKUoc/ef8QUY42b66jYfFPZaEfc
         UNIl4TTYC8BxVwG12SOrCL0M3T6b90d6WAsTyzFPf/bOunpd8rdvDtOA5fTqU1EIvnm5
         z0qxzc4trOxfxOgl7QZSfqBbFJ13IMcj1iIoqCrHxtmHUE9C5dsPPC1JczJ89Q6zG3ZX
         bFzEXT4PDJDP2TY4qK/hFTrGbOmO0ci+300vazT7Rya+fjEQBOeiDNtRsPek3vZPitT0
         uDYG9AS+mm+SfGMp7Go8cNVqIx2Lw0KfAfr71vLd8CIEcQQlIK/JqhKGyLgKML6PTjsv
         diiA==
X-Forwarded-Encrypted: i=1; AL+hErGuRS1086aOGLcWgixc3boAimVxnKqWwGBpCG9IdxadJZb/E4hh5CmRUTa03DqG0n65Je0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcp33K+P8/+GGM8UrGDn8FGW7v9zMwB2t8Mmz2hN4Y7MbrE95w
	qqoTK9MRdWEbbwD9NyMv0R+rbplYr0bF05alpwa3F9+2e1uXeo2rBcOD
X-Gm-Gg: AZFdTZcwSp0xAxQ0wvgemSeQ5W/KNQkJgup+SSPXew38aGDpAb3Y3fEycJmUxSVaeIE
	0FBfoTsJk6EWeC7jz0kZYiEw37KYvrFkWMU2OI0Qh9/kzeYNHwxFJYMMfLSiOCy9f17pAF8R5md
	n8wxb5riTa83BTWBI98TE3Q/v5BwsBRo2HagYV4SAmQ+kx7hR0IwH86fPs2TnsXDjLfvtNwdyoT
	nO+YBrOE3zvw70ghHbIWGLoGeWUZX1IaYg4Gn1HGJgZNLU0+pspkyE2MXXxeRYSdbhJcZXQfd2p
	RD504U2c7s292uO/vXU0inxlBBCpJkbE8Rok56riMFfA1k9XD6Mp42U7aphMBWedxwktkCxdok+
	Wnp+gu8dXOy5a6+3sDvIcjV9IbQniMq+fqGFyy1iLDkiilHq6zf0cw7Tm8HtZ0ECghESvrMFijM
	o5WwxHGuOkZsttXnEAUgq7g8oxWNKpvJBGmojwnykyUeyK+6CdquSz9n0UfZmos43MuI95GyAyV
	06joXkRoy+0HDMrSac8XK6um4+zGsjdaiBemZk5x7zCTDfJI/JCHZAxwQKS6CwaYxbz7vbGYpue
	SBgvvE7AcJOJXA0Ci/OCGd4xr4KYYdH5D8Z/cQ5xHScr33hgk8bD6CM6Jr150ytxwjR7lXU8oSB
	XpP1RbDOYsciQnOiWXKWQ2dEqhZ/u7m8quAN9wOhX979kHli28KwxAb54Oo5d1mpuOaUnvbC6f/
	tn80mkISFK38EdNZ/tF+Sg9/dU9UqA97F1yUzF86pm
X-Received: by 2002:a17:907:b41d:b0:c59:a8e0:5280 with SMTP id a640c23a62f3a-c59ea82a182mr1305046566b.32.1798584202818;
        Tue, 29 Dec 2026 14:43:22 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm919317666b.50.2026.12.29.14.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:21 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: tsbogend@alpha.franken.de,
	linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org
Cc: mic@digikod.net,
	bpf@vger.kernel.org,
	paulburton@kernel.org,
	will@kernel.org,
	peterz@infradead.org,
	boqun@kernel.org,
	mark.rutland@arm.com,
	gary@garyguo.net,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix truncated return value of atomic64_fetch_*()
Date: Wed, 30 Dec 2026 01:43:15 +0300
Message-Id: <20261229224315.1656672-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On a mips64 kernel built with clang 20, Landlock domain IDs are wrong and
its KUnit tests fail. The IDs start at 2^32 plus a random value, but the
audit log shows, for example, domain=ffffffffac68650f. All IDs seen there
in three boots were sign-extended 32-bit values. Over six boots, 3 to 6 of
the 12 landlock_id tests failed; the number varies because the tests use
random start values.

ATOMIC_FETCH_OP() declares its temporaries as int also when it generates
the atomic64 functions, so atomic64_fetch_{add,sub,and,or,xor}() return
only the low 32 bits of the old value, sign extended. The value in memory
is correct. ATOMIC_OP_RETURN() uses the right type.

clang emits a sll for the conversion, which drops the high word. GCC 10
happens to return the full register there: with the same config the tests
pass and the IDs are correct. But GCC assumes the range of an int as well,
and folds a comparison of the result with 2^32 to false. The path without
LL/SC truncates with both compilers.

Use the type passed to the macro.

Found using my test setup and fixed with AI assistance (Claude).
With the fix, all 12 tests pass and the IDs are above 2^32 in three boots,
with both compilers. The interpreter uses these functions for BPF_ATOMIC as
well: with clang, 2160 cases of a BPF test of the 64-bit fetch operations
returned a wrong value before, and none after. All tests were run under
qemu-system-mips64el (malta).

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/mips/include/asm/atomic.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/include/asm/atomic.h b/arch/mips/include/asm/atomic.h
index ba188e77768b..9b246de2e2df 100644
--- a/arch/mips/include/asm/atomic.h
+++ b/arch/mips/include/asm/atomic.h
@@ -106,7 +106,7 @@ arch_##pfx##_##op##_return_relaxed(type i, pfx##_t * v)			\
 static __inline__ type							\
 arch_##pfx##_fetch_##op##_relaxed(type i, pfx##_t * v)			\
 {									\
-	int temp, result;						\
+	type temp, result;						\
 									\
 	if (!kernel_uses_llsc) {					\
 		unsigned long flags;					\
-- 
2.34.1

