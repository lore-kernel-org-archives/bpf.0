Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680021;
	b=H+OwQL0Qe2bp3WbFPxb+LTRx6l6+ngOKSkh3NMHg9zZWWwHkWqHLuqJcMEFv1WS2t5KN
	 jJNeXjgn4LRhNwAyuuU+27SvWfb+mvnczmQV5Sg/y28n6IlPvMP21tkgZOCiRcS6HVvGZ
	 n3mHBDowam8tMPuJrCbjqZsqOtT2AT78eYD1UAfk+HoKrA4T7bjg/LOFV87lpN4aJS8fO
	 oHLS07so2X4H2kK62ogoOvzYP/dayur/WrWg/xPwc3VJNRlVJU9DckefCzKPlxK6GUj+b
	 Pe5WJG2gKwKurRu1ysNuQAZCk9GX3MdSuRP2mC3UdafaF/ATpbdYT0x7Yc+jFxspFHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
	b=o0SUrKi2mnxETv6yaLOs1GzsKhhk9eznSh+gsIzRq9HAWKVV64z0ae6oJ0+il+iPbs8d
	 K2mWIzyo3vZVEOTssTP0xfhA8ughFd8jUsQi0Xqc1aOB65loGcAaUpubZcPl3PCdWrqD7
	 C/Yi+Iot4D2xCCBfyMqoVyhuG+UnQYxP7k6WDjr9l/8A82V1aKmd3jsIbM99H1W6f9bNi
	 Pf8h32dBUgyg3I5TlJ9PzbVeIQWU7gnMPr8vOoFfoPKeXGro6dohHavTmUhlI9OYHzonb
	 hG02Gua0cNZySEnlib2OorZ9f4rCUhskq4WMHEEcAAcyDspoV7ftf+XYMMwpTg+B5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="icQAM/GQ";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C0E606A69B
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C0E606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icQAM/GQ
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1618017a91.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 13:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680020; x=1797284820; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
        b=icQAM/GQnPoQQSit121SoGg+sN8PKkxR8sPiXn+KBVItZbsNkKyDmPf4VBOaCv+44K
         pyxhVt4L7rm4ixTmholRjlJzPjG4as5jUN0a0AqzCXT9hAfYp7Lf1rN8mbPIGd2Brd2i
         MObQYWc4VCfRMntD5DXwLtJIOJ4zIcO8rcI9slubxKLUiz7ZROaN+Wnf1Nbq6XKIjbsD
         XQDtQZqscXDAMCEar08qGeBIP+PtgCdUJCJVsZ/NDUeZ9n94P4WOgPRM5SKEaY7tQ2Cs
         chA9XKBd8I4StowH9JwjkWyhRBHgYxsJxiGjO9Jo/LdwFynEUeq9fkBqAZFw9p62qbd9
         o3uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680020; x=1797284820;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
        b=JPTZ8reSErCilff+Hvek/98G/KR09hd9FOeoU1IUiS9M4ytc57kHSznUTQiIUohknN
         qqZ5/n5oUMeyEyQlAMteQyw5J+oHVM8I1t3Nu6CoESM9W9D0ZnlFlG7xGQw5cFPj8gNA
         bw7I3Zhw9Q+KSurPPJrAdU8T0vX76oqbOG19IVaoNBQWqtrvbG3bmvtfch3fpeCAE69+
         mVUFYTQACQedzm4SjOjr0debiGmC2BSNyvZyY8PLmFKCiOUi/Q0gIjruEkyHjT8rWFCZ
         Py3SzCsk4G2IplQLRF3DnA1D6VekFKf/EvjIe6uP3A+6FzfSuT5sFZrOJsFI7O19PU+U
         4dgA==
X-Gm-Message-State: AB4q+uFFPElkCqFAgryhm76oLFq94WRrp5sKdjvidKUE/hsTUo5rbXZL
	eIYR0uVbFDTQZ8ikuTb5gwfvWjyfXnAgRvP06tkh2t/QliI82MD6DFgHQOuOjA==
