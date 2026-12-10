Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897638;
	b=EQcXdQ7rIBDoui2wjvqVrnwX+XOqjpvcR8VICYbMRl6v9Jg4X2m8P86cdmrBOxxie7gO
	 Tx9GrM2oB7kFOdLwylMqSDrsBLnrxt9/v8ZRc6mkFUqnqE7ZW+sKWhsfVxjCf3GNTd/1L
	 1oj946NUQBYRhSQgptSR6h4J7IYqIU01o6xBAQWlxxBd9SlaZub9acDZra/NM+FY5lAlO
	 ULdMdvccWzZZcMIrEZ4R5XcZNWIpWmKn7bRkYV6BM68t/dLnm4UGL63NsAMP5b+g59wE5
	 N2T2x9aon3GQxs20gaxza+WQVSVrZtHjlmBA4PozAV5FGTHL6V/DMAEQzM32IIJl0YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897638;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=cq5RTEHmiL/LrU4qCwx07JzRPmlCzhGhOllDPwwPax0=;
	b=49tEd0XvbPibNcrCsSOiYCXkTQR6D/PT/suNo/pbhuLN82VAIrRWLRcws++/jIH71H/F
	 0p0LDluVPCpk9fcz7vp3oPvoVC5jyFLCtWrZw9+AchVToMisRK9tdEdogM9E8aBXjgMFX
	 /gq8nNUBB4EcXbwh1+aU9I5ue93JurfkStB5RYttXlwml7VyIfzRd2vIO48rfxwCti2TC
	 qLJpQT0VeCpTbloBMb0SL4po2mvLHJwYlbwP0IaPcwoVNvCOmMCTCCdrP3/IYjyQsn4YZ
	 IN4TROUhzw8PPL4SsIgJWskL0ryR675lB93DutWpx9CfYfqcyefrhlXA2l5VTobvj5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pumputis.org;
	spf=pass smtp.mailfrom=pumputis.org;
	dkim=pass header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=BivRQsm5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Zh/Swjan";
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92CA606A698
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D92CA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pumputis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pumputis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pumputis.org header.i=@pumputis.org header.a=rsa-sha256 header.s=fm1 header.b=BivRQsm5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Zh/Swjan
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 1CCCE140016D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:13:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 05:13:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pumputis.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796897636; x=
	1796984036; bh=cq5RTEHmiL/LrU4qCwx07JzRPmlCzhGhOllDPwwPax0=; b=B
	ivRQsm5F1GWdNA7qYC6HnezZeInSaeYHHnHcw+xncF8dR8oXqtiB/ovNrj018eFh
	zMGXXqXG1UtE7D5t+KqOlcsUMwcSAvSLamfflC8A/MiaPBjchGa7n6S9Z11Bs6aq
	75uttRPWgc1muoN1HfrMCvL9qC5WeV+COK0IB2RTwmES+kKAcgbB2gs9HQLvOEGH
	ZUMOXxet7VIB/Xfn3q1Rp6z0gD7M6jnlYPkkIBqkru5ylit1AtFLbDUhSK7vs3GU
	+KklcMS2DFxrU+SZXCCn56VUa08TT2Baa6ODTZjiR4/XcQQrQYR9ezxBivxuTT68
	wCLQEplHi35euvazUPWbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796897636; x=1796984036; bh=c
	q5RTEHmiL/LrU4qCwx07JzRPmlCzhGhOllDPwwPax0=; b=Zh/SwjanoJ0ff/Ms3
	kahDXvdpylicoJOp8CxhsNfqr7Idl5/9qQaAr3EqrcjrnZj1RhRdvSO0GQttseKx
	JJhTPCJ58ILg+NPLnvM6f0IfemSWOEXWhbU9VT0yMeJPw04TtymTUJ5hKEZWVZG1
	oei8dzEYlBiivdiGptZQ+QW9LzvcyhdsC4U9ujhcYkD0KR2CJePVO0zmxqUUJv60
	JPNACT/8kHp4oGMJMEpaZAkfjmZQEBAw3f+1EOLdJ5Y5uz6/S2fuhCY6FxV00h8z
	GHqGzh38ppkMeBRP37JPaaSUD+OqoZ5n2JYoR4vy56Az8paNCSxQbyJITHayA/Si
	sNkwA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pumputis.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796897636; d=pumputis.org;
	mf=PG1hcnR5bmFzQHB1bXB1dGlzLm9yZz4=;
	rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:e0J9xYCY1LclaP2RqmTjbsA2xgVIGjACW7RTj0+CrikuJYf
	127DOdxDUdJLwCF3XFqNI+0CM7gNuRhro19eYB1vk6J7l3tSUQ+s3fUnGDmTktiI
	Bu7MgVGx66wLQ1SQzW+w3j9MHcnyMXXZ8nbebjGrmzZn5RZgWp4ZHfxRUVOS4jS+
	qMJSzK0scuxq66bxODXms2+Aen86nJ7WLG5+XP5OJKOiBhkIA2PjstKIR1oGdjNU
	L4UDJ9xihFaTqrAReyXdVO/imsJJtHVgk1abAqiv/JhaA5bG1Z0+8Z9EGn8HFhue
	2nkLyPFTCOABP8EmW7VFM2kR9MzifP3I5pkbYMQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6KyQWU++j1m8tb7G1yudrj5C+CR7Xnlan0CW69HYNrY=:nGCavqAO0czCRVX5Hqz/+Khg8rZtG3E7qpAtikdkuHk=;
