Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657125;
	b=yqcxZXcMY1x6gRGALVtAelM/GX1cASPWbYYJU9DgIEGUkgzpj8pw8xT6rAoRWIrxgDqn
	 KfpKcYfMy3d65r6u+GvgEYaUtSLDQv8KmW4CY1eF9rc5xcOwct23WJ81M6+wR5Tu4Qz82
	 M+eoR/glmEVQ2RwPmI/67eHCYGXkgb/8hwkpcJhGaXYxVPsIW04jyWW8qbXeT0PrzM3s3
	 +qrChlWcU0brLBOpJbSaEZR/WhlI+2TL/0WSYu5az3fkiX8DnrBPQTxz3oBOC4TvUHFXk
	 S8OZsMVMSfSGwxRaiVMYsKIrpYov/hkp33mnQTPJniPaFOaf7NR3wtkNDTLmV4CZ9MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YxDR7LU8dh9PGPlj1Z3PLtJVu6HnCDjfZYw8jjp8iq8=;
	b=zZPwzNha6ZVw+NcWYYYwqBex0qsw6bWeOG+A6ilRbVpZYuiqBylNarMicKJJ6KFtq2nM
	 RPhZdDPT2p5KHkINg7/2dhWblXLA4vlaQpHbHHGL93OCG1+lDMuOcS7+sA7ItMK8zGC+o
	 I5sKgHmpBq0nsn9k4xMaFDOOMcUT0i9zeRIjpNqC4SflwZH8w4hdi2NnZC9VE8lZgIsO3
	 HPnf9w+FGvUHw0l5slG5l3UNhJ0q4AKrxaCTSCYAIqDYpn759MAwYuR8bsaVrcDCKLSQN
	 A0jP2TPusapwLkEmxB8gakIIdbeWQaRJcpfiRIvdw6sZhNkLEuhUdbroQmVGMzOb6qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHrxwita;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18787606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 05:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18787606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHrxwita
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1429004a12.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657124; x=1798261924; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YxDR7LU8dh9PGPlj1Z3PLtJVu6HnCDjfZYw8jjp8iq8=;
        b=ZHrxwita+6nPz7kuOFMf6XYQq6URk992+TlyeDXaBum+qTGJAh4lQXth0YYTYatAtA
         D7bMQbFX0ujolBAH0MnHpymGxXei8WSla/was+tS5Vd3YxzPY63sEt08DrB2m8pVBmpJ
         cH+oxnSe9keLTnJIBrQHVe2jyukIB03MH9/baQeDgbOkbn1IlexmgEgm7dgoXDWx0Hha
         JFJSlzeQNfXtsjEcmjX9i/CETFYsXdWwpb18N/d0DeCiwxbahg6ktoLrMAL0RasaATl/
         hVqLH+dG4dbgd2MkXj+4cIIw7kbfNmrmKCrj4/ABk4u8Nv5DcIyklSThRcUPx0KqtFiu
         YPsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657124; x=1798261924;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YxDR7LU8dh9PGPlj1Z3PLtJVu6HnCDjfZYw8jjp8iq8=;
        b=HbJNDHUcw00uGVtoPvDKvJslyL0CF4j8TmwlMavL369d7HmYUGXfVxV01S1YujdAZS
         3X0Ny8XAJCeFy0iOFGea6tSdV9tD74Umb1dJ5BGxADechjiLOd1dl0Houz9ErtwFk16C
         qOUintZGOc+r1uCCc5r+7XY4OLsZeOPWQfrTLBm4/mUuEFu3PbaJgoHWfNDtr2FxM0bz
         1EFebf6wHX1+Cd8KnnVlSwHR5g3A0deT7mlW8wC0zvXoP+R2jznYL8FmhYFh1jfjGowk
         qAwS+3agLwopcYtit2+lNoy1t1F9ft5rlpP/bEsM/ULLVzw2vkD2qwWR0NM1qQ1jPUI1
         wQgQ==
