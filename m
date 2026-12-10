Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944187;
	b=zpBUAalVZnjXKfAcWFXT5GoNdYQbOHBjSOLPmxr+6JFj17XdXMneUW+HmU9rbJsHt1Qk
	 0TGL/QBx3ZOXzFjo7skxLHPICQZcX9/y+ojKJ5c4Idv3xrP1Qt/L9d7C+tN+uvSQZ348N
	 Idp/ms3VJtE9zWWanlGzb8uK0c4Dc4gGW+tFIjcWjEbY2RkNaFng70yZBA4h8+VXTLykV
	 zvqc4toBLYlifjtEPPPHr4ox4X3s1XQbqR/7bhBmuxs42Obh53qO9dXMrtb0q8sV3YI5Q
	 jDtFkstMqIyw//a4o/VvkMmMIuQW0OT9KAxk2Ku7i/LBmLjDFLSTOnvF+HODVWmf43Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944187;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OVpbtbOOgHT32AdHFR4KJ/LzsFBvmjTf0n1lyz0ukqQ=;
	b=Y4WgxKQDVAiv4gfNY1RVo6yaUFlNH46q2ipowpaPPVa47wb1efFQOY161HPD+EgmpTjl
	 yRk2yOfT71XmnMw2xfax2L4Jva9HG/lXihRMv2cgitOFw/RN4FuGW+LOeztf2VJp0t8er
	 mkpZFegho+NKfy4E3iJuvWoQBhQDYw1vQfKcu/Z9mvFKwf0g+3nLYZTodQZZue2SZuxvr
	 Dzs2rm/NqOAu8laVO9UsCKGC7VuK/ptaGN0/xdoJ4gxIGy2z85AtIwIW5gs8LbDPQbhOn
	 Q4WfuOR/sjgYC8m3u3FVdX/DvimIb9NAxduT/zkuus+01XSD5bghMSmjX5rb7qGSLmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaYFMs6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEF3606A325;
	Thu, 10 Dec 2026 23:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaYFMs6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F94D1F0092B;
	Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944186;
	bh=OVpbtbOOgHT32AdHFR4KJ/LzsFBvmjTf0n1lyz0ukqQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UaYFMs6Mvs1WZl7dGHgmhcMVXR9W3IsodGMt9qDQFMvnwXjye+qd2bfjlalvoqveS
	 T7YcWwVF++RhmzenLVyZpV+E3woSl0fp/Nrt470XLBYFCPTOalB2sAF9VNL8cj6YPv
	 AWqaIpuoGhQmrqs49tEHTgcGE0oBB/c6smkonGMZkiU7azSIRUedPjJ7dlsFbIl54/
	 0w+srIjUuF71DzeYsMRiRwuwJVUFkK9ysFQRIs4wV3VEEDODYZQMKmlpFs7l1tkI8S
	 nRVZs20P6sCMCUWoAZw1xZ2Kwxwcfq9ofQKDwYQGyjXnyu/CXqxDC4weYNxjoonyrZ
	 fCquu3Wz5dkMw==
Subject:
 Re: [PATCH net v2 7/8] net: kunit: test unreadable net_iov GRO handling
From: netdev-bot+sashiko@kernel.org
To: tavip@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 almasrymina@google.com, sdf@fomichev.me, kaiyuanz@google.com,
 dsahern@kernel.org, idosch@nvidia.com, john.fastabend@gmail.com,
 jakub@cloudflare.com, jiayuan.chen@linux.dev, sd@queasysnail.net,
 ilias.apalodimas@linaro.org, hawk@kernel.org, herbert@gondor.apana.org.au,
 ecree.xilinx@gmail.com, bpf@vger.kernel.org
Date: Thu, 10 Dec 2026 23:09:44 +0000
Message-ID: <179694418484.3148.12433686337820113459@kernel.org>
In-Reply-To: <8490002f235fae489d098db7349f50e683cd6d22.1796673102.git.tavip@google.com>
References: <8490002f235fae489d098db7349f50e683cd6d22.1796673102.git.tavip@google.com>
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

- [Low] net: frag_list cycle and UAF in
  netmem_unreadable_test_gro_mismatch()

