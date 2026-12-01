Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102366;
	b=LGOK5iFO6q0VDIz+JwEx5vkzyQ2rpTPyH4LN9DX5VrZkR5GH/F2VHAiHztzOPQ2FQpkn
	 O4snRbKXmnD7ZBnfwuMy0IlCAUTiQ/dFOZFlZSH1Xn6MRKpMfUFiU2dpZhsGssBY/ao18
	 dzqg36vvEz16re4FLor3tQUgTcyk9XqGwugkWihRjFw3oX12hsDJDa9G0A4mMQRNz92fb
	 Xyfjk0HGbKsQ/FNfFpX2DQUXQt9JAMUlPsNpMUD3+PNQmtXWmqhITpQ+CAyWJwyscln0+
	 jPKLs+tqrToX1/ktFGF1NvEnHRWu19moK01wbgofvCykj0x7n5wpdelQER4vkOTND9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aBFaqDqBffN4PjnP5hw+HEsRtoElkknxec6V0T6193k=;
	b=JaCC059WoWTVSRnDRnuGIOTfN9Lqv3VdPhLq4TSch4gVVPp0OoIvql1JeEmnyNXb66Be
	 PXPXVMMGSqQxOmevJ4NHC2my/7RhrMBWOdjwxy9qXoK8k1yCqanllXsIzDUCWCA5bTFoo
	 4/DDSYxeMPWRTooepBtOKqufm4i7AHf4gDIT0roA5NmikgRX8o/3ZE7LE6r4SvJqVa5Gi
	 GiJEmQ7tkxlZEqaMw+unCyDEJPH2rBP6Ikfpj6V5znGzdrPCcO8f0cY6aDhTuZMsFx+vT
	 aFmtVA2ZTkT3USCldGvuiIvv/nfpM5SoEj08fH4fE4BcIpRv2aTLr9d6jg+qUxBS58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUZB0IEA;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E412D606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E412D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUZB0IEA
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0621eec70so81852675ad.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 21:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102365; x=1796707165; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aBFaqDqBffN4PjnP5hw+HEsRtoElkknxec6V0T6193k=;
        b=SUZB0IEAE8gPJpVUpfuka/HUA3CfEEPLnFtH2Vxfl1LtIiO2aMuubXQWwT3J0PVc4F
         oiLaJHgR4vSIwRRimmcVtNRdk5m89RdIk0/4MzOG7crT2BDMAaBAFIs/sMhYgr3SGvuo
         nrhDiRQoRP6xFik4mF11Raue1l5ZyMEl5gOs8C7oXMPEN2MniFCwguso2iwhk2ecC1cl
         vwTdz6Vp4jFqWjtvT8aH6nuWj7ctHDM9j9UjiVH9tylYkKXImqGqbDS/GDeefSXhHRAr
         sIUlbStTtFJR0cDHDZS7lXBfb+gAf26PUcvH0AENpRq5apvneeRRVDLCkJ/TPFEwatNB
         SfGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102365; x=1796707165;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBFaqDqBffN4PjnP5hw+HEsRtoElkknxec6V0T6193k=;
        b=SIRzackhdZY7XNSzelYjejMnr6BPG25WOyNn4LJO2wSZS7tNrO1bGJZpQfdeeFQscM
         1B4YQJVyJUzX4EFUiK51BYJJF0EyFFDfqYp83q08CG4Yos4gEhzz3ki0hEn5KlaWjZXQ
         l6OiXUQW39dy/EgCe57uAE990PfFHYhNLWQOCuY840o6gpHacTcZiCa8NEefvfk17T32
         4jvO08S5u1u5tAQNomUTBEdM6sfhSz4plYitEUYLdM+OcEABk19cRNoPsIQj1RJlu5pG
         gjYoMTLBORarmoM7Jj6aHKOcXdkrpNBvpJ6skqWoMdFpbrZawuRx13Gy4Ii75JK6Xj3J
         dZwQ==
