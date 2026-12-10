Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929143;
	b=R8f6uWzou2t96mPgUeueh/Hyb+FO/Spk2L2h/kS2fOkFXG9Z9g+SFzkV0UQQnMNi5bwd
	 8MrzsjFfjgokP4+mgwMrbnjmjiBRuuBKwpLefyjc1CYO396Z97kIwemrtprS4DF5j2FMb
	 utQfaEQV42BgcjZqjU9ryzPONTsvE0s4Sq+88RyHuOGkSjoQfnn8xwjYc9mKssI8R+18c
	 9Xnpoln5FXFv1U4fA49pQ5OO2AQBhN/3XbMSfCqUHnB3T0kpsF1Mi9d+3+qRRf3N6oDAF
	 y3X7lrt6pBT3hJhLG4ncjC8Of4+xKQDyG8N999N5vErmjvdmi7DvOQN0xu2BMOfb3Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929143;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7vLdnjFq/+EnxXNoCm1RLzg9t1fPssYxWLplPZ2paXc=;
	b=L1c7NQOvXnFioin+MDrmTftnAiYWMc35MAgaAsUvNWMWWWxYr9x390yqcGtTlLHTc68d
	 ujIcXuftK9oPC22HtaWasN+sSFf8FmzjH7FMWStKF1NM366a29PPSvXbj/V0aJGMKcvEd
	 WdjY3L2+FkNfpHPEaRv9NLKdq9w5MJJcuMkOyBeVVLxTqStnAMsvgIkRrTH6M7EYM++Vu
	 us6zWOiBv/Cd5ca3Dyd60Bdu1yphHCyF16KWkhPDDCvdk8GMlJbitL9sBEnIxZV4vdjoT
	 yb33GiL0fyJ/qaGJdYS+QeAzCImMZ9tar7bxkTYH8qJm8aXvsqt9e0kYRFq16TjlW2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Rt8OySd/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F25606A32D;
	Thu, 10 Dec 2026 18:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rt8OySd/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F801F0092B;
	Thu, 10 Dec 2026 18:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929142;
	bh=7vLdnjFq/+EnxXNoCm1RLzg9t1fPssYxWLplPZ2paXc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Rt8OySd/qvNLp9X0OFtvqArxGT+83Ky6HZ4nfIZafyWuXziw3uxkBv9C/6etiVyNj
	 XrjWV36/9gTELJFEDLet9S/p98xtnh0C3u+5yr2+RJJvC2Rx6BWQRt+/5n5Nri5mpc
	 tce0mu1ThPfeGzRV09WlhdjOq5nUmcOrZAy40cVdQY3rElX3OYsS9sMynUGv0MH8XC
	 ry0EtydcvUJlKuZG7FG71GrdLQOUdGdgVrbS+9+qsKc2kjP4Vrca5n41Ov7K5yCAV5
	 CaTPm+wjUmiWk8zANPYNi5+Ohb29DGw0wMkBG6eXpGCo+H1x/FhHrIdpuSr7BnOE/G
	 lY/ffMT2CfgjA==
Subject: Re: [PATCH net-next v2 03/10] selftests/bpf: Test passing metadata
 across veth and GRE
From: netdev-bot+sashiko@kernel.org
To: jakub@cloudflare.com
Cc: netdev@vger.kernel.org, ast@kernel.org, kuba@kernel.org, kuniyu@google.com,
 pabeni@redhat.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, davem@davemloft.net, horms@kernel.org, hawk@kernel.org,
 willemdebruijn.kernel@gmail.com, edumazet@kernel.org
Date: Thu, 10 Dec 2026 18:59:00 +0000
Message-ID: <179692914080.3148.1040312736033663979@kernel.org>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-3-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-3-2a3082d3420e@cloudflare.com>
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

- [Low] The new subtests' comments name a mechanism the tests do not use.
- [Low] In progs/test_xdp_meta.c, the comment above tc_meta_read says
  "Read test metadata stashed in the meta_map on the same hook".
- [Low] bpf: 32-bit stack overflow in is_map_empty() and
  reset_skb_trace_test_state()

--

selftests/bpf: Test passing metadata across veth and GRE

This adds two subtests to skb_trace_basic. Both stash metadata at TC
egress and read it back at TC ingress after the packet crosses device
boundaries. survives_veth uses a veth pair between two netns, and
survives_gre uses two gretap endpoints over loopback. The gated skb
tracepoints reclaim the stash once the packet is freed.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index 6adbe31cdf707..c32b6e89d6360 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c