--

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c
> @@ -1720,6 +1724,354 @@ static void netmem_ref_test_tcp_devmem_recv(struct kunit *test)
>  	page_pool_destroy(pool);
>  	percpu_ref_exit(&binding.ref);
>  }
> +
> +struct netmem_unreadable_env {
> +	struct net_devmem_dmabuf_binding binding;
> +	struct page_pool *pool;
> +	struct net_iov niov;
> +	netmem_ref niov_nm;
> +	long base_ref;
> +};
> +
> +static void netmem_unreadable_env_cleanup(struct netmem_unreadable_env *env)
> +{
> +	netmem_clear_pp_magic(env->niov_nm);
> +	netmem_set_pp(env->niov_nm, NULL);
> +	page_pool_destroy(env->pool);
> +	percpu_ref_exit(&env->binding.ref);
> +}
> +
> +KUNIT_DEFINE_ACTION_WRAPPER(netmem_unreadable_env_cleanup_action,
> +			    netmem_unreadable_env_cleanup,
> +			    struct netmem_unreadable_env *);
> +
> +static struct netmem_unreadable_env *
> +netmem_unreadable_env_init(struct kunit *test)
> +{
> +	struct page_pool_params pp_params = {
> +		.order = 0,
> +		.pool_size = 8,
> +		.nid = NUMA_NO_NODE,
> +	};
> +	struct netmem_unreadable_env *env;
> +	int ret;
> +
> +	env = kunit_kzalloc(test, sizeof(*env), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, env);
> +
> +	ret = percpu_ref_init(&env->binding.ref, dummy_percpu_ref_release,
> +			      PERCPU_REF_INIT_ATOMIC, GFP_KERNEL);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	env->pool = page_pool_create(&pp_params);
> +	if (IS_ERR(env->pool)) {
> +		percpu_ref_exit(&env->binding.ref);
> +		KUNIT_ASSERT_FALSE(test, IS_ERR(env->pool));
> +	}
> +
> +	env->binding.area.niovs = &env->niov;
> +	net_iov_init(&env->niov, &env->binding.area, NET_IOV_DMABUF);
> +	env->niov_nm = net_iov_to_netmem(&env->niov);
> +	netmem_set_pp(env->niov_nm, env->pool);
> +	netmem_or_pp_magic(env->niov_nm, PP_SIGNATURE);
> +	atomic_long_set(&env->niov.desc.pp_ref_count, 2);
> +	env->base_ref = atomic_long_read(&env->binding.ref.data->count);
> +
> +	ret = kunit_add_action_or_reset(test,
> +					netmem_unreadable_env_cleanup_action,
> +					env);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	return env;
> +}
> +
> +static void netmem_unreadable_add_frag(struct sk_buff *skb,
> +				       struct netmem_unreadable_env *env,
> +				       u32 off, u32 len)
> +{
> +	skb->pp_recycle = 1;
> +	skb_add_rx_frag_netmem(skb, 0, env->niov_nm, off, len, PAGE_SIZE);
> +	napi_pp_get_page(env->niov_nm);
> +}
> +
> +static void netmem_unreadable_env_check(struct kunit *test,
> +					struct netmem_unreadable_env *env)
> +{
> +	KUNIT_EXPECT_EQ(test, atomic_long_read(&env->niov.desc.pp_ref_count),
> +			2L);
> +	KUNIT_EXPECT_EQ(test, atomic_long_read(&env->binding.ref.data->count),
> +			env->base_ref);
> +}
> +
> +struct gro_test_napi_ctx {
> +	struct net_device *dev;
> +	struct napi_struct napi;
> +};
> +
> +static int dummy_napi_poll(struct napi_struct *napi, int budget)
> +{
> +	return 0;
> +}
> +
> +static void gro_test_napi_cleanup(struct gro_test_napi_ctx *ctx)
> +{
> +	netdev_lock(ctx->dev);
> +	__netif_napi_del_locked(&ctx->napi);
> +	netdev_unlock(ctx->dev);
> +	free_netdev(ctx->dev);
> +}
> +
> +KUNIT_DEFINE_ACTION_WRAPPER(gro_test_napi_cleanup_action,
> +			    gro_test_napi_cleanup,
> +			    struct gro_test_napi_ctx *);
> +
> +static struct gro_test_napi_ctx *alloc_gro_test_napi(struct kunit *test)
> +{
> +	struct gro_test_napi_ctx *ctx;
> +	int ret;
> +
> +	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, ctx);
> +
> +	ctx->dev = alloc_etherdev(0);
> +	KUNIT_ASSERT_NOT_NULL(test, ctx->dev);
> +	ctx->dev->features |= NETIF_F_GRO;
> +	netif_napi_add_weight(ctx->dev, &ctx->napi, dummy_napi_poll, 64);
> +
> +	ret = kunit_add_action_or_reset(test, gro_test_napi_cleanup_action,
> +					ctx);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	return ctx;
> +}
> +
> +static void fill_tcp4_headers(struct sk_buff *skb, __be32 saddr, __be32 daddr,
> +			      __be16 sport, __be16 dport, u32 seq, u32 ack_seq,
> +			      unsigned int payload_len)
> +{
> +	struct ethhdr *eth;
> +	struct tcphdr *th;
> +	struct iphdr *iph;
> +
> +	skb_reset_mac_header(skb);
> +	eth = skb_put_zero(skb, sizeof(*eth));
> +	eth->h_proto = htons(ETH_P_IP);
> +
> +	skb_set_network_header(skb, skb->len);
> +	iph = skb_put_zero(skb, sizeof(*iph));
> +	iph->version = 4;
> +	iph->ihl = 5;
> +	iph->ttl = 64;
> +	iph->protocol = IPPROTO_TCP;
> +	iph->saddr = saddr;
> +	iph->daddr = daddr;
> +	iph->tot_len = htons(sizeof(*iph) + sizeof(*th) + payload_len);
> +	ip_send_check(iph);
> +
> +	skb_set_transport_header(skb, skb->len);
> +	th = skb_put_zero(skb, sizeof(*th));
> +	th->source = sport;
> +	th->dest = dport;
> +	th->seq = htonl(seq);
> +	th->ack_seq = htonl(ack_seq);
> +	th->doff = sizeof(*th) / 4;
> +	th->ack = 1;
> +	th->window = htons(65535);
> +
> +	skb->protocol = htons(ETH_P_IP);
> +	skb->ip_summed = CHECKSUM_UNNECESSARY;
> +}
> +
> +static void netmem_unreadable_test_napi_pull_fail(struct kunit *test)
> +{
> +	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
> +	struct gro_test_napi_ctx *ctx = alloc_gro_test_napi(test);
> +	struct napi_struct *napi = &ctx->napi;
> +	gro_result_t ret = GRO_NORMAL;
> +	bool has_cached = true;
> +	struct sk_buff *skb;
> +
> +	/* Attach only an unreadable net_iov without linear ETH_HLEN so
> +	 * napi_frags_skb() fails header pull: verify napi_gro_frags() returns
> +	 * GRO_CONSUMED without crashing, caching a dirty skb, or leaking the
> +	 * net_iov reference. napi_get_frags() and napi_gro_frags() require
> +	 * BH-disabled NAPI context.
> +	 */
> +	local_bh_disable();
> +	skb = napi_get_frags(napi);
> +	if (skb) {
> +		netmem_unreadable_add_frag(skb, env, 0, 64);
> +		ret = napi_gro_frags(napi);
> +		has_cached = !!napi->skb;
> +	}
> +	local_bh_enable();
> +
> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	KUNIT_EXPECT_EQ(test, ret, GRO_CONSUMED);
> +	KUNIT_EXPECT_FALSE(test, has_cached);
> +
> +	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
> +	netmem_unreadable_env_check(test, env);
> +}
> +
> +static void netmem_unreadable_test_napi_reuse(struct kunit *test)
> +{
> +	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
> +	struct gro_test_napi_ctx *ctx = alloc_gro_test_napi(test);
> +	struct napi_struct *napi = &ctx->napi;
> +	gro_result_t ret1 = GRO_NORMAL, ret2 = GRO_NORMAL, ret3 = GRO_NORMAL;
> +	struct sk_buff *skb, *skb2 = NULL, *cached = NULL, *pp_cached = NULL;
> +	bool readable = false, pp_recycle = true;
> +	struct page *head_page;
> +	long base_pp_ref;
> +	int base_ref;
> +
> +	/* Merge two unreadable pp_recycle segments via napi_gro_frags() so
> +	 * napi_reuse_skb() caches the second skb on napi->skb, then verify
> +	 * the same skb is returned by napi_get_frags() with unreadable and
> +	 * pp_recycle cleared. napi_get_frags() and napi_gro_frags() require
> +	 * BH-disabled context.
> +	 */
> +	local_bh_disable();
> +	skb = napi_get_frags(napi);
> +	if (!skb)
> +		goto out_bh;
> +	fill_tcp4_headers(skb, htonl(0xc0000201), htonl(0xc0000202),
> +			  htons(10000), htons(20000), 1000, 1, 64);
> +	netmem_unreadable_add_frag(skb, env, 0, 64);
> +	ret1 = napi_gro_frags(napi);
> +
> +	skb2 = napi_get_frags(napi);
> +	skb = skb2;
> +	if (!skb2)
> +		goto out_bh;
> +	fill_tcp4_headers(skb2, htonl(0xc0000201), htonl(0xc0000202),
> +			  htons(10000), htons(20000), 1064, 1, 64);
> +	netmem_unreadable_add_frag(skb2, env, 64, 64);
> +	ret2 = napi_gro_frags(napi);
> +	cached = napi->skb;
> +
> +	skb = napi_get_frags(napi);
> +	if (skb) {
> +		readable = skb_frags_readable(skb);
> +		pp_recycle = skb->pp_recycle;
> +		napi_free_frags(napi);
> +	}
> +out_bh:
> +	local_bh_enable();
> +
> +	KUNIT_ASSERT_NOT_NULL(test, skb2);
> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	KUNIT_EXPECT_EQ(test, ret1, GRO_HELD);
> +	KUNIT_EXPECT_EQ(test, ret2, GRO_MERGED_FREE);
> +	KUNIT_EXPECT_PTR_EQ(test, cached, skb2);
> +	KUNIT_EXPECT_PTR_EQ(test, skb, skb2);
> +	KUNIT_EXPECT_TRUE(test, readable);
> +	KUNIT_EXPECT_FALSE(test, pp_recycle);
> +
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
> +	if (!skb) {
> +		page_pool_put_full_page(env->pool, head_page, false);
> +		KUNIT_ASSERT_NOT_NULL(test, skb);
> +	}
> +	skb->dev = ctx->dev;
> +	skb->pp_recycle = 1;
> +	page_pool_ref_page(head_page);
> +	fill_tcp4_headers(skb, htonl(0xc0000201), htonl(0xc0000202),
> +			  htons(10000), htons(20000), 1128, 1, 64);
> +	netmem_unreadable_add_frag(skb, env, 128, 64);
> +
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
> +
> +	netmem_unreadable_env_check(test, env);
> +}
> +
> +static void netmem_unreadable_test_gro_mismatch(struct kunit *test)
> +{
> +	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
> +	struct gro_test_napi_ctx *ctx = alloc_gro_test_napi(test);
> +	struct sk_buff *readable, *unreadable;
> +	struct page *page;
> +
> +	page = page_pool_dev_alloc_pages(env->pool);
> +	KUNIT_ASSERT_NOT_NULL(test, page);
> +
> +	readable = alloc_skb(128, GFP_KERNEL);
> +	unreadable = alloc_skb(128, GFP_KERNEL);
> +	if (!readable || !unreadable) {
> +		consume_skb(readable);
> +		consume_skb(unreadable);
> +		page_pool_put_full_page(env->pool, page, false);
> +		KUNIT_FAIL_AND_ABORT(test, "failed to allocate GRO test skbs");
> +	}
> +
> +	readable->dev = ctx->dev;
> +	fill_tcp4_headers(readable, htonl(0xc0000201), htonl(0xc0000202),
> +			  htons(10000), htons(20000), 1000, 1, 64);
> +	readable->pp_recycle = 1;
> +	skb_add_rx_frag_netmem(readable, 0, page_to_netmem(page), 0, 64,
> +			       PAGE_SIZE);
> +	memset(NAPI_GRO_CB(readable), 0, sizeof(*NAPI_GRO_CB(readable)));
> +	NAPI_GRO_CB(readable)->data_offset = skb_headlen(readable);
> +	NAPI_GRO_CB(readable)->last = readable;
> +	NAPI_GRO_CB(readable)->count = 1;
> +
> +	unreadable->dev = ctx->dev;
> +	fill_tcp4_headers(unreadable, htonl(0xc0000201), htonl(0xc0000202),
> +			  htons(10000), htons(20000), 1064, 1, 64);
> +	netmem_unreadable_add_frag(unreadable, env, 0, 64);
> +	memset(NAPI_GRO_CB(unreadable), 0, sizeof(*NAPI_GRO_CB(unreadable)));
> +	NAPI_GRO_CB(unreadable)->data_offset = skb_headlen(unreadable);
> +	NAPI_GRO_CB(unreadable)->last = unreadable;
> +	NAPI_GRO_CB(unreadable)->count = 1;
> +
> +	/* Both skbs share pp_recycle == 1; GRO must still reject merging
> +	 * across mismatched readability in both directions and paths.
> +	 */
> +	KUNIT_EXPECT_EQ(test, skb_gro_receive(readable, unreadable),
> +			-ETOOMANYREFS);
> +	KUNIT_EXPECT_EQ(test, skb_gro_receive(unreadable, readable),
> +			-ETOOMANYREFS);
> +	KUNIT_EXPECT_EQ(test, skb_gro_receive_list(readable, unreadable),
> +			-ETOOMANYREFS);
> +	KUNIT_EXPECT_EQ(test, skb_gro_receive_list(unreadable, readable),
> +			-ETOOMANYREFS);
> +
> +	KUNIT_EXPECT_TRUE(test, skb_frags_readable(readable));
> +	KUNIT_EXPECT_FALSE(test, skb_frags_readable(unreadable));
> +	KUNIT_EXPECT_EQ(test, skb_shinfo(readable)->nr_frags, 1);
> +	KUNIT_EXPECT_EQ(test, skb_shinfo(unreadable)->nr_frags, 1);
> +	KUNIT_EXPECT_FALSE(test, skb_has_frag_list(readable));
> +	KUNIT_EXPECT_FALSE(test, skb_has_frag_list(unreadable));
> +
> +	consume_skb(readable);
> +	consume_skb(unreadable);
> +
> +	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
> +	netmem_unreadable_env_check(test, env);
> +}
>  #endif
>  #endif
>  

