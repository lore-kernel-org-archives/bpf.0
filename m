Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968239;
	b=KxTwqA0IbTBbiwvVsksuQXDwNQ5Mrq6SK7FXJ4hyV94eFmZTmiMIJKAsOlyjP2vE/BjV
	 xY2QQ7NXDeq8J/5XcMqIEkqGrUC/e2hTY5EgTJSn3EzJYeFHOsLxc0w7CNwE9NRn13Kyp
	 XTPZ2LyJaOFk+WuPYfFJOyBPMeMM2tA0P/1wxDZNSxKuNCwwV8oM8kyLHSTj/u0jbGNvl
	 FEIIAHtpvLCxvQ5hfiK0KzF3F0rhgA2BbYED3lSacA4MwX9KDYZuviqaQ3+4ZXdObSW82
	 BabzItxUVosbBrUhARO90/5plAMXRPOsv2+160icgjBz5Wzo6n+6M9LxQ968u2ZtdCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Fb4fbR2P9GXDS10uHT3dqIzb00PXQQaeuMh1QNJko0M=;
	b=eOBTg0KHtG1mu4vX4DYEt1PHGz90/wLoWVp55nWhYbjC1t+Wk0oJpm5Ps19uS0fuwJ9P
	 mJz4mZdxe++JnSyf4sHeh6ChJvqanpjtoAJk0qmjorgMMfbOwyDxR856OdBd0UwlFPTfG
	 VzDBKmJy/TrrlnhhwINS/ARRh0TYezv122JsFj6ETAEUydwTVCFE4d7H6kGg8hlccobgi
	 R3bSLPddb/yL5I+VC3OELw9lfH4NLoLF6czEQlFqz+qt8eXqgxh4WaDUfp+qapWuLuZPm
	 H4LEB77WtLndDG4PUkI1UjlNIXWRuqcOlleRM4qOWSgpE9/u9Zc7lDEP9IU6EU/4CHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyvyfIM6;
	arc=none smtp.remote-ip=74.125.231.132
