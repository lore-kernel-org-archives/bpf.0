Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353032;
	b=UejNv5AKRQfS14YyGHnLVlHB0+QLJoONVpw0Tqgwc8yXaWK2jUggMW72K9iEsNPEzvz9
	 emAyEzjaw3LYPO4s1tKYYUcrj9bCl2j+lud/qYNhIrLvbZ3rlOyOGxTHCb/iTMi1tYWLJ
	 1IC6wrpOqMAaSJtQH6JlXtkqlfovuHzjef2f9sJgreOputxcdNHvEm0Q2Ahsbns1IE6ma
	 k9fWFMug69sqjM814rqIs8VnXhlX44lYC7aXIjl8LdAuqtTux1CDuvAn48qAiauW+libX
	 3XdtEtMOZ9aJREG+YCas5r35cdW7C2cJykAc0e+Zm5EkyWoFvtMWcDtCo+pnBgN8xaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=c+9WhKWW1SxwgADpzwsG+wDNlEBxm8hjyg0UJBjDeRI=;
	b=b3l1ZeuXFG2ck2AIoBdFqDEeEfdoiOFn+zGvbVtYzPNAaoVZa0LyHsLj/10hc3vHkqid
	 g4vuUMW5Nfi8nCbTP/ezud6VfwGvdpgy/FmWYgmD+TDsaqf1XiHWQRGGJGCJwSM5gPuZB
	 adIWr6qn7lZUBodkP2xHvRsh5S8NJlpJcMF3lj0oaexkTTs1GADSSrAj2+hvX3ob45map
	 y9kUa0zngyDpJgxNmGCmlMZwADutNVHHAZe3SWZUUTFpiSjvvDH5F7wbBPQVUr34gONuF
	 SIqKZTePUmEQ2pniJJ40u7d4VjYqW49mRJ2BcwNmt6lu8bBPur4liDCZrYgoqa6O7tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aBeCuKg/";
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844C9606A322
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBeCuKg/
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99e145569c6so186959241.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353031; x=1797957831; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c+9WhKWW1SxwgADpzwsG+wDNlEBxm8hjyg0UJBjDeRI=;
        b=aBeCuKg/1Raye8cNhwQHFw9C5YIeX7XUpKl+GNPyt/PYhzaM8y26jM8WXqNf1a4Nlo
         GWtPS3w/gSQZVNCornWdtZNY/kLLga4EyrqYhlZztOpZtjOgwjObLTf6d+d5QLHKZkBN
         /VEay4qdPzHWGhsdi8Rqus9qcPePz3SvxcGkQOqsKIpIYQmA1+i3oFRGMuKxFfzSmJi9
         RlC91HEPLA50AyaXZk65rfBsrE+6ZFPRNMitb7QovRtaARL2wMsPAczRanvK/gUeWthb
         wdIh63AY90AEVxOpbYQuatOaOJstOX3M92eFWqosnmzxRao9cjaQPOiyEjpkxViXAHTe
         WfQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353031; x=1797957831;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+9WhKWW1SxwgADpzwsG+wDNlEBxm8hjyg0UJBjDeRI=;
        b=MwPPsuO4GlPtS7eDWg0erckv0SF7c8PNjtFdPhc+j4zXe7nYo97Si5Rhdi2UJKtX/x
         Jd6YnHPTvqCp0f/D78SYuYbzxSGJyZ0SSvk/hMLimtWe/YmwHV/RV86k4QBcqMAGQSsv
         rGvS9pnJwo8fSl8xPkpQsaEJaghni11tc6h9taVsoLjMnN3XtKt556Pea6zdsv0J28AD
         8qkTUgqUyfSvkcvMqPxunB8Otsaf2I1WoBkWZS6HxrzWgohhvWTddmHFOVr+vVYZOcjl
         ybgH78KefPUXcJzsc8D2OZOMWGFTyBuje5SA3j4z38nqzcawFsiNRgmMCXmtMp2BnNcm
         542A==
X-Forwarded-Encrypted: i=1; AL+hErHm6AAqt9Hio+ht+KgBfrckvU5mEB+O5eN4+tDSjlM6qGB5UL4aRA6F/wvjEWxfPHCsaYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnMkVvSHXvdm+wdGT013B2UgY+KaO/HPLhN5YP6+hn/0a9FQOc
	/vUM97MEPXdSow+IkgEOsvDnMF7AYjYPg8sZqWfzpo7u9C4/8DZ/8MmG