[Severity: Low]
This test exists to catch a regression of the readability check in
skb_gro_receive_list(). If that check does regress, the failure path
here is not safe.

When skb_gro_receive_list(readable, unreadable) returns 0, it puts
unreadable on skb_shinfo(readable)->frag_list, and readable now owns
it. KUNIT_EXPECT_EQ() does not abort, so the reverse call
skb_gro_receive_list(unreadable, readable) then sets
skb_shinfo(unreadable)->frag_list = readable. That leaves a frag_list
cycle.

Even if only the first direction is broken, consume_skb(readable)
frees unreadable through skb_release_data() and
kfree_skb_list_reason(). The following consume_skb(unreadable) is
then a use-after-free and double free. With the cycle, freeing
readable also recurses back into itself and underflows
readable->users.

So on a broken kernel the KUnit run crashes instead of reporting a
clean test failure. That hurts when bisecting, or when running the
test against a tree without the fix.

Could the skb_gro_receive_list() checks use KUNIT_ASSERT_EQ()?
Alternatively, the test could check the return value and skip the
reverse call and the second consume_skb() when a merge unexpectedly
succeeds. Using a separate skb pair for each direction would also
work.

The skb_gro_receive() calls just above might deserve the same
treatment. A successful merge there moves the frags from one skb to
the other, so the later nr_frags checks and the frees would run on
mangled state.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796673102.git.tavip%40google.com
