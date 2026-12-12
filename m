Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036730;
	b=0Bb+Fon/iY728GA9JAJfeECLCUE5LeNUXcYFYQ7qQ7/hujW6JkNu1g8OlonBqpoMw44n
	 0W6w+I2wickDqJNogZz6ohkQorj8VjoQgWOYm8kN2HdYQFemveSDyiSnusIDyviAupujM
	 qYIlO5f0iu8Phdjkf8GjKKGE54dcgYiNPLgPXbQdwIWoyxzps4BBarfNm1nb45Wz1K+/6
	 4JJu/vPu9bH+mpCMa5jQhwPdiwhbi8RFId7SfgiI+rQv2yMSV6SX1miKC80Z3sL3yp179
	 YUVk0zcrry+iSPh7q7hcDNxt/j5EfDDo99+9A0vf46+HfxdFry+RxxrZjp2ziNSjTwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036730;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=bTXuJWMwt+dWGJ+hWGEmhXkkpGvoK2UyJ7TAhzVmz7Q=;
	b=Pkz93g8IUyLvPuAd6JWGkjVUKDamYT2dlqH7G9r1SkBiifDrcfp+W8fYTK42i/yzzCRi
	 rO9TDSKiBSzTPUH8WltJNty4Uc6vmB/2IM2/tzwCT1rm/59b+WdPhTQpFViUVYHLo4+k4
	 UmYZXSPzAwvr+kcjaIYLuwD3znwSkw/eQgFu1ruiKOJwBLS/Ud4rrZvvtsLvxhFw4k1cZ
	 N5830L9Kswy7RunSV+tgAht6voFXn4Khy0jYlaoFFGSaCjbJGkDYXyBZh6gvYNttF+58k
	 6uoW4p9OioDUj0RuWfcMF1k1wHSgG2m4P2H4/TlrQW1yTlNwgDLUWUBwe07JLV+Zoew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gbiglRA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50CD606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbiglRA/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C018D1F00936;
	Sat, 12 Dec 2026 00:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797036729;
	bh=bTXuJWMwt+dWGJ+hWGEmhXkkpGvoK2UyJ7TAhzVmz7Q=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gbiglRA/IMMBzuPKYywkgkAAb2WSdXPgrOHHGoHSY8yPTIM9Y6aQZC4u1NZxyG7LJ
	 YfHNB8AsQQJWlSxGUk5mK0dql5sMEk1DwSej5gOIT5sd/kEgZqhf+cE2nxnn8IBwpK
	 cb2cD9KpIsolNMAUBHgZhVRfo9w/42y7pMZ3Iww8i3sgfz1EOdE5KPcqQagM5XupPs
	 mlehJzN5NOKlc6PS7hewhgPU+NyLl5MvXDX1oTqA27Hm3UGZFjFUunqtQcFgf/O0eE
	 0Sd0z8K9aCAh4uZgtWvR1TtNUNsAh9R+iNFwrO7N7UKGKAcq6Sr/upVmy0PdZH4Hgr
	 0ODK3DekrIoVg==
Content-Type: multipart/mixed; boundary="===============3358859813705217810=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c678ce3e6ee74f7213d4c4157bcc0c2db4625c536795268267587f051d36450d@mail.kernel.org>
In-Reply-To: <ffcbb1d0d5b9e036cca6122c40bd76f4ff9f77a4.1797033492.git.memxor@gmail.com>
References: <ffcbb1d0d5b9e036cca6122c40bd76f4ff9f77a4.1797033492.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v3 01/12] bpf: Don't repeat a pass because the main program can be cancelled
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: bot+bpf-ci@kernel.org,sashiko-bot@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat, 12 Dec 2026 00:52:07 +0000 (UTC)

--===============3358859813705217810==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Don't repeat a pass because the main program can be cancelled

TL;DR: Commit message only: the Fixes: tag may point at the wrong commit
(ea1cf56c9174 only touched a comment); dff82cb24ee4 appears to have added the
code being fixed.

>     bpf: Don't repeat a pass because the main program can be cancelled
>
>     [ ... ]
>
>     Skip main programs in that check: subprog 0 and, in a load with several
>     programs, the other entry points. A main program returns to the kernel,
>     so it has no caller that needs to be checked again.
>     Fixes: ea1cf56c9174 ("bpf: Refuse freplace on a function that can unwind")
>     [ ... ]
>     Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>

Is the Fixes: tag pointing at the right commit?

ea1cf56c9174 ("bpf: Refuse freplace on a function that can unwind") only
touched a comment mentioning settle_late_unwinds(), and did not introduce
the late computation.

The (cancels && !did_cancel) term in settle_late_unwinds() that makes the
main program trigger a repeated pass was added by dff82cb24ee4.  Should the
tag be:

  Fixes: dff82cb24ee4 ("bpf: Use cancel_exit to leave a frame that the kernel cancels")


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48905891287
--===============3358859813705217810==--
