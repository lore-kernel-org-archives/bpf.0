Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986310;
	b=cYTtrOiz0CMAm5fEfJmLJlBZdzNSjq1pp6+cTbazayqsBFmyXwFGAO8fKyEtVAaBOgsN
	 34EBuoFbW0f8SgjzWFLr9Vpwtg00BIN4nbe/mh/lfLqz8qJiRzq1Q51zIg4IIuTSXWO94
	 z/IzpVBZ936U6SG2beXOitHulVCAIIeUBY6JOi9ygl/vD4++VIdZW708fWtpUmqH2Snn2
	 rUpAR+I8aNMlRGMBjq666JRJR6sEpLPN7tioc3ZfU3/LOPsNAVD5rm+5mnItiqCcKmqTD
	 P8Q/WRZ0Mxhr7GqiP9z76IBcr0CKGPLFZnG9dJcCLsHdrAR97ROkxKIDh//JsjD0S/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=3qBjSt/lIT5h5AArEWBcZiQry8JBeVkr+arVdZjy1OI=;
	b=j7xvmX1b7EK3sDqXEP/Jz92MTG8BtgN1MwZF2O5YBym65sVDK3LnBheveBSbijZ/csSw
	 +3a43BHE0pQ+YKgJNde5U/MAuTZkzNCyjZ8JyRQwopXahViffd7yMqSnrSQXGuvDyl/RD
	 MIlDOG+XcbQMG3FKyTWkVTqLaxtFFEwy4Ca5cRRZVRWqgDjLHhcEmGsjcVCrDLeqx4Jou
	 B6YTlDNiUE1plS9QUaaQt7KAZESp7VPzCwG31jIYNIKcYM46WxV6Q8qHB9SX2XmbPORsC
	 pkIFD2C6d5UF+NSv3jG3PKqJptBv6wrG8OCYK5m90ANohSG20MR7Ce+5X98zi8oOlNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akC8wrLO;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740A3606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 00:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akC8wrLO
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7db7f87b82aso399077137.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 16:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986309; x=1798591109; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3qBjSt/lIT5h5AArEWBcZiQry8JBeVkr+arVdZjy1OI=;
        b=akC8wrLOSVpxucYpUd36YRa7jtNzYBz4YAgDbzMhZ1N6OUYlowG52TLIwvv6FS8Aon
         G1+hh/hdzSXtwvyeiHjFOA2sRXkTaW6biH3VH6npF2nBvU+xO78rxaR7mViMi9zan+X3
         cMRJrEnJVnbu8U8/q9JKwOMnD3PSAfF6mdOEZ31XA60BIc0R2Rzhpv5CU1wA62eukK6m
         jDfVduIHli7l4c8DGi5wr3ja/Mi8irQ35b0ygXaD2RAKkuGMFH586C6Nze65e8mVRjkv
         sJpwMBa0jBiuMzv+HiUEsaMuQwmCPUhiZGlRw+sGlZY5jB8yvHtsK9kBs6k+LS5FdH4D
         whSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986309; x=1798591109;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qBjSt/lIT5h5AArEWBcZiQry8JBeVkr+arVdZjy1OI=;
        b=DnmzNvmDX6V2AIYy4PHGAlx0oUT7JXe1GvSTFRM8otJYzU7ofJi+iUnOAGlO+0W0yY
         gDAHxTChZF9x06LeS/WvF8SDURNelvnNM4Z2KXjaRhKIarTP54pp1sLqUrb2PSUTTT6P
         FBy+W+VAS+EdR9FxaTxdUqrEUBu4w7j13lSedSANecSrLv8rHw9bbhuGCjeLIOubZGU+
         XuU2YBIJSgrUJSrN8r8Fz2nsFlMqxoaY71jRv9kqvPwbXCvujQynqSRoylQE3K0RyDru
         G49MPI0wnMMqnC1Ggaj6zSc1nTKeb7um720tTH8aNqxm5rzjfYlwHFnoxIsWCGs1PyYO
         OsOg==
