Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662895;
	b=fp3O0o0RcQKVHQed9MSGYdMSxVh9uGxUJn/arALs28yrh48EPiFANcgIiUnyE+WbFGA9
	 HarFlmfxF9zWslY70wS4fcIHbbO8biG0gVbPpX4cXzh7jCajbgmtJuQWEIJifIl7g6qpr
	 4BY87UoMW+LQyfKZXQULNUMr8/fLcw2EVQj7McBxf9AmS3SFWBt+zoK4EdJ4QnB7i7lAz
	 FuZKlo7uO4dDOA4lDSOElnJ3zzcSLwOzcqn54fc7juiqsjRZsfXEGDsJ16viuQfhqLiFI
	 yjJQ+QeniHjWgZuhrsASiwZ5mmAQYEO1sYCjn8NmkFeMGGw/WtGDq4r1nOLWd/uEzdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=NCgqo+xysI/gSHGqJZ4oK7kWwud9ZLcHI/JVC8VuO6M=;
	b=IviBrPQTOLV4S8LEHngFb+CUn9B4wS9n8Prn2ENcgmIKTDhopn7qeKjcwM8BNMicy6uB
	 QYSLF12kUNS0zTErMkyBpgBoL0yK6YmIfmg+O7uNuhRORaYyZFrfLMmYebQwN/JWCLDqW
	 IFR9mZM2Z7dUmYvrXDSlJGl9z9p5MmICqn2fCw3QdV33SXlvg9tOK3NnnPINqBnZIrYPr
	 ALSHd2tTYMENgN7wGGcEZVMDfwxrVF6qC64e7FNqHBJ/joZ3RObgfSdeSUtwEXJUkG35h
	 6l6yjbm40jQG4B93TeHtL3X63HV4Wp4LC30YG/GFHDUsAqUhl1Lha1yHSwN0MlalQ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOLbI8Ug;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DF9606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 06:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DF9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOLbI8Ug
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9a35c189ec1so77167241.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662894; x=1798267694; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NCgqo+xysI/gSHGqJZ4oK7kWwud9ZLcHI/JVC8VuO6M=;
        b=xOLbI8UgQe47eBuBJpdYzEPeIo5wRSuzisGNYmEJJK++R/kEqVMCUCvXR4/57G3nUi
         wjxa1mPSzb2wuESkOkdiG885+sIOqqLKbpudEfXDPHN608GgjPnVeJKoqt0xCIIaFHbb
         ERPWbbIEn415emRVhz8T0klYnHNIdnqcfWmb7+0oeRNnp+hthVFl4ny1ZPDJhNyO5lgG
         VmMmzEkC7wHDdB5onafFS2PHIe1NXM1jqpf5abPVXZ0SGTX0DkNsv8kp9zLs83CXx9v+
         LAg7zb9gk6OHhkrM+4koL5pLHh/rLK3GU8nQygfnFIBLt8yY6sDVB+T915qv/T8BbAFB
         jFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662894; x=1798267694;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NCgqo+xysI/gSHGqJZ4oK7kWwud9ZLcHI/JVC8VuO6M=;
        b=wL2lkTWFbfMpO6F1AxxbuiZPb1qpowPXr7g2bsHpO97tM8nfsWy2l+fxmgnKbsQYmF
         q+Ace+76Dnq2jxim4np7cQiqO0hNsL3YW3TVfmmIafqGYI6lP/Gex4LyTMAI/jJgeAsj
         CkeCLKozlIXIzrJWajkd42y/fYn+/7xAYATGXQ6wLWjn/C5aJoh0HSqS6KaW2siSb/zX
         RrZoKtFnnqcDL718g3t1umK64RHZbBubVQhavoKTLOQvy8gQ1QlHtq/WQg/cliqH4QIM
         FgcmwruXSixnm6TPYeIAUICAn/+p9Xk31nKGvLSsUIJ18PVR3msrpm3EYDwmOVpYh6r1
         5x4g==
