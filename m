Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796454919;
	b=d123U1BiUgQiaRLyIGpirBwYO33ku329gtAnfEgMimb06u6vaqHTHlLHOwTPCVM12Icb
	 sS1938zkR4LToy9TGtX1OGeSo3xOVPY4+TWrwCpIJc5nsv1AUqEkwbIS3M78nTe1u8MZO
	 NNQ9gEtsvmDC8/EE+joZ8LllCll2doty1LfAyEruZ8tqEg+rRQ1mgqKBhwORIB3U6zD7M
	 hKnX36fbnSMvacZeadLV9J+TKxWKd5vT6QP2x5OlfYPGEuIhoAFpsegvcvFgfIARMfq6U
	 xHWHdm6vt5CAisQJ4q35ulRqmPj2sHhU7GU2r/XkSSntjkBVLHG0PjO62KQQ4PIFaGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796454919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
	b=qW/rf8WjIeia9jGl/mRekr7+vkL7bDzZzUlyvOQXzfrXPuOXbZwNrvc/j4FF4bHnZORr
	 5Vfgw1e0LvHeRFS4l8i5rQYDPbKtGwzP/QK6Qgt/32MOtfcjdicZU5UDEBH/7nn/hlWCx
	 1hflU6E9NEMjNMkvN2e9RSrDcFN/8S/J+nOYjuRirTsojjbD8pHw6phMcfoPw0JQ2z2wf
	 OuXRs/Ztg32zXKxuSvUpdqoSkVHWH+4L0thO4D3MgFNqQFvHvR045Nu2dkalPwSN4uuBB
	 ONBl0hlUmGTeGwFcHKmIcGld84xTqoJQlhAUyW78WvfS4SW7aQe8jghh4+KqzKwlVhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aascWQUP;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE0A606A335
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 07:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE0A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aascWQUP
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cded3aee68bso957117a12.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 23:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796454918; x=1797059718; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
        b=aascWQUPdfzoue//DKwrI3qBVXh6CUBWzSHaF1VrwpAmwc4f99cSPCqa0yj52H0jhO
         rhBn1GVsBEdDaVH/oRvFTwI+i2lqHwBBYqJk8yWDZSbEFzt2AmQpHAALLjgq/8b5/rbQ
         NUcIPmjBwUzaZYGEpzbYNDBq1cbDZ4wEO9fWNEKA7fOsMzHk3xpEGi6T9QecIC/dk2/p
         Aju/BuIk23j8lF/6RTebN6BfvvCIcRcbgFUFjhfXSDpSR6gzjlJ/qIUEBqZvjVw+eBmU
         s+4AvxRh61spGdusD09EIIz6nffN8UDiyqea/KEabXNQdmI2ovLCFndOZ0aJ72DeumNv
         RvMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796454918; x=1797059718;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMwCDMMenoVLB/mQMv6ECW6AKfcxKP/myn34t8YvfQE=;
        b=h+VANJCddPOauUbLCoo69uaHKP8cQBqdoV+57acZLPjdn2ETYUKTRMPEIgu21xpac6
         fJJoiDiVy6nwM9B8emG9+xG4hZdLKxonHPGW8asZZScXJ2q2EocMIpJxEAYO15gv1Vtw
         gD5sqtBrK3+r575cxSlzWpmCoJ60ChPEMZ8x8agt3SjtNGFbwhVptKtuaWDTuTG5GGkU
         dFJtB0zlG8Z84p1R1fz+nSSuGu80Ou9tCj3TJbU7zXtqMq8RoDURbYcjG3UAM9pbcv2y
         FTx1baBIvKpM1jY5ql9bWHzbAbpVLUtOMR2xnOFbSW7GxIn+2d7a2hHyZLzeOShLwyRi
         IurA==
X-Forwarded-Encrypted: i=1; AL+hErHSExEAJLrIF0fuGedf2QO38hTvYyme9Ynjjw+FVHjPCiXkL1r26kShPoOflWqDSg6LE8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFebYtKeoUks25f4cceeDhNDxlQZIa3DA8Nge6Ufvuk7sH2BjfI
	Fzmsm+CUATyAU5sAWxNbLgW04jtkmlhic31X+0VbBQ3nDN9tCZti265iWNQ/PA==