X-Gm-Gg: AZFdTZdgw0LLi0fjaZt99Oq8kesViMKZ1oCaWrT7KS90YcRb3Cp6jGK2oXpT10FtC5B
	k4VpyZRU/uZn2Mma9RZg4hUSGfZrsnEmetc/JL/JsDAdq1M3C7JXCX3cQHdwyxzEbvpZf2oYipz
	JwIZ3PVCpKb3M0ndcAqxAGU/gMdYD7HU0m5xjMWJObqK/PDMiK/jMltPGv7vJ7QS9LTMS552vww
	OTwd+HTKGJD436wQ7paA+WHmgHIRkMDh/ofcrrXKxrG7Txcxsyt0crlmwLrwLj3osHT9ZORYZB9
	fYeAjSAS5labgjIaK4LYkGLtTdSO3CNZ89w5jye80kCQQyAGJDqPy5RICYmPX1adZOIhfCMZeLW
	cGM6Oc6rlzDjjLIud9Vgy7gesbYUIOXDWgxXjDezqMF6luGu0N+sUY21JIrpqCdlmdPsuSc/a5P
	QRypam5BKIQsBt8Ixw543UAuFUomR2mPah55h43/W5J/5bNbNdCFTDrVYHKW2Xw0Mq0Q/PN/7YP
	6wZEWDaXzPiGv3mB2arHFyxFGTsZjhQqrZUIFNsytpY6gP++2PUA8O7L8yh/qBEcv3ediO3E2zr
	a+2GxPli29m+rxBrORuORju90GG/wBhD9ZzctHanyMXn/bjpcWoSZSW0BPX4BcRQSYfOS/02J/8
	vQzLDj/ekehyza+P3rEWYaJnRAKU5jDRI8g==
X-Received: by 2002:a17:90b:4490:b0:3ac:7556:8eed with SMTP id 98e67ed59e1d1-3b5e0626070mr10387798a91.44.1796680020498;
        Mon, 07 Dec 2026 13:47:00 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0c77eab9esm3185690b3a.11.2026.12.07.13.46.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:46:59 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 21:46:59 +0000
Message-Id: <DNETWU894459.MXG4RIXG1QAN@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <gregkh@linuxfoundation.org>, <kuba@kernel.org>, <bhelgaas@google.com>,
 <robin.murphy@arm.com>, <saeedm@nvidia.com>, <leonro@nvidia.com>,
 <tariqt@nvidia.com>, <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
In-Reply-To: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-8-alexei.starovoitov@gmail.com> <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 1:21 PM Linus Torvalds <torvalds@linux-foundation.org> wrote:
>
> This looks interesting, but does bpf really have to have this
> disgusting pattern where you have typeless initializers?
>
> It's not the 80's any more. We use proper types. Why can't bpf structs do it?
>
> Having to cast to 'void *' is a sign o fa design problem. Could
> whatever design that forces this be improved on?

tbh that 'void *' cast wasn't on my radar as something to fix,
since the verifier does full type check of bpf prog args vs what struct-ops
declares as an interface in the kernel, so compiler cast like 'void *'
are there just to shut up C compiler.

The underlying reason for the cast is now historical.

BPF ISA used to have 5 args max, but struct-ops needed 6+ args,
so bpf trampoline saves all args on the stack and bpf prog gets
a pointer to them.

So BPF_PROG() macro hides it from humans, but not from the compiler.

  int BPF_PROG(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)

is really

  int igb_poll(unsigned long long *ctx)
  {
          return ____igb_poll(ctx, ctx[0], ctx[1]);
  }

and igb_poll() doesn't match .poll in struct bpf_nic_ops. Hence the cast.

As a stopgap we can add a macro like 

  #define BPF_NIC_OP(name, args...)                                     \
  __prog_##name(unsigned long long *ctx) asm(#name);                    \
  typeof(__prog_##name(0)) name(args);                                  \
  static __always_inline typeof(__prog_##name(0))                       \
  ____##name(unsigned long long *ctx, ##args);                          \
  typeof(__prog_##name(0)) __prog_##name(unsigned long long *ctx)       \
  {                                                                     \
          _Pragma("GCC diagnostic push")                                \
          _Pragma("GCC diagnostic ignored \"-Wint-conversion\"")        \
          return ____##name(___bpf_ctx_cast(args));                     \
          _Pragma("GCC diagnostic pop")                                 \
  }                                                                     \
  static __always_inline typeof(__prog_##name(0))                       \
  ____##name(unsigned long long *ctx, ##args)


and the casts will be gone:

  -int BPF_PROG(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)
  +int BPF_NIC_OP(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)

  -       .poll           = (void *)igb_poll,
  +       .poll           = igb_poll,

but I suspect you won't like it and I don't like it either.

Now BPF has support for 6+ arguments. So both bpf trampoline and
struct_ops can be redesigned to pass arguments in a natural way.
Then the prog will be a normal C function without macros and casts:

  SEC("struct_ops")
  int igb_poll(struct bpf_nic *nic, struct bpf_nic_poll *poll)

This might improve performance too, since copy to stack
will be gone and the cost of bpf trampoline and calling from
kernel into bpf via struct-ops will be lower.

I'll start on that. That was a good nudge.

