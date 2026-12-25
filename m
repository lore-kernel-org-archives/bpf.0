Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204214;
	b=PVgzVVdX9WK9Tt9hkmVRcX9TrcWF/vvdHWBLWZjLOuQyrT0FQP7Qb7BhPdA/S7hSLBIE
	 0QQ0mXafvV0puOxyrurhIWP/ep51jJsSQzSJHbvdgiReBgMnlefVG8Bwlah8qg3AKmT0+
	 BQ3s//Un6sqst7o/5qpbSAXyNGUvgEiA9ECjjvOt14EIinnk7eTZThYMqNt9MvASktUZy
	 XtgUUGCxOxrRxT7u5bJcHAWyUYQu0wGWtHPildre2CXEXOZnjaWRpbmBx7R/e0CkEprfX
	 77YpheDhnGSHXYhVDQiWb/NKJOt2/mwuoYJodYFjcujshnaLftHiCYnb1gQ9qRujYrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oihTXMv2nzAXypyB/u5wPm4rYhvn/a+cqJ/rFt4AChk=;
	b=0L14zASkXmNloEXl6OSRIu9V9lcPwtBNgRPpkgGM1etZHUB6IgsN6PK507YqYJw8sKE/
	 vAGiRjIOQijxNYHeg8s3R3Jp9kvXi43drIhHUZ/UmdB7AdQRdfqqermbXl4LzbvaayI/u
	 L69noJDYoiAB8B686EAK+3eUKe93pAMpAS7oU6CmbMxGaAiZptOcyPD1ojh4654MFH8Z/
	 Nz+mrn595DoLQA20MgJ77hMiCnP8ZIn6IT/WoyK5FawFarJYyyg66QG9SwNI+dfIf8Ir9
	 lhOlAgNR3+UQb4/ljarZG8H6SrQ4yASjQxXLvVc2a/Ta0oKdLXvszUisaTQasmSZYpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=yTb122b+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B75606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=yTb122b+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f1540b4945so433492f8f.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204213; x=1798809013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oihTXMv2nzAXypyB/u5wPm4rYhvn/a+cqJ/rFt4AChk=;
        b=yTb122b+5Jcpg4+5Y/KbsYMPnu6q/rC+/DM8gYrW52S1kpuIHF1u+RtRVojCEN5vdS
         0lr0W3NbDR5P6Zv0HHMRhBam3JUcDFEpBLx06ZKtZV4SMpFGN6Wrr/ysE8qYkmBYsMWn
         bCfPmfZrJpIR8aN8L7lQ9pCb4fW7MRf+3qsg4cg50Kxb3YE3xfrKW5FhqTK9BFg0pdSV
         pqtQRuGAEoTIRntB/V4KGZSmttIzx7LuU1OeS5t24J+iQ1ZbY+56wASe5Xz3y8UVMzoR
         tHWys8pjuNGg6Ly2AhD2585p4xdAxoS+/w+1+Iorx5qGPiHev54myp5r7GCwjWhtal3c
         pXUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204213; x=1798809013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oihTXMv2nzAXypyB/u5wPm4rYhvn/a+cqJ/rFt4AChk=;
        b=c00Hn1x4oBZUQXiO8FTHRjHslNJa3STWQfobHKin735g9DF0VYJ5Rwq7kJxH7DkayG
         Mpnrxds4efa8bH1qrABKRPg/u8F91D/yB99/m10P+ZagANA25ngkBlLVnaGmH6B3ARE7
         2EFe8Tq/O0byOAfaxi5eCuGjFvUnPkXWMs0JgOOkoAt3AgXxYeoVC8B5bljwqfMB73uh
         iswZesIyj9HiWCJ4oYhRAuaWoWR56iM/94C4W53sBBMyv95XZ03NNSVW7N+5tFxTZPbZ
         J5ITne+fqZoKhNGTe43LBkfZAU/cduwYiNsdeJUjliSj5o+PK6tFrGRCOagvYrlMReEM
         Fu0w==
X-Gm-Message-State: AB4q+uFk2HqbrFT3ER3CxyWiJOK/HH+IkiHiR5arwZqMiRc0zDIAgcow
	GWFmPhSydJ132d7esKWS220Uk4x+r7CKO7qmIxGz7iUbQJg8rJZpWONd4XMXFSvEPlWrkKIfk4E
	irwOenoMmJHc=
