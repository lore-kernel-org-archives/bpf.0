Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929151;
	b=s9rT5iooG0cDnr+GM3hW2a4RfWI7N7AhCOv+DOs3eDF++JWEzALDbaiSUXwVRdxwT+Dx
	 K/b3BnOuXh1kINTAH9fiAt3vkBIiBcM7PoM41caOLbK23hNgMSTXx1xGhoOHXi5tCd30l
	 h8vmInMhUWNf8QRE05MluVDvfRHa2fW+68f+V4Jj6GFcUdMFMSo/N2Sic9r/3jyZhzSsb
	 BtqSLUPuKoaWaMH4bgcQJDztJeh8KhlUYL0U3AwFJHbfKqufEgqfK1OXXn8fPAYeZETJV
	 w9JZfdiVn3LXrt90//FcRXcI3IHGs3IzUsOqlca2rTZ6XrAD+SEWD64+7rNoY3OK2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929151;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nrFyFskXrczGxd6rceROgapgE8i/tQU292TthY/T5vk=;
	b=hslxIgr+W05I/E/9EVEM4zsUYo0QCOSVUty5VHPhzNPmg6RvVnE4Q/OcAnxI/xeS2JfZ
	 xr2NbS+iFo9F/xezx9aSIUbVL4zJdooXrn5RabPYlvpLkmEiz0sC2o/dW5gAnnMvWMcUF
	 ofK98CSrF3pmSScwVX8GTsoszBHW0bgHw0uHLHOc/AEzu4eIyNEeGd0PPAKdQkGQlWZpx
	 tYrRb85c63q1T8BYRFJ/ObiyjAcmnGlgfJRrgrm12m6t7+1ivLdo2vJMl4fJ59mfH/uRI
	 +ZCmLYQok87w05t5SQywV2zXIW/vWUCho8gLaib70mcJ4YKhWOUieAePPvZ00cGJ6kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPhK1zIc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176CD606A31A;
	Thu, 10 Dec 2026 18:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPhK1zIc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F12521F0092B;
	Thu, 10 Dec 2026 18:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929150;
	bh=nrFyFskXrczGxd6rceROgapgE8i/tQU292TthY/T5vk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QPhK1zIcrD68agg6KW3KVfdoxP8F9F7/tXEB2ktOI6gPS8snRrc1zxHTm711A/1eb
	 mD5ec6ApUPTOUl0+0w9eoj0LOyvJZWVSTArQylNi98X55ugpYVbHy7oETZA0Y3BMYs
	 kulqB0keJkb4HxKJn5gZrl/OjQscE9v3CgC4zXq0JiruFGM+JdfmIhdS4RnphwPEc0
	 Ux6QRtzpjjIUBLVPSbnKLG1vQOSSSKqiVZsCC0Z2L1+ksMdGecwOwXyFIN9MVrHDKq
	 K8Khm2TOnQQfFoOyLLW3hEE/7+SrFfkZQ3HQHFjDNdOowDYh5PyY3kPasHFzBtRmoj
	 2I5XLcTVJ4w3w==
Subject: Re: [PATCH net-next v2 07/10] selftests/bpf: Test passing metadata to
 netfilter hook
From: netdev-bot+sashiko@kernel.org
To: jakub@cloudflare.com
Cc: netdev@vger.kernel.org, ast@kernel.org, kuba@kernel.org, kuniyu@google.com,
 pabeni@redhat.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, davem@davemloft.net, horms@kernel.org, hawk@kernel.org,
 willemdebruijn.kernel@gmail.com, edumazet@kernel.org
Date: Thu, 10 Dec 2026 18:59:08 +0000
Message-ID: <179692914851.3148.6412623136765892627@kernel.org>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-7-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-7-2a3082d3420e@cloudflare.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] selftests/bpf: 32-bit stack overflow via void * key for 8-byte
  meta_map
- [Low] selftests/bpf: send_loopback_udp() ignores sendto() and
  recvfrom() errors
- [Low] selftests/bpf: write_meta() leaks meta_map entry on
  bpf_trace_skb() error

