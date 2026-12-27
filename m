Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374029;
	b=yRh/fpPUKozK1Y0zG473wg+lGFT9iqJhf8xfuqQZdZKVK2I1j36yFjhtT3nUZakA4RnL
	 A3lqhSwjEfiVmt+5RDq2xbE4xUgAeTmmfg4IUoSim6fNjlOc/pjuFvGaTSIBo5yEW/0p3
	 y82cPRj417HE/Q94l/B+xKk+G9wIAel5fV/RKK4NHgLjJpXtCy5ky0uviEAZlYGPzexC0
	 PIobmQOcXl/wCtiQfMn7hGYpVXptr0UIkQtt0LTbQYQ1D5zmyktSqls9iW+7pOid6WQsZ
	 RYT/rmuwgiesnVZLvJ5dcWN8z0b4TyUlem98f//eTovZEXaTmKn6Iivf9CK/rQ4iEBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374029;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=3F5A44XZJhTqKsGGXZQx0LHW0hNfD7aH8HrTdGbhLNY=;
	b=H1NtguFna7v/VixrhLsbLPaQpogW3g8SjCOxa3C9h96w9w51FhSZnOhWcEstAT7XIpcv
	 DRCmB95DguqoiHLYAzbUFo9UqBYUl7MoMnDnJTNAlXtQg5sGYxCIkoK5YZ2wGNw0r/aOS
	 HQEN20E11t7hgZbP0M7mziFXVWd11MFvyWjVjKIzfHpc2+L8dQgF9slwmHcJJ/SmBF0iD
	 SZsTCbzsp6xrTpqoSAbdOhEJ7Y7jKzDigxj6boJYejoS++P+weO6sDvUPhZAU3TQGhlY9
	 qh74q5J/KR8j/SVjyghgNA5djMsLqpqXOLOQzEzBc5p9mkzE+i2ILPj0sxSGtkvRF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V543H+UE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F270606A31A;
	Sun, 27 Dec 2026 12:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V543H+UE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697F21F000D9;
	Sun, 27 Dec 2026 12:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374028;
	bh=3F5A44XZJhTqKsGGXZQx0LHW0hNfD7aH8HrTdGbhLNY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=V543H+UEbdbtCLY3WFRyCM5IGT1+vklG2vleDhKM0Pk5U1pUZl30uowl0TimgDwmD
	 7Ql2qBFgAwuPN/5Li8RPIuhlE2UsXx0qj9I2p1Av6u+Yqjqu98mx99IJtfSa65gkhT
	 0mfezAPVVAHbV7/6gzu3qQka8FL3c1H7PUypb5kJbcTohyOQoLw4b2iMYlmK7ex5yr
	 Pfe8kcbnQ9Vu758TbbFKqN6r/woi4lmmMU4B/2LDd2daPo+uqeIa383XLglPJ3tms9
	 HfprEITude0XVysxD6qb6vz2b7aVXtudrHUw0UpecCBziIp08w8toTxGGSyZp8nTzX
	 X8Ww0X9G03TqA==
Content-Type: multipart/mixed; boundary="===============6231744582291489077=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <43cc95355451fa685769ad61abcc016c9098aff61359e6cec4a891c68009b2dd@mail.kernel.org>
In-Reply-To: <20261227193857.311091553-1-junzheyu1@gmail.com>
References: <20261227193857.311091553-1-junzheyu1@gmail.com>
Subject: Re: [BUG] bpf: bpf_bind() from an IPv4 cgroup connect hook oopses in __inet6_bind() on the NULL ipv6_pinfo
From: bot+bpf-ci@kernel.org
To: junzheyu1@gmail.com,netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,davem@davemloft.net,sdf@fomichev.me,eddyz87@gmail.com,john.fastabend@gmail.com,memxor@gmail.com,edumazet@google.com,daniel@iogearbox.net,ast@kernel.org,andrii@kernel.org,kuba@kernel.org,jolsa@kernel.org,horms@kernel.org,song@kernel.org,martin.lau@linux.dev,yonghong.song@linux.dev,pabeni@redhat.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 27 Dec 2026 12:20:26 +0000 (UTC)

--===============6231744582291489077==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: bpf_bind() from an IPv4 cgroup connect hook oopses in __inet6_bind() on the NULL ipv6_pinfo

TL;DR: Commit message only: the changelog reads like a pasted email, with a
greeting and sign-off. The review asks to trim it to the problem, trigger and
fix in imperative form, and to keep the oops trace.

> bpf: bpf_bind() from an IPv4 cgroup connect hook oopses in __inet6_bind() on the NULL ipv6_pinfo
>
> Hello,
> connect() on an AF_INET socket panics the kernel when a cgroup sock-addr
> program attached for BPF_CGROUP_INET4_CONNECT calls bpf_bind() with an
> AF_INET6 address.
>
> [ ... ]
>
> I can send the reproducer (a single C file, raw bpf() calls) and the
> full log if you want them.
> Thanks,
> Junzhe Yu
> junzheyu1@gmail.com

This isn't a bug, but could the changelog be trimmed to the problem, the
trigger and the fix in imperative form, with the oops trace kept and the
letter-style "Hello," greeting and "Thanks," closing dropped?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52106031580
--===============6231744582291489077==--