X-ME-Sender: <xms:Y3saa3QGyFGru0kigLpn8ynPhzYxpejBMHFLHT82725Jj-rk20KCzQ>
    <xme:Y3saa_J1UWUeYuJ7xQxgGh9tPy3THwgidZ0_38B1rr2c1gRY6d6vXxYig6xxl7AR1
    BKe9wDH0wytKczwHXETZLawm1hT-kqGl7p4mVT0loQaJRs9qTV7ih9a>
X-ME-Received: <xmr:Y3saa5HFrmdoYojDVgzgXpCr9pTi0OtKs4aTMn-0DS1cruK1O8e9XS16fw3VYHxwJByNVJsexBU>
X-ME-Proxy-Cause: dmFkZTE0dG2BDEmT/WbU4rzDjDXsl+qvOU/DfZ7+16rqjIwmNX4EhPtqdaL73/vsH6E8JS
    /FlTM8bgHF/S5cdEFkWc0Dcl+/eUBxwonrLzdKNezoGFUD4NCyq3tEiPPcUTJrIEmS0PIG
    AyqcdVSlT4BOri1rkUc0Nuy7qaUvbvfJkbLslJpMiCCpoqK66zcM9lMEwEFBhHBAV4zb/m
    1R9LH1MxZ2uNFL9CJYob9cmgY2nwtCCHpBFfkxiNYP4O3ttjMg4E/UoBmUl9CiDEhrPyuB
    Z+iDf81uKyiVsNcdU36sm19B8CBGoK3RcUZsH2X5TPFcnkcmMER9rQFl/44uRaIJ2CudSx
    aJyIeqDe9gCELOeYlon9GJ2PNnQMjcEkDYfjPptJmNJGD/eh0p2KExy7RGn5Ai6mIHdbf6
    /k+tiM4BIfw1vbfGBxozzAHNFJlRK9qyandalDmNdsd3ckgQ9NKiABvP62v4WtYY1EI1wZ
    HdZkVUIh7Pq46zqUFv4DHVFYciqz1fLdMiUagshtLIVEYzv0tpmA7hL83upbkhk4rb538v
    SJzZ1lcFR/aC8lIj90w21v12uArUrAstobTT/ZyunfKXlL+eQDazWK/58DdZPC/KyieLcl
    zgmNoGMYdC0qjI4E42dOwJIKVCzRRBH09lwVEa2Q9ua2g5Lv54ZfT3A1cXew
X-ME-Proxy: <xmx:Y3saa00EBHCcmWkgufIzHMGUT-hUCBjq9kJ7gK-yGEzS4ht9a1YtVg>
    <xmx:Y3saa5INeaOOw2PnhKnUM1P9douf5-2jA6hOfevQiDgvpKHgG66p9A>
    <xmx:Y3saax0__oiIEoW-xTHlSyzM2TeEZxW-Qx_WhiB-VRtOjDz_EYiuxQ>
    <xmx:Y3saa1nQno9lViBvZmZkDhtDVJzGW4Qtj2cWYilcvjLs2x0OOYrzng>
    <xmx:ZHsaa30NhhQ1wUU2ERuTbBUoeTGLX0CBTQWtLdlclpI4jx898b9zMvNn>
Feedback-ID: i1781490e:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 05:13:54 -0500 (EST)
From: Martynas Pumputis <martynas@pumputis.org>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	john.fastabend@gmail.com,
	memxor@gmail.com,
	jolsa@kernel.org,
	Martynas Pumputis <martynas@pumputis.org>,
	Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next v2 1/4] bpf: Allow BPF_PROG_GET_FD_BY_ID from syscall progs
Date: Thu, 10 Dec 2026 11:13:40 +0100
Message-ID: <20261210101343.753227-2-martynas@pumputis.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210101343.753227-1-martynas@pumputis.org>
References: <20261210101343.753227-1-martynas@pumputis.org>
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

A syscall program can open a map by ID through bpf_sys_bpf(), but not a
program. A signed loader that finds the programs to attach to on its
own, needs a program fd to pass as attach_prog_fd when it loads a fentry
or fexit against one.

Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>
Signed-off-by: Martynas Pumputis <martynas@pumputis.org>
---
 kernel/bpf/syscall.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index b9cd3d50dee5..658b922cdf23 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -6931,6 +6931,7 @@ BPF_CALL_3(bpf_sys_bpf, int, cmd, union bpf_attr *, attr, u32, attr_size)
 	case BPF_MAP_UPDATE_ELEM:
 	case BPF_MAP_FREEZE:
 	case BPF_MAP_GET_FD_BY_ID:
+	case BPF_PROG_GET_FD_BY_ID:
 	case BPF_BTF_LOAD:
 	case BPF_LINK_CREATE:
 	case BPF_RAW_TRACEPOINT_OPEN:
-- 
2.43.0