X-Gm-Message-State: APuU4Z9Y8NIrc8mCimEDa1exqkOd7xfBK92dyP+ATK+TVi+InwmkY5a3
	di76EGpjZmunlOZRS2mtfJ97R+RLREhANGqnhohqBzJR6y032u0yPv5E
X-Gm-Gg: AZFdTZdtQn+SvvSpndAO2EfN8Zuwo1ZIK+juJTnersKoXh1+BS1yUSyhxwlcc0cma8X
	I6Jl94t/2tONqs2/RPCvjqYKrZh5ANdJ9CJC+4H9zDmyR7JsOba7ekqlWFkf4Jmc54manozCP2Z
	uuPBwKHcOTT6y9VNoSqhLZQwaTzijSy2IKSDeJDH6h8sVkL19Gk79trAFkYJ8kHN56DsfhmhTJC
	jDQ7cTSVsGe8+WeV28lV7xDOWY8plFjWl32HKxNLhhy6JpEGdnwat1VXAzHX+lcCv1LFf+ppLcg
	+KDKDmpAnsvrtFJestVF9QrVLShO1iGrYulTciwqy7JyM6oRRo/OmnDKNVWAJ3O936wlIyzYmVa
	rixHI/uI3C9MQU11DQBa6km4oEltDiAiPrSfPU41dYSOHe9pB0CxAl51QupPKBCLVZNCsEZzJPD
	gCeOVLI9npEUaW/XL1dMdtNNwQBvkXR16UeVtuFx3MdCGbDJCb+zPDhEaecvTQzY7YJifzGz1a5
	tjIDv+6z7rxgYp0M5BE2U1QSLyKjd5O9O4XkJGOZK5fbP9y+nICBRUD15/8dfCZSSRfuhwQ6Qx6
	yNqeoXwe+jbJ4LkeKLjAR5h2PM/s/YLAQYy+ixuf9VPRbuCGRepimZK9XDuy0IFtK2+WaXkkBRj
	OKA0d6bn+YJTQnDm1zUA+W+KZOxxROAD8apNIt6Fq5w7PKFWz9NsEZ2IM
X-Received: by 2002:a17:90a:d2cf:b0:3b3:ffb2:6ae3 with SMTP id 98e67ed59e1d1-3b41c902f49mr37180521a91.32.1796102364831;
        Mon, 30 Nov 2026 21:19:24 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm12236700a91.14.2026.11.30.21.19.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:19:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 05:19:23 +0000
Message-Id: <DN955F4UGP18.1O0VV0HJGRUQ7@gmail.com>
Cc: <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: Use isdigit() in bpf_bprintf_prepare()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Thorsten Blum" <blum@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>
In-Reply-To: <20261121005306.942603-2-blum@kernel.org>
References: <20261121005306.942603-2-blum@kernel.org>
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

On Fri, Nov 20, 2026 at 04:53 PM Thorsten Blum <blum@kernel.org> wrote:
>  		if (fmt[i] >= '1' && fmt[i] <= '9') {
>  			i++;
> -			while (fmt[i] >= '0' && fmt[i] <= '9')
> +			while (isdigit(fmt[i]))
>  				i++;
>  		}

The '1'..'9' check stays open-coded.
The loop in front of it skips every '0', so fmt[i] is not '0' here.
One isdigit() loop covers both. No need for the 'if'.

helpers.o builds with it, the snprintf test was not run:

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 937a0d7..6bf36a4 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -928,11 +928,8 @@ int bpf_bprintf_prepare(const char *fmt, u32 fmt_size, const u64 *raw_args,
 		while (fmt[i] == '0' || fmt[i] == '+'  || fmt[i] == '-' ||
 		       fmt[i] == ' ')
 			i++;
-		if (fmt[i] >= '1' && fmt[i] <= '9') {
+		while (isdigit(fmt[i]))
 			i++;
-			while (fmt[i] >= '0' && fmt[i] <= '9')
-				i++;
-		}

 		if (fmt[i] == 'p') {
 			sizeof_cur_arg = sizeof(long);

Pls tag the respin as [PATCH bpf-next v2].

pw-bot: cr
