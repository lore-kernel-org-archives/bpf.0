Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137502;
	b=JZwLrHTnLH94hlk+7llmB/XkuOm9tYYIGt6nTjp5PZYsKgoC+y6nkpnGwHlW43QdN2Mn
	 B6zswIo+ZG4hWqID84a7S+pHZ6ilmNiDKbaU66UVWFBaKBMQ7AFCuLHdgDf5O4yfs9f4B
	 avCVe+JeRkcbonOqeo0qRH1qZEwMIvwF7a1q4ifXVJBxW8l89296IEtH+kFl7G2+EcvUZ
	 dz8rFu8O/8loNKZ2WGPys3WB2aBnpfx3BQUFHiW73/3mUawSKNwvnwgY5iWISw5OqceBj
	 s4wPxWxuEIjch7rnrK0zVWAubupnH+qJ3DKZcIFHy8H1tSqxJnbXMFKi1mY9+SN/kEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137502;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UjVPE0dVrPE1Uh2DXjjeIHktaztjNaQpnUHyhzPLuXA=;
	b=rJ5VXqJbgbfBwNCAJ8ayRDBzYgV6/fxFfJ1DEu/D1dzTTOP9UR4uppxGp6RT3VUP74Lw
	 vMRII2iHaQImADMMcRawquazasI6r1wmO1EsWcKoX4tfK0DnbLtAd9x1xSQ1tr4mnpMht
	 iSIsF/wLQAjjD2D/JhLislfi71lP1Pp+YGS7CWkFrAtfCi2crUinKS00e7Nl5ffWl+5Lx
	 T/t6veZ4t8Z1Lb9h+Vr4T8exCy76bZ4SPFCz1U1MWdC6u4ndI6jlNkBUze5QbrICnM+kA
	 tWGOzR768D9XC3WjCIVUvb48pdDaIm8e0EFG2akRhm57Q+XeBMWRS5MayUJ5DYj/ngQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ngwNgwq/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8782606A32C;
	Sun, 13 Dec 2026 04:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngwNgwq/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0BF71F00936;
	Sun, 13 Dec 2026 04:51:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137502;
	bh=UjVPE0dVrPE1Uh2DXjjeIHktaztjNaQpnUHyhzPLuXA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ngwNgwq/WvHYyYeCwEzqhopVshYpqpt91Uo08Kl7m6+CJ1z7s/xvjz2Iv+KByvY2U
	 +k/WBD2w6Owndrs3k55e7G/fN8ZC3dWtW8Eu5EsGQ9ei8m5pil/QxWG50/h6LmF/rF
	 e/sf8nzNyVnjU2SRt0Wzf7vtmia6sO7UHQlFo1QI7cxj24dzv0Uq9cUchIkoYkwJnd
	 7C9MoIfv0DlJjT6EfVp9XU7qkleyjjTj9vfPM23Dq4VtOSZZq71dH3fEjoAKY93JE/
	 M9l2BHnSZX7HSaXat+vkh+uEAoiUXINwF2uddfyxoE+kmSq77GtKNiPGfIR0QYAHeV
	 vqkiaTgbP2qhA==
Subject: Re: [PATCH net v3 8/8] net: kunit: test unreadable net_iov defrag and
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
Date: Sun, 13 Dec 2026 04:51:40 +0000
Message-ID: <179713750052.3136.3226508728471467585@kernel.org>
In-Reply-To: <7513d6f7d9255f4083973b56343ec9d7f82a18fd.1796769075.git.tavip@google.com>
References: <7513d6f7d9255f4083973b56343ec9d7f82a18fd.1796769075.git.tavip@google.com>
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

- [Low] The commit message says "All tests verify balanced page_pool and
  devmem binding reference counts", but the code does not fully support…

--

net: kunit: test unreadable net_iov defrag and skb helpers

This commit adds KUnit tests to net_test for unreadable net_iov handling.
They cover IPv4 fragment reassembly, skb_to_sgvec() and
skb_send_sock_locked() on unreadable frags and frag_list children, and
strparser handling of unreadable skbs.

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index e8a07ed5a6cbd..003f300b8f0b6 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c

[ ... ]

> @@ -2083,6 +2089,630 @@ static void netmem_unreadable_test_gro_mismatch(struct kunit *test)

[ ... ]

> +static void netmem_unreadable_test_ip_defrag(struct kunit *test)
> +{

[ ... ]

> +	page = page_pool_dev_alloc_pages(env->pool);
> +	KUNIT_ASSERT_NOT_NULL(test, page);
> +	frag1 = alloc_ipv4_frag_skb(0x4242, IP_MF);
> +	frag2 = alloc_ipv4_frag_skb(0x4242, 16 >> 3);

[ ... ]

> +	res = run_ipv4_defrag_pair(test, 0x4247, frag1, frag2);
> +	KUNIT_EXPECT_FALSE(test, skb_frags_readable(res));
> +	KUNIT_EXPECT_EQ(test, pskb_trim(res, sizeof(struct iphdr) + 1024), 0);
> +	KUNIT_EXPECT_TRUE(test, skb_frags_readable(res));
> +	KUNIT_EXPECT_EQ(test, skb_shinfo(res)->nr_frags, 1);
> +	KUNIT_EXPECT_EQ(test, skb_copy_bits(res, sizeof(struct iphdr),
> +					    buf, sizeof(buf)),
> +			0);
> +	consume_skb(res);
> +
> +	netmem_unreadable_env_check(test, env);
> +}

[Severity: Low]
The commit message says:

  All tests verify balanced page_pool and devmem binding reference counts,

Does this check cover the readable page_pool pages that this test
allocates?

netmem_unreadable_env_check() only looks at the synthetic net_iov and the
binding percpu_ref:

net/core/net_test.c:netmem_unreadable_env_check() {
	KUNIT_EXPECT_EQ(test, atomic_long_read(&env->niov.desc.pp_ref_count),
			2L);
	KUNIT_EXPECT_EQ(test, atomic_long_read(&env->binding.ref.data->count),
			env->base_ref);
}

netmem_unreadable_test_ip_defrag() calls page_pool_dev_alloc_pages() on
env->pool in four places: case 1, the mixed frags[] case, case 5 and
case 6. Those pages then go through ip_defrag() reassembly,
validate_xmit_skb_list(), ip_fraglist_init() and pskb_trim().

Nothing checks that those pages are returned to the pool.
netmem_unreadable_env_cleanup() only calls page_pool_destroy(env->pool).
If pages are still in flight, that defers the release and warns later,
but it does not fail the test case.

That means a leak or over-release of a readable page_pool page in the
reassembly, trim or frag_list paths would go unnoticed. The
sg_and_send and strp tests do not use readable page_pool pages, so the
gap is only in this test.

Could the commit message be narrowed to the net_iov and binding
refcounts? Alternatively, could an inflight check on env->pool be added
before cleanup?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796769075.git.tavip%40google.com
