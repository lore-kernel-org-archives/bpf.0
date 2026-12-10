Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929140;
	b=D6P8PG0+ItA6XIQfdy9VQaanCwxIPHqpS6U47vZfK9FHlkmLH5jfyXJ/nG3FdyH+Gy3H
	 F0RkSOSJzR+OuslZ7rVCpXjgsqXeDIYbITdjhF4lP7hzCqvWqLRKBDaopY2S4gLUozuMR
	 z/Gv0Pp1OXXArwTz4RU7CMGz8/wDjsSFTf53f9A1/NegJw1xAu5An4Gy+aY15xiAy6X8N
	 vQtNauF4DcG8hji4H5lLftAfkHPpDfTvx7OAJ0UttmQaLkU8yBrEFe4imtRwEdPZg48Mj
	 xvsf/CRXLopagTgCmQBPxnnWyXPNM/bPkdizla2OZpUn4G44kfoPvvQqY4yzZdoYN1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929140;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=C25dOA0uHvjKIb0HB4bs2M7fYdwsfUc7YfZOHPG1Vqo=;
	b=HvuMZqw7dV8afpfhjje2lnnSgsE9IODKks8/RQTXno6/mXJjOlEoXEHhyP7bOq/7sDc5
	 Awofqpv5wlI/sylBsR+mM4smPcJKmnT5abU0c/Avd/N3Wp77pLDtemhQnmRebdCLTYZdn
	 J26cWDqgAtpg2DBsdhz7CG7qsxmGO39et4RxHMw/uJ6HMakdEl+RazLfOO8TyurCkOOAU
	 W3C0HaD6oPCOoKU8v8NMvtdRYbyyxevb01hORi5Dq+OebVAstM1HORKHq4hwPR9Lbk6qN
	 aqH+5D1qPoiJEhV6v2HoJXd8mq0VRJeHRafBcs8h9JzkJ8lUvwomKh6J+T+B1BMILhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZKSDLgj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2FE606A331;
	Thu, 10 Dec 2026 18:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZKSDLgj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9CC1F00A04;
	Thu, 10 Dec 2026 18:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929140;
	bh=C25dOA0uHvjKIb0HB4bs2M7fYdwsfUc7YfZOHPG1Vqo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZZKSDLgjf/64d5uQmfOBdQIYVV/iaCvuxU5Gc2Itrw7lVydoHnTIh9TNuPErWWJKL
	 N7/HoqN6aTXb7/GIjMLAy25VvYITwQh6JbJsMMhfmpeG6gYH4sUef8XdlojDAvf3pY
	 cI843BEXJHUUP3eySq9L22KmrikplbrwZB87qDsrzhnI05hTBv7hQPQk/yXhHgqVu1
	 n1c8pu37LlkPZdsnY6CGYofzkY+xn+5aU1/owEs8kQCoY/IUSu0pQCAk/f6FA2tQGY
	 9CoXzdGXId6BRu6FU293yh+xSY4xZzeexYx4Kcn7z9U3WYp0VIOi+G/IJaigWU501j
	 gakfNtYB+LSzA==
Subject: Re: [PATCH net-next v2 02/10] selftests/bpf: Basic tests for metadata
 passing with gated skb tracepoints
From: netdev-bot+sashiko@kernel.org
To: jakub@cloudflare.com
Cc: netdev@vger.kernel.org, ast@kernel.org, kuba@kernel.org, kuniyu@google.com,
 pabeni@redhat.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, davem@davemloft.net, horms@kernel.org, hawk@kernel.org,
 willemdebruijn.kernel@gmail.com, edumazet@kernel.org
Date: Thu, 10 Dec 2026 18:58:58 +0000
Message-ID: <179692913883.3148.14800640097165049011@kernel.org>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-2-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-2-2a3082d3420e@cloudflare.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] write_meta() in
  tools/testing/selftests/bpf/progs/test_xdp_meta.c has no rollback on…
- [Medium] is_map_empty() and reset_skb_trace_test_state() in
  tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c declare…
- [Low] The commit message says the write_read subtest "stashes metadata
  at tap ingress, reads it back on the same hook after a device round…