[ ... ]

> @@ -749,6 +753,192 @@ static void test_skb_trace__tuntap(struct test_xdp_meta *skel)
>  	bpf_link__destroy(link);
>  }
>
> +/* Test if skb_ext survives veth cross-netns forward */
> +static void test_skb_trace__veth(struct test_xdp_meta *skel)

[Severity: Low]
Is skb_ext the right term for this comment? These subtests don't seem to
use an skb extension at all.

tc_meta_write()->write_meta() stores the metadata in meta_map, keyed by
the skb pointer. It then tags the skb with bpf_trace_skb():

tools/testing/selftests/bpf/progs/test_xdp_meta.c:write_meta() {
	if (bpf_map_update_elem(map, &ctx, &meta_want, BPF_NOEXIST))
		return;
	if (bpf_trace_skb(ctx, 0))
		return;
    ...
}

tc_meta_read() looks the entry up with bpf_map_lookup_elem(&meta_map, &ctx).
The tp_btf/skb_release program skb_free deletes it.

The commit message gets this right ("Stash metadata ... relying on the
gated skb tracepoints to reclaim the stash"). Also, veth forwarding and
GRE encap/decap both scrub the skb, and scrubbing resets skb extensions.
So an skb_ext based design would fail on exactly the paths these tests
cover.

test_skb_trace__gre() uses the same wording in three places:

    /* Test if skb_ext survives GRE tunnel encap+decap */
    /* Write skb_ext on TC egress on GRE tx */
    /* Read skb_ext on TC ingress on GRE rx */

Could these comments describe the meta_map stash and the bpf_trace_skb()
tag instead? The wording is still there at the end of the series.

> +{
> +	LIBBPF_OPTS(bpf_tc_hook, tx_hook, .attach_point = BPF_TC_EGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, tx_opts, .handle = 1, .priority = 1);
> +	LIBBPF_OPTS(bpf_tc_hook, rx_hook, .attach_point = BPF_TC_INGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, rx_opts, .handle = 1, .priority = 1);

[ ... ]

> +	rx_hook.ifindex = rx_ifindex;
> +	ret = bpf_tc_hook_create(&rx_hook);
> +	if (!ASSERT_OK(ret, "bpf_tc_hook_create rx"))
> +		goto close;
> +
> +	rx_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_read);
> +	ret = bpf_tc_attach(&rx_hook, &rx_opts);
> +	if (!ASSERT_OK(ret, "bpf_tc_attach rx"))
> +		goto close;

[Severity: Low]
In progs/test_xdp_meta.c, the comment above tc_meta_read() reads:

    /* Read test metadata stashed in the meta_map on the same hook */

That was true for the tuntap subtest. There, __test_tuntap() attaches
tc_meta_write at prio 1 and tc_meta_read at prio 2 on the same
BPF_TC_INGRESS hook of tap0.

In this subtest the reader is on BPF_TC_INGRESS of skb_trace_veth0 in
the skb_trace_rx netns. The writer is on BPF_TC_EGRESS of skb_trace_veth1
in the skb_trace_tx netns. test_skb_trace__gre() also splits them, with
the writer on gre_tx egress and the reader on gre_rx ingress.

Should the tc_meta_read() comment be updated now that the program also
runs on a different hook and device from the writer? It is unchanged at
the end of the series.

[ ... ]

> @@ -749,6 +753,192 @@ static void test_skb_trace__tuntap(struct test_xdp_meta *skel)
>  	bpf_link__destroy(link);
>  }
>  
> +/* Test if skb_ext survives veth cross-netns forward */
> +static void test_skb_trace__veth(struct test_xdp_meta *skel)
> +{
> +	LIBBPF_OPTS(bpf_tc_hook, tx_hook, .attach_point = BPF_TC_EGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, tx_opts, .handle = 1, .priority = 1);
> +	LIBBPF_OPTS(bpf_tc_hook, rx_hook, .attach_point = BPF_TC_INGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, rx_opts, .handle = 1, .priority = 1);
> +	struct netns_obj *rx_ns = NULL, *tx_ns = NULL;
> +	struct bpf_link *put_link = NULL;
> +	struct nstoken *nstoken = NULL;
> +	int rx_ifindex, tx_ifindex;
> +	int ret;
> +	int i;
> +
> +	reset_skb_trace_test_state(skel);
> +
> +	put_link = bpf_program__attach(skel->progs.skb_free);
> +	if (!ASSERT_OK_PTR(put_link, "put_attach"))
> +		return;
> +
> +	tx_ns = netns_new(SKB_TRACE_TX_NETNS, false);
> +	if (!ASSERT_OK_PTR(tx_ns, "create tx_ns"))
> +		goto close;
> +
> +	rx_ns = netns_new(SKB_TRACE_RX_NETNS, false);
> +	if (!ASSERT_OK_PTR(rx_ns, "create rx_ns"))
> +		goto close;
> +
> +	SYS(close, "ip link add " SKB_TRACE_RX_NAME " netns " SKB_TRACE_RX_NETNS
> +	    " type veth peer name " SKB_TRACE_TX_NAME " netns " SKB_TRACE_TX_NETNS);
> +
> +	/* Setup RX side: TC ingress reader */
> +	nstoken = open_netns(SKB_TRACE_RX_NETNS);
> +	if (!ASSERT_OK_PTR(nstoken, "setns rx_ns"))
> +		goto close;
> +
> +	SYS(close, "ip link set dev " SKB_TRACE_RX_NAME " up");
> +
> +	rx_ifindex = if_nametoindex(SKB_TRACE_RX_NAME);
> +	if (!ASSERT_GT(rx_ifindex, 0, "if_nametoindex rx"))
> +		goto close;
> +
> +	rx_hook.ifindex = rx_ifindex;
> +	ret = bpf_tc_hook_create(&rx_hook);
> +	if (!ASSERT_OK(ret, "bpf_tc_hook_create rx"))
> +		goto close;
> +
> +	rx_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_read);
> +	ret = bpf_tc_attach(&rx_hook, &rx_opts);
> +	if (!ASSERT_OK(ret, "bpf_tc_attach rx"))
> +		goto close;
> +
> +	close_netns(nstoken);
> +
> +	/* Setup TX side: TC egress writer */
> +	nstoken = open_netns(SKB_TRACE_TX_NETNS);
> +	if (!ASSERT_OK_PTR(nstoken, "setns tx_ns"))
> +		goto close;
> +
> +	SYS(close, "ip link set dev " SKB_TRACE_TX_NAME " up");
> +
> +	tx_ifindex = if_nametoindex(SKB_TRACE_TX_NAME);
> +	if (!ASSERT_GT(tx_ifindex, 0, "if_nametoindex tx"))
> +		goto close;
> +
> +	tx_hook.ifindex = tx_ifindex;
> +	ret = bpf_tc_hook_create(&tx_hook);
> +	if (!ASSERT_OK(ret, "bpf_tc_hook_create tx"))
> +		goto close;
> +
> +	tx_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write);
> +	ret = bpf_tc_attach(&tx_hook, &tx_opts);
> +	if (!ASSERT_OK(ret, "bpf_tc_attach tx"))
> +		goto close;
> +
> +	skel->bss->test_pass = false;
> +
> +	ret = send_test_packet(tx_ifindex);
> +	if (!ASSERT_OK(ret, "send_test_packet"))
> +		goto close;
> +
> +	/* Poll every 10 msec up to 1 sec */
> +	for (i = 0; i < 100 && !skel->bss->test_pass; i++)
> +		usleep(10000);
> +	ASSERT_TRUE(skel->bss->test_pass, "test_pass");
> +
> +	/* Wait for all tracked skbs to be freed */
> +	for (i = 0; i < 100 && skel->bss->tracked_count > 0; i++)
> +		usleep(10000);
> +	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
> +	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");
> +
> +close:
> +	bpf_link__destroy(put_link);
> +	close_netns(nstoken);
> +	netns_free(rx_ns);
> +	netns_free(tx_ns);
> +}
> +
> +/* Test if skb_ext survives GRE tunnel encap+decap */
> +static void test_skb_trace__gre(struct test_xdp_meta *skel)
> +{
> +	LIBBPF_OPTS(bpf_tc_hook, tx_hook, .attach_point = BPF_TC_EGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, tx_opts, .handle = 1, .priority = 1);
> +	LIBBPF_OPTS(bpf_tc_hook, rx_hook, .attach_point = BPF_TC_INGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, rx_opts, .handle = 1, .priority = 1);
> +	struct bpf_link *put_link = NULL;
> +	struct netns_obj *ns = NULL;
> +	int tx_ifindex;
> +	int rx_ifindex;
> +	int ret;
> +	int i;
> +
> +	reset_skb_trace_test_state(skel);
> +
> +	put_link = bpf_program__attach(skel->progs.skb_free);
> +	if (!ASSERT_OK_PTR(put_link, "put_attach"))
> +		return;
> +
> +	ns = netns_new("gre_test", true);
> +	if (!ASSERT_OK_PTR(ns, "netns_new"))
> +		goto close;
> +
> +	/* Setup: gre_tx -> lo -> gre_rx */
> +	SYS(close, "ip link set lo up");
> +	SYS(close, "ip link add gre_tx type gretap"
> +	    " local 127.0.0.1 remote 127.0.0.2");
> +	SYS(close, "ip link set gre_tx up");
> +	SYS(close, "ip addr add 127.0.0.2/8 dev lo");
> +	SYS(close, "ip link add gre_rx type gretap"
> +	    " local 127.0.0.2 remote 127.0.0.1");
> +	SYS(close, "ip link set gre_rx up");
> +
> +	/* Write skb_ext on TC egress on GRE tx */
> +	tx_ifindex = if_nametoindex("gre_tx");
> +	if (!ASSERT_GT(tx_ifindex, 0, "tx_ifindex"))
> +		goto close;
> +
> +	tx_hook.ifindex = tx_ifindex;
> +	ret = bpf_tc_hook_create(&tx_hook);
> +	if (!ASSERT_OK(ret, "tx_hook_create"))
> +		goto close;
> +
> +	tx_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write);
> +	ret = bpf_tc_attach(&tx_hook, &tx_opts);
> +	if (!ASSERT_OK(ret, "tx_attach"))
> +		goto close;
> +
> +	/* Read skb_ext on TC ingress on GRE rx */
> +	rx_ifindex = if_nametoindex("gre_rx");
> +	if (!ASSERT_GT(rx_ifindex, 0, "rx_ifindex"))
> +		goto close;
> +
> +	rx_hook.ifindex = rx_ifindex;
> +	ret = bpf_tc_hook_create(&rx_hook);
> +	if (!ASSERT_OK(ret, "rx_hook_create"))
> +		goto close;
> +
> +	rx_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_read);
> +	ret = bpf_tc_attach(&rx_hook, &rx_opts);
> +	if (!ASSERT_OK(ret, "rx_attach"))
> +		goto close;
> +
> +	/* Then use send_test_packet on GRE tx */
> +	skel->bss->test_pass = false;
> +
> +	ret = send_test_packet(tx_ifindex);
> +	if (!ASSERT_OK(ret, "send_test_packet"))
> +		goto close;
> +
> +	/* Poll every 10 msec up to 1 sec */
> +	for (i = 0; i < 100 && !skel->bss->test_pass; i++)
> +		usleep(10000);
> +	ASSERT_TRUE(skel->bss->test_pass, "test_pass");
> +
> +	/* Wait for all tracked skbs to be freed */
> +	for (i = 0; i < 100 && skel->bss->tracked_count > 0; i++)
> +		usleep(10000);
> +	ASSERT_EQ(skel->bss->tracked_count, 0, "tracked_count");
> +	ASSERT_TRUE(is_map_empty(skel->maps.meta_map), "stash drained");
> +
> +close:
> +	bpf_link__destroy(put_link);
> +	netns_free(ns);
> +}
> +
>  void test_skb_trace_basic(void)
>  {
>  	struct test_xdp_meta *skel = NULL;

[Severity: Low]
These new subtests add two more callers of reset_skb_trace_test_state()
and is_map_empty(). Both helpers were added earlier in the series, and
both look wrong for 32-bit builds of test_progs.

meta_map in progs/test_xdp_meta.c is declared with
__type(key, struct __sk_buff *). The BPF target is always 64-bit, so
the map is created with key_size == 8 whatever the host is.

On the userspace side, both helpers put a void *key on the stack and
pass &key to bpf_map_get_next_key(). map_get_next_key() in
kernel/bpf/syscall.c copies map->key_size bytes back into that buffer.
With a 32-bit test_progs, sizeof(void *) is 4, so whenever meta_map has
an entry the kernel writes 4 bytes past key. The same &key is then
passed to bpf_map_delete_elem() in reset_skb_trace_test_state(), which
reads 8 bytes from it.

The happy path is fine because the map is empty. The problem shows up
in exactly the cases these helpers exist for:

- reset_skb_trace_test_state() draining entries left behind by an
  earlier subtest.
- is_map_empty() when the stash was not reclaimed and the "stash
  drained" assertion is about to fail.

In those cases test_progs can corrupt its own stack, or abort on the
stack protector, instead of reporting a clean failure.

Could key be declared as __u64 in both helpers, so it matches the BPF
side key size? This is still present at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e%40cloudflare.com