X-Forwarded-Encrypted: i=1; AL+hErGPBw45CC6pOFKyJcFr67dcQ1u1urg0somYNq5qIxLHEYq7j9nuUOlsv/wxWd972aKptek=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuaCZRffpYlGn7cwh+6t2yI+P3mDf9lFUAAwtvQJqnezRr4Gf3
	KJEx5D74SdAuT58gHds5jF7CQ5UsYBY9PE1lF4SycfkCH8CCHWmFayLE
X-Gm-Gg: AZFdTZfYl2VuOMBphc6rI7Fw89xeSMsKjV8mn0ZdPZB1bYU8j0s09zpFinRrfxn6LPP
	mdSORiuyJWEVpnRGkbF04u3zMJ5t2LjDbV5kQc3cEkclxux7/VS2BMnf9XVa2AsnZunWqQC7IBf
	0PswAsZmQ8m06aDOVEuVXiuijPVWd01wjm/ZJMlDGvkYaShIy74eAyslDJl6CSrAPtcX65/TARV
	YXNcQ1TdQ+G25cw+COLx8dIfvP0FCx8KPO5hun0bQAvjAqGg+2mQTZ52CrR2Dxn/GRPHn7aJX5v
	XgHO7yOt9NKi9MOidCycp3zYa/A97Gb752W7zOpuwWiDao7f5VU0g3EOiKp0uw9I+LcsC/Nyj4B
	KbFAFtmugzT7kj+1CDZwWAnNO4KUBAW2S5iOSQxuE30AkxDSTzON8MYGBZLjNuTN3TIEdO01Myr
	IBd4Yrl0agsd9bW8RkhhqVjU9DIX+MQoMhRCtJIIe+mDpefdocJdTzc2RwlrZY9810FCn/H0a8F
	5W+85TE16MoRF9CFO5lAfx0UZ5vrBZPFTOhTBNm3FQvPunAwZmgYvUrmpZMbTuI5o3q8ZM2KO/K
	4O7HqKgb8GUzUOyymWEf8HWOTKtxWVqzNDatXtupxQqIwQeg8gTFjtvYu7Yr+5wlvUHJAD/AlhY
	qFCFz95f1iGhAnZHC+HX1Ln6TdQyyrZt1r8eojRl3Aer2deqJK2ROzKYNkCThkwc/AA78yXjMCw
	==
X-Received: by 2002:a05:6102:3e84:b0:7dd:8006:bade with SMTP id ada2fe7eead31-7ddbffe4f04mr1300763137.7.1797986309305;
        Tue, 22 Dec 2026 16:38:29 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm3893399137.9.2026.12.22.16.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:38:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:38:25 -0800
Message-Id: <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-parisc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for
 BPF_MOVSX in the JITs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nicholas Dudar" <main.kalliope@gmail.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Helge Deller" <deller@gmx.de>
In-Reply-To: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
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

On Tue, Dec 22, 2026 at 01:21 PM Nicholas Dudar <main.kalliope@gmail.com> wrote:
> Tested under QEMU on a 32-bit and a 64-bit kernel, with test_progs
> built as a static 32-bit binary with jit_insns only. jit_insns/movsx
> fails without and passes with the patch for the respective JIT, and no
> other jit_insns subtest changes. jit_insns/helper_calls is left out on
> the 64-bit kernel, where it does not complete with or without the
> series. Not tested on physical hardware. The commands and output are in
> the patches.

Helge,
could you pls review the series and test it on hardware if you have it?
On 32-bit and 64-bit kernels with CONFIG_BPF_JIT=y:

  ./test_progs -t jit_insns/movsx

With your ack I can take it via bpf-next.

> base-commit: 0021f17128de5dc0b19f1a523f448df2440d8088

That's bpf-next from Nov 12.
Pls rerun the test on the current bpf-next.
