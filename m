Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796257201;
	b=gpx3aPxEguBuLFkn6XkmBKafdRuviEkJZFaZ/RKYpEWxwEA+a5zXfMAzlJf5H2hSMMVH
	 XnfL48jSiya7xhDmW197OAIHn6i0surUIeVk/TN9mrNAl/42CXZFAPR3j9ZFr7LCSdLJE
	 yoQs0FX5PNTdU67l2zeBjCPAa6c2LoEUmeVCX1WHpIPt3vyaKRrk4FAMeHXBbdH5jM/KF
	 2vD1Cs9qwlmIyxX0pBa5b5uuSeu6Xg9CYcGHgfsjkGYO8ah6t4eqshAuRlWy2UbDNToi9
	 VuYLUzi/VRDljKY8xwLjbZD+DAHER5FWEthbIVUgwrx+/AKHRkWd4NumPf6ETlR4+mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=X7WX2X1CKAXU2KN4ggpt8Kq6MdsnFQoNX6cwiectt4U=;
	b=PpbdgFTYnG+i7qEHaW1c5/GFtAuCOgE9VqM4QQ/JHO+APkKL+EpVdRi6jhGyxHibk52y
	 4FKI7J/RNqugYrkYTStSwDeyFJ1US83pk40m6UG5hgPO3smnZdwy0Y7kSFU2Z5ei5CuAt
	 /9qg4mmAOlo/SKwSxy9OYyvAN/VN3mplCLeouIiLfP96JqJv/QdLsv3d9TbVFbUXXt+1B
	 zr4w3LE1fppGZQXW5qtJF0wC+mAGjoJJ9cJP/3ft1DtoDIhMSMYDSCOtww26mpiDO/4+3
	 zai6BfTBWfUQyOJTEnBywyNbaVm9BjtJkSLNuGwmHfS/mxN+NW6tipAGD4WnQRfDEPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEsaZvlu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C93D606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 00:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C93D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEsaZvlu
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f05bc71e01so59462635ad.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 16:20:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796257201; cv=none;
        d=google.com; s=arc-20260327;
        b=gOL5KC3zK9QqXuFTjtP+sbynfYQ4DvAHPthTSar0UrBlw/q5kpcevuymnZEfxu23Ei
         aM4juLgW+FETUcmCIR8VZE3d0hf4SqFO0FX+Qb9H3T0A83V/i2s0q172vSCtawsh4CZV
         vipbZ7vMYpr1JzKZuPyeudH/12F+otATbNdtLlT8PMQH6ckTwoTCpFbgfvSxiGKkMYCa
         5owV8S2Jyn11OTYbBGp0VKFrzEBwXPtRndVKwjA9cCJyt7QchTjrSz+LvfYPnv5yMGaS
         92EuP8KnEqjc4RJ82CM7K0T5oNiXpbWBNefFv/KjLIQAbMKD7oKYed7aQXP3Z22x9XqZ
         he/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=X7WX2X1CKAXU2KN4ggpt8Kq6MdsnFQoNX6cwiectt4U=;
        fh=NPVFJnkplS0XBaxDJfGZcLOa8RPQHO8kfhXKRMGAFb4=;
        b=FWfZIaJwpPaNDGmy/P4f7UhEOTAwjtI0d0ZgokTh7+Lqi5+hSvDbsvQj0m57kPBjod
         ImEEFtelwANiRmif6UpiEFLEEN2hjWdKO8LpF3wIUP2BhZz5LCV33poAhRsha3UqCcHx
         9lpQgFJz78C7y/a5EbLziBRaDVeH4X7zuq+Hm1ojY6todkyxUYN/SmxiQoBw12aeKsvt
         IF/CaIj0q9bSJwCSo9RjaW/Bxm6hnLsl9Ls4ruc2KovF/elNpXzImtXI+TRWVPLlXjDO
         J9ZGmV7SS3dYbQL43ZfwTehtIir+qtt5qqCo3wA/esbwqx9aE+djEuQYw1nhlw31U08V
         hqgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257201; x=1796862001; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=X7WX2X1CKAXU2KN4ggpt8Kq6MdsnFQoNX6cwiectt4U=;
        b=zEsaZvlu/P8+8kgoTTIa37k3/qlJEBaATpab6R6cLPZsSF6xg2x1MD3G24rU1l6G1H
         qHw3cTbBP+rstsAw5zdkPs0n4FZiZY0BMX5OvCLC+POfcqduE5qevm1SuviQMItyZsxw
         w/8967KipkXNQozedr7XInBvUTEWxD1sZfeyxzvmiMsqWCd/tcADe5LB7Pw0qqEk7Doi
         0F2v5rYiVY92+L81WD4+ZiOUyzzwXO/GyFe6WAu/exlsvChN5aWS98yLFyz8DubRrx0f
         hLhxZDxvRO0x9qTDSaRZrkHPtTagEGABpNhZyUskASDQkGARH2CAMlceth3ucoA40GUE
         Nsmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257201; x=1796862001;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7WX2X1CKAXU2KN4ggpt8Kq6MdsnFQoNX6cwiectt4U=;
        b=hDAqMgeYgdqnDup2dApvb0uBvu1lw3d3RsJ4EpfEGFHT8YEcHYrfX5TANMOFn/3Ctc
         u0U7AEOf3pVTjcnex2STUJav5CzF2UHSVDWt3eCGx8GS2AjFseLAL6lMRtSwy/iR/NMw
         ZLe4XiYn76+RQta6vwcIGcJgiwxNkYq+t6d0jPvYvabBSBJjQDAWcVcnFwYNQIApg5lt
         RVVCJVT/Qms60v6/92gGot2xLpF83cXyfJwJC1Qn3QS4rm5OgFcv81ZiJeL4lEsRCtQW
         TbrQNkfZuqyUxT6vV5Ag+Pm8dgl/O879cbcPRaNHE2LUmeHrwTdVlpWxN35wfMgOUWfn
         c/Lg==
