Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796445043;
	b=j9WP87/iHoS9G9WFlymUNKRG07lFh+PplvaKryWQTFU7q0jTZQhvOwYU0JJq4hUehNIX
	 CJFL12jScHTajuse9BuPbuAs5Iux3fm/NR+7e17m/ygeb3rqgfXrVmKotMzHEm1I1VjqS
	 VatA3/5Dzz0t77L7kXvH45WIC+otK5/HqCqj/ospr2ZADRyQQ6wf75cyZTY8gnjd6L0BD
	 ViMeE9zDf3Qu6KO01/qBVYr9NiMmAr6LpSYkcESbUTxzu3p0PwB9XP0bN5sipdqFhvIWT
	 WfVZIKc/Fx3s9cToQe2Vde5iN72yOFkuX+NzptCl8Og2yoI0d/y+z7VbfKPOoRfOeYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796445043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YxUFxP5lQ3aBJzVHpB3Lpvju5BJwVK1tiOgqNjKOcS4=;
	b=vfccVVJF8SUUgGXxQPWz0D2F7XiEMrngeYpA+X4luydrJBACBBNJ1xd0l02RJbUNFIKS
	 9upxE4K5hfKWCQnV/ZmeYeh2qmbEUM8zhsRdOTbA/U6Beie1auXFReHanQUxx6Xr0faNm
	 mMd96C6hdzTtjvsTA5I6SoaDUn5JpCKeNQMjGCvOFSOxavvzyVVC8dieauWIuud/mypl7
	 GbNzNWE4WJ9H23tpHv4QjhcBN/XQqdfOWpBYVgp/BDorMscQSULsD3pqFeX4LPz1Mfxep
	 85R0jJiOYZKDkottjuTzJP04+3+M6ndmIykpLj3MCyitqAPdVatxrzpGXsZoTecfw9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVwvDaJG;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2628E606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 04:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2628E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVwvDaJG
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so1107098b3a.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 20:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796445042; x=1797049842; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YxUFxP5lQ3aBJzVHpB3Lpvju5BJwVK1tiOgqNjKOcS4=;
        b=OVwvDaJGe2wMhk29XjJp1jebD0dRYcUSr1GHWoU0YAp9lw86FJbJBpLpDOSEqYo9yn
         AzilcgcUnjZqnc+x7lRvuJWxAnS2zDuUqabY2r4oSLOPifYXdzygxZ6eWwWDPEBo59id
         BDFXccGSDGb8hltqiCfsMHcjZ5hogs9/C68BcEbF4ilykd+7UoqXM+Y/Id9Bbwx3VUeJ
         Md1K1l2oyrr/BQqsR9+KYUDsB/Tn43WiIxhao41jhvx/aQmA6axEl2Ijd7KmYjf/kwp6
         Jnf8jHW6Uuo+VIgWky8Os1U5Rrv2TPans76EjTEGuI6SlKreA1LGwdxaRkoJ2NVmBwoz
         kZCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796445042; x=1797049842;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YxUFxP5lQ3aBJzVHpB3Lpvju5BJwVK1tiOgqNjKOcS4=;
        b=jdjn2eNYAN+DXffBGQk0EOoIjEMO9V1RMqgjjKne1QGxKr8Tr6KZpk+0qXwBC3YHO7
         RzKmA4R1Fk3dOrnpZ4ztx7JzVhfwRYiTIKdMsIi7mlo5tabkwHPM/xRab9jYUKfWO/2b
         ZDeUBUtoc7gGgnK8DmIDRRRjGdH71eKLY2ABaC6/cBva50bAWnk0x1maaJxYF4VCGxXz
         Z2GM9SYgJn48xa0T16uz7xtFwUU4UUZ3rs+dI9bHKW3r9jQBL/C8LyGZR43IDbCt55FB
         rcA6xA2mTGHnmSc6pflyaeW/fUQhXWAWexLPnb/hVxLuX8FxX4qi4Y4eRGi5PPVXmTKV
         h61g==
X-Forwarded-Encrypted: i=1; AL+hErENrYxiQ18fRQN49ll12qd5RSlFLvsdD3rDIMzIvAPGu8SgqraNXpoGqxtlwErlxC8udOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnChP6zmTAfAnY5FiYN7KVbEVL7gBFHG6QLWZa2TzT0DvzREtO
	LAFL8JSuW9NE+4iz1g+dEJPyeXGdqSbF3FUYy9FKxBKK+ZnMea8GZaloZYQ9dA==
