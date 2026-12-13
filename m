Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137500;
	b=Xigxi818RjD6Bftpd8zTvHHogSMHW22vQNmxBtdyhHcMTKOZQvKZ2LhalO6kE+U0s/nn
	 SXUUmrdVOR5jUuQHrNmS1LA7F5OJYR89g2mAYT4g8Tcy/kO1Wpf7BC9fT+NN7n56uW1No
	 v/wzBuxcWol7DMJU27yj6vglwfqYQN0C2Af6Hho7VeDnohFkcmfGoV+ajWvz6zdtmVk9f
	 b7rrFzCi2oeklvUD+tuOiJDL6MoNuNfnX+IvEhCCnmTP9DufPjz1P1ogXvP2LgbhjdQJ0
	 oh2WenxdUzwfkx3hASGJ3mjx45pt+NelHVMqSsQ00NYsM717NujXEhGos6H3wiZoTtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137500;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3X1k6Xjs00PCS/zhnEa0JczXAYW/f1XPpnR8DMOKeGc=;
	b=XKQO50xQ5eXJ4zUtFrHrOktQ9stksFyG67U74MIt+yxJbB5UcVrgLbCFGPj0+PyYcw3+
	 9sKDUT2XQfg0aB7pF23Uma1su1JJzeHNa7lhid34b3LD+H8ORtfK1ikaghJJoEXk85Wkx
	 t0BB1snFC2TxlkrY0mLCkJTSLyGGnaDpiIqGD/v3FbLPhcH/+5lVN/WrtPawZLB0iVHSq
	 SWUgiA7lpFKCeZXhIadt5iCKQVVadguPkC0TtiU/eAGK87ZLm9DQsowK0tzUfhu2YG+lH
	 dJE5lMbe5JbZbR0esekHbvzdqeyLTI9OiTCI6B3YaTYVeWD+JHzsis1weMPJ1cdXJmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h3IzitC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D90606A327;
	Sun, 13 Dec 2026 04:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h3IzitC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F216A1F01562;
	Sun, 13 Dec 2026 04:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137500;
	bh=3X1k6Xjs00PCS/zhnEa0JczXAYW/f1XPpnR8DMOKeGc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h3IzitC1oWHs1Egi9ZgPdyIjLb7Ml+SrWG56uHw7oREDMKEAB89pUwe00a0Ykfvq4
	 aHn1HTv/KF60Wt4mzfcunf9gu/0CIxQ/UXAevDyDD/Q4moolHhv3/iS7zH2ca4XWON
	 pzT702lncj8Hor/uftKCDHJmXlZHoaCXZe4Q4tiWf/opwRbUoq13E5YDlGZ59vq0vD
	 EXjGI4CA8Af3gsBgJdN/LjZqK6c2K7FWp5z7ZIs5X9ekTghlR5zxLu0mWEXw1IHZXR
	 1F67BVk0yOS/yj5GGNWHbEUoD95UIjKQ5/g7ozOm+4ztug6aS2cFT/hsAQ3MvhDENV
	 TkR6PCBS4jzTw==
Subject:
 Re: [PATCH net v3 7/8] net: kunit: test unreadable net_iov GRO handling
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, narcisav.kernel@gmail.com, sdf@fomichev.me,
 kaiyuanz@google.com, dsahern@kernel.org, idosch@nvidia.com,
 john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 sd@queasysnail.net, ilias.apalodimas@linaro.org, hawk@kernel.org,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 04:51:38 +0000
Message-ID: <179713749850.3136.8241671740781474758@kernel.org>
In-Reply-To: <008e670824d66680217e1954ac972706457b4a90.1796769075.git.tavip@google.com>
References: <008e670824d66680217e1954ac972706457b4a90.1796769075.git.tavip@google.com>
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

- [Low] In netmem_unreadable_test_napi_reuse() (net/core/net_test.c), the
  last sub-test feeds napi_gro_frags() an skb built by build_skb() on a…

--