X-Forwarded-Encrypted: i=1; AL+hErEMJOc57xfkbohNmBTCp92ocm2GCzb20uNZGJH1u8ora9FO/wlaS/U+rG56NTs87FiFtyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLhL2eFORnAwxTm1xTPKlinhtd4QNui82AJTK0kf+1pOm7XpIp
	4lG/l8BStSiiDTHmDI8WabEQ4NoC8xH6lq+V4qpEO+Mzc8DaD8jAh8x7
X-Gm-Gg: AZFdTZdO0NZSUMgHFcbn/OxQiUDlvPNoAopLq+WcQBAGBH6Kk/dTvsI8r1PqCm72gvn
	qmL4YE0BN4Spa67t/+RIhCHhD91xLpYMsKumvdhsCtV5TEpdMiyV8B4i7VOXnp9FgJ3nXVC+JyV
	ne3dp3oR2OuzCToFFgQJAZDSmBwFk4UtFriaIvePkScbkDphjkWSaYrU16do2WKw+qcu+MEWDpN
	yOD6z4INrF4X89DWA6bfKMGNthMU3h6pwVJUCCkQplO75w2PF0hwOQiRq4XfMK8RP3ZDWDPSBRg
	ohVDJO6+hprFMT6KlvhMiFo4h9JV15BB+WV2Ez80l14rsXTRh43yURr+4hyjfX0lv5tziNPoZZ6
	vluhIr+FClsYl+Cl+WTTMUwYfDSR0o9ZyE86Z6qYoUyGa1VSoBKMuHBDjHoxAvWybA4d79QLZdE
	UmKvVSepdkJXTaPWODLzG/NHb5byBz4uzjOtAdGzV5lgjPnAijMO1TqzqrZvGMf5cw06igdGUHQ
	PAoVMSeQuDsDoid+4zqzqkdQPZhureSft1xoSxELH3R58glWOJvonBGGpJE+tKT8BHVDOsX76aK
	E2PqNJss57uwTjffp5B6H6sOfvE0GBmDL+27SGKVjZpQj2Hrefp8VDr5NPVVb5s6uhnt7tVwhve
	fUpo=
X-Received: by 2002:a05:6a20:7045:b0:41d:f37a:330d with SMTP id adf61e73a8af0-42cb739870dmr552972637.73.1797657124267;
        Fri, 18 Dec 2026 21:12:04 -0800 (PST)
Received: from [192.168.0.226] ([38.34.87.7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm544393a12.23.2026.12.18.21.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:03 -0800 (PST)
Message-ID: <e2317faad370658e62df353e1f5adae732e70b80.camel@gmail.com>
Subject: Re: [PATCH bpf-next v3 1/3] libbpf: Do not probe features that are
 older than BPF tokens
From: Eduard Zingerman <eddyz87@gmail.com>
To: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org, 
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
 kernel-team@meta.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
Date: Fri, 18 Dec 2026 22:12:01 -0700
In-Reply-To: <20261217-token_narrow-v3-1-1a0032f1df47@meta.com>
References: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
	 <20261217-token_narrow-v3-1-1a0032f1df47@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 02:54 -0800, Mykyta Yatsenko wrote:
> From: Mykyta Yatsenko <yatsenko@meta.com>
>=20
> With a BPF token, a feature probe can fail if the token does not allow
> the program type or the attach type of the probe program. libbpf then
> marks the feature as missing, although the kernel has it.
>=20
> A kernel with BPF tokens is v6.9 or later. Thus with a token, libbpf
> does not probe the features that are older than tokens and whose probe
> loads a program. A new column of the feature table marks them. If such
> a feature also needs a map, for example global data, libbpf checks that
> the token allows the map type.
>=20
> bpf_prog_load() and bpf_map_create() check program names in the global
> feature cache, which does not use the token. A kernel that takes a
> token also takes names, so they now send the names with a token.
>=20
> bump_rlimit_memlock() checks FEAT_MEMCG_ACCOUNT in the same global
> cache. A kernel that takes a token has memcg-based accounting, so with
> a token, bpf_map_create(), bpf_prog_load() and bpf_btf_load() do not
> increase RLIMIT_MEMLOCK.
>=20
> With a token, a program now always keeps its expected attach type. If
> the token does not allow it, the load fails.
>=20
> Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
> ---

Acked-by: Eduard Zingerman <eddyz87@gmail.com>

...