X-Gm-Gg: AZFdTZcKO9v5H1yJLG5TFRTNQpE4zQC8mQIGQ2BiYi5qxRG3ZK4xz6UimMoo2vthxMh
	X4OAAWl4NzvXFGYAwylLVrPunwhwSmOi6/UjIpPIdpcDHGd/r2Hg42pQ4CfaMmG3oSgFuXrSRvq
	MLu9sDSltWjKxEpdCzWYALH+rUKOER+yLBRC7h377qu6htstBYkerf33a1QonEvsQ4Qv9xgBuUI
	rtQA+5tgYkQwLTu01H+PQL6TNyxY1IrR8Fpymp0DXtQ78H92F07KPjBK4ajXFTcgO1AnzfykNJH
	AXpUQGEjbTXiFiAHbSMHbVqj8gxJ7ZMm3wQ5606zSmelsFmojNcwtdz3C1lZE+MLMA0iKJ2sPI6
	4anjIVEaEizNEeEKst0AfLpIxtga7RvbHwB9BbI2usL6IA9AuVbjNN90rk5p9uQxT7ClkSRpEh7
	bGSZl5STvcBmimZvzTw80XLL6GD+3XRYxB8hMJnzoeTFDtX3g01LqcJB+EA/lZrhq0u8/USY+A3
	IiGohpTZ2cKnju9mvOcz/VptFbIanQ+ULmRQbwREoawDgrW5vvPY7CM3Tdice+Hz8j+SomuXMCt
	9YDY50SfYD8Y8UgBmzZAarcSEx4wgnrZeXG3udqCWxfVsElf4Sv+8HtR0z3PCdwaOjg1Eps6XAw
	EpPPhupWynkNWCdx8wLih8lM/rKEkOkgRLGY=
X-Received: by 2002:a17:90b:5292:b0:3b5:35eb:5e86 with SMTP id 98e67ed59e1d1-3b5e06a4d05mr3673014a91.59.1796445042171;
        Fri, 04 Dec 2026 20:30:42 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm2740170b3a.31.2026.12.04.20.30.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:30:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 04:30:41 +0000
Message-Id: <DNCIMB13WU4G.W6ZYJBTTNF5O@gmail.com>
Subject: Re: [PATCH] bpf: Mix the seed into 8-byte resizable hashtab keys
 before folding
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, "Hao Peng"
 <flyingpenghao@gmail.com>
Cc: <andrii@kernel.org>, <bpf@vger.kernel.org>, <yatsenko@meta.com>
In-Reply-To: <b90f47a7-4547-4656-9b72-be3dbfc1b2dd@gmail.com>
References: <20261130140332.80373-1-flyingpeng@tencent.com> <DN92K6ZOESRF.3F4B146XQP25R@gmail.com> <CAPm50aKE55mmQ6wmaJVcJxY-e+TK1N9p9CEwFu==aadr-NnKsw@mail.gmail.com> <cd92450a-b149-425e-b4f6-397c1d0479e4@gmail.com> <DNASSOF0GVMD.AAPF3FCZ8AHQ@gmail.com> <CAPm50aK9vG0dzsn4J-LeC5BFt2d5R_Yy=wnwgnwZqpTUaa2ckA@mail.gmail.com> <DNBK9GX56BRZ.16TYM14YSNPSF@gmail.com> <b90f47a7-4547-4656-9b72-be3dbfc1b2dd@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 09:55 PM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
> I tried this variant:
> static __always_inline u32 rhtab_hashfn_long(const void *data, u32 len, u32 seed)
> {
> 	u64 k = *(const unsigned long *)data;
> 	u64 x = ((k >> 3) ^ seed) * GOLDEN_RATIO_64;
>
> 	return (u32)swab64(x) ^ (k & 7);
> }

yep. Even better.
All bits of k >> 3 reach the top byte of the product.
swab64() moves that byte to the low bits of the hash, and
rht_bucket_index() takes those.

> keys  max/nr   xor     jhash            GR Alexei        GR swap
> seq   1M/750K  76.91   19.07 (-75.2%)   48.72 (-36.7%)   48.70 (-36.7%)
> seq   1M/1M    76.12   16.52 (-78.3%)   44.74 (-41.2%)   47.19 (-38.0%)

I think it's almost there. not quite xor, but clearly better than jhash.

Could you do one more experiment and keep 6 bits of the key instead of 3 ?

	u64 x = ((k >> 6) ^ seed) * GOLDEN_RATIO_64;

	return (u32)swab64(x) ^ (k & 63);

Then 64 sequential keys use 8 cache lines in a row
and hopefully hw prefetcher will do its job.
