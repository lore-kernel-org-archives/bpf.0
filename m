Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657010;
	b=x1znHrtvOADDLSVD5ik/+jyNC0aYw0lMTnOCBSiuUS9KeLKIR+Y0gvrjraD93Hyl/3ZI
	 HAf7DfWiwJtdSvQpj6NsIterMyuLgIgiXNZl+QDgn9iZgd3ZVUV6JUSj4GAIBBCx27WKG
	 OsfEAr7VZ7yAqzB5hCZo66NcOQ4wYptGnExgxVL4NnymOXAIQ+YeUQo83H30BY7CxQof5
	 JCKwG3hOC01k5vCUvA8pM5KqVaIQYX4Gy64docS9YT41clb0T+ExKjf6LEVkG6wge5loC
	 xR5pAII8hQ4JYfd+LuTAAqfenbYlp/2Sey4QkhV1Rp1++4smiE/gH4HWEoyFb6DOoQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pQaYJUAJIec29vQq954hdCgWP2N7XFQ7xmedrHNmSf0=;
	b=0exw/8sMyNRYMqD9CSfZgBGUSC9p6aRauD7Q8rEdq+8HnbXXksz45diKtfv4cCT6l026
	 wI5GE5f2T/krsVD+NlNfjsHkJ7VHMnZzA4l4hHiHk8b+vNcBgqGYlsN3sLHGKAQEfmjUT
	 N8BoxQYImXrrBqnpw4cB7i+DZ4IqKC2UJtDfh8w5OERva+9FheS3f5NChESv5sHSC5o99
	 G75WUsBcjc1j6se0mOpaF19sVjiD1v92ViAC2EltC1HxtqObfXcivcWfnzZrjISTrqFST
	 tc8Q0X3voNj9+LzN5LXwYFCTFKZqShjjrdsDmd9wwoHkVBkyacX/bufZAvpSlfnepUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwihUEqX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD29F606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 05:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwihUEqX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B77BA1F000D9;
	Sat, 19 Dec 2026 05:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657010;
	bh=pQaYJUAJIec29vQq954hdCgWP2N7XFQ7xmedrHNmSf0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mwihUEqXbLe9MR+zClDDHIZqAjyBQJs906Syzv0swUQpvoyTVwb2sqnWv9vOUUwUX
	 G2z+6DX8YrvG7wMsjv/8ht7lxGqLanZoEn1CS0paJw8V3KBBXJWXlocERU7XpV+j1l
	 /g2ei+BSjidQTDpwLsDD/xggelBpH3S3OMT1Wc9RpmCkYvGH52iU/NmhwVhzFu3ZAw
	 QubkZaKC81nkLD+0RYPlylXCzHTtJdqlzUgiANOwiGK5VzYdihR/1ihr7apHtfBhTQ
	 5vmsAI5jeOWNzUZNvhuYSloc8Rl8EkW3pc4LEsiqdLMEYK9egzKfgIqqOgDKqu38uW
	 +/iq3cDtOYBfw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC1B3930220;
	Sat, 19 Dec 2026 05:10:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH bpf-next] bpf: fix incorrect type_id example in comment
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179765700926.2154613.4063302544055459000.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 05:10:09 +0000
References: 
 <20261217-upstream-btf-typeid-comment-v1-1-7ee7186e36a0@redhat.com>
In-Reply-To: 
 <20261217-upstream-btf-typeid-comment-v1-1-7ee7186e36a0@redhat.com>
To: Jared Kangas <jkangas@redhat.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, bpf@vger.kernel.org

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu, 17 Dec 2026 13:35:59 -0800 you wrote:
> The top-level comment in btf.c claims that 'const void *' is represented
> with
> 
>         [1] CONST (anon) type_id=2
>         [2] PTR (anon) type_id=0
> 
> However, 'const' here modifies the void pointer, making it 'void
> *const'. To correct the comment, swap CONST and PTR in the example, and
> update the surrounding comments accordingly.
> 
> [...]

Here is the summary with links:
  - [bpf-next] bpf: fix incorrect type_id example in comment
    https://git.kernel.org/bpf/bpf-next/c/c4dbd4501e21

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


