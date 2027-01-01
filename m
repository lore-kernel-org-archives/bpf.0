Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764198;
	b=1A9sDY3AS1Sf+uSq2js07Lcnkl1Tug2nC6ftDSbXsU5a8i30S8VJhuxOJdPMHFuvPnNv
	 QwExpiU1IQA7HUcwOCt7gswRcwZ8IlhUrwfx1/OO653gTRHL0kcR7IsHCqCr5/my79cUv
	 YocfrniWF1xSW6M7iEcWyX5+ozUkMWVY8sVT94c4aFmeGoaY1eX2W4wKqWYE8k97IjVS9
	 PA0mXWWe4drKT7znDCNLou682x+87F8DK9/cI3zRGfIdztSDejnJFYq46ivvt3aQ3UZgM
	 DEnxBxwh+BaT56dVajUzKpzd7NYRb9wTVK8WzcIpgAHw02Fmb+LpQH+FIWeLcoSnxuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764198;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u9hITRqLzXFR1rhYe8TCA37iUJxCYULXs56gtoUI10k=;
	b=H0Y1TvgPjAcXkA5bq2HNBBn8/fAfIitLeBnSTrNn5VV1Un7hOkTP65CdGxO4zGmghd8F
	 CCViGnQok0xdvl9BvqATdm9wcBxTywDMgW4QeGKjyvyM/yI7aAXzbsMOGp1zz1XGXbOLG
	 CvNRjPXcrpO7+LFTWOKtXl//6imsYV50Z8sBnZ5X6o/JudspV+d1mgz6MKw1kF3C8GKCe
	 2v/SHqnH4T4pL68MKLg8+7ZOYhS7Ckgt0aetgY/LeL+lYNf9yT0FW0EI+dxdLhq0NEMvT
	 Z30emXFT01DNgm7SJuIeCvy2w39Ly/O5zhVu1bBgQfUka3gn+XyDtRZ1GSKgzVMDmbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A7axz3/a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB3E606A684;
	Fri,  1 Jan 2027 00:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7axz3/a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A6AE1F000CA;
	Fri,  1 Jan 2027 00:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764198;
	bh=u9hITRqLzXFR1rhYe8TCA37iUJxCYULXs56gtoUI10k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A7axz3/aExO27xLubCZCpTt38RJ3gIcrxWw247hYDtSjMAUwB4yHW5MxkmcMB/q52
	 CR8g8NQeeAKshoI7TbbQSITIkMOQy6qOtW343ix+R+CQzwIM84XgVoOKPimPYzpBRu
	 N2Ww5E0qqEXlytH8Y0oGSqfKHsQhv33zOCrGRl4MmRSibVxctvfNAUmavrLw+ne9m0
	 HBtS3gABCFu4ucWKdrOZ056LrkXtEyFOJFH4Oxeh2fk/XRD14btrVNqCfDioCicnOQ
	 wSmZH5fgl142oNTRY0Lv2dbxDl2tMn1ow/jlvdHB2gsNm+9q5EiKgqaAsZ223yX1Uv
	 mQiUERdP2vnoQ==
Subject: Re: [PATCH net v11 6/6] selftests/bpf: Grow test_run and generic XDP
 frags after a test run
From: netdev-bot+sashiko@kernel.org
To: sst@poczta.fm
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, bpf@vger.kernel.org,
 netdev@vger.kernel.org, jiayuan.chen@linux.dev, phx0fer@gmail.com,
 maciej.fijalkowski@intel.com, tianyi@cloudflare.com, mfleming@cloudflare.com,
 tavip@google.com, toke@redhat.com, aleksander.lobakin@intel.com,
 lorenzo@kernel.org, lorenzo.bianconi@oss.qualcomm.com,
 ihor.solodrai@linux.dev, andrew+netdev@lunn.ch, willemb@google.com,
 horms@kernel.org, andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, memxor@gmail.com,
 emil@etsalapatis.com, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Fri, 01 Jan 2027 00:43:16 +0000
Message-ID: <179876419603.2435140.17436157360670342043@kernel.org>
In-Reply-To: <20261229094117.425334-7-sst@poczta.fm>
References: <20261229094117.425334-7-sst@poczta.fm>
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

New issues:
- [Low] The commit message does not say that the
  xdp_adjust_frags_tail_grow_ingress_ifindex subtest is skipped on every…
- [Low] test_xdp_adjust_frags_tail_grow_lo_after_test_run() in
  tools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c still polls…
- [Low] selftests/bpf: silent test__skip() calls in new xdp_adjust_tail
  subtests

--

selftests/bpf: Grow test_run and generic XDP frags after a test run

This commit adds two xdp_adjust_tail subtests covering the frag_size of the
rxq info a program runs with. The first grows the last frag of a 9000 byte
test_run packet with ingress_ifindex set to a veth device and expects
success. The second does a test run, then sends a UDP packet over lo with a
generic XDP frags program attached and expects the grow to fail with
-EOPNOTSUPP.

