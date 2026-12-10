Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944189;
	b=04H/E02F8LrfNhTd7Teeu26O3MZxq8jT8vfXcwzTzGJuCO3DqVkQR1V1k4tvj4U1Ysvs
	 5m33wmPYRbjkQ4AflIl8rzj2/b2DlHAcvrlMrNG8imKMQzY+CIPpLpZ8HPo3BnDfMhfeG
	 w1nPWaR5DaF0AQ2tsJm6ByDP4q0jYjSd1QPNItNZ1CpMi8URIaUxLj3E61B5HWcDNPcpp
	 CO8VwDUPRcG+92aUzoT6usCiuNyf+i4N5Q328m+qPQIgbxuICiHN58tj72HY9LstgDc3y
	 kco4b93xqkBz066utD63NsNANTrrQxQNtA4qFFtgw/r9BIKLAcqYHX9WEzrA/gQyYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944189;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8mhUOdBmBn3ZACMf2+fn7Wmnj0qDJplf5unzPyMCxXg=;
	b=P4KHAxWh/l69I7e3il0PXdMqUimK08RyIGLWpMSXWsiU6hEOe9tJYjNYZJyuQ5GEiFBA
	 Lzm7tBUMgBUNSFjgZBYlUQHnoZ/6IeAjHXdVDBQqOuYlHBIyum0ZGFqS9zr6+SPZOj85u
	 htLWbtWjhXBQifxz/EzbqZ/kqBtzq86NEpuhbj88ckx+w3E6/iebnIQasOZDTx1qzD3Qk
	 YgZsKjfCzdhtaNo5buTtYyR7AoY/mG4NsnUhg+dArj9aUi+IzUZB0VYtn+Ri9zuK9rDrW
	 NcaaZGJPrlUdLA1qITUnBuGL/iUGhNGE598eHAMVJTasQ/Qas+XzAFisopjsGEIkB9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+inaeEt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A11606A339;
	Thu, 10 Dec 2026 23:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+inaeEt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C75F1F0092B;
	Thu, 10 Dec 2026 23:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944188;
	bh=8mhUOdBmBn3ZACMf2+fn7Wmnj0qDJplf5unzPyMCxXg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=O+inaeEtO9LA2yV1ETLnkT9ooyZpdPym4uKPfhwB2rtcWnlSU/tgoyb3sE59z1Xjk
	 3dIl6pW/Ex7MCMo4EkX0QyV7P8M8KIlcCl3haaI5iH/UejMvJjek5s6Gg1c3PMilz4
	 gYwHxUO6ITNwjE0ZYepR8RqBUwtNZN/XbJ0BFBL+Lj6uyEBrQSXGvorlDlt5BUn/mj
	 XoZ6PVqHJrtNPqzX5gBZVprtsBkqlzifKyRag3KpONThTQX3vEdzUOAmWGI4ahN2IT
	 ivxVG7swapmZdW6eMq5IsetcxH3JzYVDbEHGR3WCnbdCBqqJ33uWe4ohfFB+YehyJY
	 MTVodAmUKCL3w==
Subject: Re: [PATCH net v2 8/8] net: kunit: test unreadable net_iov defrag and
 skb helpers
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, sdf@fomichev.me, kaiyuanz@google.com,
 dsahern@kernel.org, idosch@nvidia.com, john.fastabend@gmail.com,
 jakub@cloudflare.com, jiayuan.chen@linux.dev, sd@queasysnail.net,
 ilias.apalodimas@linaro.org, hawk@kernel.org, herbert@gondor.apana.org.au,
 ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Thu, 10 Dec 2026 23:09:46 +0000
Message-ID: <179694418674.3148.7903674298165881241@kernel.org>
In-Reply-To: <084977afaa886f5093df34b3e4eb319710f691a9.1796673102.git.tavip@google.com>
References: <084977afaa886f5093df34b3e4eb319710f691a9.1796673102.git.tavip@google.com>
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
  devmem binding reference counts", but…
- [Low] Two of the new regression tests check that head->unreadable was
  propagated using only non-fatal KUNIT_EXPECT_* macros, then call…

--

net: kunit: test unreadable net_iov defrag and skb helpers

This adds KUnit tests to net_test that cover IPv4 fragment reassembly
with mixed and uniformly unreadable net_iov fragments. They also cover
skb_to_sgvec() and skb_send_sock_locked() over unreadable ranges, and
strparser handling of unreadable skbs.

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index eca578dcfa90d..9540134f3f4c1 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c

