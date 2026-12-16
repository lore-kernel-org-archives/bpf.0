Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437618;
	b=qvCkuiDrlU/QKB10kGy5iMGxUeDtGfZeajOchr40xktQZ41HGMI4zzOyyPAdIz+YW0bn
	 /DV98DY4tuzOv9byDOP2Ths5S97zSvVa4xSeZjG1KjyzoDW+GpYMEJgq0DoH+pJdVdQgd
	 jKrojLdOt+mQDwdL4+QD0g0yomddxukY5B8TOYdxIFVi0TZXR5waL6Nv85+Bsa7ZUHTIl
	 JmAo0AnG24XEAnNMSboUrGvVKxszHKFHYVJDIN4d/yX30qtM5gs9z+4w1I7WUekT/BYAQ
	 xWx1BPSth7AqjVop1myIfxvr0mWfMmJav7HyxdSDyLasxA6+WDc1UzOd6ZZAuj6BcAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
	b=iN/93AyVu2QouJafLqX7u2eJ4Dh1wkrWi5UQ//0L+SE/KhQoVp9JZWKF/7ge+wrNKJdS
	 XKvVL8cJeNy2HY6QdP4h8G0KGD2YLFqi2YNuzJjV3YUxhgIbGv/ZoIagYnJes6vnHCLlo
	 i/oFf9Pbt+BxRlmigv8LfjvvRSmzpCFxTJNFw9egiPw8ld66r2AumQBpV+GtnK/hyn/it
	 SVgDkDd6+65DFGfpYkyNTcvXGIRyOBisgC2W1/ihgCbnUy1plCqQM0F+UAtmFLrx6JV3m
	 1ierAz6Spgco7Q3CmzI5TRAhcTmhZiZnCRVZxm71bpDXw+E1w2LY9cMDNr3xCk2Vpnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=dWSVyV6d;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40388606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 16:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40388606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=dWSVyV6d
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5578d07096so34601766b.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 08:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797437616; x=1798042416; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=dWSVyV6dS/HrjB71TiVsZ7no+Lj8QSqHM/QpmVnRORyY5VLhtzUibTNMub1EalndSp
         xI89YOqByTqhxI8ROZXI0Y0Jbua7wKL1X0wiNuSojA12IyWXNmdrnidX9uY1OJ8oG882
         zohr1UmcZ7nl8UysIJQ3/16GZuG85AYgmCcT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437616; x=1798042416;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=D6HtYL2dykO3ni7wWXHVUfkDRT4sc2/LdoVsFbNGw+V0h2rN4cLfe1DWrvDVy4xan5
         QfSBlEWUeQzO4b/3PC6Ztbr6A5zK9pP/lA3kCYEbfNuJyvGOhSAJ7UuQG2kvtXR+0B0v
         frJrGD5YA5EK/Qx8Yqg695Mx9qUmocl1qDvij+qXhV/fqNRrk8P2GhCEKJ5286sjsksw
         HocbVONzBhEbKkq1C51+L08b8O3atqkkg6UJ2F0os7QgkIVXQxEQdKo3f0iH3gQtQmD7
         GTtyrV/BnaNI+Csk6NO7tdQjoVnBgx6YFYKDFVVueX+tkfkWAW3fhCZ3063OvTl2S14h
         KpAA==
X-Forwarded-Encrypted: i=1; AL+hErFT15BgWsyALBTLre+XMPKqmqihmtm1eCTp5vldmQsLtWx97pf71By4ErKlAjqXmE+F8iY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJI9vy0zPsQKt2egkrbPCMNxpUTgDtCSOAKAQayE8StYS/xGO5
	EbMMwQuqFohQOWjfLAR3CFgu2BVQUzr/qucFGinFlqdYBmnA/lu3c6etnBusZ3N0DfGbQGtZaey
	5pQnL2QI=
X-Gm-Gg: AZFdTZe/8IVbNKX4U88Rc1QXgXCHN9FeoGIpEEfj/rRIfAWHY8pyjdJp80CK/+/LlE1
	T2F5vkvf01u4q0Cmhb496xhEuq+E6NJcDgI4NKevCOHZTjqrHfZptHDqs+6Oi/pI0tYJsAN0Nbx
	ANqHvs13/fo6dwK168Mvf3psAepEOhpliDlOjsW5bNPHMvu8HEddBGnninzxtzBoemX2k2fXoxS
	N+JugLUVwlI7gUz+PXx1vFfKZeT5rnzv31iuPy4RC4QpXLZXhICcb50CmIqy7dExnhvQWroRHUx
	igBl3EZFNPkDAY80SYHVOjaQzeRaPGPa059+qbXaS504YOg5QlJQAe/x391yzDtKDwSNDUElSBJ
	qv7LTIpfZz1XZGsUVr732HIU94yQ6LHuVYVz0x+qA0/js1jPA3PnfAsmUSma1RfSCZeuSM22ujW
	w2t1TtRTG0E+e9wNQx7iJhe6LV2ZdM5PRMP5gsUfQ6KN1IhTxVDNERbGLyf+HjtSq9Os5ovGntm
	EShXp+7VAt69kIbUgMqSxObX1rYWxIw4ebKwm5be7ISE19n5/z6OR8gdnq/YuEc5ui+edccc0xG
	7CcBfOVRJSygCJoHCR4oBW7Lwy1ybj+q4X9YvIVTk0eBXSYCx2aizzzq1pQ7kLJVWbHY+MtVOJH
	B8slpj5F1LwAoZ6zNFmunUTQt
X-Received: by 2002:a17:907:3e25:b0:c52:7629:a9b3 with SMTP id a640c23a62f3a-c5691ae254fmr32645166b.25.1797437615556;
        Wed, 16 Dec 2026 08:13:35 -0800 (PST)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com. [209.85.218.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1210sm92745366b.32.2026.12.16.08.13.35
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:13:35 -0800 (PST)
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5578d07096so34597166b.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 08:13:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFEuFi85Ss42AqxNeS6TCDrITcJpcm1jEl3W735ry2gq/Yodh5tTViu8xuQCtSqDKodx6g=@vger.kernel.org
X-Received: by 2002:a17:907:3e25:b0:c52:7629:a9b3 with SMTP id
 a640c23a62f3a-c5691ae254fmr32642266b.25.1797437614863; Wed, 16 Dec 2026
 08:13:34 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner> <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
In-Reply-To: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 16 Dec 2026 08:13:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
X-Gm-Features: Aa3M54ojvjAn1nTdVssKOJCjWgulIIGJNQA0YC4CZs8e_JdOIO6txFkY2SB5EqQ
Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 08:07, Christian Brauner <brauner@kernel.org> wrote:
>
> Fwiw, I've PoCed another approach that allows us to catch this at
> compile time using clang 23's context analysis. It's quite obviously
> limited to one compiler right now and a rather new one at that but it
> does catch it during compilation which I find quite appealing.

Ack. This looks sane to me.

              Linus
