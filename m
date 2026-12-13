Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132029;
	b=xcGARgaAdhoEI5SeRokfSKPbxPJ6n/44SweqItKeSFxMEzz+4gCb4qC4875WQT6xh5pG
	 xj6Rzk4qjzLtIbG6wNACjUsdfVpsIyIkJ5y2jWzS/R7HHcm0EJ+ahp3mffIPqCjk2HHDv
	 vtCBZdYEMXk6va6u1HVSZvg2IzX3ZA/zJnW+1Lq2nniYQtXjgQU1NaRX5tJIz8gcFZx/2
	 LeJLHuuxCBV4hepXnYoXUEKicKLMkXLyL/4qBLXjGJINcM8FP664AFcM6iHPF5vdxBWDE
	 IcFJAo08MIK3AlaPIHrlpmxGoBgLRX4cA/96lLNdsWOmQ47HcBBPO8H4CzCDvXgA8+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132029;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BsRZvXrtL5pODhERDizQEAzUkguWq70ruOYTzk5nD8w=;
	b=dPhek8eH3AinhIzT6TO9jMGagQxrAp9KEU7DzQFDaSiL3zRzpDM5l/ocrrdKudQVKw1r
	 HUswUYmcXuQd9Z3VYkRwaUzBrns6EoQYqzsUVX3YeDnBw9tST5kfCvedp/hzJl2Dd1ovY
	 +rhU1RbJqqhShLSSKSdVa1/A0oH5p03YS8/qNBGdTrG1K+Ov0WHOyepqs4S+0e55sJesH
	 waW1dXWTniMm6wSqM8p9kOVOo5DE98i9zwVVsFINpb8sTaLj/WblcbbP4S0fYBpDBbX0I
	 du1uXH0steVODtOcszTHAyFajo9ADhv/5in/LFiGz7gKfaQRUB3v3vrqGJeXiHV6O5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRtD1HeF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBBE606A327;
	Sun, 13 Dec 2026 03:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRtD1HeF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FF701F01563;
	Sun, 13 Dec 2026 03:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797132029;
	bh=BsRZvXrtL5pODhERDizQEAzUkguWq70ruOYTzk5nD8w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HRtD1HeFsyINJj5zVjV2nET1NYvGivXJYfdpQCZChNk4/mpnQSstliy8pPR/sgfGL
	 rF6r93OuCnoFwDqJwvFnzSf+gcPvo/gOTlZTVit6WY3v6OTIJLpxjMHb10FHwruaK3
	 iLVDBWxYwB+JF1T9o4XI0xeTeJ9Z42WmCHoqyMxhsrHDURU25d7O++QAFnDyUooSp9
	 8fbsGmNkoQTZcJbZj2Y+MCqEjNiJQI8NrifuAOUf+l5wGLKNVNXBkupm1G+QOrvoSm
	 slyrqQ+d/0hY59VFuUJ8LFTCXfgKOAkgVCwDM/kpYEf2YOvrCyJeVF2PTQNCe1TN6n
	 Jyfhq4Ey4mV5g==
Subject:
 Re: [PATCH net v4 8/9] net: kunit: test unreadable net_iov GRO handling
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, narcisav.kernel@gmail.com, sdf@fomichev.me,
 kaiyuanz@google.com, dsahern@kernel.org, idosch@nvidia.com,
 john.fastabend@gmail.com, jakub@cloudflare.com, jiayuan.chen@linux.dev,
 sd@queasysnail.net, ilias.apalodimas@linaro.org, hawk@kernel.org,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Sun, 13 Dec 2026 03:20:27 +0000
Message-ID: <179713202759.3136.8008110034735488882@kernel.org>
In-Reply-To: <a0610f83a6eb88ba119eb6310f3de728aac45235.1797037761.git.tavip@google.com>
References: <a0610f83a6eb88ba119eb6310f3de728aac45235.1797037761.git.tavip@google.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] netmem_unreadable_test_napi_reuse() (net/core/net_test.c)
  checks the regression it targets with the non-fatal…

--

net: kunit: test unreadable net_iov GRO handling

This commit adds KUnit regression tests to net_test for unreadable net_iov
skb handling in GRO. The tests cover the napi_frags_skb() pull failure,
napi_reuse_skb() caching and recycling, readability mismatch checks in
skb_gro_receive() and skb_gro_receive_list(), and head_frag chaining in
skb_gro_receive(). It also exports skb_gro_receive() and
skb_gro_receive_list() with EXPORT_SYMBOL_IF_KUNIT().

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 47f5dc0fa5cf6..2b087c0e0919a 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c

[ ... ]

> @@ -1720,6 +1724,450 @@ static void netmem_ref_test_tcp_devmem_recv(struct kunit *test)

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

[Severity: Medium]
If the napi_reuse_skb() regression this test targets comes back, will the
test fail cleanly, or will it work on a freed page_pool page?

The check uses the non-fatal KUNIT_EXPECT_NULL(), so the test keeps running
when pp_cached is non-NULL. On the reuse path, napi_reuse_skb() clears
pp_recycle unconditionally:

net/core/gro.c:napi_reuse_skb() {
    if (unlikely(skb->pfmemalloc || skb->head_frag)) {
        consume_skb(skb);
        return;
    }
    ...
    skb->unreadable = 0;
    skb->pp_recycle = 0;
}

If the head_frag check is lost, the cached skb has head_frag=1 and
pp_recycle=0. The kunit_release_action() call that follows frees it like
this:

gro_test_napi_cleanup()
  __netif_napi_del_locked()
    napi_free_frags()
      kfree_skb()
        skb_free_head()
          skb_free_frag()
            page_frag_free()
              free_frozen_pages()

skb_pp_recycle() returns false here, so head_page goes back to the buddy
allocator while page_pool still counts it as in flight. With page checks
enabled, free_page_is_bad() also reports "page_pool leak" and taints the
kernel.

After that, the test reads pp_ref_count and page_ref_count(head_page) from
the freed page. It then calls page_pool_put_full_page() on it, which
decrements page->pp_ref_count (shared with page->private) and may recycle
the page into the pool. The pool's hold and release counts never balance,
so page_pool_destroy() in netmem_unreadable_env_cleanup() would keep
retrying.

Would KUNIT_ASSERT_NULL() be a better fit here? Another option is to free
pp_cached with pp_recycle set before the NAPI cleanup and the final
page_pool_put_full_page().

This sequence is unchanged by the later patch in the series, "net: kunit:
test unreadable net_iov defrag and skb helpers".

> +
> +	netmem_unreadable_env_check(test, env);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797037761.git.tavip%40google.com
