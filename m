Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132031;
	b=syysgpOYqhl9dUSed2f4+6hfaJDh9RKbfMsnIyU0D0rp4mREDK8U+LRUXTe+s27MGnXL
	 0PYOtVRIMbrZ3UbPr0Q6xAVgVT2QEk8959Q7XFcxAOCJlxbu77IVqvZfSmqPG7CY5nMJq
	 3z/o1IGemu00zO2GJ83YYWbMFxwcdtLjFwUGn8hodg3eQXSo0Pge2XSuJ6CCbBqIzHFpo
	 OUFgaYtN8NLOaMh0lw6h/PvzGQ7iEVoiVTuxG/od3s79ijEjim5OnWhdg330TYelE2zAi
	 bHJ3SAzqqtNI0vu5rrs6m34H9e1s/ogbNUsCRqm4JJynCOWELxnlJkQ4OP2XEL0QRcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132031;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c1meufMlY9lMugegwMNHSaz0Oeocn4HfYNX6vTQGT7A=;
	b=iDgUWrtn1TUjTv6lDZINKknHuhsa4N+jglFBRRMHXwiQukOGEZugvp7qOfy4XKx9odKL
	 UzdgPtbpGStvUvdgFKn2eHEMfOSpDn4mqePT9TaZfuajtztk/fGN+sQRGSXBg+7Xq2oj7
	 ebxCeQL8BMtM2xBUoZaMQLygr5HEwyfZ1/UgCZtnYIQaHwkyVLG+3n3HFqXlpMvUtDX/P
	 yZwnyUQwYZ15cs/tNTQTLoDqO8v0y5yfflR/SeXpgLtkdZopyj8EptkVjzkubJ6jRLO1/
	 fsL1QA+nkJZBSjpz9fHEjpnbundlM6Fq+5+oF3xacnNYWprBMy1SvbsBTSvEB7ljIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceNsk5kI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CB7606A329;
	Sun, 13 Dec 2026 03:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceNsk5kI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0697E1F00936;
	Sun, 13 Dec 2026 03:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797132031;
	bh=c1meufMlY9lMugegwMNHSaz0Oeocn4HfYNX6vTQGT7A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ceNsk5kIFacEKHfIA3tq4VTvFA+ap3WG7cODJT6bTREIJLYkwMUxe9KT9WPJIZIl3
	 cC8vKZmtVd4BEV+cj7My1RkuH/flqBtqrWYW6c8GvwGtXmnfRxnE4t8O2EeKuiasLX
	 IfKp3pypHten1Ii4GR6d8K1Q3/+s4/nk0POJFD/pgNWFnwyQxCGDyUt9knxDNZoWzS
	 gcHlKWB51UHUp39Guj6KOV2YnpgCv/g0zLyCfRApP7qywtVas+mo+Col3Mzgk78ENU
	 t1qCFF3wsv7eg1Zfq9ZBtbPBFGKcOHlStcSPJY6OSfYGO6ib9FDxzISNaPVIsqFWwd
	 vXav04pJNasVw==
Subject: Re: [PATCH net v4 9/9] net: kunit: test unreadable net_iov defrag and
 skb helpers
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, narcisav.kernel@gmail.com, sdf@fomichev.me,
 kaiyuanz@google.com, dsahern@kernel.org, idosch@nvidia.com,
 john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 sd@queasysnail.net, ilias.apalodimas@linaro.org, hawk@kernel.org,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 03:20:29 +0000
Message-ID: <179713202955.3136.10231935607890082127@kernel.org>
In-Reply-To: <ba53c9ca2277696c8bf1f2748543a1e1f3e8f69a.1797037761.git.tavip@google.com>
References: <ba53c9ca2277696c8bf1f2748543a1e1f3e8f69a.1797037761.git.tavip@google.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Several tests promised by the commit message are compiled out or
  skipped in common KUnit configurations, and the commit message does…

--

net: kunit: test unreadable net_iov defrag and skb helpers

This adds KUnit regression tests to net_test for unreadable net_iov
handling. They cover IPv4 defrag, IPv4/IPv6 slow-path fragmentation,
skb_to_sgvec(), skb_send_sock_locked(), skb_try_coalesce() and strparser.
Each test also checks that page_pool and devmem binding refcounts are
balanced.

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 2b087c0e0919a..84f300980586b 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c

[ ... ]

> +static void netmem_unreadable_test_strp(struct kunit *test)
> +{
> +#if !IS_REACHABLE(CONFIG_STREAM_PARSER)
> +	kunit_skip(test, "CONFIG_STREAM_PARSER not reachable");

[Severity: Low]
Will this test run in a typical KUnit configuration? STREAM_PARSER is
declared in net/strparser/Kconfig as:

config STREAM_PARSER
	def_bool n

So it is only enabled when another option selects it: BPF_STREAM_PARSER,
INET_ESPINTCP, INET6_ESPINTCP or AF_KCM. NET_TEST only depends on KUNIT,
and tools/testing/kunit/configs/all_tests.config enables none of these.
In a plain kunit.py run --alltests this case therefore always reports
SKIP.

The commit message says:

  - strparser unreadable skb handling, verifying -EFAULT abort both when
    appending an skb with mismatched readability and on mid-message
    non-zero offset pskb_pull() failure.

The earlier commit "net: skbuff, skmsg, strparser: reject unreadable
frags" also says its helpers are covered by the accompanying net_test
KUnit tests. Without one of the options above, the strparser part of that
fix is never run.

The IPv6 part of netmem_unreadable_test_ip_defrag() has a similar gap:

#if IS_REACHABLE(CONFIG_IPV6)
	{
		struct ip6_frag_state state6;
		...
		out = ip6_frag_next(frag1, &state6);
		...
	}
#endif

With CONFIG_NET_TEST=y and CONFIG_IPV6=m, the ip6_frag_next() check is
compiled out and no SKIP is reported. The commit message still lists
"Slow-path IPv4 and IPv6 fragmentation via ip_frag_next() and
ip6_frag_next()".

Could the commit message list the configs these tests need? That would be
one of CONFIG_BPF_STREAM_PARSER, CONFIG_INET_ESPINTCP or CONFIG_AF_KCM,
plus IPv6 built in or NET_TEST=m. Alternatively, could the test
configuration enable these dependencies?

For IPv6, would a separate case that calls kunit_skip() work better than
compiling the check out silently?

> +#else
> +	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
> +	struct test_strp_ctx *ctx;
> +	struct sk_buff *skb1, *skb2;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797037761.git.tavip%40google.com
