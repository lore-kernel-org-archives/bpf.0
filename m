Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954061;
	b=qzInkOsETOYMdDpeOdutk4yWWaK2G+RV333iBBlKCs0abs2sA2ZT3VLk8UYBDTOfpi0E
	 jcfRY67skoPRIgeLFXwI5dJ4Pw6yYfykh0i753brXLP1zgadC2/1uW7d0U2dVJZ6m7dmh
	 5L/fOMqZWceJSqzmbmaADvVANiSbnOuNJSXe/eE/TZpR/ZcZtxC76uiqeDFII4gzodm1O
	 GGVI8gFuDXG4VLAxg6bzggYFxu1PRNhHLigwbK4BXEBMDm5JHW/dPZVsrskzOyV1lxqnW
	 QjJCTFQAigPqdAxCygjDERMk20Zu5VU5Xf0RgVWBGZrla7j/agk4leUL2XBcajQEa9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=u1K4PA9WsPk2sfqg9JRKW9v0e8grFbIdIM3kgDBbG50=;
	b=3rt3h6Dicw9Pvnl5L2WH62zFpkLPbplOQuwKPj5ziTz2CAxHD3TcLRdOCLXEfNnjCsbx
	 zpGNuBBd7rcGetGUWhLglRTTT4Rqyjzs3ZSOpNxJJWPWXZJ3zVBk02utV774GjzTKj2ET
	 UBiMcdy2h2jRz/xEwSqPG/BxRpRYFf7EYLNOcjlt7eAMUW7b+YEqCvi9UWBYjtyXQjkm0
	 rw4BBSjmfj+UBAlxSE2R7fSx6IcQ5aY5BExBQIsx54tYFy87xio3z/UaLioLG9UUsDXlh
	 iOpmbRmfxLeZRN/UzyH72ac+pfpwaPai67JZT/rzBh6BYQM5YT6bdE5N5KEnnEscO0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vpq5tgKD;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6E5606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 01:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC6E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vpq5tgKD
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso67771241.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 17:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954059; x=1797558859; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u1K4PA9WsPk2sfqg9JRKW9v0e8grFbIdIM3kgDBbG50=;
        b=Vpq5tgKD2tY3PhWxXEyxg+Z6+WVzUPaDD4RJsNhDVL/akJpTb2iWdcK9EQ37BN2i8Q
         TpPrWuJdBaHJOUAkRNZQnxeCAkTg5wnce1BKHa0keoqNiT/uG1WCcTT2v7hs22V1rRBU
         o49T0EaMFHhqJaEmTCai88Cg1SoL9zLg77crrWmrLKvhBA4vOwrf/C2dEXLFZUMSGqsG
         5pAgkars3uLFXQiYQYrhk+s9snvwB2tGqEZ+qZ9ia9B8jqhSdyV/bcbN3GZiJxO2Kk63
         ZHMLq7/C+DCa5PW0qNIc8/yqsrioas20VpGUIDYBkVBhl9LS67mHn0xPzmbyobR4ggEh
         q7dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954059; x=1797558859;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u1K4PA9WsPk2sfqg9JRKW9v0e8grFbIdIM3kgDBbG50=;
        b=Mtz40Uvc0iSZkYBBsmZSjjYFGDAsEt+B/Dg7yLeBSt1UL+WYO/Evgo3f+u36Oy3XFw
         UZFeFuNJ/zvYN4gIPqkMhn/npwbjHDNUYbwrF909vlUIF4iuRmymnJDVHG5HZd4mE2rd
         y77i7VbRmm2P04ROBxNBS0kB0eGm37EWPV57VbBDAOVvTF5DyAUBcnSrn6sXoMzDkJDP
         N9fjL9Eq17G2K1sLlybas086uCJjRmqxx6I8ULAb2ckckBjEPaJrt3rFzntmaq+oAO0B
         m47LLRBpXNuI+yFV1ZFPZsUlRSrIkKR9ADCbLFb8q4EqvjM5496V1YQDiCoVzlrwwxo8
         u3EQ==