net: kunit: test unreadable net_iov GRO handling

This adds KUnit tests to net_test for unreadable net_iov skb handling in
GRO. The tests cover napi_frags_skb() header pull failure,
napi_reuse_skb() reset and recycle behaviour, and rejection of
readability mismatches in skb_gro_receive() and skb_gro_receive_list().
It also exports both receive helpers with EXPORT_SYMBOL_IF_KUNIT().

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 47f5dc0fa5cf6..e8a07ed5a6cbd 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c

[ ... ]

> @@ -1720,6 +1724,365 @@ static void netmem_ref_test_tcp_devmem_recv(struct kunit *test)

[ ... ]

> +static void netmem_unreadable_test_napi_reuse(struct kunit *test)
> +{

[ ... ]

> +	/* An skb whose linear head itself comes from a page_pool page (for
> +	 * example via generic XDP skb_pp_cow_data()) must not be reused with
> +	 * pp_recycle cleared; napi_reuse_skb() must recycle it immediately.
> +	 */
> +	head_page = page_pool_dev_alloc_pages(env->pool);
> +	KUNIT_ASSERT_NOT_NULL(test, head_page);
> +	base_ref = page_ref_count(head_page);
> +	base_pp_ref = atomic_long_read(&head_page->pp_ref_count);
> +
> +	skb = build_skb(page_address(head_page), PAGE_SIZE);

[ ... ]

> +	local_bh_disable();
> +	napi->skb = skb;
> +	ret3 = napi_gro_frags(napi);
> +	pp_cached = napi->skb;
> +	local_bh_enable();
> +
> +	KUNIT_EXPECT_EQ(test, ret3, GRO_MERGED_FREE);
> +	KUNIT_EXPECT_NULL(test, pp_cached);
> +
> +	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
> +	KUNIT_EXPECT_EQ(test, atomic_long_read(&head_page->pp_ref_count),
> +			base_pp_ref);
> +	KUNIT_EXPECT_EQ(test, page_ref_count(head_page), base_ref);
> +	page_pool_put_full_page(env->pool, head_page, false);

[Severity: Low]
What happens here if the regression this sub-test checks for actually
happens?

With the current napi_reuse_skb() the test passes. The head_frag check,
added earlier in the series by "net: gro: reset unreadable and
pp_recycle in napi_reuse_skb", consumes the skb:

net/core/gro.c:napi_reuse_skb() {
    ...
	if (unlikely(skb->pfmemalloc || skb->head_frag)) {
		consume_skb(skb);
		return;
	}
    ...
	skb->unreadable = 0;
	skb->pp_recycle = 0;
    ...
}

If that check is lost, the build_skb() skb stays on napi->skb with
pp_recycle cleared. KUNIT_EXPECT_NULL() on pp_cached does not stop the
test, so teardown goes ahead and frees the cached skb through the non
page_pool path:

gro_test_napi_cleanup()
  __netif_napi_del_locked()
    napi_free_frags()
      kfree_skb()
        skb_free_head()
          skb_free_frag()

This drops head_page's _refcount to zero. The page goes back to the buddy
allocator while page_pool still counts it as in flight. With
check_pages_enabled you get a "page_pool leak" bad page report instead.

The page_pool_put_full_page(env->pool, head_page, false) that follows
would then work on pp_ref_count of a freed page. That field aliases
page->private, so the page could be returned to the pool or the
allocator a second time. page_pool_destroy() would also never finish
draining.

Could the test recover when pp_cached is non-NULL? For example, it could
clear napi->skb under BH, restore pp_recycle = 1, call consume_skb() on
the skb and then abort. That would match the "if (!err) {
consume_skb(...); goto out_cleanup; }" handling in
netmem_unreadable_test_gro_mismatch().

Switching to KUNIT_ASSERT_NULL() alone would not be enough. The deferred
gro_test_napi_cleanup_action would still free the cached skb through the
wrong path.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796769075.git.tavip%40google.com
