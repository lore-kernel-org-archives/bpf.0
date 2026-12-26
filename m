Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291307;
	b=M0Znmq7k9ep0524F5Jw2bWEiypMUe6B78GkXFNMdWfYxCIT2P1Rkiix+o6FQ/AncmvAC
	 l47tzQofcPeHZY0n+5yIZZwpTdMIfwVXP1ukqx+rR/BUZy2lqcD0wA/WDa7dzXefTqUG1
	 BQa7iXSAVngu+mGEupooB7W87mdrLGPE2j2Z9zwjRyVcR981Wh3jOVZyLtjz72AacUNo6
	 vyhaL47KhBBBwXahYh8PQS9HevS2J1XUnbsozgHzP3gLGfOEEOV5h+GD2Dg76nz07cfkk
	 YjoBX+yiMJo2xNwPBIJzStkbt/odw55REsgQ76Okp/QsbRrplhqPEgE+M5HYN2vK3+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ly996NJlacXc7IB9qhsmWSgl7AjFn7AZeO1TBvd5wUQ=;
	b=yiQUNq8Z+clxdR5gj9gwDKtvqikVif+vwZmNQu5Ta0Agm77Nfk6NSFAfUuokGUL1B2gV
	 MXGpM6VBS/8bUDKJ+HT1xBte4YimUlJLo4bXLjJW/Wk4ZEtrX2OgE020BpRUOxNSC97A/
	 0NRvEia5dytMPOWLYr8Cu3iB+AYvw30L1do0cRlXjj6YYM3JSlc/Pe5Ok5vqlH8gjqQc6
	 bzhDBUA/ffTCmIuPfdJai732e1brw0eErlvdlV2OrA+eALQMeXIEQnK3UwmMe4EB7i5rT
	 TY1C6q2LQi6SjHyvNSFowHTtQYbyRkrqZ4uvHWbTHLj4PguJKge02OM6mzB/y+pWN4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=bL0SYWU1;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEF1606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=bL0SYWU1
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so21220555e9.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291305; x=1798896105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ly996NJlacXc7IB9qhsmWSgl7AjFn7AZeO1TBvd5wUQ=;
        b=bL0SYWU1RmAQ2Y27ou3zkg8a9BUEHVLe4TI1SE0NjoqEPF5QHHDR+VyrNZFKaRPPdr
         nWslHe4DBuPCZcM2PkcRIlfQ5FEKjRfm0tHFv68pSWat7aW0u00jU1tXJ4UZZKFzO433
         WzoHFDs8NsAti4d8OpXGQJ5P4VrcSwDVIpa1CDHV3TchI5O/wg6brjMkxrRXIRFIzK4/
         2hWxBY0QntNvNZOOQ4n7prWhFlvIVCd5I/Gd1sQNVs5IGZ2iGVsUkcW6CwnmtGyJJoob
         NzUoomwhdsZ99Bg/usXGEOMFdpfgG780R/sweumsPmW51l742Lcaj0WFkd0LRFZBoPbk
         5z5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291305; x=1798896105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ly996NJlacXc7IB9qhsmWSgl7AjFn7AZeO1TBvd5wUQ=;
        b=BztC4dLeQJeneHqXoNGSPTCVgiwIy5AexBOSeCepLL3Aisc0wvuoiB7Z59xZiX0Zrw
         +7tVEw+sGIz2JnwzCrk/3ZeIKlCwA55pKJFMLcQXuq5SgAoz6POLGYcj0MS6cifsdGPn
         zwRmUDAypxxy4bofjk/nUBGvsJteR1kPnlpd2mSl2+2Ae4AZfFPHKaHMFoUwVKJBfIQo
         jPoLQcFg7qROO6LrdQPw1zAuXEetOxquV6b4uEig7cCQt2+O/fEAL8i0U/Gh2KwNli7N
         aPsBQCMIBoax/zLgYAaqw2mDC/3jrjbNMPTY4+lfKxvSZcf9VrgTEQMJDNsnuhpNcFHP
         dRzw==
X-Gm-Message-State: AB4q+uEMGSidBOW3dSyo9c5tT2xY1p3+L73x0weBsDtW44nFZ4tNBzjr
	2RDho2qcpJ0XfVsY6OZlpyswYyNc3f2Tl+BwRfXj+DnR0mQZNfOFulQBP0sqfLUvyD3hPUMBUap
	hf1kj1N16OwA=