X-Gm-Gg: AZFdTZdbT32w7VcmTAIn3f/z3vQKWa1jNx8BCxVVBKOOWXDhlvMtU/wek3+YHaUk+o7
	x0ifNfHZ7dMvFVpyOxZ65BUkPIGtosjvoZ9+oQiKXMh8zL9+WFhZALygP+flH7W35Gd0yskoN6O
	ibzXGwByxZsQopTrl26P9u4C2V1o+dNXyXNhcdPREwlbeB+8AtL+n7uW8untdLRxkTGnqsb0AKc
	cNCu3RYHOqhIud+6Y2mbmpeZEKbVBwk8/36t+jocPEwC6nC2bCCM1RZW4NUL8nx8kqmYZhb27UE
	qIhM18K6SQnbVHnrU2f8byFD1lZr9kAkDFnJeiYxg6BgAkN9sAkiwn90u2WhITX2gyf0eKYAbj3
	JnncBR8r2ahmZKgiFhw6J10Ay50d3/x6eH232PT7Q1B0DrKbBO6yIESNLE3pEwsoEIEmHXODH/7
	f1bRM8r/xqX0vPdNdhbUl2ld/te+u2Q3LMoiFStsi3bT89nb8sMIUNnJH8h6wMNwX+m50MuiBgm
	2G2idaXvXlUY3+b74yKcWE00Jl2tEx8/cshZESok99A1ICA7qBwtfL4GocEJKvbI1XMdUOEUBZL
	FxXbBqmZG1UcFdPByvr7u1Y91npGosRFkF5973VjZwFcFJ9LQy3GuNLsHaCsq/JpCUwhu2RWoS8
	EqTKdqXh4KrbV6V5usPsnre5iwxKN7jKMZ9tvttc413/YtzxXMXEK3zE7bSxW6THowK6M9/J7o0
	Mx5TBMTdCejRrpRVs2z9C9JMP14A6djABkFjuN8W4rf/zrHLYbBwfyx7In38228J8=
X-Received: by 2002:a05:6000:26cd:b0:4f1:5964:fb0a with SMTP id ffacd0b85a97d-4f159650370mr2552898f8f.24.1798204212783;
        Fri, 25 Dec 2026 05:10:12 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:12 -0800 (PST)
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
Subject: [PATCH bpf-next 04/15] bpf: Find with the equations that a branch of >= is never taken
Date: Fri, 25 Dec 2026 14:09:38 +0100
Message-ID: <20261225130949.55536-5-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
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

If the equations know that r7 is 1 to 8 above r6, no run gets into the
branch of either of these jumps:

  if (r7 <= r6) ...
  if (r6 >= r7) ...

The verifier skips the first branch and follows the second one, so a
program with a bad access there is refused.

refine_diff() compares the difference of the two registers with a constant
0. For ">" and ">=" scalars_refine_cond_op() swaps its operands, so it
lowers the range of the 0 first. That range is empty then, and the range of
the difference is made from the minimum of an empty range. It can be one
number, and refine_diff() looks only at this range.

Look at both ranges. If the op holds for some values, neither of them is
empty.

This matters more with the patches behind it, because they use
refine_diff() for "if (p > data_end)", the usual form of that check.

No program is accepted by mistake today, so this is not for stable.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 kernel/bpf/equation.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index c84ebcba94..037258e01b 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -943,7 +943,9 @@ static void refine_diff(struct bpf_verifier_env *env, struct bpf_verifier_state
 		bpf_eval_expr(env, st, &diff, &bounds);
 		scalar_set_const(&zero, 0);
 		scalars_refine_cond_op(&bounds, &zero, op, jmp32);
-		if (!scalar_intersect(&bounds, &bounds, 64)) {
+		/* never true: one of the two is empty, for ">" and ">=" it is @zero */
+		if (cnum64_is_empty(zero.r64) || cnum32_is_empty(zero.r32) ||
+		    !scalar_intersect(&bounds, &bounds, 64)) {
 			st->equations.infeasible = true;
 			return;
 		}