X-Gm-Gg: AZFdTZfvj0B5KVjX5Wsi+oYyR9uvoYw1547FUfohTGFOV6jP5++RYq4kgpRyihuQstY
	oyYi6ZT2qu7Gwvv36v0o4z6OH2AACoIKpH3DbUluWdse5AAzMvPwRXLTZjdtlAmg6evH9FxS9dO
	sFQm4QGSFrywXs+Lx+1LczaiNuK+Sib7cruzffwbMEM1mCfNfCM0f622U2TiJOK8qDA2G6tZIMF
	3deD/cvEoSidbcJHeLsawyupENzvXhkAudcCgTqVLxrkcH5asPVBa7ACZdpZMPswqieckpebmxR
	EXGHB8aqw7LDyw1bEBG3BtQyQaz+nIZ+JH5siiAugpzSFezC8VmRlfFStZhyQHbV2Knbf+ygpX1
	jRH+cP/iBL7+v22cU12sPAd6AfhHeHRaQZZSSjOd392UfA3ND+eZFpecZmoc0cn905MX3PCs9cX
	tWQTd1jWPqcXSFvyGBcpHICABxovrzMAkylmvkYGLBHturr2SwUcTTI8BYZRbKKQN29WJPFG8iP
	EsUzSBFMH0SMUgp+wNt5/hmfzFPCLbrD/+K2DJPDRbqDG04OLVJHiTHn+BK3UjkURT676GcGjqS
	w4U70MCeUFxw1eiuH+BZDIm/g1Ul0rc16npoxj14WZd3Zd0L3FfqQ1ILdkG2ACA7wxVD9qAiOWa
	Cz9cz7c5zjsBakmwNHPtZrAqalKghVsHJdQ==
X-Received: by 2002:a17:90a:e707:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b5e05490e2mr2441580a91.5.1796454918224;
        Fri, 04 Dec 2026 23:15:18 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm7548114a91.1.2026.12.04.23.15.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:15:17 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:15:17 +0000
Message-Id: <DNCM4BUCOCJH.31LQ4X8EYDTH9@gmail.com>
Cc: "ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net"
 <daniel@iogearbox.net>, "andrii@kernel.org" <andrii@kernel.org>,
 "eddyz87@gmail.com" <eddyz87@gmail.com>, "memxor@gmail.com"
 <memxor@gmail.com>, "martin.lau@linux.dev" <martin.lau@linux.dev>,
 "song@kernel.org" <song@kernel.org>, "yonghong.song@linux.dev"
 <yonghong.song@linux.dev>, "jolsa@kernel.org" <jolsa@kernel.org>,
 "emil@etsalapatis.com" <emil@etsalapatis.com>, "ihor.solodrai@linux.dev"
 <ihor.solodrai@linux.dev>, "alan.maguire@oracle.com"
 <alan.maguire@oracle.com>, "acme@kernel.org" <acme@kernel.org>,
 "jose.marchesi@oracle.com" <jose.marchesi@oracle.com>,
 "david.faust@oracle.com" <david.faust@oracle.com>, "nick.alcock@oracle.com"
 <nick.alcock@oracle.com>, "bruce.mcculloch@oracle.com"
 <bruce.mcculloch@oracle.com>, "nathan@kernel.org" <nathan@kernel.org>,
 "nsc@kernel.org" <nsc@kernel.org>, "linux-kbuild@vger.kernel.org"
 <linux-kbuild@vger.kernel.org>, "dwarves@vger.kernel.org"
 <dwarves@vger.kernel.org>, "llvm@lists.linux.dev" <llvm@lists.linux.dev>
Subject: Re: RFC: vmlinux BTF from clang -gbtf, stock lld and a libbpf tool
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Can H. Tartanoglu" <canhtart@protonmail.com>, "bpf@vger.kernel.org"
 <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <5_2j2Qu0yqAfDduigqWyA3PiXe1QR1QYpa84SI9cQ8KqCRbVCTtNHJT6FodDVEvSDlwDhZM8Uy0FqqYwI6TXV4ZQ9-L54QgJD0sRG3KaZWY=@protonmail.com>
In-Reply-To: <5_2j2Qu0yqAfDduigqWyA3PiXe1QR1QYpa84SI9cQ8KqCRbVCTtNHJT6FodDVEvSDlwDhZM8Uy0FqqYwI6TXV4ZQ9-L54QgJD0sRG3KaZWY=@protonmail.com>

On Thu Dec 3, 2026 at 6:16 PM UTC, Can H. Tartanoglu wrote:
> Hi,
>
> Alexei asked in llvm/llvm-project#183915 [1][2] for native-vs-pahole

you got feedback before. ignored it and just resent the same wall of text..=
.
what do you expect?