> - xdp_adjust_frags_tail_grow_ingress_ifindex grows the last frag of a
>   9000 byte test_run packet with ingress_ifindex set to a veth device.
>   test_run allocates PAGE_SIZE frags, so the grow must succeed.

[Severity: Low]
This isn't a bug, but could the changelog mention that this subtest is
skipped on every page size other than 4K?

In tools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c,
test_xdp_adjust_frags_tail_grow_ingress_ifindex() starts with:

	if (getpagesize() != 4096) {
		test__skip();
		return;
	}

The changelog only describes a page size skip (64K) for the second subtest,
so it reads as if the first one runs everywhere.

On 16K and 64K kernels, the ingress_ifindex part of the commit "bpf:
test_run: Set frag_size on a copy of the rxq info" gets no coverage from
this subtest.

Would it make sense to either note the skip in the changelog or add a larger
packet case? The BPF program already handles 90000 byte packets for 64K
pages.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c b/tools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c
> index 43264347e7d77..c7c803fd9241e 100644
> --- a/tools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c

[ ... ]

> @@ -355,6 +359,135 @@ static void test_xdp_adjust_frags_tail_grow_64k(void)
>  	bpf_object__close(obj);
>  }

[ ... ]

> +static void test_xdp_adjust_frags_tail_grow_lo_after_test_run(void)
> +{

[ ... ]

> +	fd = socket(AF_INET, SOCK_DGRAM, 0);
> +	if (ASSERT_GE(fd, 0, "socket"))
> +		ASSERT_EQ(sendto(fd, payload, len, 0, (struct sockaddr *)&addr,
> +				 sizeof(addr)), len, "sendto");
> +	for (i = 0; i < 100 && skel->data->grow_ret == 1; i++)
> +		usleep(10000);

[Severity: Low]
Should test_xdp_adjust_frags_tail_grow_lo_after_test_run() in
tools/testing/selftests/bpf/prog_tests/xdp_adjust_tail.c still poll grow_ret
when socket() or sendto() has failed?

A failed ASSERT_GE() on the socket only skips sendto(), and a failed
ASSERT_EQ() on sendto() doesn't change control flow.

In both cases no packet was sent, so grow_ret stays 1 and the loop sleeps
for all 100 iterations of 10 ms. The test then also reports a second,
misleading failure from the check below:

	if (ASSERT_TRUE(skel->data->grow_ret != 1, "xdp prog saw frags"))

Could either failure jump to the bpf_xdp_detach() step instead, skipping the
wait and the grow_ret checks?

> +	bpf_xdp_detach(lo, XDP_FLAGS_SKB_MODE, NULL);
> +
> +	if (ASSERT_TRUE(skel->data->grow_ret != 1, "xdp prog saw frags"))
> +		ASSERT_EQ(skel->data->grow_ret, -EOPNOTSUPP, "grow frag on lo");

[ ... ]

> @@ -355,6 +359,135 @@ static void test_xdp_adjust_frags_tail_grow_64k(void)
>  	bpf_object__close(obj);
>  }
>  
> +/*
> + * test_run allocates PAGE_SIZE frags, so a program may grow the last one up
> + * to the end of its page, also when ingress_ifindex picks the rxq info of
> + * another device.
> + */
> +static void test_xdp_adjust_frags_tail_grow_ingress_ifindex(void)
> +{
> +	struct xdp_md ctx = { .data_end = 9000 };
> +	struct test_xdp_adjust_tail_grow *skel;
> +	struct netns_obj *ns = NULL;
> +	int err, ifindex, prog_fd;
> +	__u8 *buf = NULL;
> +	LIBBPF_OPTS(bpf_test_run_opts, topts,
> +		.ctx_in = &ctx,
> +		.ctx_size_in = sizeof(ctx),
> +	);
> +
> +	if (getpagesize() != 4096) {
> +		test__skip();
> +		return;
> +	}
> +
> +	skel = test_xdp_adjust_tail_grow__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "skel open_and_load"))
> +		return;
> +
> +	ns = netns_new("xdp_adjust_tail_ns", true);
> +	if (!ASSERT_OK_PTR(ns, "netns_new"))
> +		goto out;
> +
> +	SYS(out, "ip link add veth_xat0 type veth peer name veth_xat1");
> +	ifindex = if_nametoindex("veth_xat0");
> +	if (!ASSERT_GT(ifindex, 0, "veth ifindex"))
> +		goto out;
> +	ctx.ingress_ifindex = ifindex;
> +
> +	buf = malloc(16384);
> +	if (!ASSERT_OK_PTR(buf, "alloc buf 16Kb"))
> +		goto out;
> +	memset(buf, 1, 16384);
> +
> +	/* Test case add 10 bytes to last frag */
> +	topts.data_in = buf;
> +	topts.data_out = buf;
> +	topts.data_size_in = 9000;
> +	topts.data_size_out = 16384;
> +	prog_fd = bpf_program__fd(skel->progs._xdp_adjust_tail_grow);
> +	err = bpf_prog_test_run_opts(prog_fd, &topts);
> +
> +	ASSERT_OK(err, "9Kb+10b");
> +	ASSERT_EQ(topts.retval, XDP_TX, "9Kb+10b retval");
> +	ASSERT_EQ(topts.data_size_out, 9000 + 10, "9Kb+10b size");
> +out:
> +	free(buf);
> +	netns_free(ns);
> +	test_xdp_adjust_tail_grow__destroy(skel);
> +}
> +
> +/*
> + * The frags generic XDP gets from skb_pp_cow_data() can be parts of a
> + * page_pool page, so its rxq info must not allow growing them. test_run
> + * must not change that for lo.
> + */
> +static void test_xdp_adjust_frags_tail_grow_lo_after_test_run(void)
> +{
> +	struct sockaddr_in addr = {
> +		.sin_family = AF_INET,
> +		.sin_addr.s_addr = htonl(INADDR_LOOPBACK),
> +		.sin_port = htons(9),
> +	};
> +	struct test_xdp_adjust_frags_tail_grow_lo *skel;
> +	struct netns_obj *ns = NULL;
> +	static char payload[60000];
> +	int fd = -1, lo, i, len, prog_fd;
> +	LIBBPF_OPTS(bpf_test_run_opts, topts,
> +		.data_in = &pkt_v4,
> +		.data_size_in = sizeof(pkt_v4),
> +		.repeat = 1,
> +	);
> +
> +	/* larger than the head generic XDP copies the packet into */
> +	len = getpagesize() + 500;
> +	if (len > (int)sizeof(payload)) {
> +		test__skip();
> +		return;
> +	}
> +
> +	skel = test_xdp_adjust_frags_tail_grow_lo__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "skel open_and_load"))
> +		return;
> +
> +	ns = netns_new("xdp_adjust_tail_ns", true);
> +	if (!ASSERT_OK_PTR(ns, "netns_new"))
> +		goto out;
> +
> +	SYS(out, "ip link set dev lo up");
> +	lo = if_nametoindex("lo");
> +	if (!ASSERT_GT(lo, 0, "lo ifindex"))
> +		goto out;
> +
> +	/* a test run in this netns, before generic XDP sees a packet on lo */
> +	prog_fd = bpf_program__fd(skel->progs.xdp_grow_frags);
> +	ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "test_run");
> +
> +	if (!ASSERT_OK(bpf_xdp_attach(lo, prog_fd, XDP_FLAGS_SKB_MODE, NULL),
> +		       "attach generic XDP"))
> +		goto out;
> +
> +	/*
> +	 * a linear skb with little headroom: generic XDP copies it into a
> +	 * page_pool head page and a frag
> +	 */
> +	fd = socket(AF_INET, SOCK_DGRAM, 0);
> +	if (ASSERT_GE(fd, 0, "socket"))
> +		ASSERT_EQ(sendto(fd, payload, len, 0, (struct sockaddr *)&addr,
> +				 sizeof(addr)), len, "sendto");
> +	for (i = 0; i < 100 && skel->data->grow_ret == 1; i++)
> +		usleep(10000);
> +	bpf_xdp_detach(lo, XDP_FLAGS_SKB_MODE, NULL);
> +
> +	if (ASSERT_TRUE(skel->data->grow_ret != 1, "xdp prog saw frags"))
> +		ASSERT_EQ(skel->data->grow_ret, -EOPNOTSUPP, "grow frag on lo");
> +out:
> +	if (fd >= 0)
> +		close(fd);
> +	netns_free(ns);
> +	test_xdp_adjust_frags_tail_grow_lo__destroy(skel);
> +}
> +
>  void test_xdp_adjust_tail(void)
>  {
>  	int page_size = getpagesize();

[Severity: Low]
This isn't a bug, but could the new subtests print a reason before they
call test__skip()?

test_xdp_adjust_frags_tail_grow_ingress_ifindex() skips whenever
getpagesize() != 4096, and
test_xdp_adjust_frags_tail_grow_lo_after_test_run() skips when len
(getpagesize() + 500) is larger than sizeof(payload), which happens with
64K pages.

test__skip() only records the skipped state and prints nothing itself, so
on those kernels the output shows SKIP with no hint that the page size is
the cause. Someone reading CI results from a 16K or 64K machine has to go
to the source to tell this apart from a missing config option or tool.

Would a short printf() before each test__skip() work here, for example:

	printf("%s:SKIP: requires 4K pages, have %d\n",
	       __func__, getpagesize());

and a similar one in the lo subtest saying that the page size is too
large for the payload buffer?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229094117.425334-1-sst%40poczta.fm