- [Low] __test_tuntap() treats tc_prio_2_prog as optional and NULL-checks
  it, but it always calls bpf_xdp_attach(tap_ifindex,…

--

selftests/bpf: Basic tests for metadata passing with gated skb tracepoints

This adds a write_read subtest under skb_trace_basic. A tc program stores
per-packet metadata in an rhash map keyed by the skb address and tags the
skb with bpf_trace_skb(). A second tc program reads the metadata back, and
a tp_btf/skb_release program reclaims the entries. test_tuntap() is
refactored into __test_tuntap(), which takes the netns name.

> The write_read subtest stashes metadata at tap ingress, reads it back on
> the same hook after a device round trip, and verifies the release
> tracepoint drained the meta_map.

[Severity: Low]
Is "after a device round trip" accurate?

test_skb_trace__tuntap() passes tc_meta_write and tc_meta_read to
__test_tuntap() as tc_prio_1_prog and tc_prio_2_prog. Both end up on the
BPF_TC_INGRESS hook of tap0, at priorities 1 and 2.

tc_meta_write returns TC_ACT_UNSPEC, so tc_meta_read runs on the same skb
in the same classification pass. Nothing redirects or re-receives the
packet in between. The comment above tc_meta_read also says "on the same
hook".

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index 448807676176c..6adbe31cdf707 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c

[ ... ]

> @@ -693,3 +704,61 @@ void test_xdp_context_lwt_encap(void)
>  
>  	test_xdp_meta__destroy(skel);
>  }
> +
> +static bool is_map_empty(struct bpf_map *map)
> +{
> +	void *key;
> +
> +	return bpf_map_get_next_key(bpf_map__fd(map), NULL, &key) &&
> +	       errno == ENOENT;
> +}
> +
> +static void reset_skb_trace_test_state(struct test_xdp_meta *skel)
> +{
> +	int fd = bpf_map__fd(skel->maps.meta_map);
> +	void *key;
> +
> +	while (!bpf_map_get_next_key(fd, NULL, &key))
> +		bpf_map_delete_elem(fd, &key);

[Severity: Medium]
Can this overflow key on a 32-bit userspace build of test_progs?

On the BPF side, meta_map is declared with __type(key, struct __sk_buff *).
That is a pointer on the 64-bit BPF target, so key_size is 8.

On i386 or arm32, sizeof(void *) is 4. BPF_MAP_GET_NEXT_KEY would write 8
bytes into a 4 byte stack variable, and bpf_map_delete_elem() would read 4
bytes past it. That could clobber neighbouring locals such as fd.

is_map_empty() has the same issue. Would a __u64 key work here instead?
These helpers stay unchanged through the end of the series, and every later
skb_trace subtest uses them.

> +
> +	skel->bss->test_pass = false;
> +	skel->bss->tracked_count = 0;
> +	skel->bss->write_done = false;
> +}
> +
> +static void test_skb_trace__tuntap(struct test_xdp_meta *skel)
> +{
> +	struct bpf_link *link;
> +	int i;
> +
> +	reset_skb_trace_test_state(skel);
> +
> +	link = bpf_program__attach(skel->progs.skb_free);
> +	if (!ASSERT_OK_PTR(link, "prog_attach"))
> +		return;
> +
> +	__test_tuntap(SKB_TRACE_NETNS, NULL /* xdp */, skel->progs.tc_meta_write,
> +		      skel->progs.tc_meta_read, &skel->bss->test_pass);

[Severity: Low]
How does __test_tuntap() handle a NULL xdp_prog? It checks tc_prio_2_prog
for NULL, but it always runs:

	ret = bpf_xdp_attach(tap_ifindex, bpf_program__fd(xdp_prog),
			     0, NULL);
	if (!ASSERT_GE(ret, 0, "bpf_xdp_attach"))
		goto close;

bpf_program__fd(NULL) returns -EINVAL, so -22 is sent to the kernel as
IFLA_XDP_FD.

This only passes because the kernel treats any negative fd as a detach. In
that case dev_xdp_attach() returns 0, since the new and current programs
are both NULL.

Should __test_tuntap() skip the XDP attach when xdp_prog is NULL, as it
already does for tc_prio_2_prog?

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_xdp_meta.c b/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> index 08b03be0b891c..2c841c7bd9790 100644
> --- a/tools/testing/selftests/bpf/progs/test_xdp_meta.c
> +++ b/tools/testing/selftests/bpf/progs/test_xdp_meta.c

[ ... ]

> @@ -689,4 +691,60 @@ int helper_skb_change_proto(struct __sk_buff *ctx)

[ ... ]

> +static void write_meta(struct __sk_buff *ctx, void *map)
> +{
> +	if (bpf_map_update_elem(map, &ctx, &meta_want, BPF_NOEXIST))
> +		return;
> +	if (bpf_trace_skb(ctx, 0))
> +		return;

[Severity: Medium]
Does this leave a meta_map entry that nothing will reclaim? The entry is
inserted before the skb is tagged, and it is not deleted if
bpf_trace_skb() fails.

bpf_trace_skb() returns -EBUSY without setting skb->traced when the skb is
shared:

net/core/filter.c:bpf_trace_skb() {
    ...
	if (skb_shared(skb))
		return -EBUSY;
    ...
}

That can happen at tc ingress when an ETH_P_ALL tap is pending. For
example, a packet socket in the test netns or on tap0. sch_handle_ingress()
calls deliver_skb() for it before tc runs, and that takes an extra
skb->users reference.

The skb_release tracepoint is gated by TP_CONDITION(skb->traced), so
skb_free never runs for that skb. meta_map is left holding the address of a
freed sk_buff as a key.

The test then fails in a misleading way:

- tc_meta_read still finds the entry and sets test_pass.
- tracked_count was never incremented, so the tracked_count check passes.
- Only the "stash drained" assertion fails.

A later skb allocated at the same address would also fail the BPF_NOEXIST
insert, or read stale metadata.

Should the error path call bpf_map_delete_elem(map, &ctx) before it
returns? write_meta() stays unchanged through the end of the series, where
tc_meta_write_port and the other hooks reuse it.

> +	__sync_fetch_and_add(&tracked_count, 1);
> +	write_done = true;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e%40cloudflare.com