X-Gm-Gg: AZFdTZc5lprDZH2oH9Yn0nw63c4g+9q2DO5sMECzkt3KwrMCpbbVdWag2xjQMvdCsaQ
	9b+2Eb0STlyLct2gSm30WxFVuYyZn/qjyUY66DBCWkqSUxjnqQaDpN6EjgZ0b2DBZcBD4+mDWgh
	zfXs4F5ezwJpT0SB0EItaaSQDGxqIy0FAJg7xDT9LjcRurDx5d2YKrvKwKbM3/W/Q9gOuwsUy0g
	S2I8oYW5PC0ejGUJIHLCnTDJ+wzmR9yyWWdwO8RMXG9Kp02FaJtbIuhxEuGHNtlv1N1ThE9T36y
	xCI55g5CkRYFjBDtYE0h77DqNFrGC/uOzgV6Gk9nqrZe+MPSP+ioEKOBDcjllnQWNyKp/teSVZe
	WD51ptzXa7WA7QYkSF+XBmejNziODukLeGCkKCQcc8flhBj3OzEN1iVBUEP6EyGtlfersbmNyyU
	40YK1I+A89n/i4rXcamzxkGlB33ZYrXbPf0CVsg7vGJULd5xxxjWJpSLc8ng+yQEi+K57z8ewTg
	IeJa1U9vqTf/9YUNVY3ppPlkaKswdqCXwKdj1ht5RpGK+1Ox4cnh57aF3II8alNPbt0lw1vl6Gl
	2i1+7pcP/1nHCK/mZoLsiDTdJUgNgewsHv/uNTORJs8DJYSfUWFa96nuPaCEnfIfDSYEhyGpz6X
	CxFfodubs7BplrZ7/tY9tlU5/UplZ8gnRjKHV6zr5zxmYJ8SBZhVhmVI=
X-Received: by 2002:a05:6102:6c4:b0:7db:2005:4c24 with SMTP id ada2fe7eead31-7dbbf37475cmr1144900137.34.1797353031282;
        Tue, 15 Dec 2026 08:43:51 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f4asm875832137.6.2026.12.15.08.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:43:50 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 08:43:48 -0800
Message-Id: <DNLGH2EYA9G0.WFF2P9M7T8J6@gmail.com>
Cc: "Jens Axboe" <axboe@kernel.dk>, "Pavel Begunkov"
 <asml.silence@gmail.com>, <linux-api@vger.kernel.org>, "Christian Brauner"
 <brauner@kernel.org>, <bpf@vger.kernel.org>, "Shouvik Kar"
 <auxcorelabs@gmail.com>
Subject: Re: [RFC PATCH 0/3] io_uring/net: expose sockaddr filter context
 for SENDMSG and BIND
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Zixin Wang" <w1355457260@gmail.com>, <io-uring@vger.kernel.org>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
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

On Tue, Dec 15, 2026 at 03:03 AM Zixin Wang <w1355457260@gmail.com> wrote:
> That means a policy that constrains CONNECT destinations can be bypassed
> by using SENDMSG on an unconnected socket, and BIND cannot be filtered
> by local address at all. The RFC patches extend the existing filter
> context to those opcodes.

I don't think we need this. cgroup-bpf does it today, for both io_uring
and syscalls:

  SEC("cgroup/sendmsg4")
  int sendmsg4(struct bpf_sock_addr *ctx)
  {
          return ctx->user_ip4 == allowed_ip;
  }

Same for cgroup/bind4 and cgroup/connect4.

With this series the task can still bypass the filter:

  request                               filter sees     kernel uses
  ------------------------------------  --------------  -----------
  sendmsg(2) to A                       nothing         A
  SEND or SEND_ZC with A in sqe->addr2  no address      A

> 4. Longer term, is extending per-opcode context the right direction, or
>    would you prefer a different model for opcodes whose arguments cannot
>    be safely or sufficiently exposed (e.g., paths, uring_cmd)?

imo it's not the right direction. Use bpf-lsm.
It has hooks for paths and uring_cmd.