X-Gm-Gg: AZFdTZerEQgWty9pXFGmp0Nqq1dtfUtfZGSbERRi1uEKIbTzBtlqftZjnX5WoeBe+Bl
	D5Wo3Vtua91mRhyZWiTmxLGvHgXNJXm1aUdbTe5dvlJ4cw1K8iCS1OfMG68BM2jVS6TUUL49sVu
	xni/qBQGLqKxmBRoz+j0q1LWYwsRpZCFRhZZEkV8Gf30cufkG6ouPJ7HLGpPh9+0WCZz4JumL6W
	1BdOMjahh5WvWQHfUQwiflB8Z6QgMRWp1605oNMYVrB+QldXehRDdVMBeGLdS0bMEoaJaxr8ESS
	Y1VZtBv//V9cLd0B47zl/1QufUak/rnZTTOcY5Ei3iwVtjhRFp0lEM6YtHk9yADuq/AoXbjQo8q
	r4cfj1sv9+7unt3AyVqeCv6Zrjdd7Hxr5jD23WnfUalCa/s+fZOZqkWndwpqravznszJ1ZFo+jh
	72D2nb0pBVcQjDzjCv2oox4WTj4CJsKk8xbHogYJOnfoj1r0cPJjXFk4p+0YsDElai7yFi5R8F5
	TnewF5lDp2Qfi+IFVBrzBzlHlG5yKjEgqgjfIvRFBCbtU7oGdxYxdJeeNWlZlCXty8kmgC9LkLF
	1UNrBNcXXEn/tmXMy0wk3kGyaHgE5EKrg1iCTickqjTiqd0E1mmh9Ltn7Tcx25zwNZwjVNHKOcS
	EQpyjiRSMeuBiK+O9nugPqfl7sOmhx136BzOBf+Zz3PMsCg+USjQv3hp1ej7wff5Ngsr9aESp6P
	0VfGeap4CjdiSlSjq4qjJV6FLykR49yGWf5O2F/2e/q9nhYIX4mWqIsEHBfEenwuYDqL23uT8pd
	htAQlZYaDMRjy4RiRgdZRaycTwDfid4Mf5I0RUXC69RGSoY
X-Received: by 2002:a05:600c:4e87:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bdcf8bffccmr241586045e9.33.1798291305118;
        Sat, 26 Dec 2026 05:21:45 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:44 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>
Subject: [PATCH bpf-next v2 05/15] bpf: Add a constant to a scalar without a copy in memory
Date: Sat, 26 Dec 2026 14:21:16 +0100
Message-ID: <20261226132126.95296-6-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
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

Most equations have a constant offset. To add it, scalar_add_const() makes
a struct scalar on the stack, and scalar_add() reads it back.

The later patches change what gcc inlines into the caller, and this struct
moves. On an Apple arm64 cpu a read in scalar_add() then waits for the
write, although the machine code of scalar_add() is the same. In a profile
of the kernel, loading the programs of tetragon takes 0.8% to 1.1% longer
with the whole series but without this patch, and 0.3% with it.

Keep the constant in registers. A constant has one value and no step, so
the result is the same. Both versions agree on 300 million random scalars.

No functional change.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 kernel/bpf/equation.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 037258e01b..7e08e91065 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -76,14 +76,27 @@ static void scalar_add_scaled(struct scalar *dst, const struct scalar *a,
 	scalar_add(dst, a, &tmp);
 }
 
+/*
+ * @dst += @off, like scalar_add() with a constant. Most of the equations have an offset, so the
+ * constant stays in registers.
+ */
 static void scalar_add_const(struct scalar *dst, u64 off)
 {
-	struct scalar tmp;
+	s64 tmp;
 
 	if (!off || scalar_is_unknown(dst))
 		return;
-	scalar_set_const(&tmp, off);
-	scalar_add(dst, dst, &tmp);
+	/* see scalar_step_add() */
+	if (dst->step != 1 && (check_add_overflow(cnum64_smin(dst->r64), (s64)off, &tmp) ||
+			       check_add_overflow(cnum64_smax(dst->r64), (s64)off, &tmp))) {
+		dst->base = 0;
+		dst->step = 1;
+	} else if (dst->step != 1) {
+		dst->base = (dst->base + imod(off, dst->step)) % dst->step;
+	}
+	dst->r32 = cnum32_add(dst->r32, (struct cnum32){ .base = off });
+	dst->r64 = cnum64_add(dst->r64, (struct cnum64){ .base = off });
+	dst->var_off = tnum_add(dst->var_off, (struct tnum){ .value = off });
 }
 
 static void scalar_set_below(struct scalar *dst, u64 end)