X-Forwarded-Encrypted: i=1; AL+hErHqs5y2CtI1goM2y4GKgr9mlna1yQm441khOoPanvcm4SB/4m8+Id6w5rwUli37sEzfl00=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzTMlIZvgjiyJe+ZwRUfy0bvSuueeaPDekLanfbGXRByI+3nW1
	iIDT+SrBqXkUTRTeeqELLkotZ1xtbm9XlYyKspambtX3CmO0AoiwovM1
X-Gm-Gg: AZFdTZcTe4hWiiqGggPk/siFcuyQv6WpteaFBkWckdDjYG+pT72mE5Nnhx8kqX7fkjy
	TEQFLcpS7Ys4w/YaB5hOal/0vZss0wa0GTHSbTRbYzS/wWVZfpxnqjxdjYwvPNC/lhXuvs+hsdy
	Tl2Rz2dgd8fDn9AxZIPKoeOiHmzR2lbUWHKmgMDfvKZLv2uN+pQt2KfgK+ho6rir4nxIG5j0Rtz
	43wOKpt3kYlk29c34oFY8qw0cGqlD7o88MPd0rRv+UQl7Pk2tLte9qAmtbHVmEvS6Uh1pzrqof7
	dqeiHtKIyBaZdPPiFiqEB26skhHr309u+J3q8JTGGp9F9ww5YUD3wO+C9VbDgJKStjVro6aTHsS
	XDmLk7yIDZxsF3RTkkeTRhmNMWLpKy4qCqbr46WcW6nHKFrofWAw8EtPc80X2sS6Qt+NIt5vpv8
	/jADYzU9Udg5kiHKqYHZcMOdYfitLG9Y/eMd53wpx1sjSuoPGfAnmI0vbArtd7Y0i7R7pMst1rv
	43QYUqfUA0u90mJVju3jmPYPOGI+qLM8RpJB3kicsh1Z4wwq7b6K0PlaXtocOfN2GXxIZ+CMZk9
	fqrWpMOESSdLD7Na8X8CV6eyxROnK4S2SCiXvDohclhUF4e0LXdMsi+9cB+TL/O+P8k3RJ6t0gl
	4TK1LRV4y2Hzqo6llK82XkQRWVKjaYrWixkwvb+AiubfIL0EhdtFQTbM=
X-Received: by 2002:a05:6102:54a1:b0:7db:1584:498d with SMTP id ada2fe7eead31-7dd9093c499mr257467137.30.1797662893709;
        Fri, 18 Dec 2026 22:48:13 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9089d5ddsm291002137.6.2026.12.18.22.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:48:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:48:08 -0800
Message-Id: <DNOIB6AHFYLE.3GZQ7AKASKGHJ@gmail.com>
Cc: <andrii@kernel.org>, <eddyz87@gmail.com>, <ihor.solodrai@linux.dev>,
 <daniel@iogearbox.net>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <shuah@kernel.org>, <broonie@kernel.org>,
 <linux-kselftest@vger.kernel.org>, <caomingpei@gmail.com>,
 <alan.maguire@oracle.com>, <paul.houssel@orange.com>, "Sashiko"
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH bpf-next 1/2] libbpf: Count modifier steps in
 btf_dedup_identical_types() depth
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ahmad Wicaksono" <supersonix03@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261215050257.8235-2-supersonix03@gmail.com>
References: <20261215050257.8235-1-supersonix03@gmail.com> <20261215050257.8235-2-supersonix03@gmail.com>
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

On Tue, Dec 15, 2026 at 12:02 PM Ahmad Wicaksono <supersonix03@gmail.com> wrote:
> typedef P -> PTR -> P. Two copies of P, used by two copies of a struct
> that dedup compares before the copies of P are merged, are enough to
> reach this loop.

They are not. With two copies btf_dedup_is_equiv() stops at

  if (hypot_type_id == cand_id)
          return 1;

The selftest gets to the endless loop because it has a third copy, P3:

  1st struct s     2nd struct s     today
  ---------------  ---------------  ------
  { P1 a; P1 b; }  { P2 a; P2 b; }  merged
  { P1 a; P1 b; }  { P2 a; P3 b; }  hang

You made that BTF by hand.
The Go linker emits one P and one struct s per binary.
So wont-fix until pahole hangs on a real binary.

pw-bot: cr
