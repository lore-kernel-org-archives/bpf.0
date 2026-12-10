Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929154;
	b=zpLfoTt7aLK+vXJFev9x/VEh0NBKN8bR+ZfsTtEo2edZY68iQNPal3jwisMickmr3zqK
	 nDH7pfQOasIkkcOQlv1xNkVlZQObxOb5HanlwDJdQTjjt3jLeG0QeTndgVG6Banq9IakB
	 14ef6MscZVoP1Lu4+pi4EMY7Y8gEo7rg2Xx9A3/BkEJITWi9Vd6oukCkb70p0P+5S1W4W
	 rl90W8mscMdfc4yxUGbvszJI8UNwSZtGMUb0++gJXkMov/mCS0+TWFikeb7Ikv7rWRWyg
	 Ada4YV1mRYImsaPYsroxO3VPYsJunlvryqf7Ab5PJ1GMXgWYikRIpPGYxN3xAx45v8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929154;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tjbYceAb/dLcEKit6Mu3NSnvFx2elXTt6acI/oacbwY=;
	b=u0NIMTI44fLZVY9OyFNlQ3FfuKRyr45CkRW10jOYhsuBIaW5xIAGmUEEqEygOjqzGVLa
	 yu3Wx9WqGUG6Zi/jLs0CuI8yeUSEw/tEkl9cb8FzHrOmJz0KTg7LrjtXouFwq99Mzn+1T
	 4GwJVdiQUuqlE5dbxaQe0c+QFQgFob8oW7M8p7VfIlR1Cy++3rqk7WLOCr8eUd7piRicF
	 HF4RIqJDBazAgdsnYlSBGusfsOu0xEUFnR0bZjU3KI5MGBAekmd1e4BkQ3mPisSjlzRUY
	 v2/dXlXW11hHCH1nCSHe62DLRMK1tOd6jVKqYkbueEQpUyBxc0C4gjMDE69Sl2Pux2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgofEImo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682D3606A329;
	Thu, 10 Dec 2026 18:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgofEImo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBA2E1F00A13;
	Thu, 10 Dec 2026 18:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929154;
	bh=tjbYceAb/dLcEKit6Mu3NSnvFx2elXTt6acI/oacbwY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VgofEImoBUVfrSOhw9iHVWmlEqQvApPJP6N4RJVFZDJGlAVgLK3al95ltO60beDcV
	 h6zt18P7kjFD49G/4OY/QT4VQJQQpHUpCiYSyukCXUAXeXrU7ZKTPjCTycsO3PzzMd
	 Ha38nkVPLh0/SjcTdsH6HidkTyPQaPkMSjuHoLDUkxSNbzxQ67jN+EmoSjD96ycMsy
	 VTL+DlESB7eBCLVQyIfgl1mxItIXAPFwLRimmoaCae35y8aGUNe208/SKEZ6R+mTWL
	 BGVFZdtpHjNaTSXShRIVkCaIFuMgwLXA0M1jO8Ls6c40jbX+FM8i7ZhDUqpMILK3qo
	 UvaIoYXKjF+cA==
Subject: Re: [PATCH net-next v2 10/10] selftests/bpf: Test passing metadata to
 sk_skb stream verdict hook
From: netdev-bot+sashiko@kernel.org
To: jakub@cloudflare.com
Cc: netdev@vger.kernel.org, ast@kernel.org, kuba@kernel.org, kuniyu@google.com,
 pabeni@redhat.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, davem@davemloft.net, horms@kernel.org, hawk@kernel.org,
 willemdebruijn.kernel@gmail.com, edumazet@kernel.org
Date: Thu, 10 Dec 2026 18:59:12 +0000
Message-ID: <179692915230.3148.17147534189881688907@kernel.org>
In-Reply-To: <20261207-bpf-meta-gated-tracepoints-v2-10-2a3082d3420e@cloudflare.com>
References: <20261207-bpf-meta-gated-tracepoints-v2-10-2a3082d3420e@cloudflare.com>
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