X-Gm-Message-State: APuU4Z+iCKEjuUCKfSoxXg1cA492BirH3J8HQpYcCDlE7ByjeLBbXHgu
	fNax70obo/ymoWF+HCkSU6Ky49JBKAUBUVryu5sPiqRj3pF3b/kcgSJGxZkHfDG8vq0Aa0R5RIb
	UkUiZDhk27HZPd7bCl7v0bDUU1OORVw9z+cr3gY4=
X-Gm-Gg: AZFdTZfJAejHI8s6Nn+6s7ZaAALRF7FgeqcIVb+n5gYg0KpyA/cqWwyD2JLRQuMZYDv
	dkPth4r/Pa59GouoLSGkG/DdYWgb9lwl1wvZkKhJOpJl6ZNfyqK83/z7pwv5nXcN+Ywq8fw9suD
	P+GZtLHZcWeT2u/jDQln5INFqIxb2q5F8XJQ2lsCRhINaLmcz3Q0j/4WNS89+RHYIkAqcKArMjV
	IlXRCEMuxofd/6q1hG4FqmfwI2A1NPdtynx5MKAd4xbrubmANirYxSX+/gYyoGayw8SA2KEvrGM
	quX4tew6b9vHKmsVAl1jpZeB8pQSp9hXlPLa1o30SoDeS877WEUmtgWUBI1VxN9EnxQyiWwgGeC
	/YwmXWowy48BQxktNQJk3kkanbDlLtM6htzEf
X-Received: by 2002:a17:903:4b07:b0:2ee:2557:4069 with SMTP id
 d9443c01a7336-2f03f18f3b2mr406369945ad.23.1796257200551; Wed, 02 Dec 2026
 16:20:00 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Josh Marshall <joshua.r.marshall.1991@gmail.com>
Date: Wed, 2 Dec 2026 19:19:49 -0500
X-Gm-Features: Aa3M54r6z-rjffCh0cUGNZRXu_PfmAGLbk3G6PRWQx_VX_9DC3_Pce8LMLd0uFM
Message-ID: <CAFkJGRfh_xV+_uk-Ch-EcxPW83-qaSOKTCOu1tEXQbfWa13mQQ@mail.gmail.com>
Subject: Help with eBPF's use of ELF for developing an alternative to `bpftool`
To: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello all,

I've been trying to make an alternative to `bpftool` because I
disagree with how it does a few things.  This has involved digging
through documentation and source files largely between the eBPF man
pages, Linux eBPF subsystem, libbpf, and bpftool.  I need help.  I
need help understanding what the actual ELF usage is.  I need help in
figuring out which syscalls get called on which binary blobs from ELF
files, and with what ordering of dependencies between those syscalls.
I need help in finding out the parts that I don't know that I don't
know.

My current code is at https://gitlab.com/anadon/abpf .  It does some
things which I think are good.  It uses C++ in ways which I think
simplify wrangling data.  It uses a compile-time regex with a
stand-alone template file (use: src/cli.cpp:123, template:
src/userspace_template.hpp) which is easier to work with than a series
of partial strings with distributed modification and assembly.  I
think that the data structuring for eBPF ELF object parsing in
include/types.hpp:356 has a more intuitive structure and meaning.  I
think that the ELF parsing structure in include/bpf_elf.hpp:67 is
easier to grok.  But this work is still broken and incorrect.

I'd like some help in understanding and filling out this code and
documentation.  I believe what would help me the most is for someone
knowledgeable to look at the ELF parsing at include/bpf_elf.hpp:67,
figuring out what should be used in include/userspace_template.hpp,
and completing the documentation in README.rst.

I've been spending a lot of time on my own with this project.  I could
really use some guidance at this juncture.  I'm happy to fix things up
to make the project more standard and easier for others to help me
with.  I just need to be directed at what to do.


Happy holidays,
Josh Marshall