[ ... ]

> +static void netmem_unreadable_test_ip_defrag(struct kunit *test)
> +{
> +	static const struct net_device_ops dummy_ops = {};
> +	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
> +	struct sk_buff *frag1, *frag2, *child, *res;
> +	struct net_device *tx_dev;
> +	struct page *page;
> +	bool again = false;
> +	u8 buf[16];
> +
> +	/* 1. Readable page_pool first fragment + unreadable net_iov second
> +	 * fragment: reassembly must succeed, keep the unreadable fragment on
> +	 * frag_list rather than coalescing into head->frags[], propagate
> +	 * head->unreadable, refuse pskb_may_pull()/skb_copy_bits(), and
> +	 * validate frag_list devmem bindings in validate_xmit_skb_list().
> +	 */
> +	page = page_pool_dev_alloc_pages(env->pool);
> +	KUNIT_ASSERT_NOT_NULL(test, page);

[Severity: Low]
The commit message says:

    All tests verify balanced page_pool and devmem binding reference counts,

Does that hold for this page? Its pp_ref_count is never recorded or
compared after reassembly, the validate_xmit_skb_list() drop, or the
frees.

The only check at the end of the test is netmem_unreadable_env_check().
It looks at the net_iov and binding counts only:

	KUNIT_EXPECT_EQ(test, atomic_long_read(&env->niov.desc.pp_ref_count),
			2L);
	KUNIT_EXPECT_EQ(test, atomic_long_read(&env->binding.ref.data->count),
			env->base_ref);

The page_pool_destroy() in the env cleanup only defers and warns about
pages still in flight. It does not fail the test case.

A leak or double put of this page could happen through skb_morph() in
inet_frag_reasm_prepare(), the frag_list chaining in
inet_frag_reasm_finish(), or the drop in validate_xmit_skb_list(). In
each case the test would still pass.

Could the test save a base pp_ref_count for the page after allocation and
compare it after consume_skb(), as other tests in net_test.c already do
with base_pp_ref? The alternative is to narrow the claim in the commit
message.

> +	frag1 = alloc_ipv4_frag_skb(0x4242, IP_MF);
> +	frag2 = alloc_ipv4_frag_skb(0x4242, 16 >> 3);

[ ... ]

> +	res = run_ipv4_defrag_pair(test, 0x4242, frag1, frag2);
> +	KUNIT_EXPECT_FALSE(test, skb_frags_readable(res));
> +	KUNIT_EXPECT_TRUE(test, skb_has_frag_list(res));
> +	KUNIT_EXPECT_EQ(test, res->len, sizeof(struct iphdr) + 32);
> +	KUNIT_EXPECT_FALSE(test, pskb_may_pull(res, res->len));

[Severity: Low]
Suppose the head->unreadable propagation that this test checks regresses.
Would this pskb_may_pull() then hit BUG() instead of failing cleanly in
KUnit?

The readability check above is a non-fatal KUNIT_EXPECT_FALSE(). At this
point res has 20 linear bytes, a readable page_pool frag, and the
unreadable net_iov skb on frag_list. The only thing that makes
pskb_may_pull() safe is this line in inet_frag_reasm_finish():

    head->unreadable |= fp->unreadable;

If that flag stayed clear, __pskb_pull_tail() would pass its
skb_frags_readable() check and reach:

    BUG_ON(skb_copy_bits(skb, skb_headlen(skb),
                         skb_tail_pointer(skb), delta));

skb_copy_bits() returns -EFAULT when it reaches the unreadable frag_list
child.

Case 2 follows the same pattern and relies on skb_morph() copying
unreadable through __copy_skb_header().

dummy_strp_rcv() calls it with no guard at all:

    ctx->rcv_pull_ok = pskb_may_pull(skb, skb->len);

Its only protection is head->unreadable |= skb->unreadable in
__strp_recv(). This runs inside strp_data_ready() with BH disabled and
bh_lock_sock() held. A BUG there would leave the socket spinlock held,
and the strp_done()->lock_sock() call in cleanup would then hang.

The propagation is present in the current tree, so nothing fails today.
Would KUNIT_ASSERT_FALSE(), or an explicit skb_frags_readable() check
before each pskb_may_pull(), be safer in these places?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796673102.git.tavip%40google.com