Received: from mail-oo2-f4.google.com (mail-oo2-f4.google.com [74.125.231.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDDB606A325
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDDB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyvyfIM6
Received: by mail-oo2-f4.google.com with SMTP id 46e09a7af769-8643e3f135bso106744a34.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968238; x=1797573038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fb4fbR2P9GXDS10uHT3dqIzb00PXQQaeuMh1QNJko0M=;
        b=GyvyfIM6IJiVaiIYPmkmVT9D5fx7SBTU09QZNUjOoV3E7RjdxIiBPHvAJ/PCYEDExc
         1C5k+pRmCJkIpAj7N+u8r+PxslnQfeGiKG+bL2KaR1u0m4cRud7FLGRBnR0KsQLJNP05
         uVSSWgAyglL5lQBJL6eMggKq0Wjs8vMwwGeFYSsctdiIT6wWHCzNea8cS245X3K76JFE
         1fQzxlKr3Egaw7Gy6MuXJXLt085rm7iwuREuURxNdzJxMR/XIlwvDmp+m1+uJTB2z1W+
         bGFU+Ql4F0YRt9YPVydpu1tTUBNKeLQi5T5W4rX1C9VnojbIZdB8YtjtxzZk1uwpSnOz
         RyWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968238; x=1797573038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fb4fbR2P9GXDS10uHT3dqIzb00PXQQaeuMh1QNJko0M=;
        b=vTNNbuFTFPYDmAkxdoubiz+1rY50ku4LGv0skje2Or9u5QGTQwy1SiuGs4hn5omohT
         YEYZFNDXsjPt/dhPj9vidq9b50mX9DU6b3hSkQ4szap+0NQYszQVFA8b0WbMdtrT5tOR
         fIkf61v8vybDNSMAIzsOAEMLFeQLZqlk08QDZO1NW5ZPfxiqSTaNQRgi/s4NSzZNCymb
         yqMZQaLqdEmWr8kxYnLVVx6I3IWurHOS7s8t7/YFISgfo4jWgqvER7KaEAMrbVSj9zz9
         PkAEQTWmY/5yfQcHrjryC2bDMBYOe8uM1q9bWcHCJy/eNd1Rs92MQ5lcSUHrJuz3XWD3
         VR9A==
X-Gm-Message-State: APuU4Z8AB8RPPLTOS1u9dCr2xXNocBJwdEiDOFx8QDkGe10s3UWk2FAr
	j+Kza+zprhjkd1GQVWapeOEdvG2lWhaVa+mxUX/xs308ne6l3rhK597u+0TQU9Krco0=
X-Gm-Gg: AZFdTZc/eq6LSlLIF4IrUinAd/OCt4vtTLFEgDj0NX0TFsDcjECmuL5bvCYmeYkUOBh
	sy2n667nBDgu0kEMucvvoc+fKAtE34fx3OeNzTDNO0bhTGINcur3k7dAaTSSa/279dfZsojIP0A
	uz30Py+yY6ZwK03e89f6SABrVEAJwqsB1TvIdNpeLxF/hO01GPqee71teM0a8HTwCcWXYuU36PK
	8i8HD0mkAFgwCKcD9P5qeBmdCE8Cuirdo09WdbsMxRE8Y9gc6PRwWJZsFJ7yNj3aOtH4F8h+Vr7
	j2Wp1diqbBbFYeChEQcNsjiWZt5pB3ajLU1u88QeGlaHCufv0unX72lg6TnaTgmRSh8Z4KXRbVc
	eKF1HfEsZRERkQsq6bZPgmA9ocIYnx5Q8QoaR0l1JvFh3ylkx450VSE/VOezS2S2NjPdld8iGAl
	Q2fW7R6qV7pHs644iHdUVsg+fvoCMfqWwOrK37GLUlqPVUIsFHVAQ/2Ww/qjk1KMyQCqHgS/Hrc
	AgMm5ye79UITdj2SfKWDcXS0e81kHJ3bgRfNVXPtbHG+AAeF63InALzstKyCpGVOM36jjC9HUWf
	bj7V/2UMR1481vG5YojHQfTuVhzFAkHHD7+bp6DdrIk33hqjSsWydZvmSkOB0+lpVs4GPSvu74/
	HKm/k5ItfDEG+mf8I0oUDOad1nNZqL9NztrWl
X-Received: by 2002:a05:6830:914:b0:864:5046:a412 with SMTP id 46e09a7af769-8645bef7d4bmr2168001a34.10.1796968237807;
        Thu, 10 Dec 2026 21:50:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:51::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460ac76b6sm623964a34.2.2026.12.10.21.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:50:36 -0800 (PST)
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
Subject: [PATCH bpf-next v1 02/12] bpf: Don't repeat a pass for a site that the main program keeps
Date: Fri, 11 Dec 2026 06:50:17 +0100
Message-ID: <1577e93e214a7c7d7ec14889154bb6745ad41dd7.1796968068.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2325; h=from:subject:message-id; bh=vxC3jBqPTdhXbd79vy/FjbyQBZDsghuT1+8z2Kbl5fo=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r/VfZvpEXfb6ifMuNS3+Ee+04pLgtFqOBWY6q/7lb16x 2ji4o5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABPxO8vwP9qhhtmAS1bM3oZTLmtByp 23hh1/5zl5sh0xWH1zl9S+rwz/bBpmnT+nzOQ069OV2nxOUzavv+z3Jk9g9cpkePd0aWYANwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A pass is repeated although nothing is found late, in a program without
an arena whose main program keeps a site and calls a global subprog with
a counted loop:

    __noinline int count(void)          main:
    {                                     count();
            for (i = 0; i < 10; i++)      while (!ready)
                    ;                             ;
            return i;                     return 1;
    }

At log level 2 the load shows "pass 1" after a first run without an
error, and the program costs twice the insns.

The first run takes the edge of may_goto in the loop of count() before
it has the trip count, so a state leaves the global subprog cancelled
and sets pads_late. settle_late_unwinds() then asks which subprogs
still cancel when the guessed may_goto is gone: count() does not, but
bpf_mark_subprogs_that_unwind() also marks subprog 0, for the loop that
the main program keeps. Subprog 0 is global by its BTF, and its
did_cancel is never carried to the next run, so it counts as a subprog
that is cancelled late.

Leave main programs out of that test: subprog 0, and the other entries
of a load that has more than one. A main program leaves with exit and
has no caller that would have to expect anything.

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