--

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> @@ -1274,6 +1275,78 @@ static void test_cgrp_egress_to_kfree_skb(struct test_xdp_meta *skel)
>  		close(cgroup_fd);
>  }
>  
> +/* Test metadata passing across TC ingress -> netfilter hook */
> +static void test_skb_trace__nf(struct test_xdp_meta *skel, const char *name)
> +{
> +	LIBBPF_OPTS(bpf_tc_hook, tc_hook,
> +		    .ifindex = 1 /* IFINDEX_LO */,
> +		    .attach_point = BPF_TC_INGRESS);
> +	LIBBPF_OPTS(bpf_tc_opts, tc_opts, .handle = 1, .priority = 1);
> +	LIBBPF_OPTS(bpf_netfilter_opts, nf_opts,
> +		    .pf = NFPROTO_IPV4,
> +		    .hooknum = NF_INET_LOCAL_IN,
> +		    .priority = 1);
> +	struct bpf_link *reader_link = NULL;
> +	struct bpf_link *tp_link = NULL;
> +	struct netns_obj *ns = NULL;
> +	int server_fd;
> +	int ret;
> +	int i;
> +
> +	reset_skb_trace_test_state(skel);

[Severity: Medium]
meta_map uses a struct __sk_buff * key, which is always 8 bytes in
the BPF ABI. This test calls reset_skb_trace_test_state() and
is_map_empty(). Both keep the key in a void * on the stack and pass
its address to bpf_map_get_next_key(), and reset also passes it to
bpf_map_delete_elem().

On a 32-bit userspace build that is a 4-byte slot. map_get_next_key()
copies map->key_size bytes into it, overflowing the test_progs stack
by 4 bytes, and the delete reads 4 bytes past it. This only bites
when meta_map is non-empty, which is exactly the case these helpers
exist to handle.

Declaring key as __u64 in both helpers should fix it. Since the
helpers come from an earlier patch in the series, the fix probably
belongs there.

> +
> +	ns = netns_new(name, true);
> +	if (!ASSERT_OK_PTR(ns, "netns_new"))
> +		return;
> +
> +	tp_link = bpf_program__attach(skel->progs.skb_free);
> +	if (!ASSERT_OK_PTR(tp_link, "tp_attach"))
> +		goto cleanup_netns;
> +
> +	server_fd = start_server(AF_INET, SOCK_DGRAM, "127.0.0.1", 0, 0);
> +	if (!ASSERT_GE(server_fd, 0, "start_server"))
> +		goto cleanup_tp;
> +
> +	ret = bpf_tc_hook_create(&tc_hook);
> +	if (!ASSERT_OK(ret, "bpf_tc_hook_create"))
> +		goto cleanup_server;
> +
> +	tc_opts.prog_fd = bpf_program__fd(skel->progs.tc_meta_write);
> +	ret = bpf_tc_attach(&tc_hook, &tc_opts);
> +	if (!ASSERT_OK(ret, "bpf_tc_attach"))
> +		goto cleanup_tc;
> +
> +	reader_link = bpf_program__attach_netfilter(skel->progs.nf_meta_read,
> +						    &nf_opts);
> +	if (!ASSERT_OK_PTR(reader_link, "attach_nf"))
> +		goto cleanup_tc;
> +
> +	if (send_loopback_udp(server_fd))
> +		goto cleanup_reader;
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
> +cleanup_reader:
> +	bpf_link__destroy(reader_link);
> +cleanup_tc:
> +	bpf_tc_hook_destroy(&tc_hook);
> +cleanup_server:
> +	close(server_fd);
> +cleanup_tp:
> +	bpf_link__destroy(tp_link);
> +cleanup_netns:
> +	netns_free(ns);
> +}
> +
>  void test_skb_trace_cross_hook(void)
>  {
>  	struct test_xdp_meta *skel = NULL;

[Severity: Low]
This isn't introduced here, but the new tc_to_nf subtest attaches
tc_meta_write() and then asserts that meta_map is drained, so it
inherits a problem in write_meta().

write_meta() stashes ctx in meta_map with BPF_NOEXIST before calling
bpf_trace_skb(). bpf_trace_skb() can fail, for example with -EBUSY
because skb_shared() is true (an extra packet tap on lo is enough).
In that case we return without deleting the entry and without
bumping tracked_count.

skb->traced stays clear, so the skb_release tracepoint never fires
for that skb and skb_free() never reaps the entry. The "stash
drained" assertion then fails. Worse, if the slab address is later
reused by a traced skb, skb_free() deletes the stale entry and
decrements tracked_count without a matching increment.

Would it be simpler to call bpf_trace_skb() first and only stash the
metadata once it succeeds? Alternatively, roll back with
bpf_map_delete_elem() on failure.

[Severity: Low]
send_loopback_udp() comes from an earlier patch in the series, but
this new caller relies on its return value to bail out. As far as I
can see, the helper never reports a failure. The results of
sendto() and recvfrom() are both discarded, and ret is set to 0
unconditionally.

So if sendto() fails, or the datagram is dropped after
NF_INET_LOCAL_IN and recvfrom() times out, we fall through to the
polling loops. The test then reports a test_pass timeout rather than
the actual cause.

test_skb_trace__lwt() later in the series checks both calls
against TEST_PAYLOAD_LEN. Could send_loopback_udp() do the same and
propagate an error, so that the goto cleanup_reader here is
reachable?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e%40cloudflare.com