- [Medium] test_skb_trace__sk_skb() in
  tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c can fail…

--

selftests/bpf: Test passing metadata to sk_skb stream verdict hook

This adds a tc_to_sk_skb subtest. A TC ingress program on loopback tags
TCP packets for a target port with bpf_trace_skb() and stashes metadata
in meta_map, keyed by the skb address. An sk_skb stream verdict program
then reads that entry when the skb is delivered to a socket in a
sockmap.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> index 90811cbe763ff..7c68532be4dcd 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_context_test_run.c
> @@ -1643,6 +1643,102 @@ static void test_skb_trace__seg6local(struct test_xdp_meta *skel)

[ ... ]

> +	if (!ASSERT_OK(getsockname(c1, (struct sockaddr *)&addr, &addr_len),
> +		       "getsockname"))
> +		goto cleanup_pair;
> +	skel->bss->target_port = addr.sin_port;
> +
> +	n = send(p1, test_payload, TEST_PAYLOAD_LEN, 0);
> +	if (!ASSERT_EQ(n, TEST_PAYLOAD_LEN, "send"))
> +		goto cleanup_pair;
> +
> +	n = recv_timeout(c1, buf, sizeof(buf), MSG_DONTWAIT, IO_TIMEOUT_SEC);
> +	ASSERT_EQ(n, TEST_PAYLOAD_LEN, "recv");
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

[Severity: Medium]
Can this drain check flake when loopback RX runs asynchronously to the
test thread?

While these checks run, tc_meta_write_port is still attached to lo
ingress and c1/p1 are still connected. target_port is c1's local port,
and the TC program tags any TCP packet that uses that port in either
direction:

tools/testing/selftests/bpf/progs/test_xdp_meta.c:tc_meta_write_port() {
    ...
	if (sport != target_port && dport != target_port)
		return TC_ACT_UNSPEC;

	write_meta(ctx, &meta_map);
    ...
}

That also matches c1's ACK for the data segment going back to p1.

On c1's receive side, sk_psock_skb_ingress_enqueue() keeps the data skb
as msg->skb on the psock ingress queue and calls sk_psock_data_ready().
The reader is woken while the data skb is still being processed. c1's
ACK is only placed on the lo backlog, so it reaches TC after the data
skb has been handled.

If the backlog runs in ksoftirqd (for example under parallel
test_progs -j load) or as threaded backlog NAPI (PREEMPT_RT, or
thread_backlog_napi), events can happen in this order:

test thread
  recv_timeout() consumes the sk_msg and frees the data skb
  skb_free drops tracked_count to 0
  test_pass is already true, so the first loop does not sleep
  tracked_count == 0, so the drain loop exits at once

backlog processor
  tc_meta_write_port() -> write_meta() tags c1's ACK

write_meta() inserts the map entry before it increments the counter:

	if (bpf_map_update_elem(map, &ctx, &meta_want, BPF_NOEXIST))
		return;
	if (bpf_trace_skb(ctx, 0))
		return;
	__sync_fetch_and_add(&tracked_count, 1);

So the asserts can see tracked_count == 1, or tracked_count == 0 with a
non-empty meta_map. In either case ASSERT_EQ(tracked_count, 0) or
is_map_empty() fails even though nothing is wrong.

When the softirq runs inline, the whole exchange (including the tagged
ACK being freed at release_sock() on p1) finishes inside send(), so the
default setup would not show this.

Would it help to stop tagging before the drain? Setting target_port to
a value that never matches, or detaching the TC program, would do it.
Another option is to wait until both tracked_count and meta_map have
stayed empty for some time before asserting.

> +
> +cleanup_pair:
> +	close(c1);
> +	close(p1);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-bpf-meta-gated-tracepoints-v2-0-2a3082d3420e%40cloudflare.com