X-Forwarded-Encrypted: i=1; AL+hErG0LrLQD4w4JMvEgldqNIUWWCQ1clhAgxmqY7SWCOT7npMD2jlIXKYYBd5yIbZXgcNHXFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1y38vaXb+yzhYAVNP2L5o3BCoPyThk2ks8uOqbdO0l9HvYYNc
	oDIbreg/ya03joSGKCO8Szdbp3L/Ipxq5mtSTyxe2KiekXzocLT3UNLv
X-Gm-Gg: AZFdTZdYCichBGEOWz8mwFTmCs2jHXvkv54p5G/q6VC9//tQRJ7dLhq0bEdXD+cINUe
	7HLuPRLnruKisdB2l7nnMVKEN6e8IV6CNGc4LxQCvxAcHey0UyssjE4psSWyrB7nvjzwVR5uSOL
	woFvUCSlHuRubmzAMzFdxGcEDadZm/25BN0fIjnhUohYFXVnBXelRNtVeusGyGghHzkF9VUFbLF
	PL+9rBkvwIroBOJCFG2GU+/KSEoM83gI2TDk9cD96vXVpFie3u6aO98sV2L2b5Hruq4H19mKChG
	+1eDT8tG59eBuc6GrkMIXNsd80c6RzfZAJCHd0GpEu4TmubiqN9DJBnDWlNrm6sn1NJcXAF6vpl
	lFSKgC3fylgmNel6WDEcfSJjQq3yQV6Ll2S2caMl94g3cPHKH9IrYk8C/pqfIXyIuSBYCr4V6EL
	CgmY4mTdT59Hq9zlE6ekPofCHqYpjJ6DxRh2dAuhq4Gs9JNfV8aUcG1Jv7dVW2TsCk/R9fXDzJl
	DDJ1gkM+KKq6SvfKQT3Ilcfpukj2G5up0BXTIECb9OUfxKqC2SkV7KinEOKovsfWn4rD1OmYIuR
	QL4iTP8PQD595nghs0Ds7XxrihH3xsp1j62XqHbKBzBTTgjjJ9Ik7RjdIiZBVL6FwiTkE75hE26
	hAMCmvME3tKe8yzc7yV9xTnzOCVlh5Ts4DA==
X-Received: by 2002:a05:6122:4fa8:b0:5ef:cbcb:3e68 with SMTP id 71dfb90a1353d-5f0676f7c34mr1190325e0c.23.1796954059414;
        Thu, 10 Dec 2026 17:54:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f06aa7f4f7sm65819e0c.17.2026.12.10.17.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:54:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 17:54:04 -0800
Message-Id: <DNHJ1NYTXG9P.3KAX7S9STYTGY@gmail.com>
To: "Derek Parker" <deparker@redhat.com>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <song@kernel.org>, <jolsa@kernel.org>,
 <oleg@redhat.com>
Subject: Re: [PATCH bpf-next v2 1/2] bpf: Add kfunc to read user
 floating-point registers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261210223553.2612208-2-deparker@redhat.com>
References: <20261210223553.2612208-1-deparker@redhat.com> <20261210223553.2612208-2-deparker@redhat.com>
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

On Thu, Dec 10, 2026 at 02:35 PM Derek Parker <deparker@redhat.com> wrote:
> +__bpf_kfunc int bpf_get_user_fpregs(void *dst__uninit, u32 dst__sz)
> +{
> +	const struct user_regset *regset;
> +
> +	memset(dst__uninit, 0, dst__sz);

No need for memset.
The return value tells the prog how many bytes are valid.
A kfunc can leave the rest of an __uninit buffer as is, on error too.

> +	if (!IS_ENABLED(CONFIG_HAVE_ARCH_TRACEHOOK))
> +		return -EOPNOTSUPP;

It's dead code.
Only m68k and microblaze don't select HAVE_ARCH_TRACEHOOK.
They have no kprobes and no uprobes, so they don't build bpf_trace.c.
Pls drop it.

pw-bot: cr
